# DotNet.Web.Framework

[![MIT | .NET Framework 4.6.2 | VS 2022+](https://img.shields.io/badge/Stack-MIT%20%7C%20.NET%204.6.2%20%7C%20VS%202022%2B-blue)](LICENSE) · [English](README.en.md)

> **本项目是配套 `Wangcaisoft.*` 系列 NuGet 包的 .NET Framework Web 及 Web API 示例项目。**
>
> 基础库同样以 MIT 协议开源：[github.com/cuiwenyuan/DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util) · 公开 NuGet 包：[nuget.org/packages?q=wangcaisoft](https://www.nuget.org/packages?q=wangcaisoft)

基于 .NET Framework 4.6.2 构建，包含 WebForms 管理后台、ASP.NET Web API 服务与业务逻辑层示例，演示如何组合使用 `Wangcaisoft.DotNet.*` 系列 NuGet 包快速搭建企业级信息管理后台。

## 特性亮点

- **完整三层示例**：`DotNet.Business.WangCai`（业务逻辑层）、`DotNet.WebApi.WangCai`（Web API 服务）、`DotNet.WebApplication.WangCai`（WebForms 管理后台）
- **配套 8 个 `Wangcaisoft.*` 开源包**：覆盖基础工具、SQL Server 数据访问、内存/Redis 缓存、领域模型、业务 Manager、Web 业务层、扩展工具与 WebForms 页面基类
- **鉴权与接口文档**：JWT 令牌签发/校验、CORS 配置、ASP.NET Web API 2 + Swagger HelpPage
- **后台通用能力**：用户/角色/权限/菜单/组织机构/字典管理、登录日志与操作日志、慢请求与 SQL 监控、Excel 导入导出、文件上传下载
- **外部服务集成示例**：阿里云 OSS、阿里云短信、快递鸟、微信小程序、SMTP 邮件、Redis、MQTT、FTP
- **多语言消息**：基础库输出消息默认中文（zh-CN），内置英文（en）语言包

## 架构概览

```mermaid
flowchart TB
    subgraph Clients["客户端"]
        Browser["浏览器 / WebForms 管理后台"]
        ApiClient["Web API 调用方 / Swagger"]
    end

    subgraph Web["示例 Web 层"]
        WebApp["DotNet.WebApplication.WangCai<br/>WebForms + BasePage"]
        WebApi["DotNet.WebApi.WangCai<br/>Web API 2 + JWT + Swagger"]
    end

    subgraph Packages["Wangcaisoft.* 开源 NuGet 包（MIT）"]
        BusinessWeb["DotNet.Business.Web / Web.UI.BasePage"]
        Business["DotNet.Business / DotNet.Model"]
        Util["DotNet.Util / Util.Db / Util.Cache / Util.Plus"]
    end

    subgraph Infra["基础设施与外部服务"]
        DB[("SQL Server")]
        Cache[("Redis / 内存缓存")]
        Ext["OSS / 短信 / 微信小程序 / 快递鸟 / SMTP / MQTT / FTP"]
    end

    Browser --> WebApp
    ApiClient --> WebApi
    WebApp --> BusinessWeb
    WebApi --> BusinessWeb
    BusinessWeb --> Business
    Business --> Util
    Util --> DB
    Util --> Cache
    Util --> Ext
```

## 配套 NuGet 依赖（Wangcaisoft.*）

本仓库不包含上述基础库源码，它们以 NuGet 包形式发布在 [NuGet.org](https://www.nuget.org/packages?q=wangcaisoft)，源码见 [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util)（MIT）。当前版本均为 `1.2.2026.1202`，目标框架 `net462`，由各项目的 `packages.config` 引用，还原后位于 `src/packages/`：

| NuGet 包 | 说明 | 使用项目 |
| --- | --- | --- |
| [`Wangcaisoft.DotNet.Util`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util) | 基础工具库：类型转换、日期、加解密、IO、HTTP、IP 库、验证码、文件上传、全局配置等 | 全部 3 个 |
| [`Wangcaisoft.DotNet.Util.Db`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util.Db) | SQL Server / MSSQL 数据访问：`DbHelper`、`DbUtil`、`SqlBuilder` 与事务管理 | 全部 3 个 |
| [`Wangcaisoft.DotNet.Util.Cache`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util.Cache) | 统一缓存封装：内存缓存与基于 NewLife.Redis 的 Redis 缓存 | 全部 3 个 |
| [`Wangcaisoft.DotNet.Model`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Model) | 领域实体模型：用户、角色、菜单、权限、组织机构、字典、日志等 | 全部 3 个 |
| [`Wangcaisoft.DotNet.Business`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Business) | 核心业务逻辑层：用户/角色/权限/菜单/组织机构/序列号/日志/字典等 Manager 类 | 全部 3 个 |
| [`Wangcaisoft.DotNet.Business.Web`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Business.Web) | Web 业务层：`WebUtil`、JWT 令牌签发与校验等 Web 场景辅助能力 | WebApplication |
| [`Wangcaisoft.DotNet.Util.Plus`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util.Plus) | 扩展工具库：NPOI Excel 读写、微信小程序、百度 OCR、纯真 IP 库、压缩、目录服务、加解密扩展等 | WebApplication |
| [`Wangcaisoft.DotNet.Web.UI.BasePage`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Web.UI.BasePage) | WebForms 页面基类 `BasePage`：登录态校验、权限检查、菜单与缓存清理（仅 .NET Framework） | WebApplication |

> `Wangcaisoft.DotNet.Util.Db` 默认仅内置 SQL Server（MSSQL）实现。如需其他数据库，请安装 `Wangcaisoft.DotNet.Util.Db.MySql` / `.Oracle` / `.PostgreSql` / `.SQLite` / `.OleDb` 扩展包。

## 目录结构

```text
.
├── LICENSE                                  # MIT 开源协议
├── README.md                                # 中文说明（默认）
├── README.en.md                             # English
├── CONTRIBUTING.md                          # 贡献指南
├── SECURITY.md                              # 安全策略
├── CHANGELOG.md                             # 更新日志
├── docs/
│   ├── Business_WangCai.sql                 # Business_WangCai 业务库表结构脚本（纯结构）
│   ├── UserCenter5_WangCai.sql              # UserCenter5_WangCai 用户/权限库脚本（含种子数据与演示账号）
│   └── DATABASE.md                          # 数据库准备说明
├── .github/                                 # Issue / PR 模板与 CI
└── src/
    ├── DotNet.WangCai.slnx                  # 解决方案文件
    └── Project.WangCai/
        ├── DotNet.Business.WangCai/         # 业务逻辑层示例（元数据、数据访问、通用业务）
        ├── DotNet.WebApi.WangCai/           # Web API / 鉴权 / Swagger / 外部服务集成
        │   ├── Web.config.example           # 脱敏配置模板
        │   └── xmlconfig/                   # 第三方服务配置（已脱敏）
        └── DotNet.WebApplication.WangCai/   # WebForms 管理后台与前端资源
            ├── web.config.example           # 脱敏配置模板
            └── XmlConfig/                   # 全局运行参数
```

## 技术栈

- **目标框架**：.NET Framework 4.6.2（三个项目一致）
- **Web 层**：ASP.NET WebForms（WebApplication）、ASP.NET Web API 2 + MVC 5 / Razor 3（WebApi）
- **核心依赖**：`Wangcaisoft.DotNet.*` 系列包、NewLife.Core、NewLife.Redis、JWT、Newtonsoft.Json、NPOI、Swashbuckle（Swagger）、FluentScheduler、Portable.BouncyCastle、SharpZipLib
- **前端资源**：jQuery、zUI、layer、WebUploader、My97DatePicker、G2 / ECharts、Lodop 打印等（WebApi 默认模板另含 Bootstrap、Modernizr）
- **外部服务集成**：阿里云 OSS、阿里云短信、快递鸟、微信小程序、SMTP 邮件、Redis、MQTT、FTP

## 快速开始

1. **安装环境**：Visual Studio 2022 17.13+ / 2026（支持 `.slnx`）、.NET Framework 4.6.2 Developer Pack、IIS / IIS Express、SQL Server。
2. **还原 NuGet 包**：用 Visual Studio 打开 `src/DotNet.WangCai.slnx`，自动生成还原 `packages.config` 声明的公开 NuGet 包；也可执行 `nuget restore src/DotNet.WangCai.slnx`。
3. **准备配置**：将两个 `.config.example` 复制为真实配置并填写本地连接串与密钥：

   ```bat
   copy src\Project.WangCai\DotNet.WebApi.WangCai\Web.config.example src\Project.WangCai\DotNet.WebApi.WangCai\Web.config
   copy src\Project.WangCai\DotNet.WebApplication.WangCai\web.config.example src\Project.WangCai\DotNet.WebApplication.WangCai\web.config
   ```

4. **准备数据库**：两个数据库脚本均已附带在 `docs/` 下：
   - [docs/UserCenter5_WangCai.sql](docs/UserCenter5_WangCai.sql)：用户/权限/菜单库（34 张表 + 菜单/字典种子数据 + 已脱敏演示账号）；
   - [docs/Business_WangCai.sql](docs/Business_WangCai.sql)：业务库（20 张业务表 + 分页存储过程，纯结构无初始数据）。

   注意脚本内 `CREATE DATABASE` 默认使用 `D:\Dbs` 路径，导入步骤与路径替换方法见 [数据库准备说明](docs/DATABASE.md)。
5. **编译运行**：将 `DotNet.WebApplication.WangCai` 设为启动项目，编译并运行；使用默认账号 `Administrator`、密码 `123456` 登录后台（仅限本地演示，对外部署前请修改密码）。`DotNet.WebApi.WangCai` 提供 Web API 与 Swagger 帮助页。

### 配置与安全提示

- 真实 `Web.config` / `web.config` 已被 `.gitignore` 排除，**请勿将数据库密码、服务密钥、邮箱账号或内网地址提交到公开仓库**；仓库仅提供脱敏的 `.config.example` 模板。
- `.gitignore` 同时排除了 Visual Studio / VS Code 临时文件、构建产物、NuGet `packages/` 目录，以及 `Log/`、`Exception/`、`UploadFiles/`、`ExportFiles/` 等运行时数据目录（仅保留 `UploadFiles/nophoto.png` 默认占位图）。

## 常见问题（FAQ）

- **NuGet 还原失败 / 找不到 `Wangcaisoft.*`？** 这些包均公开发布在 [NuGet.org](https://www.nuget.org/packages?q=wangcaisoft)，请确认能访问 nuget.org，并优先使用 Visual Studio 的 NuGet 包管理器还原。
- **项目提示缺少 `Web.config`？** 出于安全考虑仓库不入库真实配置，请按「快速开始」第 3 步从 `.config.example` 复制并填写本地值。
- **数据库脚本从哪里来？默认账号是什么？** 两个库脚本均已随仓库提供：`docs/UserCenter5_WangCai.sql`（含菜单/字典种子数据与已脱敏演示账号，默认密码 `123456`）和 `docs/Business_WangCai.sql`（纯业务表结构），详见 [docs/DATABASE.md](docs/DATABASE.md)。
- **能用 VS Code 编译发布吗？** 本项目是旧式 .NET Framework WebApplication，建议使用 Visual Studio 编译、调试与发布；VS Code 需自行配置 MSBuild 任务且无 Web 发布向导。
- **Release 发布后提示 500 或 HTTPS 跳转异常？** `Web.Release.config` 包含强制 HTTPS 重写规则，需在 IIS 安装 URL Rewrite 模块；不使用可移除该 `<rewrite>` 节点。

## 参与贡献

欢迎提交 Issue、PR、示例模块与文档改进，请先阅读 [贡献指南](CONTRIBUTING.md) 与 [安全策略](SECURITY.md)。基础库问题请反馈至上游 [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util)。如果本项目对你有帮助，欢迎 Star 支持。

## 许可与第三方版权声明

本项目自身代码采用 [MIT License](LICENSE) 开源；配套基础库 [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util) 同样采用 MIT 协议。**仓库内引用或打包的第三方组件与 NuGet 包版权归各自作者所有，遵循其各自许可证，不随本项目 MIT 协议授权**。

以下信息依据本地 `packages.config`、`.nupkg` 内 `.nuspec`、源码头部声明及上游官方仓库 LICENSE 核查整理：

### 需特别注意的非 MIT / 自定义授权组件

| 组件 | 位置 / 包名 | 许可证 / 授权 | 说明与注意事项 |
| --- | --- | --- | --- |
| Lodop / CLodop 打印 | `js/LodopFuncs.js` | 商业共享软件（专有授权） | 免费版输出可能带厂商水印；商用及去除水印需向 Lodop 厂商购买授权 |
| My97DatePicker | `js/My97DatePicker/` | 自定义授权（`http://www.my97.net/dp/license.asp`） | 非标准 OSI 开源许可证；二次分发或商用前请阅读其官方授权条款，并保留原版权信息 |
| KindEditor | `zui/lib/kindeditor/`（zUI 自带目录） | **LGPL-2.1**（上游官方仓库许可） | 属 copyleft 许可证；目前业务页面未直接引用，若确认不用建议连同 `.csproj` 中的条目一并移除 |
| 微软 ASP.NET 框架包 | `Microsoft.AspNet.Mvc/WebApi/WebPages/Razor` 5.3.x、`Microsoft.Web.Infrastructure`、`WebGrease`、`Web.Optimization` 等 | 微软专有许可（.NET Library EULA / ASP.NET 组件 EULA） | 允许随应用程序分发运行库，但**不是 MIT 许可**，详见各 `.nupkg` 内许可文本 |
| ECharts | `js/echarts.js` | Apache-2.0 | 使用时保留版权与许可声明 |
| NPOI | `NPOI` 2.5.6 | Apache-2.0 | 见包内 `LICENSE` 文件 |
| Antlr、WebUploader、Swashbuckle、FluentScheduler | `Antlr` 3.5.0.2、`js/webuploader/`、`Swashbuckle` 5.6.0、`FluentScheduler` 5.4.0 | BSD-3-Clause | 保留原版权声明与免责声明（WebUploader 版权方 FEX@Baidu） |
| jquery.treetable | `js/treetable/` | MIT 或 GPL-2.0 双许可 | 本示例按宽松的 MIT 许可选用 |
| JWT | `JWT` 13.0.0 | CC0-1.0（以包 `.nuspec` 声明为准） | 见包内元数据 |
| Bouncy Castle | `Portable.BouncyCastle` 1.9.0 | Bouncy Castle License（类 MIT 宽松许可） | 见包声明链接 |

### 主要 MIT 许可组件

- **后端**：`Newtonsoft.Json`、`SharpZipLib`（1.4.2 起为 MIT）、`NewLife.Core`、`NewLife.Redis`（新生命团队）、`System.Text.Json` 及现代 `System.*` 包、`Microsoft.Bcl.AsyncInterfaces`、`Microsoft.CodeDom.Providers.DotNetCompilerPlatform`（MIT）。
- **前端**：jQuery（MIT）、Bootstrap 5（WebApi 模板，MIT）、zUI（MIT，cnezsoft/easysoft）、layer（MIT，贤心）、AntV G2（MIT，AntV team）等。

> 完整的 NuGet 依赖与许可证声明请以各项目 `packages.config` 及 `src/packages/` 下对应 `.nupkg` 内的 `.nuspec` / LICENSE 文件为准。项目发布包中附带的第三方组件同样受其原许可证约束。
