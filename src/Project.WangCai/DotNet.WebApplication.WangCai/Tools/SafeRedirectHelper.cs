using DotNet.Util;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// ReturnUrl 本地地址白名单校验，防止退出登录/返回按钮等被构造为开放重定向到钓鱼站
    /// </summary>
    public static class SafeRedirectHelper
    {
        /// <summary>
        /// 判断是否为本站相对地址（拒绝绝对 URL、协议相对 URL、反斜杠路径及脚本协议）
        /// </summary>
        public static bool IsLocalUrl(string url)
        {
            if (url.IsNullOrEmpty())
            {
                return false;
            }
            url = url.Trim();
            if (url.IndexOf('\0') >= 0 || url.IndexOf('\r') >= 0 || url.IndexOf('\n') >= 0)
            {
                return false;
            }
            if (url.StartsWith("\\\\") || url.StartsWith("//") || url.StartsWith("/\\") || url.StartsWith("\\"))
            {
                return false;
            }
            //冒号若出现在路径/查询/锚点之前，说明带有协议（如 http:、javascript:），一律拒绝
            var colonIndex = url.IndexOf(':');
            if (colonIndex >= 0)
            {
                var cutIndex = url.IndexOfAny(new[] { '/', '?', '#' });
                if (cutIndex < 0 || colonIndex < cutIndex)
                {
                    return false;
                }
            }
            return true;
        }

        /// <summary>
        /// 返回安全的本地相对地址；非法或为空时回退到默认地址
        /// </summary>
        public static string GetSafeLocalUrl(string url, string fallbackUrl = "Default.aspx")
        {
            return IsLocalUrl(url) ? url.Trim() : fallbackUrl;
        }
    }
}
