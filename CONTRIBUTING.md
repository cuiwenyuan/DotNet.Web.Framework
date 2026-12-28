# 贡献指南

欢迎为本项目提交 Issue 与 Pull Request。本项目是配套 [`Wangcaisoft.*`](https://github.com/cuiwenyuan/DotNet.Util) 系列 NuGet 包的 .NET Framework Web / Web API 示例，任何能让示例更易上手、更稳定的改进都很欢迎。

## 开发环境

- Windows + Visual Studio 2022 17.13+ / 2026（需支持 `.slnx`）
- .NET Framework 4.6.2 Developer Pack、IIS / IIS Express
- SQL Server（默认数据库类型）

## 提交前检查

1. 打开 `src/DotNet.WangCai.slnx`，分别以 **Debug** 与 **Release** 配置重新生成，确保零错误。
2. 确认没有提交真实凭据：
   - 真实 `Web.config` / `web.config` 已被 `.gitignore` 忽略，请只修改对应的 `.config.example` 模板。
   - 不要提交数据库密码、第三方 API Key、Token、个人手机号或内网地址。
3. 不要提交 `bin/`、`obj/`、`packages/`、`.vs/`、`.vscode/`、`Log/`、`Exception/`、`UploadFiles/`、`ExportFiles/` 等生成或运行时目录。
4. 若新增 NuGet 包，请同步更新对应项目的 `packages.config` 与 `.csproj` 引用。

## 提交与 PR 流程

1. Fork 仓库并创建特性分支（如 `feature/xxx` 或 `fix/xxx`）。
2. 保持改动聚焦、说明动机；新增配置时同步更新 `.example` 模板与 README。
3. 提交信息简明清晰，提交 PR 时描述改动内容与验证结果（编译配置、运行验证情况）。
4. 如涉及破坏性变更或较大结构调整，建议先开 Issue 讨论。

## 特别欢迎的贡献

- 功能截图、演示动图与更清晰的 Quick Start
- 数据库脚本问题反馈与导入步骤改进（表结构由维护者统一提供，见 [数据库准备说明](docs/DATABASE.md)）
- 更多业务模块示例（如新增 CRUD 模块、权限配置、第三方服务接入）
- 单元测试与自动化构建改进

## 版本与发布

版本号采用日期制 `4.6.yyyy.Mdd`（`VersionPrefix=4.6` 对应本示例项目基于的 .NET Framework 4.6.2，发版当天日期规则与上游 [`DotNet.Util`](https://github.com/cuiwenyuan/DotNet.Util) 一致，为 `yyyy.MMdd` 去前导零）。例如 2026-12-28 当天发版，版本为 `4.6.2026.1228`、标签为 `v4.6.2026.1228`。`packages.config` 中的 `Wangcaisoft.*` 版本（如 `1.2.2026.1202`）是所引用基础库的依赖版本，与本仓库发布版本无关。

1. 开发期间将变更记入 `CHANGELOG.md` 的 `[Unreleased]` 段。
2. 发版当天把 `[Unreleased]` 内容移入新版本段 `## [4.6.yyyy.Mdd] - YYYY-MM-DD` 并补上日期。
3. 推送 `v<版本号>` 标签（如 `v4.6.2026.1228`）触发 `.github/workflows/release.yml`；也可在 Actions 中手动触发 `Release`（默认取当天日期）。工作流执行 Restore → Build Debug/Release → 分别发布 WebApi 与 WebApplication → Pack 两个独立 zip → List artifacts → Publish，校验通过后创建 GitHub Release 并附上这两个站点发布包（`DotNet.WebApi.WangCai-<版本>.zip`、`DotNet.WebApplication.WangCai-<版本>.zip`），发布说明取自 `CHANGELOG.md` 对应版本段。

## 相关文档

- [README](README.md) / [English](README.en.md)
- [数据库准备说明](docs/DATABASE.md)
- [更新日志与版本规则](CHANGELOG.md)
- [安全策略](SECURITY.md)
- 上游基础库：[cuiwenyuan/DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util)
