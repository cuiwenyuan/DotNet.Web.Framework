using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using DotNet.Business;
using DotNet.Model;
using DotNet.Util;
using Swashbuckle.Swagger.Annotations;

namespace DotNet.WebApi.Controllers
{
    /// <summary>
    /// 验证码 API
    /// </summary>
    public partial class CaptchaController : ApiController
    {
        #region Mobile发送手机验证码

        /// <summary>
        /// 发送手机验证码
        /// </summary>
        /// <param name="mobile">手机号码</param>
        /// <remarks>返回修改结果</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage Mobile(string mobile)
        {

            var result = 0;
            var baseResult = new BaseResult();
            var isValid = true;
            //判断是否登录
            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }

            if (isValid && mobile.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入手机号码";
            }
            if (isValid && !ValidateUtil.IsMobile(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的手机号码";
            }

            if (isValid)
            {
                //生成并保存验证码，真实发送短信；未开启/未配置/发送失败时明确返回失败
                if (VerificationCodeManager.TrySendMobile(VerificationCodeManager.SceneChangeMobile, mobile, out var error))
                {
                    result = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "发送成功";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = error;
                }
            }


            var jsonResult = new JsonResult<int>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = result
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Email发送邮箱验证码

        /// <summary>
        /// 发送邮箱验证码
        /// </summary>
        /// <param name="email">邮箱号码</param>
        /// <remarks>返回修改结果</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage Email(string email)
        {

            var result = 0;
            var baseResult = new BaseResult();
            var isValid = true;
            //判断是否登录
            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }

            if (isValid && email.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入邮箱号码";
            }
            if (isValid && !ValidateUtil.IsEmail(email))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的邮箱号码";
            }

            if (isValid)
            {
                //生成并保存验证码，真实发送邮件；未配置/发送失败时明确返回失败
                if (VerificationCodeManager.TrySendEmail(VerificationCodeManager.SceneChangeEmail, email, out var error))
                {
                    result = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "发送成功";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = error;
                }
            }


            var jsonResult = new JsonResult<int>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = result
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region RegisterMobileCode发送小程序注册手机验证码

        /// <summary>
        /// 发送小程序注册手机验证码（匿名可用，按 IP 限频，目标手机号 60 秒发送间隔）
        /// </summary>
        [HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage RegisterMobileCode(string mobile)
        {
            var result = 0;
            var baseResult = new BaseResult();
            var isValid = true;
            var clientIp = Utils.GetIp();
            if (!RateLimiter.IsAllowed("register-mobile-code:ip:" + clientIp, 10, TimeSpan.FromHours(1)))
            {
                isValid = false;
                baseResult.StatusCode = Status.Error.ToString();
                baseResult.StatusMessage = "操作过于频繁，请稍后再试！";
            }
            if (isValid && mobile.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入手机号码";
            }
            if (isValid && !ValidateUtil.IsMobile(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的手机号码";
            }
            if (isValid)
            {
                if (VerificationCodeManager.TrySendMobile(VerificationCodeManager.SceneRegisterMobile, mobile, out var error))
                {
                    result = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "验证码已发送，请查收";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = error;
                }
            }
            var jsonResult = new JsonResult<int>
            {
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = result
            };
            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ResetPasswordEmail发送重置密码邮箱验证码

        /// <summary>
        /// 发送重置密码邮箱验证码（匿名可用，按 IP 与邮箱限频；不校验邮箱是否已注册，避免邮箱枚举）
        /// </summary>
        /// <param name="email">邮箱</param>
        /// <returns></returns>
        [HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage ResetPasswordEmail(string email)
        {
            var result = 0;
            var baseResult = new BaseResult();
            var isValid = true;
            var clientIp = Utils.GetIp();
            if (!RateLimiter.IsAllowed("reset-password-email:ip:" + clientIp, 10, TimeSpan.FromHours(1)))
            {
                isValid = false;
                baseResult.StatusCode = Status.Error.ToString();
                baseResult.StatusMessage = "操作过于频繁，请稍后再试！";
            }
            if (isValid && email.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入邮箱号码";
            }
            if (isValid && !ValidateUtil.IsEmail(email))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的邮箱号码";
            }

            if (isValid)
            {
                // 无论邮箱是否已注册都尝试发送验证码（仅按目标地址与 IP 限频），避免通过响应差异枚举邮箱
                if (VerificationCodeManager.TrySendEmail(VerificationCodeManager.SceneResetPassword, email, out var error))
                {
                    result = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "如果该邮箱可接收邮件，验证码已发送，请查收";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = error;
                }
            }

            var jsonResult = new JsonResult<int>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = result
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion
    }
}


