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
    /// 用户API
    /// </summary>
    public class UserController : ApiController
    {
        //登录类接口限流：同一用户名+IP 15 分钟内失败 5 次临时锁定；单 IP 每小时最多 120 次登录尝试
        private const int UserLoginMaxFailCount = 5;
        private const int UserLoginIpMaxAttempts = 120;
        private static readonly TimeSpan UserLoginFailWindow = TimeSpan.FromMinutes(15);
        private static readonly TimeSpan UserLoginIpWindow = TimeSpan.FromHours(1);

        /// <summary>
        /// 把剩余等待时间格式化为至少 1 分钟
        /// </summary>
        private static int GetWaitMinutes(TimeSpan retryAfter)
        {
            var minutes = (int)Math.Ceiling(retryAfter.TotalMinutes);
            return minutes < 1 ? 1 : minutes;
        }

        #region ServerVersion
        /// <summary>
        /// Get Server Version
        /// </summary>
        /// <returns>Version</returns>
        [HttpGet]
        //[HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage ServerVersion()
        {
            var jsonResult = new JsonResult<string>();
            var result = string.Empty;

            var assembly = Assembly.GetExecutingAssembly();
            var fileVersionInfo = FileVersionInfo.GetVersionInfo(assembly.Location);
            result = fileVersionInfo.FileVersion;

            jsonResult = new JsonResult<string>
            {
                Status = true,
                StatusCode = Status.Ok.ToString(),
                StatusMessage = Status.Ok.ToDescription(),
                Data = result
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ClientIp
        /// <summary>
        /// Get Client IP Address
        /// </summary>
        /// <returns>IP</returns>
        [HttpGet]
        //[HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage ClientIp()
        {
            var jsonResult = new JsonResult<string>();
            var ip = RequestUtil.GetIp();

            jsonResult = new JsonResult<string>
            {
                Status = true,
                StatusCode = Status.Ok.ToString(),
                StatusMessage = Status.Ok.ToDescription(),
                Data = ip
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ServerIp
        /// <summary>
        /// Get Server IP Address
        /// </summary>
        /// <returns>IP</returns>
        [HttpGet]
        //[HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage ServerIp()
        {
            var jsonResult = new JsonResult<string>();
            var ips = string.Empty;

            // 内网 IP 列表只允许本机或已登录用户获取，避免匿名泄露服务器网络拓扑
            var isLocal = System.Web.HttpContext.Current != null && System.Web.HttpContext.Current.Request != null && System.Web.HttpContext.Current.Request.IsLocal;
            if (!isLocal && ApiContext.GetUserInfo().Id.IsNullOrEmpty())
            {
                return Request.CreateResponse(HttpStatusCode.OK, new JsonResult<string>
                {
                    Status = false,
                    StatusCode = Status.UserNotLogin.ToString(),
                    StatusMessage = Status.UserNotLogin.ToDescription(),
                    Data = string.Empty
                });
            }

            var ipList = MachineInfo.GetIpAddressList();
            foreach (var ip in ipList)
            {
                ips += ip + Environment.NewLine;
            }

            jsonResult = new JsonResult<string>
            {
                Status = true,
                StatusCode = Status.Ok.ToString(),
                StatusMessage = Status.Ok.ToDescription(),
                Data = ips
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region DbTime
        /// <summary>
        /// Get Database Time for test or token purposes
        /// </summary>
        /// <returns>DateTime</returns>
        [HttpGet]
        //[HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage DbTime()
        {
            var jsonResult = new JsonResult<string>();
            try
            {
                // 数据库时间缓存 5 秒，避免匿名请求每次都开数据库连接刷连接池
                var currentDateTime = CacheUtil.Get<string>("UserController.DbTime", false);
                if (currentDateTime.IsNullOrEmpty())
                {
                    using (var dbHelper = DbHelperFactory.Create(BaseSystemInfo.UserCenterDbType, BaseSystemInfo.UserCenterDbConnection))
                    {
                        currentDateTime = DateTime.Parse(dbHelper.GetDbDateTime()).ToString(BaseSystemInfo.DateTimeFormat);
                    }
                    CacheUtil.Set<string>("UserController.DbTime", currentDateTime, TimeSpan.FromSeconds(5), false);
                }
                jsonResult = new JsonResult<string>
                {
                    Status = true,
                    StatusCode = Status.Ok.ToString(),
                    StatusMessage = Status.Ok.ToDescription(),
                    Data = currentDateTime
                };
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);

                jsonResult = new JsonResult<string>
                {
                    Status = false,
                    StatusCode = Status.Error.ToString(),
                    StatusMessage = Status.Error.ToDescription(),
                    Data = ""
                };
            }

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ServerTime
        /// <summary>
        /// Get Server Time for test or token purposes
        /// </summary>
        /// <returns>DateTime</returns>
        [HttpGet]
        //[HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage ServerTime()
        {
            var currentDateTime = DateTime.Now.ToString(BaseSystemInfo.DateTimeFormat);

            var jsonResult = new JsonResult<string>
            {
                Status = true,
                StatusCode = Status.Ok.ToString(),
                StatusMessage = Status.Ok.ToDescription(),
                Data = currentDateTime
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region UserCount用户数量
        /// <summary>
        /// 获取用户总数
        /// </summary>
        /// <returns>总数</returns>
        [HttpGet]
        //[HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage UserCount()
        {
            var jsonResult = new JsonResult<int>();
            var result = 0;
            // 结果缓存 60 秒，避免匿名请求放大数据库压力
            var cached = CacheUtil.Get<string>("UserController.UserCount", false);
            if (cached.IsNullOrEmpty() || !int.TryParse(cached, out result))
            {
                result = new BaseUserManager().GetTotalCount();
                CacheUtil.Set<string>("UserController.UserCount", result.ToString(), TimeSpan.FromSeconds(60), false);
            }
            jsonResult = new JsonResult<int>
            {
                Status = true,
                StatusCode = Status.Ok.ToString(),
                StatusMessage = Status.Ok.ToDescription(),
                Data = result
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region CompanyCount公司数量
        /// <summary>
        /// 获取公司总数
        /// </summary>
        /// <returns>总数</returns>
        [HttpGet]
        //[HttpPost]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage CompanyCount()
        {
            var jsonResult = new JsonResult<int>();
            var result = 0;
            // 结果缓存 60 秒，避免匿名请求放大数据库压力
            var cached = CacheUtil.Get<string>("UserController.CompanyCount", false);
            if (cached.IsNullOrEmpty() || !int.TryParse(cached, out result))
            {
                result = new BaseOrganizationManager().GetTotalCount("ParentId = 0");
                CacheUtil.Set<string>("UserController.CompanyCount", result.ToString(), TimeSpan.FromSeconds(60), false);
            }
            jsonResult = new JsonResult<int>
            {
                Status = true,
                StatusCode = Status.Ok.ToString(),
                StatusMessage = Status.Ok.ToDescription(),
                Data = result
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ResetPassword重置密码(通过Email)

        /// <summary>
        /// ResetPassword重置密码(通过Email，需先调用 Captcha/ResetPasswordEmail 获取邮箱验证码)
        /// </summary>
        /// <param name="email">Email邮箱</param>
        /// <param name="captcha">邮箱验证码</param>
        /// <remarks>返回结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        [AllowAnonymous]
        public HttpResponseMessage ResetPassword(string email, string captcha)
        {
            var result = false;
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (!userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserOnline.ToString();
                baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }

            var clientIp = Utils.GetIp();
            // 按 IP 限流，防止匿名接口被用于批量触发密码重置与邮件发送
            if (isValid && !RateLimiter.IsAllowed("reset-password:ip:" + clientIp, 10, TimeSpan.FromHours(1)))
            {
                isValid = false;
                baseResult.StatusCode = Status.Error.ToString();
                baseResult.StatusMessage = "操作过于频繁，请稍后再试！";
            }

            //Get Parameter
            if (isValid && string.IsNullOrWhiteSpace(email))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：邮箱";
                baseResult.StatusMessage = "请提供邮箱！";
            }
            if (isValid && !ValidateUtil.IsEmail(email))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：邮箱";
                baseResult.StatusMessage = "请输入正确的邮箱地址！";
            }
            if (isValid && string.IsNullOrWhiteSpace(captcha))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：验证码";
                baseResult.StatusMessage = "请输入邮箱验证码！";
            }
            //这里是检查邮件服务器是否设置了，若没设置就没必要发送邮件了
            if (isValid && (BaseSystemInfo.MailServer.IsNullOrEmpty() || BaseSystemInfo.MailUserName.IsNullOrEmpty() || BaseSystemInfo.MailPassword.IsNullOrEmpty()))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：邮箱发送服务器";
                baseResult.StatusMessage = "未设置邮箱发送服务";
            }
            // 校验并消费邮箱验证码（一次性，失败 5 次失效），防止无验证码直接重置
            if (isValid && !VerificationCodeManager.Verify(VerificationCodeManager.SceneResetPassword, email, captcha))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：验证码";
                baseResult.StatusMessage = "验证码错误或已过期，请重新获取！";
            }
            if (isValid)
            {
                var resetResult = WebUtil.ResetPassword(email, out Status status, out string statusMessage, out string newPassword);
                if (resetResult)
                {
                    var entity = new BaseMessageQueueEntity
                    {
                        Source = BaseSystemInfo.ApplicationId,
                        Recipient = email,
                        Subject = BaseSystemInfo.SoftFullName + "新密码",
                        Body = "您的新密码为：" + newPassword + " " + Environment.NewLine
                               + "<br/> " + Environment.NewLine + BaseSystemInfo.SoftFullName,
                        SortCode = 1
                    };
                    var enqueued = new BaseMessageQueueManager(BaseSystemInfo.UserInfo).Add(entity);
                    LogUtil.WriteLog("ResetPassword ip=" + clientIp + ", email=" + email + ", reset=true, enqueued=" + !enqueued.IsNullOrEmpty(), "ResetPassword");
                }
                else
                {
                    // 失败原因（如邮箱不存在）只记录服务端日志，不返回给客户端，避免邮箱枚举
                    LogUtil.WriteLog("ResetPassword ip=" + clientIp + ", email=" + email + ", reset=false, status=" + status + ", message=" + statusMessage, "ResetPassword");
                }
                result = true;
                baseResult.Status = true;
                baseResult.StatusCode = Status.Ok.ToString();
                baseResult.StatusMessage = "如果该邮箱已注册，重置后的新密码已发送至邮箱，请查收！";
            }

            var jsonResult = new JsonResult<bool>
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

        #region Register注册用户

        /// <summary>
        /// Register注册用户
        /// </summary>
        /// <param name="mobile">手机号码即用户名</param>
        /// <param name="companyName">公司名称</param>
        /// <param name="password">密码</param>
        /// <param name="confirmPassword">重复密码</param>
        /// <param name="email">Email邮箱</param>
        /// <param name="realName">真实姓名</param>
        /// <param name="province">省份</param>
        /// <param name="city">城市</param>
        /// <param name="district">区域</param>
        /// <param name="title">职位</param>
        /// <param name="telephone">电话</param>
        /// <param name="description">描述</param>
        /// <param name="userFrom">用户来源</param>
        /// <remarks>返回结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseUserInfo>))]
        [AllowAnonymous]
        public HttpResponseMessage Register(string mobile, string companyName, string password, string confirmPassword, string email = null, string realName = null, string province = null, string city = null, string district = null, string title = null, string telephone = null, string description = null, string userFrom = "Web")
        {
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (!userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserOnline.ToString();
                baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }
            if (!BaseSystemInfo.AllowUserRegister)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：未开放";
                baseResult.StatusMessage = "系统未开放新用户注册！";
            }
            var registerClientIp = Utils.GetIp();
            if (isValid && !RateLimiter.IsAllowed("register:ip:" + registerClientIp, 10, TimeSpan.FromHours(1)))
            {
                isValid = false;
                baseResult.StatusCode = "请求过于频繁";
                baseResult.StatusMessage = "提交过于频繁，请稍后再试！";
                LogUtil.WriteLog("Register 触发频率限制 ip=" + registerClientIp, "Register");
            }

            //Get Parameter
            //手机即用户名
            if (isValid && string.IsNullOrWhiteSpace(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请输入手机号码！";
            }
            if (isValid && !ValidateUtil.IsMobile(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请输入正确的手机号码！";
            }
            //公司
            if (isValid && string.IsNullOrWhiteSpace(companyName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：公司";
                baseResult.StatusMessage = "请输入公司名称！";
            }
            //密码
            if (isValid && string.IsNullOrWhiteSpace(password))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请输入密码！";
            }
            if (isValid && password.Length < BaseSystemInfo.PasswordMiniLength)
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "密码长度须大于" + BaseSystemInfo.PasswordMiniLength + "位";
            }
            if (isValid && string.IsNullOrWhiteSpace(confirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            if (isValid && !password.Equals(confirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            //邮箱
            if (isValid && !string.IsNullOrWhiteSpace(email) && !ValidateUtil.IsEmail(email))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：邮箱";
                baseResult.StatusMessage = "请输入正确的电子邮箱！";
            }

            if (isValid)
            {
                //判断手机是否被注册过
                var entity = new BaseUserManager(BaseSystemInfo.UserInfo).GetEntityByUserName(mobile);
                if (entity != null)
                {
                    isValid = false;
                    baseResult.StatusCode = "参数错误：手机";
                    baseResult.StatusMessage = "您填写的手机号已经提交过申请！";
                }
            }

            if (isValid)
            {
                var status = Status.Ok;

                var entityCompany = new BaseOrganizationEntity()
                {
                    Code = "",
                    Name = companyName,
                    CategoryCode = "Company"
                };

                var companyId = new BaseOrganizationManager(BaseSystemInfo.UserInfo).UniqueAdd(entityCompany, out status);
                if (!companyId.IsNullOrEmpty())
                {
                    var entitySubCompany = new BaseOrganizationEntity()
                    {
                        ParentId = companyId.ToInt(),
                        Code = "",
                        Name = "总部",
                        CategoryCode = "SubCompany"
                    };
                    var subCompanyId = new BaseOrganizationManager(BaseSystemInfo.UserInfo).UniqueAdd(entitySubCompany, out status);
                    if (!subCompanyId.IsNullOrEmpty())
                    {
                        var userEntity = new BaseUserEntity
                        {
                            UserFrom = userFrom,
                            //用户名
                            UserName = mobile,
                            //真实姓名
                            RealName = realName,
                            //公司编号
                            CompanyId = companyId.ToInt(),
                            //公司名称
                            CompanyName = companyName,
                            //子公司编号
                            SubCompanyId = subCompanyId.ToInt(),
                            //子公司编号
                            SubCompanyName = "总部",
                            //省份
                            Province = province,
                            //城市
                            City = city,
                            //地区
                            District = district,
                            //职位
                            Title = title,
                            //备注与描述
                            Description = description

                        };
                        var userLogonEntity = new BaseUserLogonEntity
                        {
                            //用户密码
                            UserPassword = password,
                            AllowStartTime = DateTime.Now,
                            AllowEndTime = DateTime.Now.AddYears(50),
                            //可以并发
                            ConcurrentUser = 1
                        };
                        var userContactEntity = new BaseUserContactEntity
                        {
                            Email = email,
                            Mobile = mobile,
                            Telephone = telephone
                        };


                        var statusMessage = string.Empty;
                        var userManager = new BaseUserManager(BaseSystemInfo.UserInfo);
                        var userId = userManager.AddUser(userEntity, userLogonEntity);
                        status = userManager.Status;
                        statusMessage = userManager.GetStateMessage();
                        if (!userId.IsNullOrEmpty() && status == Status.OkAdd)
                        {
                            userContactEntity.UserId = userId.ToInt();
                            var userContactManager = new BaseUserContactManager(BaseSystemInfo.UserInfo);
                            userContactEntity.CompanyId = companyId.ToInt();
                            userContactManager.Add(userContactEntity);
                        }

                        if (status == Status.OkAdd)
                        {
                            //获取当前系统的相关角色
                            //默认设置盘点管理员的角色
                            //string[] roleIds = {"1"};
                            ////分配角色
                            //userManager.AddToRole(BaseSystemInfo.SystemCode, new string[] {userId}, roleIds);

                            //获取或创建当前用户的的系统设置
                            //new SystemSettingManager(userInfo).GetSystemSetting();

                            //发送邮件，写入数据库
                            var messageQueueEntity = new BaseMessageQueueEntity();
                            var mailTo = userContactEntity.Email;
                            var mailSubject = "新用户注册信，来自" + BaseSystemInfo.SoftFullName;
                            var mailBody = "尊敬的<b>" + userEntity.RealName + "</b>：<br>您于" + DateTime.Now + "，使用手机号：" +
                                           userContactEntity.Mobile + " 提交了新用户注册申请，我们会尽快审核您的申请，并为您开通试用服务。" +
                                           Environment.NewLine
                                           + "<br><br>" + Environment.NewLine + BaseSystemInfo.SoftFullName +
                                           "<br>运营团队";
                            messageQueueEntity.Source = BaseSystemInfo.ApplicationId;
                            messageQueueEntity.Recipient = mailTo;
                            messageQueueEntity.Subject = mailSubject;
                            messageQueueEntity.Body = mailBody;
                            messageQueueEntity.SortCode = 1;
                            new BaseMessageQueueManager(BaseSystemInfo.UserInfo).Add(messageQueueEntity);
                            messageQueueEntity = new BaseMessageQueueEntity
                            {
                                Source = BaseSystemInfo.ApplicationId,
                                Recipient = BaseSystemInfo.MailBcc,
                                Subject = BaseSystemInfo.SoftFullName + "有新注册用户：" + mobile,
                                Body = "新用户请及时联系：" + mobile + " " + Environment.NewLine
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
            }

            var jsonResult = new JsonResult<BaseUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = null
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Signup注册

        /// <summary>
        /// Signup注册新用户
        /// </summary>
        /// <param name="entity">用户注册实体</param>
        /// <remarks>返回结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseUserInfo>))]
        [AllowAnonymous]
        public HttpResponseMessage Signup([FromBody] InputSignupEntity entity)
        {
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (!userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserOnline.ToString();
                baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }
            if (!BaseSystemInfo.AllowUserRegister)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：未开放";
                baseResult.StatusMessage = "系统未开放新用户注册！";
            }
            var signupClientIp = Utils.GetIp();
            if (isValid && !RateLimiter.IsAllowed("signup:ip:" + signupClientIp, 10, TimeSpan.FromHours(1)))
            {
                isValid = false;
                baseResult.StatusCode = "请求过于频繁";
                baseResult.StatusMessage = "提交过于频繁，请稍后再试！";
                LogUtil.WriteLog("Signup 触发频率限制 ip=" + signupClientIp, "Signup");
            }

            //Get Parameter
            if (isValid && entity == null)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：entity";
                baseResult.StatusMessage = "请提供注册信息！";
            }
            //手机即用户名，校验与落库统一使用 entity.Mobile
            if (isValid && string.IsNullOrWhiteSpace(entity.Mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请输入手机号码！";
            }
            if (isValid && BaseSystemInfo.UserNameForceMobileNumber && !ValidateUtil.IsMobile(entity.Mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请输入正确的手机号码！";
            }
            //公司
            if (isValid && string.IsNullOrWhiteSpace(entity.CompanyName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：公司";
                baseResult.StatusMessage = "请输入公司名称！";
            }
            //密码
            if (isValid && string.IsNullOrWhiteSpace(entity.Password))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请输入密码！";
            }
            if (isValid && entity.Password.Length < BaseSystemInfo.PasswordMiniLength)
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "密码长度须大于" + BaseSystemInfo.PasswordMiniLength + "位";
            }
            if (isValid && string.IsNullOrWhiteSpace(entity.ConfirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            if (isValid && !entity.Password.Equals(entity.ConfirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            //邮箱
            if (isValid && !string.IsNullOrWhiteSpace(entity.Email) && !ValidateUtil.IsEmail(entity.Email))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：邮箱";
                baseResult.StatusMessage = "请输入正确的电子邮箱！";
            }

            if (isValid)
            {
                //判断手机是否被注册过（与落库用户名保持一致）
                var entityUser = new BaseUserManager(BaseSystemInfo.UserInfo).GetEntityByUserName(entity.Mobile);
                if (entityUser != null)
                {
                    isValid = false;
                    baseResult.StatusCode = "参数错误：手机";
                    baseResult.StatusMessage = "您填写的手机号已经提交过申请！";
                }
            }

            if (isValid)
            {
                var status = Status.Ok;

                var entityCompany = new BaseOrganizationEntity()
                {
                    Code = "",
                    Name = entity.CompanyName,
                    CategoryCode = "Company"
                };

                var companyId = new BaseOrganizationManager(BaseSystemInfo.UserInfo).UniqueAdd(entityCompany, out status);
                if (!companyId.IsNullOrEmpty())
                {
                    var entitySubCompany = new BaseOrganizationEntity()
                    {
                        ParentId = companyId.ToInt(),
                        Code = "",
                        Name = "总部",
                        CategoryCode = "SubCompany"
                    };
                    var subCompanyId = new BaseOrganizationManager(BaseSystemInfo.UserInfo).UniqueAdd(entitySubCompany, out status);
                    if (!subCompanyId.IsNullOrEmpty())
                    {
                        var userEntity = new BaseUserEntity
                        {
                            UserFrom = entity.UserFrom,
                            //用户名
                            UserName = entity.Mobile,
                            //真实姓名
                            RealName = entity.RealName,
                            //公司编号
                            CompanyId = companyId.ToInt(),
                            //公司名称
                            CompanyName = entity.CompanyName,
                            //子公司编号
                            SubCompanyId = subCompanyId.ToInt(),
                            //子公司编号
                            SubCompanyName = "总部",
                            //省份
                            Province = entity.Province,
                            //城市
                            City = entity.City,
                            //地区
                            District = entity.District,
                            //职位
                            Title = entity.Title,
                            //备注与描述
                            Description = entity.Description

                        };
                        var userLogonEntity = new BaseUserLogonEntity
                        {
                            //用户密码
                            UserPassword = entity.Password,
                            AllowStartTime = DateTime.Now,
                            AllowEndTime = DateTime.Now.AddYears(50),
                            //可以并发
                            ConcurrentUser = 1
                        };
                        var userContactEntity = new BaseUserContactEntity
                        {
                            Email = entity.Email,
                            Mobile = entity.Mobile,
                            Telephone = entity.Telephone
                        };


                        var statusMessage = string.Empty;
                        var userManager = new BaseUserManager(BaseSystemInfo.UserInfo);
                        var userId = userManager.AddUser(userEntity, userLogonEntity);
                        status = userManager.Status;
                        statusMessage = userManager.GetStateMessage();
                        if (!userId.IsNullOrEmpty() && status == Status.OkAdd)
                        {
                            userContactEntity.UserId = userId.ToInt();
                            var userContactManager = new BaseUserContactManager(BaseSystemInfo.UserInfo);
                            userContactEntity.CompanyId = companyId.ToInt();
                            userContactManager.Add(userContactEntity);
                        }

                        if (status == Status.OkAdd)
                        {
                            //获取当前系统的相关角色
                            //默认设置盘点管理员的角色
                            //string[] roleIds = {"1"};
                            ////分配角色
                            //userManager.AddToRole(BaseSystemInfo.SystemCode, new string[] {userId}, roleIds);

                            //获取或创建当前用户的的系统设置
                            //new SystemSettingManager(userInfo).GetSystemSetting();

                            //发送邮件，写入数据库
                            var messageQueueEntity = new BaseMessageQueueEntity();
                            var mailTo = userContactEntity.Email;
                            var mailSubject = "新用户注册信，来自" + BaseSystemInfo.SoftFullName;
                            var mailBody = "尊敬的<b>" + userEntity.RealName + "</b>：<br>您于" + DateTime.Now + "，使用手机号：" +
                                           userContactEntity.Mobile + " 提交了新用户注册申请，我们会尽快审核您的申请，并为您开通试用服务。" +
                                           Environment.NewLine
                                           + "<br><br>" + Environment.NewLine + BaseSystemInfo.SoftFullName +
                                           "<br>运营团队";
                            messageQueueEntity.Source = BaseSystemInfo.ApplicationId;
                            messageQueueEntity.Recipient = mailTo;
                            messageQueueEntity.Subject = mailSubject;
                            messageQueueEntity.Body = mailBody;
                            messageQueueEntity.SortCode = 1;
                            new BaseMessageQueueManager(BaseSystemInfo.UserInfo).Add(messageQueueEntity);
                            messageQueueEntity = new BaseMessageQueueEntity
                            {
                                Source = BaseSystemInfo.ApplicationId,
                                Recipient = BaseSystemInfo.MailBcc,
                                Subject = BaseSystemInfo.SoftFullName + "有新注册用户：" + entity.Mobile,
                                Body = "新用户请及时联系：" + entity.Mobile + " " + Environment.NewLine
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
            }

            var jsonResult = new JsonResult<BaseUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = null
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region LoginByUserNameOnly登录

        /// <summary>
        /// 仅使用：用户名登录（Winform）
        /// </summary>
        /// <param name="systemCode">系统编码</param>
        /// <param name="userName">用户名</param>
        /// <remarks>返回登录结果：仅用于LDAP集成登录或其它特殊用途</remarks>
        /// <returns></returns>
        [HttpPost]
        [ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseUserInfo>))]
        [AllowAnonymous]
        public HttpResponseMessage LoginByUserNameOnly(string systemCode, string userName)
        {
            var userLogonResult = new UserLogonResult();
            var baseResult = new BaseResult();
            var isValid = true;

            // 安全门禁：默认禁用无密码登录；必须显式开启配置并携带正确的 appKey/appSecret
            var allowUserNameOnlyLogin = DataUtil.ToBoolean(ConfigurationUtil.AppSettings("AllowUserNameOnlyLogin", false), false);
            if (!allowUserNameOnlyLogin
                || !string.Equals(ApiContext.Current.AppKey, BaseSystemInfo.AppKey, StringComparison.Ordinal)
                || !string.Equals(ApiContext.Current.AppSecret, BaseSystemInfo.AppSecret, StringComparison.Ordinal))
            {
                baseResult.Status = false;
                baseResult.StatusCode = Status.AccessDeny.ToString();
                baseResult.StatusMessage = allowUserNameOnlyLogin ? "appKey 或 appSecret 参数错误！" : "未开启仅用户名登录！";
                var deniedResult = new JsonResult<BaseUserInfo>
                {
                    Result = baseResult.Result,
                    RecordCount = baseResult.RecordCount,
                    Status = baseResult.Status,
                    StatusCode = baseResult.StatusCode,
                    StatusMessage = baseResult.StatusMessage,
                    Data = null
                };
                return Request.CreateResponse(HttpStatusCode.OK, deniedResult);
            }
            // 频率限制与审计日志：防止 appKey/appSecret 有效时被高频调用
            var userNameOnlyIp = Utils.GetIp();
            if (!RateLimiter.IsAllowed("login-by-username-only:ip:" + userNameOnlyIp, 60, TimeSpan.FromMinutes(15), out var uhRetryAfter))
            {
                LogUtil.WriteLog("LoginByUserNameOnly 触发频率限制 ip=" + userNameOnlyIp + ", userName=" + userName, "LoginByUserNameOnly");
                var limitedResult = new JsonResult<BaseUserInfo>
                {
                    Status = false,
                    StatusCode = "请求过于频繁",
                    StatusMessage = "请求过于频繁，请 " + GetWaitMinutes(uhRetryAfter) + " 分钟后再试！"
                };
                return Request.CreateResponse(HttpStatusCode.OK, limitedResult);
            }

            var userInfo = ApiContext.GetUserInfo();
            if (!userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.Status = true;
                baseResult.StatusCode = Status.UserOnline.ToString();
                baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }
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

            if (isValid && !userInfo.UserName.Equals(userName))
            {
                userLogonResult = new BaseUserManager(new BaseUserInfo()).LogonByUserNameOnly(systemCode, userInfo, userName);
                if (userLogonResult != null)
                {
                    userInfo = userLogonResult.UserInfo;
                    if (userInfo != null)
                    {
                        baseResult.Status = true;
                    }
                    baseResult.StatusCode = userLogonResult.StatusCode;
                    baseResult.StatusMessage = userLogonResult.StatusMessage;
                }
            }

            var jsonResult = new JsonResult<BaseUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = userInfo
            };
            LogUtil.WriteLog("LoginByUserNameOnly ip=" + userNameOnlyIp + ", systemCode=" + systemCode + ", userName=" + userName + ", success=" + (userInfo != null && baseResult.Status), "LoginByUserNameOnly");

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region LoginLdap登录

        /// <summary>
        /// 使用LDAP域用户名和密码登录
        /// </summary>
        /// <param name="userName">用户名</param>
        /// <param name="password">密码</param>
        /// <param name="systemCode">系统编码</param>
        /// <remarks>返回登录结果</remarks>
        /// <returns></returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseUserInfo>))]
        [AllowAnonymous]
        [MonitorContentIgnored]
        public HttpResponseMessage LoginLdap(string userName, string password, string systemCode = "Base")
        {
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (!userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.Status = true;
                baseResult.StatusCode = Status.UserOnline.ToString();
                baseResult.StatusMessage = Status.UserOnline.ToDescription();
            }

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
            if (string.IsNullOrWhiteSpace(password))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：password";
                baseResult.StatusMessage = "请提供登录密码";
            }
            var clientIp = Utils.GetIp();
            string failKey = null;
            if (isValid)
            {
                if (!RateLimiter.IsAllowed("loginldap:ip:" + clientIp, UserLoginIpMaxAttempts, UserLoginIpWindow, out var ipRetryAfter))
                {
                    isValid = false;
                    baseResult.StatusCode = "请求过于频繁";
                    baseResult.StatusMessage = "登录尝试过于频繁，请 " + GetWaitMinutes(ipRetryAfter) + " 分钟后再试！";
                    LogUtil.WriteLog("LoginLdap 触发频率限制 ip=" + clientIp + ", userName=" + userName, "LoginLdap");
                }
                else
                {
                    failKey = "loginldap:fail:" + userName.Trim().ToLowerInvariant() + ":" + clientIp;
                    if (RateLimiter.IsBlocked(failKey, UserLoginMaxFailCount, UserLoginFailWindow, out var lockRetryAfter))
                    {
                        isValid = false;
                        baseResult.StatusCode = "登录失败次数过多";
                        baseResult.StatusMessage = "登录失败次数过多，请 " + GetWaitMinutes(lockRetryAfter) + " 分钟后再试！";
                        LogUtil.WriteLog("LoginLdap 登录失败次数过多已临时锁定 ip=" + clientIp + ", userName=" + userName, "LoginLdap");
                    }
                }
            }
            if (isValid && !userInfo.UserName.Equals(userName))
            {
                //BaseUserInfo userInfo = null;
                //userLogonResult = new BaseUserManager(userInfo).LogonByUserName(userName, password, string.Empty, false, systemCode, null, null, null, true, false);

                var status = Status.Ok;
                var statusMessage = string.Empty;
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                //登录验证
                var openId = WebUtil.GetOpenId();
                userInfo = WebUtil.LogonByLdap(BaseSystemInfo.LdapDomain, BaseSystemInfo.LdapPath, systemCode, userName, password, openId, permissionCode, true, false, out status, out statusMessage);
                if (userInfo != null)
                {
                    RateLimiter.ClearFailure(failKey, UserLoginFailWindow);
                    baseResult.Status = true;
                }
                else
                {
                    var failCount = RateLimiter.RecordFailure(failKey, UserLoginFailWindow);
                    LogUtil.WriteLog("LoginLdap 登录失败 ip=" + clientIp + ", userName=" + userName + ", status=" + status + ", message=" + statusMessage + ", failCount=" + failCount, "LoginLdap");
                }
                baseResult.StatusCode = status.ToString();
                baseResult.StatusMessage = statusMessage;
            }

            var jsonResult = new JsonResult<BaseUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = userInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Login登录

        /// <summary>
        /// 使用：用户名和密码登录
        /// </summary>
        /// <param name="userName">用户名</param>
        /// <param name="password">密码</param>
        /// <param name="systemCode">系统编码(默认为Base，非必填)</param>
        /// <remarks>返回登录结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseUserInfo>))]
        [AllowAnonymous]
        [MonitorContentIgnored]
        public HttpResponseMessage Login(string userName, string password, string systemCode = "Base")
        {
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
            string failKey = null;
            if (isValid)
            {
                if (!RateLimiter.IsAllowed("login:ip:" + clientIp, UserLoginIpMaxAttempts, UserLoginIpWindow, out var ipRetryAfter))
                {
                    isValid = false;
                    baseResult.StatusCode = "请求过于频繁";
                    baseResult.StatusMessage = "登录尝试过于频繁，请 " + GetWaitMinutes(ipRetryAfter) + " 分钟后再试！";
                    LogUtil.WriteLog("Login 触发频率限制 ip=" + clientIp + ", userName=" + userName, "Login");
                }
                else
                {
                    failKey = "login:fail:" + userName.Trim().ToLowerInvariant() + ":" + clientIp;
                    if (RateLimiter.IsBlocked(failKey, UserLoginMaxFailCount, UserLoginFailWindow, out var lockRetryAfter))
                    {
                        isValid = false;
                        baseResult.StatusCode = "登录失败次数过多";
                        baseResult.StatusMessage = "登录失败次数过多，请 " + GetWaitMinutes(lockRetryAfter) + " 分钟后再试！";
                        LogUtil.WriteLog("Login 登录失败次数过多已临时锁定 ip=" + clientIp + ", userName=" + userName, "Login");
                    }
                }
            }

            if (isValid)
            {
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                userInfo = WebUtil.Logon(userName, password, string.Empty, permissionCode, Utils.GetIp(), systemCode, true, false, true, out var statusCode, out var statusMessage);
                if (userInfo != null)
                {
                    RateLimiter.ClearFailure(failKey, UserLoginFailWindow);
                    //获取或创建当前用户的的系统设置
                    //new SystemSettingManager(userInfo).GetSystemSetting();
                    //登录时，需要把用户的操作权限，用户模块权限重新获取，提高程序的运行效率
                    WebUtil.GetUserPermissionList(userInfo, userInfo.Id, systemCode);

                    baseResult.Status = true;
                }
                else
                {
                    var failCount = RateLimiter.RecordFailure(failKey, UserLoginFailWindow);
                    LogUtil.WriteLog("Login 登录失败 ip=" + clientIp + ", userName=" + userName + ", status=" + statusCode + ", message=" + statusMessage + ", failCount=" + failCount, "Login");
                }
                baseResult.StatusCode = statusCode.ToString();
                baseResult.StatusMessage = statusMessage;
            }

            var jsonResult = new JsonResult<BaseUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = userInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion        

        #region UserInfo用户信息

        /// <summary>
        /// 获取当前用户信息
        /// </summary>
        /// <remarks>返回修改结果</remarks>
        /// <returns></returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseUserInfo>))]
        public HttpResponseMessage UserInfo()
        {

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

            if (isValid)
            {
                var entityUser = new BaseUserManager().GetEntity(userInfo.Id);
                if (entityUser != null)
                {
                    var entityUserLogon = new BaseUserLogonManager().GetEntityByUserId(userInfo.Id);
                    userInfo = new BaseUserManager().ConvertToUserInfo(entityUser, entityUserLogon);
                }

                baseResult.Status = true;
                baseResult.StatusCode = Status.Ok.ToString();
                baseResult.StatusMessage = Status.Ok.ToDescription();
            }

            var jsonResult = new JsonResult<BaseUserInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = userInfo
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Info用户信息

        /// <summary>
        /// 获取当前用户基本信息
        /// </summary>
        /// <remarks>返回修改结果</remarks>
        /// <returns></returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<ViewBaseUserEntity>))]
        public HttpResponseMessage Info()
        {

            ViewBaseUserEntity entity = null;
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

            if (isValid)
            {
                entity = new BaseUserManager().GetViewEntity(userInfo.Id);
                if (entity != null)
                {
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else
                {
                    baseResult.StatusCode = Status.NotFound.ToString();
                    baseResult.StatusMessage = Status.NotFound.ToDescription();
                }
            }

            var jsonResult = new JsonResult<ViewBaseUserEntity>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = entity
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region UserContact用户联系方式

        /// <summary>
        /// 获取当前用户联系方式
        /// </summary>
        /// <remarks>返回修改结果</remarks>
        /// <returns></returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseUserContactEntity>))]
        public HttpResponseMessage UserContact()
        {
            BaseUserContactEntity entity = null;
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

            if (isValid)
            {
                var entityUserContact = new BaseUserContactManager(userInfo).GetEntityByUserId(userInfo.Id);
                if (entityUserContact != null)
                {
                    //entity = new UserContactEntity(entityUserContact, entityUser);
                    entity = entityUserContact;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else
                {
                    entityUserContact = new BaseUserContactEntity
                    {
                        UserId = userInfo.Id.ToInt(),
                        CompanyId = userInfo.CompanyId.ToInt()
                    };
                    var userContactManager = new BaseUserContactManager(userInfo);
                    //自动增加一个联系人信息
                    if (!userContactManager.Add(entityUserContact).IsNullOrEmpty())
                    {
                        entity = new BaseUserContactManager(userInfo).GetEntityByUserId(userInfo.Id);

                        if (entity != null)
                        {
                            baseResult.Status = true;
                            baseResult.StatusCode = Status.Ok.ToString();
                            baseResult.StatusMessage = Status.Ok.ToDescription();
                        }
                        else
                        {
                            baseResult.StatusCode = Status.NotFound.ToString();
                            baseResult.StatusMessage = Status.NotFound.ToDescription();
                        }

                    }
                    else
                    {
                        baseResult.Status = false;
                        baseResult.StatusCode = Status.NotFound.ToString();
                        baseResult.StatusMessage = Status.NotFound.ToDescription();
                    }
                }
            }

            var jsonResult = new JsonResult<BaseUserContactEntity>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = entity
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region LogonLogList获取登录日志清单

        /// <summary>
        /// 获取登录日志清单
        /// </summary>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="result">登录结果</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>登录日志表清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<BaseLogonLogEntity>>))]
        public HttpResponseMessage LogonLogList(string systemCode = null, string startTime = null, string endTime = null, string result = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            var list = new List<BaseLogonLogEntity>();
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }

            var paging = BaseUtil.GetPaging(pageNo: pageNo, pageSize: pageSize, sortExpression: sortExpression, sortDirection: sortDirection);

            if (isValid && !startTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(startTime))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：startTime";
                baseResult.StatusMessage = "请提供合法的开始时间";
            }
            if (isValid && !endTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(endTime))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：endTime";
                baseResult.StatusMessage = "请提供合法的结束时间";
            }

            if (isValid)
            {
                try
                {
                    list = new BaseLogonLogManager(userInfo).GetDataTableByPage(string.Empty, string.Empty,
                        string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: false, showDeleted: false, userName: userInfo.UserName, result: result).ToList<BaseLogonLogEntity>();

                    baseResult.RecordCount = recordCount;
                    baseResult.PageCount = (int)Math.Ceiling((double)recordCount / paging.PageSize);
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                catch (Exception ex)
                {
                    LogUtil.WriteException(ex);
                }
            }

            var jsonResult = new JsonResult<List<BaseLogonLogEntity>>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                PageCount = baseResult.PageCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = list
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Permission权限

        /// <summary>
        /// 获取当前用户权限
        /// </summary>
        /// <remarks>返回菜单和操作权限</remarks>
        /// <returns></returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<UserPermissions>))]
        public HttpResponseMessage Permission()
        {
            var baseResult = new BaseResult();
            var isValid = true;
            var userPermissions = new UserPermissions();
            //判断是否登录
            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //Get Parameter

            if (isValid)
            {
                var userModuleList = WebUtil.GetUserPermissionList(userInfo, userInfo.Id);
                var menuList = userModuleList.Where(entity => entity.IsMenu == 1 && entity.Deleted == 0 && entity.Enabled == 1).OrderBy(entity => entity.ParentId).ThenBy(entity => entity.Code);
                if (menuList != null)
                {
                    foreach (var entity in menuList)
                    {
                        userPermissions.Menu.Add(entity.Code);
                    }
                }

                var actionList = userModuleList.Where(entity => entity.IsMenu == 0 && entity.Deleted == 0 && entity.Enabled == 1).OrderBy(entity => entity.Code);
                if (actionList != null)
                {
                    foreach (var entity in actionList)
                    {
                        userPermissions.Action.Add(entity.Code);
                    }
                }
                baseResult.Status = true;
                baseResult.StatusCode = Status.Ok.ToString();
                baseResult.StatusMessage = Status.Ok.ToDescription();
            }

            var jsonResult = new JsonResult<UserPermissions>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = userPermissions
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Parameter参数

        /// <summary>
        /// 获取当前用户的参数
        /// </summary>
        /// <remarks>返回用户参数数据</remarks>
        /// <returns></returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<KeyValuePair<string, string>>>))]
        public HttpResponseMessage Parameter()
        {
            var baseResult = new BaseResult();
            var isValid = true;
            var userParameter = new List<KeyValuePair<string, string>>();
            //判断是否登录
            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //Get Parameter
            if (isValid)
            {
                userParameter = new BaseParameterManager(userInfo).GetUserParameterList();
                baseResult.Status = true;
                baseResult.StatusCode = Status.Ok.ToString();
                baseResult.StatusMessage = Status.Ok.ToDescription();
            }

            var jsonResult = new JsonResult<List<KeyValuePair<string, string>>>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = userParameter
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ChangeUserParameter修改用户参数（没有就新增）

        /// <summary>
        /// 修改用户参数（没有就新增）
        /// </summary>
        /// <param name="key">键名</param>
        /// <param name="value">键值</param>
        /// <remarks>返回修改结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage ChangeUserParameter(string key, string value)
        {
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

            if (isValid && key.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请提供键名";
            }
            if (isValid && (key.Length > 128 || !System.Text.RegularExpressions.Regex.IsMatch(key, @"^[A-Za-z0-9_.{}]+$")))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "键名格式不合法（仅允许字母、数字、点、下划线、花括号且不超过128位）";
            }

            if (isValid && value.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请提供键值";
            }
            if (isValid)
            {
                if (new BaseParameterManager(userInfo).SetParameter("User", userInfo.Id, key, value) > 0)
                {
                    //同步清除与 WebForms WebParameterCache 相同键的用户参数缓存，避免改后仍读旧值
                    CacheUtil.Remove("PageParameter:" + userInfo.Id + ":" + key, false);
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "修改成功";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "修改失败";
                }
            }

            var jsonResult = new JsonResult<string>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = string.Empty
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ChangePassword修改密码

        /// <summary>
        /// 修改密码
        /// </summary>
        /// <param name="oldPassword">旧密码</param>
        /// <param name="newPassword">新密码</param>
        /// <remarks>返回修改结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage ChangePassword(string oldPassword, string newPassword)
        {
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

            if (isValid && oldPassword.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入旧密码";
            }

            if (isValid && newPassword.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入新密码";
            }
            if (isValid && newPassword.Length < BaseSystemInfo.PasswordMiniLength)
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "密码长度须大于" + BaseSystemInfo.PasswordMiniLength + "位";
            }
            if (isValid)
            {
                var manager = new BaseUserManager(userInfo);
                manager.ChangePassword(userInfo.Id, oldPassword, newPassword);
                if (manager.Status == Status.ChangePasswordOk)
                {
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "修改成功";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "修改失败";
                }
            }

            var jsonResult = new JsonResult<bool>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = baseResult.Status
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region ChangeUserInfo修改用户信息

        /// <summary>
        /// 修改用户信息
        /// </summary>
        /// <param name="realName">真实姓名</param>
        /// <param name="nickName">昵称</param>
        /// <param name="code">编码</param>
        /// <param name="employeeNumber">工号</param>
        /// <param name="gender">性别（男,女）</param>
        /// <param name="birthday">生日（2019-11-11格式）</param>
        /// <param name="title">职位</param>
        /// <param name="duty">岗位</param>
        /// <param name="signature">个性签名</param>
        /// <param name="description">描述</param>
        /// <param name="country">国家</param>
        /// <param name="state">州</param>
        /// <param name="province">省份</param>
        /// <param name="city">城市</param>
        /// <param name="district">区域</param>
        /// <param name="homeAddress">家庭地址</param>
        /// <param name="emergencyContact">紧急联系人</param>
        /// <param name="emergencyMobile">紧急联系手机</param>
        /// <param name="emergencyTelephone">紧急联系电话</param>
        /// <param name="mobile">手机</param>
        /// <param name="shortNumber">短号</param>
        /// <param name="telephone">电话</param>
        /// <param name="extension">分机</param>
        /// <param name="email">邮箱</param>
        /// <param name="qq">QQ</param>
        /// <param name="weChat">微信</param>
        /// <remarks>返回修改结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage ChangeUserInfo(string realName, string nickName = null, string code = null, string employeeNumber = null, string gender = null, string birthday = null, string title = null, string duty = null, string signature = null, string description = null, string country = null, string state = null, string province = null, string city = null, string district = null, string homeAddress = null, string emergencyContact = null, string emergencyMobile = null, string emergencyTelephone = null, string mobile = null, string shortNumber = null, string telephone = null, string extension = null, string email = null, string qq = null, string weChat = null)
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

            if (isValid && realName.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入真实姓名";
            }

            //if (isValid && code.IsNullOrEmpty())
            //{
            //    isValid = false;
            //    baseResult.StatusCode = "Validation Failed";
            //    baseResult.StatusMessage = "请提供工号";
            //}

            if (isValid && !mobile.IsNullOrEmpty() && !ValidateUtil.IsMobile(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的手机号码";
            }

            if (isValid && !birthday.IsNullOrEmpty() && !ValidateUtil.IsDateTime(birthday))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的生日";
            }

            if (isValid && !email.IsNullOrEmpty() && !ValidateUtil.IsEmail(email))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的邮箱";
            }

            if (isValid)
            {
                //更新用户基本信息
                var manager = new BaseUserManager(userInfo);
                var userEntity = manager.GetEntity(userInfo.Id);
                if (userEntity != null)
                {
                    if (!realName.IsNullOrEmpty())
                    {
                        userEntity.RealName = realName;
                    }
                    if (!nickName.IsNullOrEmpty())
                    {
                        userEntity.NickName = nickName;
                    }
                    if (!code.IsNullOrEmpty())
                    {
                        userEntity.Code = code;
                    }
                    if (!employeeNumber.IsNullOrEmpty())
                    {
                        userEntity.EmployeeNumber = employeeNumber;
                    }
                    if (!title.IsNullOrEmpty())
                    {
                        userEntity.Title = title;
                    }
                    if (!duty.IsNullOrEmpty())
                    {
                        userEntity.Duty = duty;
                    }

                    //userEntity.CompanyId = companyId;
                    //if (ValidateUtil.IsInt(companyId))
                    //{
                    //    var entityCompany = new BaseOrganizationManager(userInfo).GetEntity(companyId);
                    //    if (entityCompany != null) userEntity.CompanyName = entityCompany.Name;
                    //}
                    //userEntity.SubCompanyId = subCompanyId;
                    //userEntity.DepartmentId = departmentId;
                    //userEntity.SubDepartmentId = subDepartmentId;

                    //userEntity.WorkgroupId = workgroupId;
                    if (!gender.IsNullOrEmpty())
                    {
                        userEntity.Gender = gender;
                    }

                    if (!birthday.IsNullOrEmpty())
                    {
                        userEntity.Birthday = birthday.ToDateTime();
                    }

                    if (!country.IsNullOrEmpty())
                    {
                        userEntity.Country = country;
                    }

                    if (!state.IsNullOrEmpty())
                    {
                        userEntity.State = state;
                    }

                    if (!province.IsNullOrEmpty())
                    {
                        userEntity.Province = province;
                    }

                    if (!city.IsNullOrEmpty())
                    {
                        userEntity.City = city;
                    }

                    if (!district.IsNullOrEmpty())
                    {
                        userEntity.District = district;
                    }

                    if (!homeAddress.IsNullOrEmpty())
                    {
                        userEntity.HomeAddress = homeAddress;
                    }
                    if (!signature.IsNullOrEmpty())
                    {
                        userEntity.Signature = signature;
                    }
                    if (!description.IsNullOrEmpty())
                    {
                        userEntity.Description = description;
                    }

                    result = manager.UpdateEntity(userEntity);
                }

                //更新联系信息
                var userContactManager = new BaseUserContactManager(userInfo);
                var userContactEntity = userContactManager.GetEntityByUserId(userInfo.Id);
                if (userContactEntity != null)
                {
                    if (!mobile.IsNullOrEmpty())
                    {
                        userContactEntity.Mobile = mobile;
                    }

                    if (!telephone.IsNullOrEmpty())
                    {
                        userContactEntity.Telephone = telephone;
                    }

                    if (!email.IsNullOrEmpty())
                    {
                        userContactEntity.Email = email;
                    }

                    if (!qq.IsNullOrEmpty())
                    {
                        userContactEntity.Qq = qq;
                    }

                    if (!weChat.IsNullOrEmpty())
                    {
                        userContactEntity.WeChat = weChat;
                    }

                    if (!shortNumber.IsNullOrEmpty())
                    {
                        userContactEntity.ShortNumber = shortNumber;
                    }

                    if (!extension.IsNullOrEmpty())
                    {
                        userContactEntity.Extension = extension;
                    }

                    if (!emergencyContact.IsNullOrEmpty())
                    {
                        userContactEntity.EmergencyContact = emergencyContact;
                    }

                    if (!emergencyMobile.IsNullOrEmpty())
                    {
                        userContactEntity.EmergencyMobile = emergencyMobile;
                    }

                    if (!emergencyTelephone.IsNullOrEmpty())
                    {
                        userContactEntity.EmergencyTelephone = emergencyTelephone;
                    }

                    result = userContactManager.UpdateEntity(userContactEntity);
                }
                else
                {
                    userContactEntity = new BaseUserContactEntity();
                    userContactEntity.UserId = userEntity.Id;

                    if (!mobile.IsNullOrEmpty())
                    {
                        userContactEntity.Mobile = mobile;
                    }

                    if (!telephone.IsNullOrEmpty())
                    {
                        userContactEntity.Telephone = telephone;
                    }

                    if (!email.IsNullOrEmpty())
                    {
                        userContactEntity.Email = email;
                    }

                    if (!qq.IsNullOrEmpty())
                    {
                        userContactEntity.Qq = qq;
                    }

                    if (!weChat.IsNullOrEmpty())
                    {
                        userContactEntity.WeChat = weChat;
                    }

                    if (!shortNumber.IsNullOrEmpty())
                    {
                        userContactEntity.ShortNumber = shortNumber;
                    }

                    if (!extension.IsNullOrEmpty())
                    {
                        userContactEntity.Extension = extension;
                    }

                    if (!emergencyContact.IsNullOrEmpty())
                    {
                        userContactEntity.EmergencyContact = emergencyContact;
                    }

                    if (!emergencyMobile.IsNullOrEmpty())
                    {
                        userContactEntity.EmergencyMobile = emergencyMobile;
                    }

                    if (!emergencyTelephone.IsNullOrEmpty())
                    {
                        userContactEntity.EmergencyTelephone = emergencyTelephone;
                    }

                    result = !userContactManager.Add(userContactEntity).IsNullOrEmpty() ? 1 : 0;
                }

                if (result == 1)
                {
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "修改成功";

                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "修改失败";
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

        #region ChangeEmail修改邮箱

        /// <summary>
        /// 修改邮箱
        /// </summary>
        /// <param name="email">邮箱</param>
        /// <param name="captcha">邮箱验证码</param>
        /// <remarks>返回修改结果</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage ChangeEmail(string email, string captcha)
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
                baseResult.StatusMessage = "请输入邮箱";
            }
            if (isValid && !email.IsNullOrEmpty() && !ValidateUtil.IsEmail(email))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的邮箱";
            }
            if (isValid && captcha.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入验证码";
            }
            if (isValid && !VerificationCodeManager.Verify(VerificationCodeManager.SceneChangeEmail, email, captcha))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "验证码错误或已过期";
            }

            if (isValid)
            {
                //更新联系信息
                var userContactManager = new BaseUserContactManager(userInfo);
                var userContactEntity = userContactManager.GetEntityByUserId(userInfo.Id);
                if (userContactEntity != null)
                {
                    if (!email.IsNullOrEmpty())
                    {
                        userContactEntity.Email = email;
                        userContactEntity.EmailValidated = 1;
                    }
                    result = userContactManager.UpdateEntity(userContactEntity);
                }

                if (result == 1)
                {
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "修改成功";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "修改失败";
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

        #region ChangeMobile修改手机号码

        /// <summary>
        /// 修改手机号码
        /// </summary>
        /// <param name="mobile">手机号码</param>
        /// <param name="captcha">手机验证码</param>
        /// <remarks>返回修改结果</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage ChangeMobile(string mobile, string captcha)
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
            if (isValid && !mobile.IsNullOrEmpty() && !ValidateUtil.IsMobile(mobile))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入正确的手机号码";
            }
            if (isValid && captcha.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "请输入验证码";
            }
            if (isValid && !VerificationCodeManager.Verify(VerificationCodeManager.SceneChangeMobile, mobile, captcha))
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "验证码错误或已过期";
            }

            if (isValid)
            {
                //更新联系信息
                var userContactManager = new BaseUserContactManager(userInfo);
                var userContactEntity = userContactManager.GetEntityByUserId(userInfo.Id);
                if (userContactEntity != null)
                {
                    if (!mobile.IsNullOrEmpty())
                    {
                        userContactEntity.Mobile = mobile;
                        userContactEntity.MobileValidated = 1;
                        userContactEntity.MobileValidatedTime = DateTime.Now;
                    }
                    result = userContactManager.UpdateEntity(userContactEntity);
                }

                if (result == 1)
                {
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = "修改成功";
                }
                else
                {
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "修改失败";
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

        #region WebLogout注销登录（Web，当前登录用户）

        /// <summary>
        /// 注销登录（Web，当前登录用户）
        /// </summary>
        /// <remarks>返回注销登录结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage WebLogout()
        {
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

            if (isValid)
            {
                WebUtil.Logout(false, userInfo);
                baseResult.Status = true;
                baseResult.StatusCode = Status.Ok.ToString();
                baseResult.StatusMessage = "注销成功";

            }

            var jsonResult = new JsonResult<string>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Logout退出登录

        /// <summary>
        /// 注销登录（Winform，安卓，苹果等非H5客户端）
        /// </summary>
        /// <remarks>返回登录结果</remarks>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Logout()
        {
            var baseResult = new BaseResult();
            var isValid = true;
            //从Session和Cookie获取当前用户信息
            var currentUserInfo = WebUtil.GetUserInfo();
            var logoutCurrentUser = false;
            var userInfo = ApiContext.GetUserInfo();

            //判断是否登录（本地非H5客户端如UniApp缓存，本地Cookie，服务器Session全部覆盖）
            //ApiContext.GetUserInfo() 始终返回非空对象，未登录时 Id 为空，不能用 userInfo != null 判断登录态
            var isApiUserLogon = userInfo != null && !userInfo.Id.IsNullOrEmpty();
            var isWebUserLogon = currentUserInfo != null && !currentUserInfo.Id.IsNullOrEmpty();
            if (!isApiUserLogon && !isWebUserLogon)
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            else if (isWebUserLogon && (!isApiUserLogon || !currentUserInfo.Id.Equals(userInfo.Id)))
            {
                logoutCurrentUser = true;
            }

            if (isValid)
            {
                if (logoutCurrentUser)
                {
                    WebUtil.Logout(false, currentUserInfo);
                }
                if (isApiUserLogon)
                {
                    WebUtil.Logout(false, userInfo);
                }
                baseResult.Status = true;
                baseResult.StatusCode = Status.Ok.ToString();
                baseResult.StatusMessage = "注销成功";
            }

            var jsonResult = new JsonResult<string>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region 用户权限自定义类

        /// <summary>
        /// 用户权限
        /// </summary>
        public class UserPermissions
        {
            /// <summary>
            /// 菜单
            /// </summary>
            public List<string> Menu { get; set; } = new List<string>();

            /// <summary>
            /// 操作
            /// </summary>
            public List<string> Action { get; set; } = new List<string>();
        }
        #endregion
    }
}

