using System;
using System.Collections.Generic;
using System.IO;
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
    /// 微信小程序API
    /// </summary>
    public class WeChatMiniProgramController : ApiController
    {
        #region SnsInfo根据登录凭证code获取Sns信息（openid、session_key、unionid）

        /// <summary>
        /// GetSnsInfo根据登录凭证code获取Sns信息（openid、session_key、unionid）
        /// </summary>
        /// <param name="code">在登录的时候js调用wx.login()，拿到返回的code</param>
        /// <param name="appid">appid</param>
        /// <param name="secret">secret</param>
        /// <param name="miniProgram">小程序唯一值（ScanCount,ScanCounter,ScanCollection等，读取配置文件用）</param>
        /// <remarks>返回结果</remarks>
        /// <returns></returns>
        [HttpGet]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<SnsInfoResult>))]
        public HttpResponseMessage SnsInfo(string code, string appid = null, string secret = null, string miniProgram = null)
        {
            WeChatMiniProgramOAuthUtil.SnsInfo snsInfo = null;
            SnsInfoResult entity = null;
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (!userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserOnline.ToString();
                baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }

            //Get Parameter
            //code
            if (isValid && string.IsNullOrWhiteSpace(code))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：code";
                baseResult.StatusMessage = "请先获取js_code！";
            }

            if (isValid)
            {
                //安全修复：忽略调用方传入的 appid/secret，统一使用服务端配置，防止调用方切换小程序凭证
                snsInfo = WeChatMiniProgramOAuthUtil.GetSnsInfo(code, null, null, miniProgram);
                if (snsInfo != null)
                {
                    baseResult.RecordCount = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "连接微信" + Status.Ok.ToDescription();

                    //记录一下Session Key（仅服务端缓存，不再随响应返回）
                    var cacheTime = TimeSpan.FromMilliseconds(86400000);
                    CacheUtil.Cache<string>("wechatminiprogram" + snsInfo.OpenId, () => snsInfo.SessionKey, true, true, cacheTime);
                    //安全修复：响应仅返回 openId/unionId，剥离 session_key 等敏感信息
                    entity = new SnsInfoResult
                    {
                        OpenId = snsInfo.OpenId,
                        UnionId = snsInfo.UnionId ?? string.Empty
                    };
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString(); ;
                    baseResult.StatusMessage = Status.Error.ToDescription();
                }
            }

            var jsonResult = new JsonResult<SnsInfoResult>
            {
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = entity
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region PhoneNumber根据获取手机号码

        /// <summary>
        /// PhoneNumber根据获取手机号码
        /// </summary>
        /// <param name="oAuthOpenId">微信小程序OpenId</param>
        /// <param name="encryptedData">加密数据</param>
        /// <param name="iv">向量值</param>
        /// <remarks>返回结果</remarks>
        /// <returns></returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<WeChatMiniProgramOAuthUtil.PhoneNumberEntity>))]
        [AllowAnonymous]
        public HttpResponseMessage PhoneNumber(string oAuthOpenId, string encryptedData, string iv)
        {
            WeChatMiniProgramOAuthUtil.PhoneNumberEntity entity = null;
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (!userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserOnline.ToString();
                baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }

            //Get Parameter
            if (isValid && string.IsNullOrWhiteSpace(oAuthOpenId))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：oAuthOpenId";
                baseResult.StatusMessage = "请先提交oAuthOpenId！";
            }
            if (isValid && string.IsNullOrWhiteSpace(encryptedData))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：encryptedData";
                baseResult.StatusMessage = "请先提交encryptedData！";
            }
            if (isValid && string.IsNullOrWhiteSpace(iv))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：iv";
                baseResult.StatusMessage = "请先提交iv！";
            }
            //获取一下Session Key
            var cacheTime = TimeSpan.FromMilliseconds(86400000);
            var sessionKey = CacheUtil.Cache<string>("wechatminiprogram" + oAuthOpenId, () => null, true, false, cacheTime);

            if (isValid && string.IsNullOrWhiteSpace(sessionKey))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：oAuthOpenId";
                baseResult.StatusMessage = "请先提交oAuthOpenId！";
            }

            if (isValid)
            {
                var clientIp = Utils.GetIp();
                if (!RateLimiter.IsAllowed("wx-phone:ip:" + clientIp, 30, TimeSpan.FromMinutes(15))
                    || !RateLimiter.IsAllowed("wx-phone:open:" + oAuthOpenId, 10, TimeSpan.FromMinutes(15)))
                {
                    isValid = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "请求过于频繁，请稍后再试！";
                }
            }
            if (isValid)
            {
                entity = WeChatMiniProgramOAuthUtil.GetPhoneNumber(encryptedData, iv, sessionKey);
                if (entity != null)
                {
                    baseResult.RecordCount = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString(); ;
                    baseResult.StatusMessage = Status.Error.ToDescription();
                }
            }

            var jsonResult = new JsonResult<WeChatMiniProgramOAuthUtil.PhoneNumberEntity>
            {
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = entity
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Register注册用户

        /// <summary>
        /// Register注册用户
        /// </summary>
        /// <param name="oAuthOpenId">微信小程序OpenId</param>
        /// <param name="mobile">手机号码即用户名</param>
        /// <param name="nickName">微信昵称</param>
        /// <param name="avatarUrl">头像网址(会失效)</param>
        /// <param name="gender">性别（0,1,2）</param>
        /// <param name="country">国家</param>
        /// <param name="province">省份</param>
        /// <param name="city">城市</param>
        /// <param name="oAuthUnionId">微信小程序UnionId</param>
        /// <param name="description">描述</param>
        /// <param name="miniProgram">小程序</param>
        /// <param name="code">wx.login() 返回的登录凭证 code（必传，用于服务端核验 openId 归属）</param>
        /// <param name="captcha">手机验证码（开启短信服务或配置强制校验时必传）</param>
        /// <remarks>返回结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<WeChatUserInfo>))]
        [AllowAnonymous]
        public HttpResponseMessage Register(string oAuthOpenId, string mobile, string nickName, string gender, string avatarUrl = null, string country = null, string province = null, string city = null, string oAuthUnionId = null, string description = null, string miniProgram = null, string code = null, string captcha = null)
        {
            var weChatUserInfo = new WeChatUserInfo();
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            //if (!(userInfo.Id).IsNullOrEmpty())
            //{
            //    isValid = false;
            //    baseResult.StatusCode = Status.UserOnline.ToString();
            //    baseResult.StatusMessage = Status.UserOnline.ToDescription();
            //}
            if (!BaseSystemInfo.AllowUserRegister)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：未开放";
                baseResult.StatusMessage = "系统未开放新用户注册！";
            }

            //注册接口按 IP 限频，防止恶意批量注册或预占他人手机号
            var registerIp = Utils.GetIp();
            if (isValid && !RateLimiter.IsAllowed("wx-register:ip:" + registerIp, 10, TimeSpan.FromHours(1)))
            {
                isValid = false;
                baseResult.StatusCode = Status.Error.ToString();
                baseResult.StatusMessage = "提交过于频繁，请稍后再试！";
                LogUtil.WriteLog("WeChatMiniProgram.Register 触发频率限制 ip=" + registerIp, "Register");
            }
            //Get Parameter
            //必须通过微信 code 换取可信 openId，不能信任前端传入的 oAuthOpenId
            if (isValid && string.IsNullOrWhiteSpace(code))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：code";
                baseResult.StatusMessage = "请提供微信登录凭证 code！";
            }
            if (isValid)
            {
                var snsInfo = WeChatMiniProgramOAuthUtil.GetSnsInfo(code, null, null, miniProgram);
                if (snsInfo == null || string.IsNullOrWhiteSpace(snsInfo.OpenId))
                {
                    isValid = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "微信登录凭证校验失败，请重新获取 code！";
                }
                else
                {
                    oAuthOpenId = snsInfo.OpenId;
                    oAuthUnionId = snsInfo.UnionId;
                    var cacheTime = TimeSpan.FromMilliseconds(86400000);
                    CacheUtil.Cache<string>("wechatminiprogram" + oAuthOpenId, () => snsInfo.SessionKey, true, true, cacheTime);
                }
            }
            if (isValid && string.IsNullOrWhiteSpace(oAuthOpenId))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：oAuthOpenId";
                baseResult.StatusMessage = "请提供oAuthOpenId！";
            }
            //UnionId
            //if (isValid && string.IsNullOrWhiteSpace(oAuthUnionId))
            //{
            //    isValid = false;
            //    baseResult.StatusCode = "参数错误：OAuthUnionId";
            //    baseResult.StatusMessage = "请提供OAuthUnionId！";
            //}
            //手机即用户名
            if (isValid && string.IsNullOrWhiteSpace(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请提供手机号码！";
            }
            if (isValid && !ValidateUtil.IsMobile(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请提供正确的手机号码！";
            }
            //开启短信服务或显式要求时，必须验证手机号归属的短信验证码，防止冒用他人手机号预注册
            var smsEnabled = DataUtil.ToBoolean(ConfigurationUtil.AppSettings("SmsEnabled", false), false);
            var requireMobileCaptcha = smsEnabled || DataUtil.ToBoolean(ConfigurationUtil.AppSettings("WeChatRegisterRequireMobileCaptcha", false), false);
            if (isValid && requireMobileCaptcha && !VerificationCodeManager.Verify(VerificationCodeManager.SceneRegisterMobile, mobile, captcha))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：captcha";
                baseResult.StatusMessage = "手机验证码错误或已失效！";
            }
            //昵称
            if (isValid && string.IsNullOrWhiteSpace(nickName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：昵称";
                baseResult.StatusMessage = "请提供昵称！";
            }
            //头像
            //if (isValid && string.IsNullOrWhiteSpace(avatarUrl))
            //{
            //    isValid = false;
            //    baseResult.StatusCode = "参数错误：头像";
            //    baseResult.StatusMessage = "请提供头像！";
            //}

            //性别
            if (isValid && !ValidateUtil.IsInt(gender))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：性别";
                baseResult.StatusMessage = "请提供性别！";
            }
            else if (isValid)
            {
                if (gender.Equals("1"))
                {
                    gender = "男";
                }
                else if (gender.Equals("2"))
                {
                    gender = "女";
                }
            }

            if (isValid && !avatarUrl.IsNullOrEmpty())
            {
                var downloaded = DownloadSafeAvatar(avatarUrl, out var filePath);
                try
                {
                    if (!downloaded)
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：avatarUrl";
                        baseResult.StatusMessage = "头像地址无效或图片下载失败！";
                    }
                    else
                    {
                        //上传到阿里云OSS
                        OssUtil.UploadImage(filePath, out var fileUrl, folder: "wechat");
                        avatarUrl = fileUrl;
                    }
                }
                finally
                {
                    //无论成功与否及时清理服务端临时文件，避免磁盘堆积
                    if (!filePath.IsNullOrEmpty() && File.Exists(filePath))
                    {
                        try { File.Delete(filePath); } catch { }
                    }
                }
            }

            if (isValid)
            {
                //安全修复：若该微信OpenId已绑定其他用户，禁止通过注册流程重新绑定/接管
                var boundOAuth = new BaseUserOAuthManager(BaseSystemInfo.UserInfo).GetEntity("WeChatMiniProgram", oAuthOpenId, oAuthUnionId, systemCode: BaseSystemInfo.SystemCode);
                if (boundOAuth != null && boundOAuth.UserId > 0)
                {
                    var boundUser = new BaseUserManager(BaseSystemInfo.UserInfo).GetEntity(boundOAuth.UserId.ToString());
                    if (boundUser == null || boundUser.UserName != mobile)
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：oAuthOpenId";
                        baseResult.StatusMessage = "该微信账号已绑定其他用户！";
                    }
                }
            }

            if (isValid)
            {
                //判断手机是否被注册过
                var entity = new BaseUserManager(BaseSystemInfo.UserInfo).GetEntityByUserName(mobile);
                if (entity != null)
                {
                    //安全修复：匿名注册不得凭手机号接管已有账号；仅允许已登录且为账号本人的调用方更新/绑定
                    if (userInfo.Id.IsNullOrEmpty() || userInfo.Id != entity.Id.ToString())
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：手机";
                        baseResult.StatusMessage = "该手机号已注册，请直接登录或使用密码找回！";
                    }
                }
                if (isValid && entity != null)
                {
                    entity.NickName = nickName;
                    entity.AvatarUrl = avatarUrl;
                    entity.Country = country;
                    //省份
                    entity.Province = province;
                    //城市
                    entity.City = city;
                    entity.Gender = gender;
                    //备注与描述
                    entity.Description = description;

                    new BaseUserManager(userInfo).UpdateEntity(entity);

                    var entityUserOAuth = new BaseUserOAuthManager(BaseSystemInfo.UserInfo).GetEntity("WeChatMiniProgram", oAuthOpenId, oAuthUnionId, systemCode: BaseSystemInfo.SystemCode);
                    if (entityUserOAuth == null)
                    {
                        //不存在就自动关联到当前用户
                        entityUserOAuth = new BaseUserOAuthEntity
                        {
                            SystemCode = BaseSystemInfo.SystemCode,
                            UserId = entity.Id,
                            Name = "WeChatMiniProgram",
                            OpenId = oAuthOpenId,
                            UnionId = oAuthUnionId.IsNullOrEmpty() ? "" : oAuthUnionId,
                            AccessToken = "",
                            Description = miniProgram
                        };
                        new BaseUserOAuthManager(BaseSystemInfo.UserInfo).Add(entityUserOAuth);
                    }
                    else
                    {
                        //存在的话，就重新关联一下到新用户
                        entityUserOAuth.UserId = entity.Id;
                        entityUserOAuth.OpenId = oAuthOpenId;
                        entityUserOAuth.UnionId = oAuthUnionId.IsNullOrEmpty() ? "" : oAuthUnionId;
                        entityUserOAuth.Description = miniProgram;

                        new BaseUserOAuthManager(BaseSystemInfo.UserInfo).Update(entityUserOAuth);
                    }

                    var entityLogon = new BaseUserLogonManager(BaseSystemInfo.UserInfo).GetEntityByUserId(entity.Id);
                    if (entityLogon != null)
                    {
                        weChatUserInfo.UserInfo = new BaseUserManager(userInfo).GetViewEntity(entityLogon.UserId.ToString());
                        weChatUserInfo.Token = WebUtil.GenerateJwt(entityLogon.UserId, entityLogon.OpenId, hours: 168);
                    }
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else if (isValid && entity == null)
                {
                    var userEntity = new BaseUserEntity
                    {
                        UserFrom = miniProgram.IsNullOrEmpty() ? "微信小程序" : "微信小程序." + miniProgram,
                        //用户名
                        UserName = mobile,
                        NickName = nickName,
                        //真实姓名
                        RealName = nickName,
                        AvatarUrl = avatarUrl,
                        //公司编号
                        CompanyId = BaseSystemInfo.CustomerCompanyId.ToInt(),
                        //公司名称
                        CompanyName = BaseSystemInfo.CompanyName,
                        //子公司编号
                        SubCompanyId = BaseSystemInfo.CustomerCompanyId.ToInt(),
                        //子公司编号
                        SubCompanyName = BaseSystemInfo.CompanyName,
                        Country = country,
                        //省份
                        Province = province,
                        //城市
                        City = city,
                        Gender = gender,
                        //备注与描述
                        Description = description

                    };
                    var userLogonEntity = new BaseUserLogonEntity
                    {
                        //安全修复：不再使用手机号明文作为初始密码，改为随机强口令；用户通过微信授权登录
                        UserPassword = RandomUtil.GetString(16) + RandomUtil.GetNumber(8),
                        AllowStartTime = DateTime.Now,
                        AllowEndTime = DateTime.Now.AddDays(3650),
                        //可以并发
                        ConcurrentUser = 1
                    };
                    var userContactEntity = new BaseUserContactEntity
                    {
                        Mobile = mobile
                    };

                    var status = Status.Ok;
                    var statusMessage = string.Empty;
                    var userManager = new BaseUserManager(BaseSystemInfo.UserInfo);
                    var userId = userManager.AddUser(userEntity, userLogonEntity);
                    status = userManager.Status;
                    statusMessage = userManager.GetStateMessage();
                    if (!userId.IsNullOrEmpty() && status == Status.OkAdd)
                    {
                        userContactEntity.UserId = userId.ToInt();
                        userContactEntity.CompanyId = BaseSystemInfo.CustomerCompanyId.ToInt();
                        new BaseUserContactManager(BaseSystemInfo.UserInfo).Add(userContactEntity);

                        var entityUserOAuth = new BaseUserOAuthManager(BaseSystemInfo.UserInfo).GetEntity("WeChatMiniProgram", oAuthOpenId, oAuthUnionId, systemCode: BaseSystemInfo.SystemCode);
                        if (entityUserOAuth == null)
                        {
                            //不存在就自动关联到当前用户
                            entityUserOAuth = new BaseUserOAuthEntity
                            {
                                SystemCode = BaseSystemInfo.SystemCode,
                                UserId = userId.ToInt(),
                                Name = "WeChatMiniProgram",
                                OpenId = oAuthOpenId,
                                UnionId = oAuthUnionId.IsNullOrEmpty() ? "" : oAuthUnionId,
                                AccessToken = "",
                                Description = miniProgram
                            };
                            new BaseUserOAuthManager(BaseSystemInfo.UserInfo).Add(entityUserOAuth);
                        }
                        else
                        {
                            //存在的话，就重新关联一下到新用户
                            entityUserOAuth.UserId = userId.ToInt();
                            entityUserOAuth.OpenId = oAuthOpenId;
                            entityUserOAuth.UnionId = oAuthUnionId.IsNullOrEmpty() ? "" : oAuthUnionId;
                            entityUserOAuth.Description = miniProgram;
                            new BaseUserOAuthManager(BaseSystemInfo.UserInfo).Update(entityUserOAuth);
                        }

                        var entityLogon = new BaseUserLogonManager(BaseSystemInfo.UserInfo).GetEntityByUserId(userId);
                        if (entityLogon != null)
                        {
                            weChatUserInfo.UserInfo = new BaseUserManager(userInfo).GetViewEntity(entityLogon.UserId.ToString());
                            weChatUserInfo.Token = WebUtil.GenerateJwt(entityLogon.UserId, entityLogon.OpenId, hours: 168);
                        }
                    }

                    if (status == Status.OkAdd)
                    {
                        //发送邮件，写入数据库
                        var messageQueueEntity = new BaseMessageQueueEntity
                        {
                            Source = BaseSystemInfo.ApplicationId,
                            Recipient = BaseSystemInfo.MailBcc,
                            Subject = BaseSystemInfo.SoftFullName + "有小程序注册用户：" + nickName,
                            Body = "微信小程序注冊新用户请及时联系：" + nickName + " " + Environment.NewLine
                                   + "<br/> " + Environment.NewLine + BaseSystemInfo.SoftFullName,
                            SortCode = 1
                        };
                        new BaseMessageQueueManager(BaseSystemInfo.UserInfo).Add(messageQueueEntity);

                        //增加日志
                        var logEntity = new BaseLogEntity
                        {
                            UserId = userId.ToInt(),
                            RealName = userEntity.RealName,
                            Service = "Register",
                            Description = "用户注册"
                        };
                        var logManager = new BaseLogManager(BaseSystemInfo.UserInfo);
                        logManager.Add(logEntity);

                        baseResult.Status = true;
                        baseResult.StatusCode = Status.Ok.ToString();
                        baseResult.StatusMessage = Status.Ok.ToDescription();
                    }
                    else
                    {
                        baseResult.StatusCode = status.ToString();
                        baseResult.StatusMessage = statusMessage;
                    }
                }
            }

            var jsonResult = new JsonResult<WeChatUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = weChatUserInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region GetToken 获取Token

        /// <summary>
        /// 获取Token，使用用户名和密码登录
        /// </summary>
        /// <param name="userName">用户名</param>
        /// <param name="password">密码</param>
        /// <param name="systemCode">系统编码(默认为Base，非必填)</param>
        /// <remarks>返回登录结果和JWT</remarks>
        /// <returns>Token</returns>
        [HttpPost]
        [AllowAnonymous]
        [MonitorContentIgnored]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<WeChatUserInfo>))]
        public HttpResponseMessage GetToken(string userName, string password, string systemCode = "Base")
        {
            var weChatUserInfo = new WeChatUserInfo();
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
            var failKey = string.Empty;
            if (isValid)
            {
                if (!RateLimiter.IsAllowed("wx-get-token:ip:" + clientIp, 120, TimeSpan.FromHours(1), out var ipRetryAfter))
                {
                    isValid = false;
                    baseResult.StatusCode = "请求过于频繁";
                    baseResult.StatusMessage = "登录尝试过于频繁，请稍后再试！";
                    LogUtil.WriteLog("WeChatMiniProgram.GetToken 触发频率限制 ip=" + clientIp + ", userName=" + userName, "WeChatMiniProgram");
                }
                else
                {
                    failKey = "wx-get-token:fail:" + userName.Trim().ToLowerInvariant() + ":" + clientIp;
                    if (RateLimiter.IsBlocked(failKey, 5, TimeSpan.FromMinutes(15), out var lockRetryAfter))
                    {
                        isValid = false;
                        baseResult.StatusCode = "登录失败次数过多";
                        baseResult.StatusMessage = "登录失败次数过多，请稍后再试！";
                        LogUtil.WriteLog("WeChatMiniProgram.GetToken 登录失败次数过多已临时锁定 ip=" + clientIp + ", userName=" + userName, "WeChatMiniProgram");
                    }
                }
            }
            if (isValid)
            {
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                userInfo = WebUtil.Logon(userName, password, string.Empty, permissionCode, clientIp, systemCode, true, false, true, out var statusCode, out var statusMessage);
                if (userInfo != null)
                {
                    RateLimiter.ClearFailure(failKey, TimeSpan.FromMinutes(15));
                    weChatUserInfo.UserInfo = new BaseUserManager(userInfo).GetViewEntity(userInfo.Id);
                    weChatUserInfo.Token = WebUtil.GenerateJwt(userInfo.UserId, userInfo.OpenId, 168);
                    baseResult.Status = true;
                }
                else
                {
                    var failCount = RateLimiter.RecordFailure(failKey, TimeSpan.FromMinutes(15));
                    LogUtil.WriteLog("WeChatMiniProgram.GetToken 登录失败 ip=" + clientIp + ", userName=" + userName + ", status=" + statusCode + ", failCount=" + failCount, "WeChatMiniProgram");
                }
                baseResult.StatusCode = statusCode.ToString();
                baseResult.StatusMessage = statusMessage;
            }

            var jsonResult = new JsonResult<WeChatUserInfo>
            {
                Result = userName,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = weChatUserInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Login登录

        /// <summary>
        /// 使用微信小程序OpenId登录
        /// </summary>
        /// <param name="oAuthOpenId">微信小程序OpenId</param>
        /// <param name="oAuthUnionId">微信小程序UnionId</param>
        /// <param name="systemCode">系统编码</param>
        /// <remarks>返回登录结果</remarks>
        /// <returns></returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<WeChatUserInfo>))]
        [AllowAnonymous]
        public HttpResponseMessage Login(string oAuthOpenId, string oAuthUnionId = "", string systemCode = "Base")
        {
            var weChatUserInfo = new WeChatUserInfo();
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            //if (!(userInfo.Id).IsNullOrEmpty())
            //{
            //    isValid = false;
            //    baseResult.Status = true;
            //    baseResult.StatusCode = Status.UserOnline.ToString();
            //    baseResult.StatusMessage = Status.UserOnline.ToDescription();
            //}
            //Get Parameter
            if (isValid && string.IsNullOrWhiteSpace(systemCode))
            {
                systemCode = BaseSystemInfo.SystemCode;
            }
            if (isValid && !DataUtil.ToBoolean(ConfigurationUtil.AppSettings("AllowWeChatOpenIdLogin", false), false))
            {
                //安全修复：默认禁止仅凭 openId 登录（openId 可被枚举/伪造），请使用 LoginWithCode 校验微信登录凭证
                isValid = false;
                baseResult.StatusCode = Status.AccessDeny.ToString();
                baseResult.StatusMessage = "请使用微信登录凭证(code)登录！";
            }
            if (isValid && string.IsNullOrWhiteSpace(oAuthOpenId))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：openId";
                baseResult.StatusMessage = "请提供微信小程序openId";
            }

            if (isValid)
            {
                //BaseUserInfo userInfo = null;
                //userLogonResult = new BaseUserManager(userInfo).LogonByUserName(userName, password, string.Empty, false, systemCode, null, null, null, true, false);

                var status = Status.Ok;
                var statusMessage = string.Empty;
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                //登录验证
                userInfo = Business.WebUtil.OAuthLogin(systemCode, "WeChatMiniProgram", oAuthOpenId, oAuthUnionId, permissionCode, true, false, out status, out statusMessage);
                if (userInfo != null)
                {
                    weChatUserInfo.UserInfo = new BaseUserManager(userInfo).GetViewEntity(userInfo.Id);
                    weChatUserInfo.Token = WebUtil.GenerateJwt(userInfo.UserId, userInfo.OpenId, hours: 168);
                    baseResult.Status = true;
                    baseResult.Result = userInfo.UserName;
                    baseResult.StatusCode = status.ToString();
                    baseResult.StatusMessage = statusMessage;
                }
                else
                {
                    baseResult.StatusCode = status.ToString();
                    baseResult.StatusMessage = "请先绑定微信";
                }
            }

            var jsonResult = new JsonResult<WeChatUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = weChatUserInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region LoginWithCode使用微信登录凭证code登录

        /// <summary>
        /// 使用微信登录凭证code登录（服务端通过 code 换取 openid，避免仅凭 openId 登录）
        /// </summary>
        /// <param name="code">wx.login() 返回的 js_code</param>
        /// <param name="miniProgram">小程序唯一值（读取配置文件用）</param>
        /// <remarks>返回登录结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<WeChatUserInfo>))]
        [AllowAnonymous]
        public HttpResponseMessage LoginWithCode(string code, string miniProgram = null)
        {
            var weChatUserInfo = new WeChatUserInfo();
            var baseResult = new BaseResult();
            var isValid = true;

            if (isValid && string.IsNullOrWhiteSpace(code))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：code";
                baseResult.StatusMessage = "请先获取js_code！";
            }

            if (isValid)
            {
                //通过微信服务端用 code 换取 openid/session_key/unionid
                var snsInfo = WeChatMiniProgramOAuthUtil.GetSnsInfo(code, null, null, miniProgram);
                if (snsInfo == null || string.IsNullOrWhiteSpace(snsInfo.OpenId))
                {
                    isValid = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "微信登录凭证校验失败！";
                }
                else
                {
                    //仅服务端缓存 session_key，供 PhoneNumber 解密使用
                    var cacheTime = TimeSpan.FromMilliseconds(86400000);
                    CacheUtil.Cache<string>("wechatminiprogram" + snsInfo.OpenId, () => snsInfo.SessionKey, true, true, cacheTime);

                    var status = Status.Ok;
                    var statusMessage = string.Empty;
                    var permissionCode = string.Empty;
                    var userInfo = Business.WebUtil.OAuthLogin(BaseSystemInfo.SystemCode, "WeChatMiniProgram", snsInfo.OpenId, snsInfo.UnionId ?? string.Empty, permissionCode, true, false, out status, out statusMessage);
                    if (userInfo != null)
                    {
                        weChatUserInfo.UserInfo = new BaseUserManager(userInfo).GetViewEntity(userInfo.Id);
                        weChatUserInfo.Token = WebUtil.GenerateJwt(userInfo.UserId, userInfo.OpenId, hours: 168);
                        baseResult.Status = true;
                        baseResult.Result = userInfo.UserName;
                        baseResult.StatusCode = status.ToString();
                        baseResult.StatusMessage = statusMessage;
                    }
                    else
                    {
                        baseResult.StatusCode = status.ToString();
                        baseResult.StatusMessage = "请先绑定微信";
                    }
                }
            }

            var jsonResult = new JsonResult<WeChatUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = weChatUserInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region UpdateUserInfo更新用户信息

        /// <summary>
        /// UpdateUserInfo更新用户信息
        /// </summary>
        /// <param name="mobile">手机号码即用户名</param>
        /// <param name="nickName">微信昵称</param>
        /// <param name="avatarUrl">头像网址(会失效)</param>
        /// <param name="gender">性别（0,1,2）</param>
        /// <param name="country">国家</param>
        /// <param name="province">省份</param>
        /// <param name="city">城市</param>
        /// <param name="description">描述</param>
        /// <param name="miniProgram">小程序</param>
        /// <remarks>返回结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<WeChatUserInfo>))]
        //[AllowAnonymous]
        public HttpResponseMessage UpdateUserInfo(string mobile, string nickName, string gender, string avatarUrl = null, string country = null, string province = null, string city = null, string description = null, string miniProgram = null)
        {
            var weChatUserInfo = new WeChatUserInfo();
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
            //Get Parameter
            //手机即用户名
            if (isValid && string.IsNullOrWhiteSpace(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请提供手机号码！";
            }
            if (isValid && !ValidateUtil.IsMobile(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请提供正确的手机号码！";
            }
            //昵称
            if (isValid && string.IsNullOrWhiteSpace(nickName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：昵称";
                baseResult.StatusMessage = "请提供昵称！";
            }
            //头像
            //if (isValid && string.IsNullOrWhiteSpace(avatarUrl))
            //{
            //    isValid = false;
            //    baseResult.StatusCode = "参数错误：头像";
            //    baseResult.StatusMessage = "请提供头像！";
            //}

            //性别
            if (isValid && !ValidateUtil.IsInt(gender))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：性别";
                baseResult.StatusMessage = "请提供性别！";
            }
            else if (isValid)
            {
                if (gender.Equals("1"))
                {
                    gender = "男";
                }
                else if (gender.Equals("2"))
                {
                    gender = "女";
                }
            }

            if (isValid && !avatarUrl.IsNullOrEmpty())
            {
                var downloaded = DownloadSafeAvatar(avatarUrl, out var filePath);
                try
                {
                    if (!downloaded)
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：avatarUrl";
                        baseResult.StatusMessage = "头像地址无效或图片下载失败！";
                    }
                    else
                    {
                        //上传到阿里云OSS
                        OssUtil.UploadImage(filePath, out var fileUrl, folder: "wechat");
                        avatarUrl = fileUrl;
                    }
                }
                finally
                {
                    //无论成功与否及时清理服务端临时文件，避免磁盘堆积
                    if (!filePath.IsNullOrEmpty() && File.Exists(filePath))
                    {
                        try { File.Delete(filePath); } catch { }
                    }
                }
            }

            if (isValid)
            {
                //安全修复：仅允许修改当前登录用户本人资料，禁止用传入 mobile 查找并改写他人账号
                var entity = new BaseUserManager(userInfo).GetEntity(userInfo.Id);
                if (entity == null || entity.Id.ToString() != userInfo.Id || entity.UserName != mobile)
                {
                    isValid = false;
                    baseResult.StatusCode = "参数错误：手机";
                    baseResult.StatusMessage = "只能修改本人资料！";
                }
                if (isValid && entity != null)
                {
                    entity.NickName = nickName;
                    entity.AvatarUrl = avatarUrl;
                    entity.Country = country;
                    //省份
                    entity.Province = province;
                    //城市
                    entity.City = city;
                    entity.Gender = gender;
                    //备注与描述
                    entity.Description = description;

                    result = new BaseUserManager(userInfo).UpdateEntity(entity);
                    if (result > 0)
                    {
                        weChatUserInfo.UserInfo = new BaseUserManager(userInfo).GetViewEntity(userInfo.Id);
                    }

                    baseResult.Status = result > 0;
                    baseResult.StatusCode = result > 0 ? Status.Ok.ToString() : Status.Error.ToString();
                    baseResult.StatusMessage = result > 0 ? Status.Ok.ToDescription() : "修改失败";
                }
            }

            var jsonResult = new JsonResult<WeChatUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = weChatUserInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region WeChatUserInfo

        /// <summary>
        /// 微信Sns信息（不包含 session_key 等敏感字段）
        /// </summary>
        public class SnsInfoResult
        {
            /// <summary>
            /// OpenId
            /// </summary>
            public string OpenId { get; set; } = string.Empty;

            /// <summary>
            /// UnionId
            /// </summary>
            public string UnionId { get; set; } = string.Empty;
        }

        /// <summary>
        /// 微信用户信息
        /// </summary>
        public class WeChatUserInfo
        {
            /// <summary>
            /// WeChatUserInfo
            /// </summary>
            public ViewBaseUserEntity UserInfo { get; set; } = new ViewBaseUserEntity();

            /// <summary>
            /// Token
            /// </summary>
            public string Token { get; set; } = string.Empty;
        }

        #endregion

        #region 安全下载头像（防 SSRF / 大小与格式限制 / 临时文件清理）

        private const long MaxAvatarBytes = 2 * 1024 * 1024;

        private static bool IsSafePublicHttpUri(string url, out Uri uri)
        {
            uri = null;
            if (url.IsNullOrEmpty() || !Uri.TryCreate(url, UriKind.Absolute, out uri))
            {
                return false;
            }
            if (uri.Scheme != Uri.UriSchemeHttp && uri.Scheme != Uri.UriSchemeHttps)
            {
                return false;
            }
            if (uri.Port != 80 && uri.Port != 443)
            {
                return false;
            }
            try
            {
                IPAddress[] addresses;
                if (IPAddress.TryParse(uri.DnsSafeHost, out var directIp))
                {
                    addresses = new[] { directIp };
                }
                else
                {
                    addresses = Dns.GetHostAddresses(uri.DnsSafeHost);
                }
                if (addresses == null || addresses.Length == 0)
                {
                    return false;
                }
                foreach (var ip in addresses)
                {
                    if (!IsPublicIp(ip))
                    {
                        return false;
                    }
                }
                return true;
            }
            catch
            {
                return false;
            }
        }

        private static bool IsPublicIp(IPAddress ip)
        {
            if (ip == null || IPAddress.IsLoopback(ip))
            {
                return false;
            }
            if (ip.AddressFamily == System.Net.Sockets.AddressFamily.InterNetworkV6)
            {
                if (ip.IsIPv6Loopback || ip.IsIPv6LinkLocal || ip.IsIPv6SiteLocal || ip.IsIPv6Multicast)
                {
                    return false;
                }
                // 唯一本地地址 fc00::/7
                var bytes6 = ip.GetAddressBytes();
                if ((bytes6[0] & 0xFE) == 0xFC)
                {
                    return false;
                }
                if (ip.IsIPv4MappedToIPv6)
                {
                    ip = ip.MapToIPv4();
                }
                else
                {
                    return true;
                }
            }
            if (ip.AddressFamily == System.Net.Sockets.AddressFamily.InterNetwork)
            {
                var b = ip.GetAddressBytes();
                // 0.0.0.0/8 本网络、10/8 私网、127/8 回环、169.254/16 链路本地与云元数据
                if (b[0] == 0 || b[0] == 10 || b[0] == 127 || b[0] == 255) return false;
                if (b[0] == 169 && b[1] == 254) return false;
                // 100.64.0.0/10 运营商级 NAT
                if (b[0] == 100 && b[1] >= 64 && b[1] <= 127) return false;
                // 172.16.0.0/12 私网
                if (b[0] == 172 && b[1] >= 16 && b[1] <= 31) return false;
                // 192.168.0.0/16 私网
                if (b[0] == 192 && b[1] == 168) return false;
                // 192.0.0.0/24 保留协议地址、192.0.2.0/24 TEST-NET-1
                if (b[0] == 192 && b[1] == 0 && b[2] == 0) return false;
                // 198.18.0.0/15 基准测试网段
                if (b[0] == 198 && b[1] >= 18 && b[1] <= 19) return false;
                // 224.0.0.0/4 组播、240.0.0.0/4 保留
                if (b[0] >= 224) return false;
            }
            return true;
        }

        private static bool LooksLikeImage(byte[] header, int readCount)
        {
            if (header == null || readCount < 4)
            {
                return false;
            }
            // JPEG: FF D8 FF
            if (header[0] == 0xFF && header[1] == 0xD8 && header[2] == 0xFF) return true;
            // PNG: 89 50 4E 47
            if (header[0] == 0x89 && header[1] == 0x50 && header[2] == 0x4E && header[3] == 0x47) return true;
            // GIF: 47 49 46
            if (header[0] == 0x47 && header[1] == 0x49 && header[2] == 0x46) return true;
            // BMP: 42 4D
            if (header[0] == 0x42 && header[1] == 0x4D) return true;
            // WebP: RIFF....WEBP
            if (readCount >= 12
                && header[0] == 0x52 && header[1] == 0x49 && header[2] == 0x46 && header[3] == 0x46
                && header[8] == 0x57 && header[9] == 0x45 && header[10] == 0x42 && header[11] == 0x50) return true;
            return false;
        }

        /// <summary>
        /// 仅允许公网 http/https(80/443) 地址，手动校验重定向，限制 5 秒超时与 2MB 大小并校验图片魔数
        /// </summary>
        private static bool DownloadSafeAvatar(string avatarUrl, out string filePath)
        {
            filePath = string.Empty;
            var currentUrl = avatarUrl;
            for (var hop = 0; hop < 3; hop++)
            {
                if (!IsSafePublicHttpUri(currentUrl, out var uri))
                {
                    LogUtil.WriteLog("DownloadSafeAvatar 拒绝非安全目标地址", "Security");
                    return false;
                }
                HttpWebRequest request = null;
                try
                {
                    request = (HttpWebRequest)WebRequest.Create(uri);
                    request.Method = "GET";
                    request.Timeout = 5000;
                    request.ReadWriteTimeout = 5000;
                    request.AllowAutoRedirect = false;
                    request.UserAgent = "Mozilla/5.0 (Compatible; SafeAvatarDownloader)";
                    request.Accept = "image/*";
                    using (var response = (HttpWebResponse)request.GetResponse())
                    {
                        var status = (int)response.StatusCode;
                        if (status >= 300 && status < 400)
                        {
                            var location = response.Headers["Location"];
                            if (location.IsNullOrEmpty())
                            {
                                return false;
                            }
                            currentUrl = new Uri(uri, location).ToString();
                            continue;
                        }
                        if (response.StatusCode != HttpStatusCode.OK)
                        {
                            return false;
                        }
                        if (response.ContentLength > MaxAvatarBytes)
                        {
                            return false;
                        }
                        using (var stream = response.GetResponseStream())
                        using (var ms = new MemoryStream())
                        {
                            var buffer = new byte[16384];
                            var total = 0L;
                            int read;
                            while ((read = stream.Read(buffer, 0, buffer.Length)) > 0)
                            {
                                total += read;
                                if (total > MaxAvatarBytes)
                                {
                                    return false;
                                }
                                ms.Write(buffer, 0, read);
                            }
                            var all = ms.ToArray();
                            if (!LooksLikeImage(all, all.Length > 12 ? 12 : all.Length))
                            {
                                return false;
                            }
                            filePath = Path.Combine(Path.GetTempPath(), "wxavatar_" + Guid.NewGuid().ToString("N") + ".img");
                            File.WriteAllBytes(filePath, all);
                            return true;
                        }
                    }
                }
                catch (Exception ex)
                {
                    LogUtil.WriteException(ex);
                    if (!filePath.IsNullOrEmpty() && File.Exists(filePath))
                    {
                        try { File.Delete(filePath); } catch { }
                    }
                    filePath = string.Empty;
                    return false;
                }
            }
            return false;
        }

        #endregion
    }
}
