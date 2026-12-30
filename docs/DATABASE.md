# 数据库准备说明

本示例项目默认使用 **SQL Server（MSSQL）**。`Wangcaisoft.DotNet.Util.Db` 默认且仅内置 SQL Server 实现；如需 MySQL / Oracle / PostgreSQL / SQLite / OleDb，请安装对应的 `Wangcaisoft.DotNet.Util.Db.*` 扩展包并自行调整数据访问层。

## 需要的数据库

| 数据库名（示例） | 连接串配置键 | 用途 | 脚本状态 |
| --- | --- | --- | --- |
| `UserCenter5_WangCai` | `UserCenterDbConnection` | 用户、角色、菜单、模块、权限、组织机构、字典、日志等基础管理数据 | ✅ 已提供 [`UserCenter5_WangCai.sql`](UserCenter5_WangCai.sql)（含菜单/字典种子数据与脱敏演示账号） |
| `Business_WangCai` | `BusinessDbConnection` | 业务示例数据（IT 资产、GTD 项目任务、元数据等） | ✅ 已提供 [`Business_WangCai.sql`](Business_WangCai.sql)（纯结构，无初始数据） |

两个连接串在 `DotNet.WebApi.WangCai/Web.config`（及 `.example` 模板）与 `DotNet.WebApplication.WangCai/web.config`（及 `.example` 模板）的 `<appSettings>` 中配置，由 `Wangcaisoft.DotNet.Util` 的 `BaseSystemInfo` 统一读取。数据库名可按实际环境修改，只要与连接串保持一致。

> **提示**：登录后台主要依赖 `UserCenter5_WangCai`（用户、角色、菜单、权限）。业务菜单和示例业务数据同时需要两个库配合；两库之间**没有跨库引用和外键约束**，导入先后顺序不限。

## 默认登录账号

导入 `UserCenter5_WangCai.sql` 后可直接使用以下演示账号登录后台：

| 登录账号 | 演示密码 | 说明 |
| --- | --- | --- |
| `Administrator` | `123456` | 超级管理员（`IsAdministrator = 1`），拥有全部后台管理权限 |
| `Admin` / `Guest` / `Reader` / `Picker` / `Customer` | `123456` | 演示业务角色账号（管理员 / 访客 / 只读 / 发料员 / 供应商角色），可用于验证角色权限与菜单过滤 |

> ⚠️ **安全提醒**：这些密码仅供本地学习和演示使用。脚本中的密码已统一生成为基础库当前默认的 **PBKDF2-HMAC-SHA256** 哈希（`pbkdf2$100000$...`，`Salt` 列置空）。**请勿将示例站点直接暴露到公网**；如需对外访问，请登录后立即在「用户管理 / 修改密码」中修改默认密码。

## UserCenter5_WangCai 脚本说明

`docs/UserCenter5_WangCai.sql` 由 SQL Server Management Studio（SSMS）导出后转换为 **UTF-8（带 BOM）** 编码，并已做隐私与安全脱敏处理。包含：

- **34 张数据表**（主键、默认值约束、索引及中文表/列说明 `MS_Description`），**0 个外键约束、不引用其他数据库**，可独立导入
- **1 个通用分页存储过程** `dbo.GetRecordByPage`（存储过程头部保留了作者原始署名注释）
- **711 条种子数据 INSERT**（含自增列 `SET IDENTITY_INSERT` 包裹，可原样重复执行到新建空库）：

| 类别 | 包含表与说明 |
| --- | --- |
| 组织与账号 | `BaseOrganization`（4 个节点：旺财软件 / 总部 / 研发部 / 销售部）、`BaseUser`（6 个演示用户）、`BaseUserLogon`（登录密码信息）、`BaseUserContact`（联系方式，内容已留空）、`BaseUserOrganization`、`BaseUserRole` |
| 角色与权限 | `BusinessRole`（5 个业务角色）、`BusinessUserRole`（5 条用户角色关联）、`BusinessPermission`（11 条业务权限配置）、`BusinessPermissionScope` / `BasePermission` / `BaseRole` 等（仅表结构） |
| 菜单与模块 | `BaseModule`（364 条基础后台菜单/按钮定义）、`BusinessModule`（138 条业务菜单定义） |
| 字典与序列号 | `BaseDictionary`（5 条）与 `BaseDictionaryItem`（55 条）、`BaseSequence`（108 条单号序列规则） |
| 其他基础表 | `BaseCalendar`、`BaseStaff`、`BaseChangeLog`、`BaseLog`、`BaseLogonLog`、`BaseOperationLog`、`BaseException`、`BaseParameter`、消息队列/消息结果表、OAuth 表等（仅表结构，无业务日志数据） |

**相比原始导出文件做过的脱敏清理**（不影响表结构、菜单和权限逻辑）：

- 删除/替换数据中的真实姓名：用户数据及 `CreateBy` / `UpdateBy` 审计字段中的姓名统一改为 `超级管理员`。
- 清理管理员账号的生日、家庭住址、个性签名、省市区等个人信息。
- 原 5 个演示用户关联的外部公司名（及其在本库中不存在的公司/部门 ID）统一改挂到本库自带的 `旺财软件 → 总部`，演示工号同步规范化。
- **重置全部 6 个用户的登录凭据**：原密码哈希和旧盐不再保留，统一改为演示密码 `123456` 的新格式 PBKDF2 哈希。
- **清理会话与登录痕迹**：`BaseUserLogon.OpenId`（单点登录/会话令牌）替换为全新的演示 GUID，清空原登录验证码、MAC 地址、IP 地址、允许登录时间窗、锁定时间窗、历史登录时间、登录次数及在线状态。

## Business_WangCai 脚本说明

`docs/Business_WangCai.sql` 同样为 **UTF-8（带 BOM）** 编码，由 SSMS 导出，包含：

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

## 导入数据库

### 1. 数据文件路径注意（两个脚本通用）

> ⚠️ **警告**：两个脚本开头的 `CREATE DATABASE` 都写死了物理文件路径（`D:\Dbs\` 目录）：
> - `UserCenter5_WangCai`：`D:\Dbs\UserCenter5_WangCai.mdf` 和 `D:\Dbs\UserCenter5_WangCai_log.ldf`
> - `Business_WangCai`：`D:\Dbs\Business_WangCai.mdf` 和 `D:\Dbs\Business_WangCai_log.ldf`
>
> 如果本机没有 `D:\Dbs` 目录，直接执行会报「无法创建文件」错误。请按下面任一方式处理：
>
> 1. **本机有 D 盘**：先手动新建空文件夹 `D:\Dbs`（**不要**提前手动创建同名数据库），然后在 SSMS 中打开脚本完整执行；
> 2. **修改路径**：用文本编辑器将脚本开头的两处 `D:\Dbs\` 替换为本机存在的目录，再完整执行；
> 3. **只导表和数据到已建好的库**：先在 SSMS 中手动创建同名空数据库（如 `UserCenter5_WangCai` 或 `Business_WangCai`），然后只执行脚本中 **`USE [<数据库名>]`（第一个非 `master` 的 `USE` 行）及其之后**的内容（跳过前面的 `CREATE DATABASE` 与 `ALTER DATABASE` 数据库属性段，脚本末尾的 `USE [master]` 不影响数据）。

### 2. 执行方式

- **SSMS 图形界面**：分别打开两个 `.sql` 文件 → 按 `F5` 执行 → 完成后刷新数据库列表。请确保两个数据库都以**全新空库**方式创建，不要往已有同名表里重复导入种子数据。
- **sqlcmd 命令行**（脚本内已含 `USE [...]`，无需加 `-d`）：

```bat
sqlcmd -S localhost -U sa -P "YOUR_DB_PASSWORD" -b -i docs\UserCenter5_WangCai.sql
sqlcmd -S localhost -U sa -P "YOUR_DB_PASSWORD" -b -i docs\Business_WangCai.sql
```

`-b` 表示遇到 SQL 错误时以非零退出码结束，便于排查；执行时请注意命令行中的密码不要泄露到公开终端历史。

> 兼容性说明：两个脚本均包含 `SET COMPATIBILITY_LEVEL = 100`（SQL Server 2008 兼容级别），内置的分页过程也为 2008 兼容的 `ROW_NUMBER()` 写法。已在本机 SQL Server 2025 LocalDB（17.x）上实测按完整脚本与预建空库两种方式导入通过（表数量、种子数据行数、分页存储过程、密码哈希校验均正常）；现代 SQL Server（2012+）一般可直接执行，如你的实例或业务需要更高兼容级别，可在 SSMS 数据库属性中自行调高。

## 分页存储过程说明（建库脚本已内置修正版）

两个建库脚本内附带的 `dbo.GetRecordByPage` 已统一为修正后的通用版本（`ROW_NUMBER()` 派生表范围内过滤，不使用字面 `OFFSET` 语法，**SQL Server 2008 / 2008 R2 及以上所有版本均可直接创建**；参数名称、顺序与默认值完全保持原契约，`Wangcaisoft.DotNet.Util.Db` 调用方无需改动）：

- 首页、后续页以及 **0 条记录的空结果集** 返回完全一致的列名与列顺序（不再多出 `ROWS` 辅助列）；
- 总页数向上取整并自动钳制越界页码；`@PageSize <= 0` 明确报错；`@WhereConditional` 兼容 `NULL`；
- 表名/查询列/排序列支持带或不带中括号（如 `dbo.BaseUser`、`[Id]`），逐段 `QUOTENAME` 防标识符注入；排序方向严格限定 `ASC`/`DESC`；`@WhereConditional` 拒绝分号与注释符。

> 因此**新部署直接执行两份建库脚本即可**，无需再手工补执行分页升级脚本。已有旧库（分页过程仍是早期版本）可按下表二选一执行独立脚本覆盖升级：

| 你的 SQL Server 版本 | 执行脚本 | 分页实现与特点 |
| --- | --- | --- |
| **SQL Server 2008 / 2008 R2**（及更高版本通用） | [`GetRecordByPage_SQL2008.sql`](GetRecordByPage_SQL2008.sql) | `ROW_NUMBER()` 派生表范围过滤；过程体不含字面 `OFFSET` 语法，任何引擎版本都可编译（与建库脚本内置版本一致） |
| **SQL Server 2012 及以上**（2014/2016/2017/2019/2022/2025） | [`GetRecordByPage_SQL2012.sql`](GetRecordByPage_SQL2012.sql) | 原生 `OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY`；**不能在 SQL Server 2008 / 2008 R2 上执行**，深分页性能更好 |

两个版本只是分页语法不同，行为与结果完全一致。

**为什么 2012+ 版值得优先选（性能实测）**：`OFFSET/FETCH` 直接附加在主查询末尾，不需要 `ROW_NUMBER()` 派生表、不算行号列、也不用在结果集外层按行号过滤，执行计划更简洁；同时 `SELECT *` 直接输出真实列，省去展开列名的开销。在本机 SQL Server 2025 LocalDB（20 万行表、非聚集索引列排序、每页 20 条、连续翻页 30 次取耗时）实测：

| 翻页位置 | 2008 版（`ROW_NUMBER`） | 2012 版（`OFFSET/FETCH`） |
| --- | --- | --- |
| 第 100 页（浅分页） | 约 420–610 ms | 约 400–415 ms（基本持平） |
| 第 2500 页（偏移 5 万行） | 约 1150–1240 ms | 约 550–645 ms（快约 2 倍） |
| 第 5000 页（偏移 10 万行） | 约 1800–2110 ms | 约 660–735 ms（快约 3 倍） |
| 第 9000 页（偏移 18 万行） | 约 2930–3090 ms | 约 965–995 ms（快约 3 倍） |

> 深分页的本质仍是跳过前 N 行，若业务存在超深翻页，给排序字段建好索引比换分页写法收益更大；但同条件下 2012 版的排序/行号处理开销确实更低。

脚本不含固定 `USE` 库名，需分别在两个数据库上下文中执行（若修改了数据库名，请把 `-d` 换成实际库名；以 2012+ 版为例）：

```bat
sqlcmd -S localhost -U sa -P "YOUR_DB_PASSWORD" -b -d UserCenter5_WangCai -i docs\GetRecordByPage_SQL2012.sql
sqlcmd -S localhost -U sa -P "YOUR_DB_PASSWORD" -b -d Business_WangCai   -i docs\GetRecordByPage_SQL2012.sql
```

或在 SSMS 中打开对应版本的 `.sql` 文件，将顶部 `-- USE [UserCenter5_WangCai];` 取消注释指向目标库后执行（两个库各执行一次）。两个脚本均已在 SQL Server 2025 LocalDB（引擎 17.x、兼容级别 100）实测：11 组边界用例（含越界页码、0 结果集、多字段排序、带中括号列名、表内已有 `_GrbpRowNum` 列）输出逐字节一致，7 组注入/非法参数全部被拒绝。

## 初始化步骤汇总

1. 导入 `docs/UserCenter5_WangCai.sql` 与 `docs/Business_WangCai.sql`（注意上文 `D:\Dbs` 路径处理）。
2. 将 `Web.config.example` 复制为 `Web.config`（WebApi 与 WebApplication 各一份，`.example` 不会自动被运行时使用），填写 `UserCenterDbConnection`、`BusinessDbConnection` 的服务器地址、数据库名与账号密码。
3. 启动 `DotNet.WebApplication.WangCai` 与 `DotNet.WebApi.WangCai`，使用 `Administrator` / `123456` 登录后台（首次登录后建议修改密码）。

## 相关配置键

| 配置键 | 说明 |
| --- | --- |
| `SystemCode` | 系统标识，示例为 `Business` |
| `RootMenuCode` | 根菜单编码，示例为 `DotNet.Base` |
| `RedisEnabled` / `RedisServer` / `RedisPort` | 缓存开关与 Redis 连接（关闭时使用内存缓存） |
| `LogSql` / `LogCache` / `RecordLog` / `LogException` | 运行日志与 SQL 跟踪开关 |
