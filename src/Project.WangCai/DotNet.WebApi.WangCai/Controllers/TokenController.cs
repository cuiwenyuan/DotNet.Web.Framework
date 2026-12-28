using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Reflection;
using System.Web;
using System.Web.Http;
using System.Web.Http.Description;
using DotNet.Business;
using DotNet.Model;
using DotNet.Util;
using Swashbuckle.Swagger.Annotations;

namespace DotNet.WebApi.Controllers
{
    /// <summary>
    /// Token API
    /// </summary>
    public class TokenController : ApiController
    {
        #region Get 获取Token

        /// <summary>
        /// 获取Token，使用用户名和密码登录
        /// </summary>
        /// <param name="userName">用户名</param>
        /// <param name="password">密码</param>
        /// <param name="systemCode">系统编码(默认为Base，非必填)</param>
        /// <remarks>返回登录结果和JWT</remarks>
        /// <returns>Token</returns>
        [HttpPost]
        [HttpGet]        
        [AllowAnonymous]
        [MonitorContentIgnored]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Get(string userName, string password, string systemCode = "Base")
        {
            var token = string.Empty;
            var baseResult = new BaseResult();
            var isValid = true;

            //先退出一下当前的登录，万一同一个域下部署，本地Cookie会有问题
            WebUtil.Logout(false);

            if (WebUtil.UserIsLogon())
            {
                //先退出一下当前的登录，万一同一个域下部署，本地Cookie会有问题
                WebUtil.Logout(false);

                //isValid = false;
                //baseResult.Status = true;
                //baseResult.StatusCode = Status.UserOnline.ToString();
                //baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }

            var userInfo = ApiContext.GetUserInfo();

            //Get Parameter
            if (isValid && string.IsNullOrWhiteSpace(systemCode))
            {
                systemCode = "Base";
            }
            if (isValid && string.IsNullOrWhiteSpace(userName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userName";
                baseResult.StatusMessage = "请提供用户名";
            }
            if (isValid && string.IsNullOrWhiteSpace(password))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：password";
                baseResult.StatusMessage = "请提供登录密码";
            }

            if (isValid)
            {
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                userInfo = WebUtil.Logon(userName, password, string.Empty, permissionCode, Utils.GetIp(), BaseSystemInfo.SystemCode, true, false, true, out var statusCode, out var statusMessage);
                if (userInfo != null)
                {
                    token = WebUtil.GenerateJwt(userInfo.UserId, userInfo.OpenId);
                    baseResult.Status = true;
                }
                baseResult.StatusCode = statusCode.ToString();
                baseResult.StatusMessage = statusMessage;
            }

            var jsonResult = new JsonResult<string>
            {
                Result = userName,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = token
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Refresh 刷新Token

        /// <summary>
        /// 刷新Token
        /// </summary>
        /// <remarks>返回刷新后的JWT</remarks>
        /// <returns>Token</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Refresh()
        {
            var token = string.Empty;
            var baseResult = new BaseResult();
            var isValid = true;

            //Get Parameter

            if (isValid)
            {
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                var result = WebUtil.DecodeJwt(ApiContext.Current.Token, out string json, out int userId, out string openId);
                if (result)
                {
                    token = WebUtil.GenerateJwt(userId, openId);
                    baseResult.Status = true;
                }
                baseResult.StatusCode = Status.Ok.ToString();
                baseResult.StatusMessage = Status.Ok.ToDescription();
            }

            var jsonResult = new JsonResult<string>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = token
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion
    }
}
