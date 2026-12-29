# DotNet.Web.Framework

[![MIT | .NET Framework 4.6.2 | VS 2022+](https://img.shields.io/badge/Stack-MIT%20%7C%20.NET%204.6.2%20%7C%20VS%202022%2B-blue)](LICENSE) · [简体中文](README.md)

> **This repository is a .NET Framework Web and Web API sample project built to accompany the `Wangcaisoft.*` NuGet packages.**
>
> The underlying libraries are also open source under MIT: [github.com/cuiwenyuan/DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util) · Public NuGet feed: [nuget.org/packages?q=wangcaisoft](https://www.nuget.org/packages?q=wangcaisoft)

Targeting .NET Framework 4.6.2, it provides a WebForms admin application, an ASP.NET Web API service, and business-layer examples demonstrating how to compose the `Wangcaisoft.DotNet.*` NuGet packages into an enterprise information management backend.

## Highlights

- **Complete three-layer sample**: `DotNet.Business.WangCai` (business logic), `DotNet.WebApi.WangCai` (Web API service), `DotNet.WebApplication.WangCai` (WebForms admin UI)
- **8 companion open-source `Wangcaisoft.*` packages**: core utilities, SQL Server data access, in-memory/Redis caching, entity models, business managers, web business layer, extended helpers, and WebForms base page
- **Authentication & API docs**: JWT token issuance/validation, CORS configuration, ASP.NET Web API 2 + Swagger HelpPage
- **Admin building blocks**: users, roles, permissions, menus, organizations, dictionaries, logon/operation logs, slow-request and SQL monitoring, Excel import/export, file upload/download
- **External service integrations**: Alibaba Cloud OSS, Alibaba Cloud SMS, KDniao, WeChat Mini Program, SMTP, Redis, MQTT, FTP
- **Localized messages**: built-in zh-CN (default) and en language packs in the base libraries

## Architecture

```mermaid
flowchart TB
    subgraph Clients["Clients"]
        Browser["Browser / WebForms admin UI"]
        ApiClient["Web API clients / Swagger"]
    end

    subgraph Web["Sample Web Layer"]
        WebApp["DotNet.WebApplication.WangCai<br/>WebForms + BasePage"]
        WebApi["DotNet.WebApi.WangCai<br/>Web API 2 + JWT + Swagger"]
    end

    subgraph Packages["Wangcaisoft.* Open-Source NuGet Packages (MIT)"]
        BusinessWeb["DotNet.Business.Web / Web.UI.BasePage"]
        Business["DotNet.Business / DotNet.Model"]
        Util["DotNet.Util / Util.Db / Util.Cache / Util.Plus"]
    end

    subgraph Infra["Infrastructure & External Services"]
        DB[("SQL Server")]
        Cache[("Redis / In-memory cache")]
        Ext["OSS / SMS / WeChat Mini Program / KDniao / SMTP / MQTT / FTP"]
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

## Companion NuGet Packages (Wangcaisoft.*)

The underlying libraries are not included as source here. They are published on [NuGet.org](https://www.nuget.org/packages?q=wangcaisoft) with source on [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util) (MIT). All packages are currently at version `1.2.2026.1202`, targeting `net462`, referenced via each project's `packages.config` and restored into `src/packages/`:

| NuGet Package | Description | Used By |
| --- | --- | --- |
| [`Wangcaisoft.DotNet.Util`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util) | Core utilities: type conversion, dates, cryptography, IO, HTTP, IP database, CAPTCHA, file upload, global configuration | All 3 projects |
| [`Wangcaisoft.DotNet.Util.Db`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util.Db) | SQL Server / MSSQL data access: `DbHelper`, `DbUtil`, `SqlBuilder`, transaction management | All 3 projects |
| [`Wangcaisoft.DotNet.Util.Cache`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util.Cache) | Unified caching over in-memory cache and NewLife.Redis, sharing one `CacheUtil` API | All 3 projects |
| [`Wangcaisoft.DotNet.Model`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Model) | Domain entity models: User, Role, Menu, Permission, Organization, Dictionary, Log, etc. | All 3 projects |
| [`Wangcaisoft.DotNet.Business`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Business) | Core business layer: manager classes for users, roles, permissions, menus, organizations, sequences, logs, dictionaries, etc. | All 3 projects |
| [`Wangcaisoft.DotNet.Business.Web`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Business.Web) | Web business layer: `WebUtil`, JWT token issuance/validation, and web-scenario helpers | WebApplication |
| [`Wangcaisoft.DotNet.Util.Plus`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Util.Plus) | Extended helpers: NPOI Excel import/export, WeChat Mini Program, Baidu OCR, QQWry IP database, compression, directory services, cryptography extensions | WebApplication |
| [`Wangcaisoft.DotNet.Web.UI.BasePage`](https://www.nuget.org/packages/Wangcaisoft.DotNet.Web.UI.BasePage) | WebForms `BasePage` class: login-state validation, permission checks, menus, cache clearing (.NET Framework only) | WebApplication |

> `Wangcaisoft.DotNet.Util.Db` ships with SQL Server (MSSQL) support only. For other databases, install the matching extension package such as `Wangcaisoft.DotNet.Util.Db.MySql`, `.Oracle`, `.PostgreSql`, `.SQLite`, or `.OleDb`.

## Repository Layout

```text
.
├── LICENSE                                  # MIT License
├── README.md                                # Chinese README (default)
├── README.en.md                             # English README
├── CONTRIBUTING.md                          # Contribution guide
├── SECURITY.md                              # Security policy
├── CHANGELOG.md                             # Changelog
├── docs/
│   ├── Business_WangCai.sql                 # Business_WangCai schema script (schema only)
│   ├── UserCenter5_WangCai.sql              # UserCenter5_WangCai script (seed data + demo users)
│   └── DATABASE.md                          # Database setup guide (Chinese)
├── .github/                                 # Issue / PR templates and CI
└── src/
    ├── DotNet.WangCai.slnx                  # Solution file
    └── Project.WangCai/
        ├── DotNet.Business.WangCai/         # Business logic layer sample (metadata, data access)
        ├── DotNet.WebApi.WangCai/           # Web API, authentication, Swagger, integrations
        │   ├── Web.config.example           # Sanitized configuration template
        │   └── xmlconfig/                   # Third-party service configs (sanitized)
        └── DotNet.WebApplication.WangCai/   # WebForms admin UI and static assets
            ├── web.config.example           # Sanitized configuration template
            └── XmlConfig/                   # Global runtime settings
```

## Tech Stack

- **Target framework**: .NET Framework 4.6.2 (all three projects)
- **Web layer**: ASP.NET WebForms (WebApplication), ASP.NET Web API 2 + MVC 5 / Razor 3 (WebApi)
- **Key dependencies**: `Wangcaisoft.DotNet.*` packages, NewLife.Core, NewLife.Redis, JWT, Newtonsoft.Json, NPOI, Swashbuckle (Swagger), FluentScheduler, Portable.BouncyCastle, SharpZipLib
- **Frontend assets**: jQuery, zUI, layer, WebUploader, My97DatePicker, G2 / ECharts, Lodop printing, etc. (the WebApi template also includes Bootstrap and Modernizr)
- **External integrations**: Alibaba Cloud OSS, Alibaba Cloud SMS, KDniao, WeChat Mini Program, SMTP, Redis, MQTT, FTP

## Getting Started

1. **Prerequisites**: Visual Studio 2022 17.13+ / 2026 (with `.slnx` support), .NET Framework 4.6.2 Developer Pack, IIS / IIS Express, and SQL Server.
2. **Restore NuGet packages**: open `src/DotNet.WangCai.slnx` in Visual Studio for automatic restore of the public packages declared in `packages.config`, or run `nuget restore src/DotNet.WangCai.slnx`.
3. **Create local configuration**: copy the sanitized templates and fill in your own connection strings and keys:

   ```bat
   copy src\Project.WangCai\DotNet.WebApi.WangCai\Web.config.example src\Project.WangCai\DotNet.WebApi.WangCai\Web.config
   copy src\Project.WangCai\DotNet.WebApplication.WangCai\web.config.example src\Project.WangCai\DotNet.WebApplication.WangCai\web.config
   ```

4. **Prepare the database**: both database scripts are bundled under `docs/`:
   - [docs/UserCenter5_WangCai.sql](docs/UserCenter5_WangCai.sql): users/roles/menus database (34 tables, menu & dictionary seed data, sanitized demo accounts);
   - [docs/Business_WangCai.sql](docs/Business_WangCai.sql): business database (20 business tables + paging stored procedure, schema only).

   Both `CREATE DATABASE` statements default to `D:\Dbs\` physical file paths; see [Database Setup](docs/DATABASE.md) (Chinese) for import steps and path replacement instructions.
5. **Build and run**: set `DotNet.WebApplication.WangCai` as the startup project and sign in with `Administrator` / `123456` (local demo only — change the password before exposing the app). `DotNet.WebApi.WangCai` hosts the Web API and Swagger help pages.

### Configuration & Security

- Real `Web.config` / `web.config` files are excluded by `.gitignore`. **Never commit database passwords, API keys, mail accounts, or internal hostnames to a public repository** — only the sanitized `.config.example` templates are versioned.
- `.gitignore` also excludes Visual Studio / VS Code temporary files, build outputs, NuGet `packages/`, and runtime-generated directories including `Log/`, `Exception/`, `UploadFiles/`, and `ExportFiles/` (with `UploadFiles/nophoto.png` whitelisted).

## FAQ

- **NuGet restore fails / `Wangcaisoft.*` packages not found?** All packages are public on [NuGet.org](https://www.nuget.org/packages?q=wangcaisoft). Check access to nuget.org and restore via Visual Studio's NuGet Package Manager.
- **Missing `Web.config` error?** For security, real configs are not committed. Follow step 3 above to copy from `.config.example` and fill in local values.
- **Where are the database scripts? What is the default login?** Both are bundled in `docs/`: `UserCenter5_WangCai.sql` (user/permission tables with menu/dictionary seed data and sanitized demo users, password `123456`) and `Business_WangCai.sql` (business tables, schema only). See [docs/DATABASE.md](docs/DATABASE.md) (Chinese) for details.
- **Can VS Code build and publish this?** This is a legacy .NET Framework WebApplication; Visual Studio is recommended for building, debugging, and publishing. VS Code requires custom MSBuild tasks and has no web publish wizard.
- **HTTP 500 or HTTPS redirect issues after Release publish?** `Web.Release.config` inserts a forced HTTPS rewrite rule that requires the IIS URL Rewrite module. Remove the `<rewrite>` node if you do not use it.

## Contributing

Issues, PRs, sample modules, and documentation improvements are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md). For base-library issues, use the upstream [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util) repository. Star the repo if it helps you.

## License & Third-Party Notices

This project's own source code is licensed under the [MIT License](LICENSE), as are the companion base libraries in [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util). **Third-party libraries and NuGet packages bundled or referenced in this repository remain under the copyright and license terms of their respective owners — MIT on this repository does not relicense them.**

Licenses below were checked against local `.nupkg` `.nuspec` metadata, source file headers, and upstream repository licenses:

### Components Requiring Special Attention (non-MIT / custom terms)

| Component | Location / Package | License / Terms | Notes |
| --- | --- | --- | --- |
| Lodop / CLodop printing | `js/LodopFuncs.js` | Commercial shareware (proprietary) | Unregistered output may carry vendor watermarks; commercial use and watermark removal require a vendor license |
| My97DatePicker | `js/My97DatePicker/` | Custom terms (`http://www.my97.net/dp/license.asp`) | Not a standard OSI license; review vendor terms before redistribution/commercial use and keep copyright notices |
| KindEditor | `zui/lib/kindeditor/` (bundled with zUI) | **LGPL-2.1** (upstream repo license) | Copyleft license; business pages do not reference it directly — consider removing it (plus `.csproj` entries) if unused |
| Microsoft ASP.NET packages | `Microsoft.AspNet.Mvc/WebApi/WebPages/Razor` 5.3.x, `Microsoft.Web.Infrastructure`, `WebGrease`, etc. | Proprietary Microsoft EULAs (.NET Library EULA / ASP.NET component EULA) | Redistributable with applications, but **not MIT**; see each `.nupkg` license text |
| ECharts | `js/echarts.js` | Apache-2.0 | Retain copyright and license notices |
| NPOI | `NPOI` 2.5.6 | Apache-2.0 | See `LICENSE` inside the package |
| Antlr, WebUploader, Swashbuckle, FluentScheduler | `Antlr` 3.5.0.2, `js/webuploader/`, `Swashbuckle` 5.6.0, `FluentScheduler` 5.4.0 | BSD-3-Clause | Retain copyright and disclaimers (WebUploader © FEX@Baidu) |
| jquery.treetable | `js/treetable/` | Dual-licensed MIT or GPL-2.0 | Used here under the MIT option |
| JWT | `JWT` 13.0.0 | CC0-1.0 (per `.nuspec`) | See package metadata |
| Bouncy Castle | `Portable.BouncyCastle` 1.9.0 | Bouncy Castle License (MIT-style permissive) | See package license URL |

### Key MIT-Licensed Components

- **Backend**: `Newtonsoft.Json`, `SharpZipLib` (MIT since 1.4.x), `NewLife.Core`, `NewLife.Redis`, `System.Text.Json` and modern `System.*` packages, `Microsoft.Bcl.AsyncInterfaces`, etc.
- **Frontend**: jQuery (MIT), Bootstrap 5 in the WebApi template (MIT), zUI (MIT, cnezsoft/easysoft), layer (MIT, by 贤心), AntV G2 (MIT, AntV team), etc.

> For the full dependency list and exact terms, refer to each project's `packages.config` and the `.nuspec` / LICENSE files inside the corresponding `.nupkg` files. Third-party components inside published release zips remain subject to their original licenses.
