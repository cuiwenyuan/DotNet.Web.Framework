# 更新日志

本文件记录本示例项目的变更，格式基于 [Keep a Changelog](https://keepachangelog.com/)。基础库 `Wangcaisoft.*` 的版本与变更请见上游 [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util) 的 `CHANGELOG.md`。

## 版本与发布规则（与上游 `DotNet.Util` 一致）

- **版本号**：`4.6.yyyy.Mdd` 日期制（`VersionPrefix=4.6` 对应本示例项目基于的 .NET Framework 4.6.2，后段与上游 `DotNet.Util` 一致取发版当天日期 `yyyy.MMdd` 并去掉前导零）。例如 **2026-12-28 当天发版 → `4.6.2026.1228`**（对应标签 `v4.6.2026.1228`）。
- **与依赖包版本区分**：`packages.config` 中的 `Wangcaisoft.*` 版本（如 `1.2.2026.1202`）是所引用基础库的**依赖版本**，不是本项目的发布版本。发布工作流会把该依赖版本记录在 Release 说明中，但发布版本始终由发版日期决定。
- **变更日志**：开发期间在 `[Unreleased]` 下记录；发布时将条目移入新版本段（标题为 `## [<版本号>] - YYYY-MM-DD`）并补上日期，发布说明从该版本段自动提取。
- **发布触发**：推送 `v<版本号>` 标签（如 `v4.6.2026.1228`）或在 Actions 中手动触发 `Release` 工作流（手动触发默认取当天日期）。流程对齐上游 `publish-nuget.yml`：Restore → Build Debug/Release → Publish/Pack → List artifacts → Publish，先完成构建检查与产物校验，再创建 GitHub Release 并附上 **WebApi（`DotNet.WebApi.WangCai`）与 WebApplication（`DotNet.WebApplication.WangCai`）两个独立的站点发布 zip 包**（由 MSBuild 文件系统发布生成，解压即为 IIS 站点根目录，内含 `.example` 脱敏模板生成的 `Web.config`）。

## [Unreleased]

- 将 `DotNet.WebApplication.WangCai/js/My97DatePicker` 的 `WdatePicker.js` 与 `calendar.js` 从 4.8 Beta4 升级至官方 4.8.5 Release，保留本地 `skin/WdatePicker.css` 的 ZUI 适配定制与 `WdatePicker.js` 中“layer 弹出框不跨 Frame”注释；文件清单不变、`.csproj` 无需调整；真实 Chrome 日期选择回归 42 项及 Tab、layer 回归 247 项全部通过
- 将 `DotNet.WebApplication.WangCai/js/layer` 从官方 layer-v3.1.1 升级至独立版最新官方 layer-v3.5.1（仅 `layer.js`、`mobile/layer.js`、`theme/default/layer.css` 三个文件变化，文件清单不变、`.csproj` 无需调整）；保留原有调用方式与旧参数兼容（`fix`、`shift`、`moveType`），并修复 `layer.photos` 在 iframe 中通过 parent 弹出、Ajax 场景概率性关不掉层等问题；真实 Chrome 弹窗回归 40 项及 Tab 回归 207 项全部通过
- 将 `DotNet.WebApplication.WangCai/zui` 从 ZUI 1.8.1 升级至官方 1.10.0（93 个官方文件更新、28 个新增组件文件并同步 `.csproj`）；保留项目本地定制（`dashboard.css`、`global.css`、`gridview.js`、`iframe.js`、`lib/tabs/zui.tabs.2018.js` 等），并为 tabs 插件适配 1.10.0 的 `contextmenu.items` 新接口、修复恢复上次关闭标签页内容空白的问题
- 针对 Tab 功能做真实浏览器回归测试并修复残余问题：`getTabNav`/`getTabPane` 改为在当前实例内按 `data-id` 查找（解决多实例同 id 串扰及 `data-id` 数字/字符串比较差异）、`$.fn.tabs` 字符串方法在外层保存 `arguments` 修复 jQuery `each` 回调参数遮蔽导致方法参数丢失、禁用态右键菜单项移除 `onClick` 避免灰显项仍可触发动作、`openTab` 不再将 `///` 开头路径误判为协议相对 URL；`Tabs.open` 清理 `closedTabs` 中同 id 的过期记录，避免重新打开已关闭标签后“恢复上次关闭”覆盖当前标签
- 移除从未被页面或代码引用的闲置前端组件 `js/ion.tabs` 目录及其在 `.csproj` 中的 8 项文件清单（纯静态死资源清理，无功能影响）
- 移除零页面引用的遗留 `js/jquery-1.10.2.min.js` 与 `js/jquery-1.11.2.min.js` 及其在 `.csproj` 中的 2 项文件清单（主后台实际使用 `zui/lib/jquery/jquery.js` 的 jQuery 1.12.4，WebApi 使用 jQuery 3.7.1，均不受影响）
- 新增两个独立分页存储过程升级脚本，按数据库引擎版本二选一执行：`docs/GetRecordByPage_SQL2008.sql`（`ROW_NUMBER()`，2008/R2 及以上通用）与 `docs/GetRecordByPage_SQL2012.sql`（原生 `OFFSET/FETCH`，SQL Server 2012+ 专用，深分页实测快约 2–3 倍）；两者结果完全一致，统一各页与空结果集返回列（不再多出 `ROWS` 列）、修正总页数取整与 `@PageSize<=0` 除零、支持带中括号表名列名并防标识符注入；保持原有参数签名不变
- 新增 `UserCenter5_WangCai` 用户权限库脚本 `docs/UserCenter5_WangCai.sql`（34 张表、菜单/字典种子数据与脱敏演示账号，默认密码 `123456`，统一改为 PBKDF2 哈希），至此两个数据库脚本均已提供，并同步更新导入说明与中英文 README
- 补充中英文 README 第三方组件版权与许可证说明（区分 MIT、BSD-3-Clause、Apache-2.0、LGPL-2.1、微软 EULA 及 Lodop、My97DatePicker 等专有/自定义授权组件）

## [4.6.2026.1228] - 2026-12-28

- 补充中英文 README、配套 NuGet 依赖说明、架构图与 FAQ
- 提供脱敏配置模板 `Web.config.example` / `web.config.example`，真实配置加入 `.gitignore`
- 清理配置文件中的过时 `bindingRedirect`、重复 MIME 映射与悬空项目条目
- 新增数据库准备说明、贡献指南、安全策略与 GitHub Actions 构建检查
- 新增 `Business_WangCai` 业务库表结构脚本 `docs/Business_WangCai.sql`（20 张表与分页存储过程）及导入说明
- 发布工作流与版本号规则对齐上游 [DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util)

## [4.6.2026.1202] - 2026-12-02

- 配套 `Wangcaisoft.*` `1.2.2026.1202` 系列 NuGet 包的初始示例项目
- 包含 WebForms 管理后台（`DotNet.WebApplication.WangCai`）、ASP.NET Web API 服务（`DotNet.WebApi.WangCai`）与业务逻辑层示例（`DotNet.Business.WangCai`）
