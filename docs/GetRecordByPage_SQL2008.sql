/*
    GetRecordByPage 分页存储过程 —— SQL Server 2008 / 2008 R2 版（ROW_NUMBER 写法）
    ======================================================
    适用版本：SQL Server 2008 / 2008 R2 及以上所有版本（同样兼容 SQL Server 2012+，已实测）。
    兼容级别：已兼容 COMPATIBILITY_LEVEL = 100（SQL Server 2008 兼容级别）的数据库。
    分页实现：ROW_NUMBER() 派生表 + BETWEEN @BeginRow AND @EndRow（不使用 OFFSET/FETCH）。

    相比旧版存储过程的改进：
      - 首页、后续页与 0 条记录的空结果集返回列完全一致，不再多出 ROWS 辅助列（* 查询自动展开真实业务列）。
      - 总页数改为向上取整并自动钳制越界页码；@PageSize <= 0 或 NULL 明确报错；@WhereConditional 兼容 NULL。
      - 表名/查询列/排序列支持带或不带中括号（如 [Id]、Id、dbo.Table），逐段 QUOTENAME 防标识符注入；
        排序方向严格限定 ASC/DESC；@WhereConditional 拒绝分号与注释符；行号列名自动避开同名真实列。
      - 参数名称、顺序、默认值与原 GetRecordByPage 完全一致，现有代码无需任何改动。

    创建或覆盖更新（可重复执行）：
      - 存储过程已存在：通过 ALTER PROCEDURE 直接覆盖更新完整定义，保留原有权限（GRANT EXECUTE）设置。
      - 存储过程不存在：先自动创建占位过程，再由下方 ALTER PROCEDURE 写入完整定义。
      - 不使用 CREATE OR ALTER（需 SQL Server 2016 SP1+，2008/2012/2014 不支持），也不 DROP（DROP 会丢失已授权限）。

    使用方法：对需要升级的数据库分别执行一次（脚本不指定固定库名，请在目标库上下文执行）：
      sqlcmd -S 服务器名 -d UserCenter5_WangCai -E -b -i docs\GetRecordByPage_SQL2008.sql
      sqlcmd -S 服务器名 -d Business_WangCai   -E -b -i docs\GetRecordByPage_SQL2008.sql
      或在 SSMS 中打开本文件，取消下方 USE 注释指向目标库后执行（两个库各执行一次）。
*/

-- USE [UserCenter5_WangCai];
GO

-- 不存在则先创建占位过程，随后统一 ALTER PROCEDURE 覆盖更新
IF OBJECT_ID(N'[dbo].[GetRecordByPage]', N'P') IS NULL
BEGIN
    EXEC(N'CREATE PROCEDURE [dbo].[GetRecordByPage] AS BEGIN SET NOCOUNT ON; END');
END
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

ALTER PROCEDURE [dbo].[GetRecordByPage]
    @TableName          NVARCHAR(MAX),              -- 表名（支持 Table、[Table]、dbo.Table、[dbo].[Table]）
    @SelectField        NVARCHAR(MAX) = N'*',       -- 查询字段（支持 '*' 或逗号分隔列名，列名可带 [ ]）
    @WhereConditional   NVARCHAR(MAX) = N'',        -- 查询条件（不带 WHERE；支持 NULL）
    @SortExpression     NVARCHAR(MAX) = N'Id',      -- 排序字段（支持逗号分隔多列，如 'CreateTime DESC, Id'）
    @PageSize           INT = 20,                   -- 每页条数（必须 > 0）
    @PageNo             INT = 1,                    -- 页码（从 1 开始；超出末页时钳制到最后一页）
    @RecordCount        INT OUTPUT,                 -- 输出参数：满足条件的总记录数
    @SortDirection      NVARCHAR(MAX) = N'DESC'     -- 默认排序方向（ASC 或 DESC）
AS
BEGIN
    SET NOCOUNT ON;
    SET ANSI_NULLS ON;
    SET QUOTED_IDENTIFIER ON;

    DECLARE @MajorVersion   INT;
    DECLARE @ProductVersion NVARCHAR(128);
    DECLARE @VersionPos     INT;
    DECLARE @SafeTable      NVARCHAR(516);
    DECLARE @SafeSelect     NVARCHAR(MAX);
    DECLARE @SafeOrderBy    NVARCHAR(MAX);
    DECLARE @WhereClause    NVARCHAR(MAX) = N'';
    DECLARE @CountSql       NVARCHAR(MAX);
    DECLARE @PageSql        NVARCHAR(MAX);
    DECLARE @PageParams     NVARCHAR(200);
    DECLARE @PageCount      INT;
    DECLARE @Offset         INT;
    DECLARE @BeginRow       INT;
    DECLARE @EndRow         INT;
    DECLARE @StarCols       NVARCHAR(MAX);
    DECLARE @RowNumCol      NVARCHAR(128) = N'_GrbpRowNum';

    DECLARE @Item   NVARCHAR(MAX);
    DECLARE @Part   NVARCHAR(MAX);
    DECLARE @Seg1   NVARCHAR(128);
    DECLARE @Seg2   NVARCHAR(128);
    DECLARE @DotPos INT;
    DECLARE @Pos    INT;
    DECLARE @Dir    NVARCHAR(4);

    -- 1. 校验分页参数与排序方向
    IF @PageSize IS NULL OR @PageSize <= 0
    BEGIN
        RAISERROR(N'GetRecordByPage: @PageSize must be greater than 0.', 16, 1);
        RETURN;
    END
    IF @PageNo IS NULL OR @PageNo < 1
        SET @PageNo = 1;

    SET @SortDirection = UPPER(LTRIM(RTRIM(ISNULL(@SortDirection, N'DESC'))));
    IF @SortDirection NOT IN (N'ASC', N'DESC')
    BEGIN
        RAISERROR(N'GetRecordByPage: @SortDirection must be ASC or DESC.', 16, 1);
        RETURN;
    END

    -- 2. 表名规范化：[schema.]table 逐段去括号并 QUOTENAME，禁止跨库三段/四段及注入字符
    SET @TableName = LTRIM(RTRIM(ISNULL(@TableName, N'')));
    IF @TableName = N'' OR CHARINDEX(N';', @TableName) > 0 OR CHARINDEX(N'''', @TableName) > 0
        OR CHARINDEX(N'--', @TableName) > 0 OR CHARINDEX(N'/*', @TableName) > 0
        OR CHARINDEX(N' ', @TableName) > 0
        OR PARSENAME(@TableName, 3) IS NOT NULL OR PARSENAME(@TableName, 4) IS NOT NULL
        OR PARSENAME(@TableName, 1) IS NULL
    BEGIN
        RAISERROR(N'GetRecordByPage: invalid @TableName.', 16, 1);
        RETURN;
    END

    IF PARSENAME(@TableName, 2) IS NOT NULL
    BEGIN
        SET @Seg1 = PARSENAME(@TableName, 2);
        SET @Seg2 = PARSENAME(@TableName, 1);
        IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
            SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
        IF LEFT(@Seg2, 1) = N'[' AND RIGHT(@Seg2, 1) = N']'
            SET @Seg2 = REPLACE(SUBSTRING(@Seg2, 2, LEN(@Seg2) - 2), N']]', N']');
        SET @SafeTable = QUOTENAME(@Seg1) + N'.' + QUOTENAME(@Seg2);
    END
    ELSE
    BEGIN
        SET @Seg1 = PARSENAME(@TableName, 1);
        IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
            SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
        SET @SafeTable = QUOTENAME(@Seg1);
    END
    IF @SafeTable IS NULL OR QUOTENAME(@Seg1) IS NULL
    BEGIN
        RAISERROR(N'GetRecordByPage: identifier too long in @TableName.', 16, 1);
        RETURN;
    END

    -- 规范化查询字段列表（兼容带 [ ] 的列名，逐段 QUOTENAME 防注入）
    SET @SelectField = LTRIM(RTRIM(ISNULL(@SelectField, N'*')));
    IF @SelectField = N'' OR @SelectField = N'*'
    BEGIN
        SET @SafeSelect = N'*';
    END
    ELSE
    BEGIN
        SET @SafeSelect = N'';
        SET @Item = @SelectField + N',';
        WHILE CHARINDEX(N',', @Item) > 0
        BEGIN
            SET @Pos = CHARINDEX(N',', @Item);
            SET @Part = LTRIM(RTRIM(SUBSTRING(@Item, 1, @Pos - 1)));
            SET @Item = SUBSTRING(@Item, @Pos + 1, LEN(@Item) - @Pos);
            IF @Part = N'' OR CHARINDEX(N'''', @Part) > 0 OR CHARINDEX(N';', @Part) > 0
                OR CHARINDEX(N'(', @Part) > 0 OR CHARINDEX(N')', @Part) > 0
                OR CHARINDEX(N'--', @Part) > 0 OR CHARINDEX(N'/*', @Part) > 0
            BEGIN
                RAISERROR(N'GetRecordByPage: invalid @SelectField.', 16, 1);
                RETURN;
            END
            SET @DotPos = CHARINDEX(N'.', @Part);
            IF @DotPos > 0
            BEGIN
                SET @Seg1 = LTRIM(RTRIM(LEFT(@Part, @DotPos - 1)));
                SET @Seg2 = LTRIM(RTRIM(SUBSTRING(@Part, @DotPos + 1, LEN(@Part))));
                IF CHARINDEX(N'.', @Seg2) > 0
                BEGIN
                    RAISERROR(N'GetRecordByPage: invalid @SelectField.', 16, 1);
                    RETURN;
                END
                IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
                    SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
                IF LEFT(@Seg2, 1) = N'[' AND RIGHT(@Seg2, 1) = N']'
                    SET @Seg2 = REPLACE(SUBSTRING(@Seg2, 2, LEN(@Seg2) - 2), N']]', N']');
                IF QUOTENAME(@Seg1) IS NULL OR QUOTENAME(@Seg2) IS NULL
                BEGIN
                    RAISERROR(N'GetRecordByPage: identifier too long in @SelectField.', 16, 1);
                    RETURN;
                END
                SET @Part = QUOTENAME(@Seg1) + N'.' + QUOTENAME(@Seg2);
            END
            ELSE
            BEGIN
                IF LEFT(@Part, 1) = N'[' AND RIGHT(@Part, 1) = N']'
                    SET @Part = REPLACE(SUBSTRING(@Part, 2, LEN(@Part) - 2), N']]', N']');
                IF QUOTENAME(@Part) IS NULL
                BEGIN
                    RAISERROR(N'GetRecordByPage: identifier too long in @SelectField.', 16, 1);
                    RETURN;
                END
                SET @Part = QUOTENAME(@Part);
            END
            SET @SafeSelect = @SafeSelect + CASE WHEN @SafeSelect = N'' THEN N'' ELSE N', ' END + @Part;
        END
    END

    -- 3. 排序字段规范化：支持 'Col DESC, Col2 ASC' 及带中括号/表别名前缀写法，逐段 QUOTENAME
    SET @SortExpression = LTRIM(RTRIM(ISNULL(@SortExpression, N'Id')));
    IF @SortExpression = N''
        SET @SortExpression = N'Id';
    SET @SafeOrderBy = N'';
    SET @Item = @SortExpression + N',';
    WHILE CHARINDEX(N',', @Item) > 0
    BEGIN
        SET @Pos = CHARINDEX(N',', @Item);
        SET @Part = LTRIM(RTRIM(SUBSTRING(@Item, 1, @Pos - 1)));
        SET @Item = SUBSTRING(@Item, @Pos + 1, LEN(@Item) - @Pos);
        SET @Dir = @SortDirection;
        IF UPPER(RIGHT(@Part, 5)) = N' DESC'
        BEGIN
            SET @Part = LTRIM(RTRIM(LEFT(@Part, LEN(@Part) - 5)));
            SET @Dir = N'DESC';
        END
        ELSE IF UPPER(RIGHT(@Part, 4)) = N' ASC'
        BEGIN
            SET @Part = LTRIM(RTRIM(LEFT(@Part, LEN(@Part) - 4)));
            SET @Dir = N'ASC';
        END
        IF @Part = N'' OR CHARINDEX(N'''', @Part) > 0 OR CHARINDEX(N';', @Part) > 0
            OR CHARINDEX(N'(', @Part) > 0 OR CHARINDEX(N')', @Part) > 0
            OR CHARINDEX(N'--', @Part) > 0 OR CHARINDEX(N'/*', @Part) > 0
        BEGIN
            RAISERROR(N'GetRecordByPage: invalid @SortExpression.', 16, 1);
            RETURN;
        END
        SET @DotPos = CHARINDEX(N'.', @Part);
        IF @DotPos > 0
        BEGIN
            SET @Seg1 = LTRIM(RTRIM(LEFT(@Part, @DotPos - 1)));
            SET @Seg2 = LTRIM(RTRIM(SUBSTRING(@Part, @DotPos + 1, LEN(@Part))));
            IF CHARINDEX(N'.', @Seg2) > 0
            BEGIN
                RAISERROR(N'GetRecordByPage: invalid @SortExpression.', 16, 1);
                RETURN;
            END
            IF LEFT(@Seg1, 1) = N'[' AND RIGHT(@Seg1, 1) = N']'
                SET @Seg1 = REPLACE(SUBSTRING(@Seg1, 2, LEN(@Seg1) - 2), N']]', N']');
            IF LEFT(@Seg2, 1) = N'[' AND RIGHT(@Seg2, 1) = N']'
                SET @Seg2 = REPLACE(SUBSTRING(@Seg2, 2, LEN(@Seg2) - 2), N']]', N']');
            IF QUOTENAME(@Seg1) IS NULL OR QUOTENAME(@Seg2) IS NULL
            BEGIN
                RAISERROR(N'GetRecordByPage: identifier too long in @SortExpression.', 16, 1);
                RETURN;
            END
            SET @Part = QUOTENAME(@Seg1) + N'.' + QUOTENAME(@Seg2);
        END
        ELSE
        BEGIN
            IF LEFT(@Part, 1) = N'[' AND RIGHT(@Part, 1) = N']'
                SET @Part = REPLACE(SUBSTRING(@Part, 2, LEN(@Part) - 2), N']]', N']');
            IF QUOTENAME(@Part) IS NULL
            BEGIN
                RAISERROR(N'GetRecordByPage: identifier too long in @SortExpression.', 16, 1);
                RETURN;
            END
            SET @Part = QUOTENAME(@Part);
        END
        SET @SafeOrderBy = @SafeOrderBy + CASE WHEN @SafeOrderBy = N'' THEN N'' ELSE N', ' END + @Part + N' ' + @Dir;
    END

    -- 4. 条件文本安全过滤与总数查询
    SET @WhereConditional = LTRIM(RTRIM(ISNULL(@WhereConditional, N'')));
    IF CHARINDEX(N';', @WhereConditional) > 0 OR CHARINDEX(N'--', @WhereConditional) > 0
        OR CHARINDEX(N'/*', @WhereConditional) > 0 OR CHARINDEX(N'*/', @WhereConditional) > 0
    BEGIN
        RAISERROR(N'GetRecordByPage: invalid @WhereConditional.', 16, 1);
        RETURN;
    END
    IF @WhereConditional <> N''
        SET @WhereClause = N' WHERE ' + @WhereConditional;

    SET @CountSql = N'SELECT @RecordCount = COUNT(*) FROM ' + @SafeTable + @WhereClause;
    BEGIN TRY
        EXEC sp_executesql @CountSql, N'@RecordCount INT OUTPUT', @RecordCount = @RecordCount OUTPUT;
    END TRY
    BEGIN CATCH
        DECLARE @ErrMsg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(N'GetRecordByPage count failed: %s', 16, 1, @ErrMsg);
        RETURN;
    END CATCH

    -- 5. 向上取整总页数（避免整除时多出一个空页），页码越界钳制到最后一页
    SET @PageCount = @RecordCount / @PageSize
        + CASE WHEN @RecordCount % @PageSize > 0 THEN 1 ELSE 0 END;
    IF @PageCount > 0 AND @PageNo > @PageCount
        SET @PageNo = @PageCount;
    SET @Offset = (@PageNo - 1) * @PageSize;
    SET @BeginRow = @Offset + 1;
    SET @EndRow = @PageNo * @PageSize;

    -- 6. ROW_NUMBER() 分页（SQL Server 2005 起支持，2008/2008 R2 原生可用）
    IF @SafeSelect = N'*'
    BEGIN
        -- '*' 时从系统目录按 ordinal 顺序展开真实列名，避免派生表的行号辅助列泄露到结果集
        DECLARE @LastColId INT = 0;
        DECLARE @OneCol NVARCHAR(128);
        SET @StarCols = N'';
        WHILE 1 = 1
        BEGIN
            SET @OneCol = NULL;
            SELECT TOP 1 @OneCol = QUOTENAME(name), @LastColId = column_id
            FROM sys.columns
            WHERE object_id = OBJECT_ID(@SafeTable) AND column_id > @LastColId
            ORDER BY column_id;
            IF @OneCol IS NULL BREAK;
            SET @StarCols = @StarCols + CASE WHEN @StarCols = N'' THEN N'' ELSE N', ' END + @OneCol;
        END
        IF @StarCols = N''
            SET @StarCols = N'*';
    END
    ELSE
    BEGIN
        SET @StarCols = @SafeSelect;
    END

    -- 确保行号别名绝不与表内真实列重名
    WHILE EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID(@SafeTable) AND name = @RowNumCol)
        SET @RowNumCol = @RowNumCol + N'_';

    SET @PageSql = N'SELECT ' + @StarCols + N' FROM ('
        + N'SELECT ' + @SafeSelect + N', ROW_NUMBER() OVER (ORDER BY ' + @SafeOrderBy + N') AS '
        + QUOTENAME(@RowNumCol) + N' FROM ' + @SafeTable + @WhereClause
        + N') AS [_GrbpPage] WHERE ' + QUOTENAME(@RowNumCol)
        + N' BETWEEN @BeginRow AND @EndRow';

    SET @PageParams = N'@BeginRow INT, @EndRow INT';
    EXEC sp_executesql @PageSql, @PageParams, @BeginRow = @BeginRow, @EndRow = @EndRow;
END
GO
PRINT N'[dbo].[GetRecordByPage] 已成功创建或覆盖更新（SQL Server 2008 版 / ROW_NUMBER）。';
GO
