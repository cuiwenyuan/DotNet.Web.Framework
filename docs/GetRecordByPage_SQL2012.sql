/*
    GetRecordByPage 分页存储过程 —— SQL Server 2012 及以上版（OFFSET / FETCH 写法）
    ======================================================
    适用版本：SQL Server 2012（主版本 11）及以上，例如 2014 / 2016 / 2017 / 2019 / 2022 / 2025。
    兼容级别：已兼容 COMPATIBILITY_LEVEL = 100（SQL Server 2008 兼容级别）的数据库。
              注意：本脚本含字面 OFFSET/FETCH 语法，不能在 SQL Server 2008 / 2008 R2 上编译，
                    SQL Server 2008 / 2008 R2 请改用 GetRecordByPage_SQL2008.sql。

    为什么这个版本更快（相对 ROW_NUMBER 与旧版）：
      - 原生 OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY 直接写在主查询末尾，
        不包 ROW_NUMBER() 派生表、不算行号列、外层无需再按行号过滤，执行计划更简洁、CPU 与排序开销更低。
      - SELECT * 直接输出真实列（无需 sys.columns 循环展开列名），也不存在辅助列泄露问题。
      - 分页偏移量与页大小通过 sp_executesql 参数化传入（@Offset / @PageSize），复用执行计划。

    其余改进与 2008 版完全一致：
      - 所有页与 0 条记录的空结果集返回列完全一致；总页数向上取整并钳制越界页码。
      - @PageSize <= 0 或 NULL 明确报错；@WhereConditional 兼容 NULL。
      - 表名/查询列/排序列支持带或不带中括号（如 [Id]、Id、dbo.Table），逐段 QUOTENAME 防标识符注入；
        排序方向严格限定 ASC/DESC；@WhereConditional 拒绝分号与注释符。
      - 参数名称、顺序、默认值与原 GetRecordByPage 完全一致，现有代码无需任何改动。

    创建或覆盖更新（可重复执行）：
      - 存储过程已存在：通过 ALTER PROCEDURE 直接覆盖更新完整定义，保留原有权限（GRANT EXECUTE）设置。
      - 存储过程不存在：先自动创建占位过程，再由下方 ALTER PROCEDURE 写入完整定义。
      - 不使用 CREATE OR ALTER（需 SQL Server 2016 SP1+，2012/2014 不支持），也不 DROP（DROP 会丢失已授权限）。

    使用方法：对需要升级的数据库分别执行一次（脚本不指定固定库名，请在目标库上下文执行）：
      sqlcmd -S 服务器名 -d UserCenter5_WangCai -E -b -i docs\GetRecordByPage_SQL2012.sql
      sqlcmd -S 服务器名 -d Business_WangCai   -E -b -i docs\GetRecordByPage_SQL2012.sql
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

    DECLARE @SafeTable      NVARCHAR(516);
    DECLARE @SafeSelect     NVARCHAR(MAX);
    DECLARE @SafeOrderBy    NVARCHAR(MAX);
    DECLARE @WhereClause    NVARCHAR(MAX) = N'';
    DECLARE @CountSql       NVARCHAR(MAX);
    DECLARE @PageSql        NVARCHAR(MAX);
    DECLARE @PageParams     NVARCHAR(200);
    DECLARE @PageCount      INT;
    DECLARE @Offset         INT;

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

    -- 6. OFFSET / FETCH 原生分页（SQL Server 2012+）
    -- 即使 @RecordCount = 0 也照常执行主查询，保证返回完整列结构的空结果集
    SET @PageSql = N'SELECT ' + @SafeSelect + N' FROM ' + @SafeTable + @WhereClause
        + N' ORDER BY ' + @SafeOrderBy
        + N' OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY';
    SET @PageParams = N'@Offset INT, @PageSize INT';
    EXEC sp_executesql @PageSql, @PageParams, @Offset = @Offset, @PageSize = @PageSize;
END
GO
PRINT N'[dbo].[GetRecordByPage] 已成功创建或覆盖更新（SQL Server 2012+ 版 / OFFSET FETCH）。';
GO
