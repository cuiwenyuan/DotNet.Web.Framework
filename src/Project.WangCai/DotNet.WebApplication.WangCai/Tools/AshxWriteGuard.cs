using System;
using System.Web;
using DotNet.Util;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// Tools 目录下 .ashx 写操作统一防护：写操作强制 POST 并校验同源，读操作（清单/详情/报表）保留 GET 兼容。
    /// </summary>
    public static class AshxWriteGuard
    {
        private static readonly string[] ReadOnlyActions = { "getlist", "getentity", "dailyuserreport", "summaryreport", "managerfile" };

        public static bool Guard(HttpContext context, string action)
        {
            if (context == null)
            {
                return false;
            }
            var request = context.Request;
            var normalized = (action ?? string.Empty).Trim().ToLowerInvariant();
            var isReadOnly = false;
            foreach (var read in ReadOnlyActions)
            {
                if (string.Equals(normalized, read, StringComparison.OrdinalIgnoreCase))
                {
                    isReadOnly = true;
                    break;
                }
            }

            if (!isReadOnly && !string.Equals(request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                context.Response.StatusCode = 405;
                context.Response.Write(new AshxResult().Fail("写操作仅支持 POST 请求！"));
                return false;
            }

            if (!IsSameOriginRequest(context))
            {
                context.Response.StatusCode = 403;
                context.Response.Write(new AshxResult().Fail("请求来源不合法，已拒绝处理！"));
                return false;
            }
            return true;
        }

        /// <summary>
        /// 校验请求来源是否为本站（与 User.ashx 一致）：带 Origin/Referer 的浏览器请求必须与当前站点协议、主机、端口一致；
        /// 两者都不带的非浏览器调用放行
        /// </summary>
        private static bool IsSameOriginRequest(HttpContext context)
        {
            var request = context.Request;
            var source = request.Headers["Origin"];
            if (string.IsNullOrWhiteSpace(source))
            {
                source = request.Headers["Referer"];
            }
            if (string.IsNullOrWhiteSpace(source))
            {
                return true;
            }
            if (!Uri.TryCreate(source, UriKind.Absolute, out var uri))
            {
                return false;
            }
            return string.Equals(uri.Host, request.Url.Host, StringComparison.OrdinalIgnoreCase)
                && uri.Port == request.Url.Port
                && string.Equals(uri.Scheme, request.Url.Scheme, StringComparison.OrdinalIgnoreCase);
        }
    }
}
