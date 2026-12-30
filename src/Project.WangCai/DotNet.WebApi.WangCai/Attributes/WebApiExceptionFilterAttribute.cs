using System;
using System.Net;
using System.Net.Http;
using System.Web.Http.Filters;
using DotNet.Util;

namespace DotNet.WebApi
{
    /// <summary>
    /// WebApiExceptionFilterAttribute
    /// </summary>
    public class WebApiExceptionFilterAttribute : ExceptionFilterAttribute
    {
        /// <summary>
        /// 异常统一处理
        /// </summary>
        /// <param name="actionExecutedContext"></param>
        public override void OnException(HttpActionExecutedContext actionExecutedContext)
        {
            base.OnException(actionExecutedContext);

            var exception = actionExecutedContext.Exception;
            var controllerName = actionExecutedContext.ActionContext.ControllerContext.ControllerDescriptor.ControllerName;
            var actionName = actionExecutedContext.ActionContext.ActionDescriptor.ActionName;
            // 安全修复：日志只记录请求路径，不记录含 userName/password/token 等敏感参数的完整 URL 与查询串
            var requestPath = actionExecutedContext.Request?.RequestUri?.GetLeftPart(UriPartial.Path) ?? string.Empty;

            var logContent = string.Format("WebApiExceptionFilterAttribute OnException\nController.Action: {0}.{1}\npath:{2}\nError: {3}",
                controllerName, actionName, requestPath, exception);
            if (exception is Newtonsoft.Json.JsonReaderException)
            {
                // 使用 GetAwaiter().GetResult() 避免同步上下文死锁，并限制请求体长度避免日志膨胀
                try
                {
                    var body = actionExecutedContext.Request?.Content?.ReadAsStringAsync().GetAwaiter().GetResult();
                    if (!string.IsNullOrEmpty(body))
                    {
                        logContent = string.Concat(logContent, $"\nJson: {SensitiveLogMasker.Mask(body.Length > 1024 ? body.Substring(0, 1024) : body)}");
                    }
                }
                catch (Exception readException)
                {
                    LogUtil.WriteException(readException);
                }
            }
            LogUtil.WriteLog(logContent, "Exception");

            // 安全修复：不再把 exception.Message 原样返回给客户端，避免泄露 SQL/路径/内部实现细节
            var result = new JsonResult<string>
            {
                Status = false,
                StatusCode = HttpStatusCode.BadRequest.GetHashCode().ToString(),
                StatusMessage = HttpStatusCode.BadRequest.ToString(),
                Data = "请求处理失败，请稍后重试"
            };

            // 重新打包回传的讯息
            actionExecutedContext.Response = actionExecutedContext.Request.CreateResponse(HttpStatusCode.BadRequest, result);
        }
    }
}
