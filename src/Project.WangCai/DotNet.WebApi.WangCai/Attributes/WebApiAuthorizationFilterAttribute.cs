using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Web;
using System.Web.Http;
using System.Web.Http.Controllers;
using System.Web.Http.Filters;
using DotNet.Business;
using DotNet.Util;

namespace DotNet.WebApi
{
    /// <summary>
    /// WebApiAuthorizationFilterAttribute
    /// </summary>
    [AttributeUsage(AttributeTargets.Class | AttributeTargets.Method, AllowMultiple = true)]
    public class WebApiAuthorizationFilterAttribute : AuthorizationFilterAttribute
    {
        /// <summary>
        /// 未授权时的提示信息
        /// </summary>
        private const string UnauthorizedMessage = "Unauthorized Request, access denied. Need to pass the correct appKey and appSecret, userId and openId if passed.";

        /// <summary>
        /// 权限进入
        /// </summary>
        /// <param name="actionContext"></param>
        public override void OnAuthorization(HttpActionContext actionContext)
        {
            #region https check

            //先检查是否：强制https访问
            var request = actionContext.Request;
            if (BaseSystemInfo.ForceHttps && request.RequestUri.Scheme != Uri.UriSchemeHttps)
            {
                var html = "<p>Https is required</p>";
                if (request.Method.Equals(HttpMethod.Get) || request.Method.Equals(HttpMethod.Head))
                {
                    actionContext.Response = request.CreateResponse(HttpStatusCode.Found);
                    actionContext.Response.Content = new StringContent(html, Encoding.UTF8, "text/html");
                    //重定向
                    var httpsNewUri = new UriBuilder(request.RequestUri);
                    httpsNewUri.Scheme = Uri.UriSchemeHttps;
                    httpsNewUri.Port = 443;
                    actionContext.Response.Headers.Location = httpsNewUri.Uri;
                }
                else
                {
                    actionContext.Response = request.CreateResponse(HttpStatusCode.NotFound);
                    actionContext.Response.Content = new StringContent(html, Encoding.UTF8, "text/html");

                    //重定向
                    var httpsNewUri = new UriBuilder(request.RequestUri);
                    httpsNewUri.Scheme = Uri.UriSchemeHttps;
                    httpsNewUri.Port = 443;
                    actionContext.Response.Headers.Location = httpsNewUri.Uri;
                }
            }

            #endregion

            #region AllowAnonymous

            // 允许匿名访问
            if (actionContext.ActionDescriptor.GetCustomAttributes<AllowAnonymousAttribute>().Any())
            {
                base.OnAuthorization(actionContext);
                return;
            }

            #endregion

            #region 赋值

            var systemCode = ApiContext.Current.SystemCode;
            var permissionCode = ApiContext.Current.PermissionCode;
            var userId = ApiContext.Current.UserId;
            var openId = ApiContext.Current.OpenId;
            var userInfo = ApiContext.Current.UserInfo;
            var appKey = ApiContext.Current.AppKey;
            var appSecret = ApiContext.Current.AppSecret;
            var token = ApiContext.Current.Token;

            #endregion

            #region appKey and appSecret

            if (string.IsNullOrWhiteSpace(appKey) || string.IsNullOrWhiteSpace(appSecret))
            {
                LogUtil.WriteLog(ApiContext.GetRequestParameters() + ",appKey:" + appKey + ",appSecret:" + appSecret, "AccessDeny");
                CustomizedUnauthorized(actionContext);
                return;
            }
            else
            {
                // 检查 AppKey 和 AppSecret
                //var result = BaseServicesLicenseManager.CheckService(appKey, appSecret, false, 0, 0, systemCode, permissionCode);
                //if (!result.Status)
                //{
                //CustomizedUnauthorized(actionContext);
                //}

                //写死的方式
                var unauthorizedMessage = UnauthorizedMessage;

                if (!appKey.Equals(BaseSystemInfo.AppKey) || !appSecret.Equals(BaseSystemInfo.AppSecret))
                {
                    if (!appKey.Equals(BaseSystemInfo.AppKey))
                    {
                        unauthorizedMessage += "appKey " + Status.ParameterError.ToDescription();
                    }
                    else if (!appSecret.Equals(BaseSystemInfo.AppSecret))
                    {
                        unauthorizedMessage += "appSecret " + Status.ParameterError.ToDescription();
                    }
                    LogUtil.WriteLog(ApiContext.GetRequestParameters() + ",appKey:" + appKey + ",appSecret:" + appSecret, "AccessDeny");
                    CustomizedUnauthorized(actionContext, false, Status.AccessDeny.ToString(), unauthorizedMessage);
                    return;
                }
            }

            #endregion

            #region JWT

            if (BaseSystemInfo.JwtEnabled)
            {
                //判断Token是否为空
                if (token.IsNullOrEmpty())
                {
                    LogUtil.WriteLog(ApiContext.GetRequestParameters() + ",token:" + token, "AccessDeny");
                    CustomizedUnauthorized(actionContext, false, Status.UserNotLogin.ToString(), "用户未登录！");
                    return;
                }
                else
                {
                    // 复用 ApiContext.Current 中的请求级 JWT 解码结果，避免同一请求重复验签
                    var jwtValided = ApiContext.Current.TryGetJwt(out int tokenUserId, out string tokenOpenId);
                    if (!jwtValided)
                    {
                        LogUtil.WriteLog(ApiContext.GetRequestParameters() + ",token:" + token, "AccessDeny");
                        CustomizedUnauthorized(actionContext, false, Status.UserNotLogin.ToString(), "用户未登录！");
                        return;
                    }
                }
            }

            #endregion

            #region userId and openId

            //判断userId是否为数字和openId是否为空
            if (!ValidateUtil.IsInt(userId) || openId.IsNullOrEmpty())
            {
                LogUtil.WriteLog(ApiContext.GetRequestParameters() + ",userId:" + userId + ",openId:" + openId, "AccessDeny");
                CustomizedUnauthorized(actionContext, false, Status.UserNotLogin.ToString(), "用户未登录！");
                return;
            }
            //判断userId和openId是否存在
            if (ValidateUtil.IsInt(userId) && !openId.IsNullOrEmpty())
            {
                //验证用户信息
                var manager = new BaseUserLogonManager();
                var isValidated = manager.ValidateOpenId(userId, openId, BaseSystemInfo.SystemCode);
                //var isIgnored = actionContext.ActionDescriptor.GetCustomAttributes<MonitorIgnoredAttribute>().Count > 0;

                if (!isValidated && !actionContext.ActionDescriptor.ActionName.EndsWith("Logout", StringComparison.OrdinalIgnoreCase))
                {
                    LogUtil.WriteLog(ApiContext.GetRequestParameters() + ",userId:" + userId + ",openId:" + openId, "AccessDeny");
                    CustomizedUnauthorized(actionContext, false, Status.UserNotLogin.ToString(), "登录已过期，请重新登录！");
                    return;
                }
            }

            #endregion

            //判断userInfo字符串转实体

            //如果保留如下代码，则会运行.net framework定义好的身份验证，如果希望自定义身份验证，则注释如下代码
            //base.OnAuthorization(actionContext);

            #region 其它参考方法

            //var attr = actionContext.ActionDescriptor.GetCustomAttributes<AllowAnonymousAttribute>(true);
            //bool isAnonymous = attr.Any(a => a is AllowAnonymousAttribute);
            //if (!isAnonymous)
            //{
            //    var html = "<p>Anonymous Deny</p>";
            //    //未验证（登录）的用户, 而且是非匿名访问，则转向登录页面
            //    actionContext.Response = actionContext.Request.CreateResponse(HttpStatusCode.Unauthorized);
            //    actionContext.Response.Content = new StringContent(html, Encoding.UTF8, "text/html");
            //}

            // 具有CheckTokenAttribute标签的就会自动检查，不需要这么处理
            //var attr = actionContext.ActionDescriptor.GetCustomAttributes<CheckTokenAttribute>(true);
            //bool isCheckToken = attr.Any(a => a is CheckTokenAttribute);
            //if (isCheckToken)
            //{
            //    string appKey = APIOperateContext.Current.Request["AppKey"];
            //    string appSecret = APIOperateContext.Current.Request["AppSecret"];
            //    if (string.IsNullOrWhiteSpace(appKey) || string.IsNullOrWhiteSpace(appSecret))
            //    {
            //        //未验证（登录）的用户, 而且是非匿名访问，则转向登录页面  
            //        //actionContext.Response = actionContext.Request.CreateResponse(HttpStatusCode.Unauthorized);
            //        //actionContext.Response.Content = new StringContent("<p>Unauthorized</p>", Encoding.UTF8, "text/html");
            //        var response = actionContext.Response = actionContext.Response ?? new HttpResponseMessage();
            //        response.StatusCode = HttpStatusCode.Unauthorized;
            //        BaseResult content = new JsonResult<string>
            //        {
            //            Status = false,
            //            StatusCode = Status.AccessDeny.ToString(),
            //            StatusMessage = UnauthorizedMessage,
            //            Data = null
            //        };
            //        response.Content = new StringContent(content.ToJson(), Encoding.UTF8, "application/json");
            //    }
            //    //else
            //    //{
            //    //    //TODO:完善具体校验方法
            //    //    // 检查 AppKey 和 AppSecret
            //    //}
            //}
            #endregion
        }

        private void CustomizedUnauthorized(HttpActionContext actionContext, bool status = false, string statusCode = null, string statusMessage = null)
        {
            if (statusCode.IsNullOrEmpty())
            {
                statusCode = Status.AccessDeny.ToString();
            }
            var result = new JsonResult<string>
            {
                Status = status,
                StatusCode = statusCode,
                StatusMessage = statusMessage.IsNullOrEmpty() ? UnauthorizedMessage : statusMessage,
                Data = string.Empty
            };
            //actionContext.Response = actionContext.Request.CreateResponse(HttpStatusCode.Unauthorized, result);
            actionContext.Response = actionContext.Request.CreateResponse(HttpStatusCode.OK, result);
        }
    }
}
