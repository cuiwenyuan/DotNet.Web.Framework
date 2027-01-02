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
        /// <summary>同一账号+IP 连续登录失败次数上限</summary>
        private const int MaxLoginFailCount = 5;

        /// <summary>同一账号+IP 登录失败计数窗口</summary>
        private static readonly TimeSpan LoginFailWindow = TimeSpan.FromMinutes(15);

        /// <summary>JWT 最长会话时长（从登录起算，Refresh 不能突破该上限）</summary>
        private static readonly TimeSpan JwtMaxSession = TimeSpan.FromDays(7);

        /// <summary>JWT 会话起点缓存保留时长（需大于 JwtMaxSession）</summary>
        private static readonly TimeSpan JwtOriginTtl = TimeSpan.FromDays(30);

        private static string GetJwtOriginKey(int userId, string openId)
        {
            return "JwtOrigin:" + userId + ":" + (openId ?? string.Empty);
        }

        #region Get 获取Token

        /// <summary>
        /// 获取Token，使用用户名和密码登录（仅 POST，避免密码出现在 URL）
        /// </summary>
        /// <param name="userName">用户名</param>
        /// <param name="password">密码</param>
        /// <param name="systemCode">系统编码(默认为Base，非必填)</param>
        /// <remarks>返回登录结果和JWT</remarks>
        /// <returns>Token</returns>
        [HttpPost]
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

            var clientIp = Utils.GetIp();
            // 按 IP 限制整体尝试频率，防止对多账号撞库
            if (isValid && !RateLimiter.IsAllowed("token-login:ip:" + clientIp, 60, TimeSpan.FromMinutes(15)))
            {
                isValid = false;
                baseResult.StatusCode = Status.Error.ToString();
                baseResult.StatusMessage = "请求过于频繁，请稍后再试！";
            }
            // 同一账号 + IP 连续失败计数，失败过多临时锁定
            var failKey = "token-login:fail:" + (userName ?? string.Empty).Trim().ToLowerInvariant() + ":" + clientIp;
            var failCount = 0;
            if (isValid)
            {
                failCount = CacheUtil.Get<int>(failKey, false);
                if (failCount >= MaxLoginFailCount)
                {
                    isValid = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "登录失败次数过多，请稍后再试！";
                }
            }

            if (isValid)
            {
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                userInfo = WebUtil.Logon(userName, password, string.Empty, permissionCode, clientIp, systemCode, true, false, true, out var statusCode, out var statusMessage);
                if (userInfo != null)
                {
                    token = WebUtil.GenerateJwt(userInfo.UserId, userInfo.OpenId);
                    baseResult.Status = true;
                    CacheUtil.Remove(failKey, false);
                    // 记录会话起点，供 Refresh 控制最长会话时长，避免无限期滑动续期
                    CacheUtil.Set<string>(GetJwtOriginKey(userInfo.UserId, userInfo.OpenId), DateTime.UtcNow.Ticks.ToString(), JwtOriginTtl, false);
                }
                else
                {
                    CacheUtil.Set<int>(failKey, failCount + 1, LoginFailWindow, false);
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
        /// <remarks>返回刷新后的JWT；仅当前 token 可解析、用户仍启用且未超过最长会话时长时有效</remarks>
        /// <returns>Token</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Refresh()
        {
            var token = string.Empty;
            var baseResult = new BaseResult();

            var result = WebUtil.DecodeJwt(ApiContext.Current.Token, out string json, out int userId, out string openId);
            if (!result || userId <= 0)
            {
                baseResult.Status = false;
                baseResult.StatusCode = Status.Error.ToString();
                baseResult.StatusMessage = "令牌无效或已过期，请重新登录！";
            }
            else
            {
                var userEntity = new BaseUserManager().GetEntity(userId);
                if (userEntity == null || userEntity.Deleted == 1 || userEntity.Enabled == 0)
                {
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "账号不存在或已被停用，请重新登录！";
                }
                else if (!new BaseUserLogonManager().ValidateOpenId(userId.ToString(), openId, BaseSystemInfo.SystemCode))
                {
                    // 登录会话已失效（用户登出、被强制下线或改密后 OpenId 已变化），旧 JWT 不允许再续期
                    CacheUtil.Remove(GetJwtOriginKey(userId, openId), false);
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "登录会话已失效，请重新登录！";
                }
                else
                {
                    var originKey = GetJwtOriginKey(userId, openId);
                    var originTicks = CacheUtil.Get<string>(originKey, false);
                    if (originTicks.IsNullOrEmpty() || !long.TryParse(originTicks, out var origin))
                    {
                        // 缓存缺失（如服务重启/多节点）时以当前时间作为起点，仍受最长会话时长限制
                        origin = DateTime.UtcNow.Ticks;
                        CacheUtil.Set<string>(originKey, origin.ToString(), JwtOriginTtl, false);
                    }
                    if (DateTime.UtcNow.Ticks - origin > JwtMaxSession.Ticks)
                    {
                        CacheUtil.Remove(originKey, false);
                        baseResult.Status = false;
                        baseResult.StatusCode = Status.Error.ToString();
                        baseResult.StatusMessage = "登录已过期，请重新登录！";
                    }
                    else
                    {
                        token = WebUtil.GenerateJwt(userId, openId);
                        baseResult.Status = true;
                        baseResult.StatusCode = Status.Ok.ToString();
                        baseResult.StatusMessage = Status.Ok.ToDescription();
                    }
                }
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
