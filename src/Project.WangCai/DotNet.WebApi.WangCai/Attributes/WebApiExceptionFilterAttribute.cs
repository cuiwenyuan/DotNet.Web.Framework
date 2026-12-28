using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web;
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
            // 取得发生例外时的错误讯息
            var exceptionMessage = actionExecutedContext.Exception.Message;

            // 异常记录
            var parameters = ApiContext.GetRequestParameters();
            LogUtil.WriteLog("WebApiExceptionFilterAttribute OnException, url with parameters: " + parameters + ", ErrorMessage: " + exceptionMessage, "Exception");

            var controllerName = actionExecutedContext.ActionContext.ControllerContext.ControllerDescriptor.ControllerName;
            var actionName = actionExecutedContext.ActionContext.ActionDescriptor.ActionName;

            var logContent = string.Format("{0}\nController.Action: {1}.{2}\nurl:{3}",
                    exceptionMessage, controllerName, actionName, actionExecutedContext.Request.RequestUri.ToString());

            if (actionExecutedContext.Exception is Newtonsoft.Json.JsonReaderException)
            {
                logContent = string.Concat(logContent, $"\nJson: {actionExecutedContext.Request.Content.ReadAsStringAsync().Result}");
            }
            LogUtil.WriteLog(logContent, "Exception");
            

            var result = new JsonResult<string>
            {
                Status = false,
                StatusCode = HttpStatusCode.BadRequest.GetHashCode().ToString(),
                StatusMessage = HttpStatusCode.BadRequest.ToString(),
                Data = exceptionMessage
            };

            // 重新打包回传的讯息
            actionExecutedContext.Response = actionExecutedContext.Request.CreateResponse(HttpStatusCode.BadRequest, result);
        }
    }
}