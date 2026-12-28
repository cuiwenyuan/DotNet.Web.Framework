# 数据库准备说明

本示例项目默认使用 **SQL Server（MSSQL）**。`Wangcaisoft.DotNet.Util.Db` 默认且仅内置 SQL Server 实现；如需 MySQL / Oracle / PostgreSQL / SQLite / OleDb，请安装对应的 `Wangcaisoft.DotNet.Util.Db.*` 扩展包并自行调整数据访问层。

## 需要的数据库

| 数据库名（示例） | 连接串配置键 | 用途 | 脚本状态 |
| --- | --- | --- | --- |
| `UserCenter5_WangCai` | `UserCenterDbConnection` | 用户、角色、菜单、模块、权限、组织机构、字典、日志等基础管理数据 | ⏳ 待维护者后续提供 |
| `Business_WangCai` | `BusinessDbConnection` | 业务示例数据（IT 资产、GTD 项目任务、元数据等） | ✅ 已提供 [`Business_WangCai.sql`](Business_WangCai.sql) |

两个连接串在 `DotNet.WebApi.WangCai/Web.config`（及 `.example` 模板）与 `DotNet.WebApplication.WangCai/web.config`（及 `.example` 模板）的 `<appSettings>` 中配置，由 `Wangcaisoft.DotNet.Util` 的 `BaseSystemInfo` 统一读取。数据库名可按实际环境修改，只要与连接串保持一致。

> **注意**：用户登录、角色权限、后台菜单等基础表位于 `UserCenter5_WangCai`。在该库的脚本提供并导入之前，即使只导入 `Business_WangCai`，应用仍无法正常登录后台。

## Business_WangCai 脚本说明

`docs/Business_WangCai.sql` 由 SQL Server Management Studio（SSMS）导出，UTF-8（带 BOM）编码，包含：

- **20 张数据表**（主键、默认值约束、索引及中文表/列说明 `MS_Description`），**0 个外键约束、不引用其他数据库**，可独立导入
- **1 个通用分页存储过程** `dbo.GetRecordByPage`
- **纯结构脚本，不含 INSERT 初始业务数据**（基础字典、资产类别等数据需自行在系统中录入或补充）

| 表名 | 说明 |
| --- | --- |
| `BaseSequence` | 序列号生成 |
| `ITAMS_ApplicationAsset` | 应用资产 |
| `ITAMS_DatabaseAsset` | 数据库资产 |
| `ITAMS_DomainAsset` | 域名资产 |
| `ITAMS_ServerAsset` | 服务器资产 |
| `ITAMS_HardwareAsset` | 硬件资产 |
| `ITAMS_HardwareAssetType` | 硬件资产类别 |
| `ITAMS_HardwareAssetMaintenance` | 硬件资产维护日志 |
| `ITAMS_HardwareAssetChangeLog` | 硬件资产更改日志 |
| `ITAMS_DailyWorkLog` / `ITAMS_DailyWorkLogChangeLog` | 每日工作日志 / 更改日志 |
| `ITAMS_GtdProject` / `ITAMS_GtdProjectChangeLog` | GTD 项目 / 更改日志 |
| `ITAMS_GtdTask` / `ITAMS_GtdTaskChangeLog` | GTD 任务 / 更改日志 |
| `ITAMS_Issue` / `ITAMS_IssueCategory` | IT 故障 / 故障类型 |
| `WangCaiMa_MetadataProject` / `WangCaiMa_MetadataTable` / `WangCaiMa_MetadataColumn` | 元数据项目 / 表 / 字段 |

## 导入 Business_WangCai

> ⚠️ **数据文件路径注意**：脚本开头的 `CREATE DATABASE` 写死了物理文件路径 `D:\Dbs\Business_WangCai.mdf` 和 `D:\Dbs\Business_WangCai_log.ldf`。如果本机没有 `D:\Dbs` 目录，直接执行会报「无法创建文件」错误。请按下面任一方式处理：
>
> 1. **本机有 D 盘**：先手动新建空文件夹 `D:\Dbs`（**不要**提前手动创建同名数据库），然后在 SSMS 中打开脚本完整执行；
> 2. **修改路径**：用文本编辑器将脚本开头的两处 `D:\Dbs\` 替换为本机存在的目录，再完整执行；
> 3. **只导表结构**：先在 SSMS 中手动创建 `Business_WangCai` 数据库，然后只执行脚本中 **`USE [Business_WangCai]` 那一行及其之后**的内容（跳过前面的 `CREATE DATABASE` 与 `ALTER DATABASE` 数据库属性段）。

- **SSMS 图形界面**：打开 `docs/Business_WangCai.sql` → 按 `F5` 执行 → 完成后刷新数据库列表。
- **sqlcmd 命令行**（脚本内已含 `USE [Business_WangCai]`，无需加 `-d`）：

```bat
sqlcmd -S localhost -U sa -P "YOUR_DB_PASSWORD" -b -i docs\Business_WangCai.sql
```

`-b` 表示遇到 SQL 错误时以非零退出码结束，便于排查；执行时请注意命令行中的密码不要泄露到公开终端历史。

> 兼容性说明：脚本包含 `ALTER DATABASE [Business_WangCai] SET COMPATIBILITY_LEVEL = 100`（SQL Server 2008 兼容级别）。现代 SQL Server 一般可直接执行，如后续导入的 `UserCenter5_WangCai` 或业务 SQL 需要更高兼容级别，可自行在 SSMS 数据库属性中调整。

## 初始化步骤汇总

1. 导入 `UserCenter5_WangCai`（脚本由维护者提供后执行）与 `Business_WangCai`（`docs/Business_WangCai.sql`）。两库之间无外键依赖，导入先后顺序不限。
2. 将 `Web.config.example` 复制为 `Web.config`（WebApi 与 WebApplication 各一份，`.example` 不会自动被运行时使用），填写 `UserCenterDbConnection`、`BusinessDbConnection` 的服务器地址、数据库名与账号密码。
3. 启动 `DotNet.WebApplication.WangCai` 与 `DotNet.WebApi.WangCai`，确认能正常连接数据库（待 `UserCenter5_WangCai` 导入后可使用初始账号登录并修改密码）。

## 相关配置键

| 配置键 | 说明 |
| --- | --- |
| `SystemCode` | 系统标识，示例为 `Business` |
| `RootMenuCode` | 根菜单编码，示例为 `DotNet.Base` |
| `RedisEnabled` / `RedisServer` / `RedisPort` | 缓存开关与 Redis 连接（关闭时使用内存缓存） |
| `LogSql` / `LogCache` / `RecordLog` / `LogException` | 运行日志与 SQL 跟踪开关 |
