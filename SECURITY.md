# 安全策略

## 报告漏洞

如发现本示例项目中的安全漏洞，请优先使用 GitHub 的 **Security → Report a vulnerability（私密报告）** 功能，或在本仓库提交 Issue（涉及敏感细节时请勿公开贴出密钥、密码或内网地址）。

基础库（`Wangcaisoft.*` 系列 NuGet）的漏洞请反馈至上游：[cuiwenyuan/DotNet.Util](https://github.com/cuiwenyuan/DotNet.Util)。

## 凭据与配置安全

- 本仓库仅提供脱敏后的 `*.config.example` 模板；真实的 `Web.config` / `web.config` 已被 `.gitignore` 排除，不应进入版本库。
- 请勿提交真实数据库密码、AccessKey / Secret、JWT 签名密钥、邮箱密码、Token 或个人信息。
- 示例中的 `cors:allowedOrigin=*`、`customErrors mode="Off"`、`validateRequest="false"`、`requestValidationMode="2.0"`、`debug="true"` 等为便于本地演示的开发配置，部署到生产环境前请按实际安全要求收紧（Release 变换已移除 `debug` 属性，并包含 HTTPS 强制跳转规则，需 IIS URL Rewrite 模块支持）。
- 若曾将真实密钥推送到公开仓库，请立即在对应平台轮换密钥，并清理 Git 历史。

## 支持的版本

当前示例跟随 `Wangcaisoft.*` `1.2.2026.1202` 版本，安全修复将随上游 NuGet 包与本示例仓库的后续更新发布。
