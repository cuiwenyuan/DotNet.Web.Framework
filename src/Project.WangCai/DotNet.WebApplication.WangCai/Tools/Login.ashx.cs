using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.SessionState;
using System.Web;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;
using System.Data;
using System.Net;
using System.Configuration;
using System.Runtime.InteropServices;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// 登录处理
    /// </summary>
    public class Login : IHttpHandler, IRequiresSessionState
    {
        //当前用户
        CurrentUserInfo _currentUserInfo = null;

        //在线用户过期清理节流，避免登录高峰每次都全量扫描在线表
        private static readonly object CheckOnlineLock = new object();
        private static DateTime _lastCheckOnlineTime = DateTime.MinValue;
        private const int CheckOnlineIntervalMinutes = 1;

        //登录失败限制：同一用户名+IP 在 15 分钟内最多失败 5 次，同一 IP 15 分钟内最多尝试 60 次
        private const int LoginMaxFailCount = 5;
        private const int LoginMaxAttemptsPerIp = 60;
        private static readonly TimeSpan LoginFailWindow = TimeSpan.FromMinutes(15);
        //“记住我”持久 Cookie 最长有效期（天）
        private const int MaxPersistCookieDays = 30;

        public void ProcessRequest(HttpContext context)
        {
            if (Business.WebUtil.UserIsLogon())
            {
                context.Response.Write(new AshxResult().Fail("您已处于登录状态，请刷新网页。如需登录其它用户，请先退出再尝试重新登录！"));
                return;
            }
            //获取当前用户
            if (HttpContext.Current != null && HttpContext.Current.Session != null)
            {
                _currentUserInfo = (CurrentUserInfo)HttpContext.Current.Session["UserInfo"];
            }
            //取得处事类型
            var action = RequestUtil.GetQueryString("action").ToLower();
            switch (action)
            {
                //Register
                case "register":
                    Register(context);
                    break;
                //Login
                case "userlogin":
                    UserLogin(context);
                    break;
                //LDAPLogin
                case "ldapuserlogin":
                    LdapUserLogin(context);
                    break;
                //ResetPassword
                case "resetpassword":
                    ResetPassword(context);
                    break;
                    //Default
                    //default:
                    //    Default(context);
                    //    break;
            }

        }

        #region Register注册
        private void Register(HttpContext context)
        {
            if (!BaseSystemInfo.AllowUserRegister)
            {
                context.Response.Write(new AshxResult().Fail("系统未开放新用户注册！"));
                return;
            }
            //同一 IP 每小时最多提交 10 次注册申请，降低批量注册与手机号枚举风险
            var clientIp = Utils.GetIp();
            if (!LoginGuard.IsAllowed("register:ip:" + clientIp, 10, TimeSpan.FromHours(1), out var registerRetryAfter))
            {
                LogUtil.WriteLog("Register 触发频率限制 ip=" + clientIp, "Register");
                context.Response.Write(new AshxResult().Fail("提交过于频繁，请 " + LoginGuard.ToWaitMinutes(registerRetryAfter) + " 分钟后再试！"));
                return;
            }

            //先退出一下当前的登录，万一同一个域下部署，本地Cookie会有问题
            Business.WebUtil.Logout(false, _currentUserInfo);

            //验证码
            var verifyCode = RequestUtil.GetString("VerifyCode");
            //申请人真实姓名
            var realName = RequestUtil.GetString("RealName").Trim();
            //用手机号做用户名
            var mobile = RequestUtil.GetString("Mobile").Trim();
            //密码
            var password = RequestUtil.GetString("Password");
            var confirmPassword = RequestUtil.GetString("ConfirmPassword");
            //公司名称
            var companyName = RequestUtil.GetString("CompanyName").Trim();
            var province = RequestUtil.GetString("Province");
            var city = RequestUtil.GetString("City");
            var district = RequestUtil.GetString("District");
            //职务
            var title = RequestUtil.GetString("Title").Trim();
            //电子邮箱
            var email = RequestUtil.GetString("Email");
            //电话
            var telephone = RequestUtil.GetString("Telephone").Trim();
            //说明
            var description = RequestUtil.GetString("Description");

            if (string.IsNullOrWhiteSpace(verifyCode))
            {
                context.Response.Write(new AshxResult().Fail("请输入验证码！"));
                return;
            }
            if (HttpContext.Current != null && HttpContext.Current.Session["VerifyCode"] != null && !HttpContext.Current.Session["VerifyCode"].ToString().IsNullOrEmpty())
            {
                if (!verifyCode.ToUpper().Equals(HttpContext.Current.Session["VerifyCode"].ToString().ToUpper()))
                {
                    context.Response.Write(new AshxResult().Fail("请输入正确的验证码！"));
                    return;
                }
                //验证码一次性使用：此处只校验不立即移除，等全部参数校验通过、真正进入提交环节前再移除，
                //避免其它字段填错时还需要刷新验证码
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("请刷新验证码，并重新输入！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(realName))
            {
                context.Response.Write(new AshxResult().Fail("请输入联系人！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(mobile))
            {
                context.Response.Write(new AshxResult().Fail("请输入手机号！"));
                return;
            }
            if (!ValidateUtil.IsMobile(mobile))
            {
                context.Response.Write(new AshxResult().Fail("请输入正确的手机号！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(password))
            {
                context.Response.Write(new AshxResult().Fail("请输入密码！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(confirmPassword))
            {
                context.Response.Write(new AshxResult().Fail("请再次输入新密码！"));
                return;
            }
            if (!password.Equals(confirmPassword))
            {
                context.Response.Write(new AshxResult().Fail("两次输入的密码不一致！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(companyName))
            {
                context.Response.Write(new AshxResult().Fail("请输入公司名称！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(province))
            {
                context.Response.Write(new AshxResult().Fail("请选择省份！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(city))
            {
                context.Response.Write(new AshxResult().Fail("请选择城市！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(district))
            {
                context.Response.Write(new AshxResult().Fail("请选择地区！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(title))
            {
                context.Response.Write(new AshxResult().Fail("请输入职务！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(email))
            {
                context.Response.Write(new AshxResult().Fail("请输入电子邮箱！"));
                return;
            }
            if (!ValidateUtil.IsEmail(email))
            {
                context.Response.Write(new AshxResult().Fail("请输入正确的电子邮箱！"));
                return;
            }

            //所有参数校验通过，验证码一次性使用，进入提交环节前移除，防止被重放
            HttpContext.Current.Session.Remove("VerifyCode");

            var entityCompany = new BaseOrganizationEntity()
            {
                Code = "",
                Name = companyName,
                CategoryCode = "Company"
            };

            var status = Status.Ok;
            var statusMessage = string.Empty;

            //此处因为_currentUserInfo为null，故用BaseSystemInfo.UserInfo
            var userManager = new BaseUserManager(BaseSystemInfo.UserInfo);

            var entity = userManager.GetEntityByUserName(mobile);
            if (entity != null)
            {
                //不直接提示“手机号已提交过申请”，避免该提示被用于枚举已注册手机号；
                //返回与提交成功一致的提示，仅记录服务端日志便于核查
                LogUtil.WriteLog("Register 手机号重复提交 ip=" + clientIp + ", mobile=" + MaskMobile(mobile), "Register");
                context.Response.Write(new AshxResult().Success("注册申请已提交，请耐心等待审核！如该手机号此前已提交过申请，无需重复提交。"));
                return;
            }

            //此处因为_currentUserInfo为null，故用BaseSystemInfo.UserInfo
            var organizationManager = new BaseOrganizationManager(BaseSystemInfo.UserInfo);
            var companyId = organizationManager.UniqueAdd(entityCompany, out status);

            if (!companyId.IsNullOrEmpty())
            {
                var entitySubCompany = new BaseOrganizationEntity()
                {
                    ParentId = companyId.ToInt(),
                    Code = "",
                    Name = "总部",
                    CategoryCode = "SubCompany"
                };
                var subCompanyId = organizationManager.UniqueAdd(entitySubCompany, out status);
                if (!subCompanyId.IsNullOrEmpty())
                {
                    var userEntity = new BaseUserEntity
                    {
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
                        //试用天数可通过 appSettings:RegisterTrialDays 配置（默认 30 天）
                        AllowEndTime = DateTime.Now.AddDays(GetRegisterTrialDays()),
                        //可以并发
                        //ConcurrentUser = 1
                    };
                    var userContactEntity = new BaseUserContactEntity
                    {
                        Email = email.Trim(),
                        Mobile = mobile,
                        Telephone = telephone
                    };
                    var userId = userManager.AddUser(userEntity, userLogonEntity);
                    status = userManager.Status;
                    statusMessage = userManager.GetStateMessage();
                    if (!userId.IsNullOrEmpty() && status == Status.OkAdd && userContactEntity != null)
                    {
                        userContactEntity.UserId = userId.ToInt();
                        var userContactManager = new BaseUserContactManager(BaseSystemInfo.UserInfo);
                        userContactEntity.CompanyId = companyId.ToInt();
                        userContactManager.Add(userContactEntity);
                    }
                    if (status == Status.OkAdd)
                    {
                        //获取当前系统的相关角色
                        //默认角色编号可通过 appSettings:RegisterDefaultRoleIds 配置（逗号分隔，默认 49）
                        var roleIds = GetRegisterRoleIds();
                        //分配角色
                        if (roleIds.Length > 0)
                        {
                            userManager.AddToRole(BaseSystemInfo.SystemCode, new string[] { userId }, roleIds);
                        }
                        //发送邮件，写入数据库
                        var messageQueueEntity = new BaseMessageQueueEntity();
                        var mailTo = userContactEntity.Email;
                        var mailSubject = "新用户注册信，来自" + BaseSystemInfo.SoftFullName;
                        var mailBody = "尊敬的<b>" + userEntity.RealName + "</b>：<br>您于" + DateTime.Now + "，使用手机号：" + userContactEntity.Mobile + " 提交了新用户注册申请，我们会尽快审核您的申请，并为您开通试用服务。" + Environment.NewLine
                                          + "<br><br>" + Environment.NewLine + BaseSystemInfo.SoftFullName + "<br>运营团队";
                        messageQueueEntity.Source = BaseSystemInfo.ApplicationId;
                        messageQueueEntity.Recipient = mailTo;
                        messageQueueEntity.Subject = mailSubject;
                        messageQueueEntity.Body = mailBody;
                        messageQueueEntity.SortCode = 1;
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

                        context.Response.Write(new AshxResult().Success("注册成功，请查收邮件并等待审核！"));
                        return;
                    }
                    else
                    {
                        context.Response.Write(new AshxResult().Fail("注册失败：" + statusMessage + "，请重试！"));
                        return;
                    }
                }
            }

            if (status == Status.ErrorNameExist)
            {
                context.Response.Write(new AshxResult().Fail("公司名称已存在！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("提交保存出错：" + status + statusMessage + "，请重试!"));
            }


        }
        #endregion

        #region UserLogin
        private void UserLogin(HttpContext context)
        {
            //先退出一下当前的登录，万一同一个域下部署，本地Cookie会有问题
            Business.WebUtil.Logout(false, _currentUserInfo);

            //Get Parameters
            var returnUrl = RequestUtil.GetString("returnUrl");
            var userName = RequestUtil.GetString("userName");
            var password = RequestUtil.GetString("password");
            var persistCookie = RequestUtil.GetString("persistCookie");
            var isPersistCookie = false;
            if (userName.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("请输入用户名！"));
                return;
            }
            if (password.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("请输入登录密码！"));
                return;
            }
            if (!persistCookie.IsNullOrEmpty())
            {
                bool.TryParse(RequestUtil.GetString("persistCookie"), out isPersistCookie);
            }
            //失败次数限制与频率限制，防止撞库
            var clientIp = Utils.GetIp();
            if (!LoginGuard.IsAllowed("login:ip:" + clientIp, LoginMaxAttemptsPerIp, LoginFailWindow, out var ipRetryAfter))
            {
                LogUtil.WriteLog("UserLogin 触发频率限制 ip=" + clientIp + ", userName=" + userName, "Login");
                context.Response.Write(new AshxResult().Fail("登录尝试过于频繁，请 " + LoginGuard.ToWaitMinutes(ipRetryAfter) + " 分钟后再试！"));
                return;
            }
            var failKey = "login:user:" + userName.Trim().ToLowerInvariant() + ":" + clientIp;
            if (LoginGuard.IsLocked(failKey, LoginMaxFailCount, LoginFailWindow, out var lockRetryAfter))
            {
                LogUtil.WriteLog("UserLogin 登录失败次数过多已临时锁定 ip=" + clientIp + ", userName=" + userName, "Login");
                context.Response.Write(new AshxResult().Fail("登录失败次数过多，请 " + LoginGuard.ToWaitMinutes(lockRetryAfter) + " 分钟后再试！"));
                return;
            }
            // 仅在开启 CheckOnline 时按节流间隔清理过期在线用户，避免每次登录都全量扫描在线表
            if (BaseSystemInfo.CheckOnline)
            {
                lock (CheckOnlineLock)
                {
                    if ((DateTime.Now - _lastCheckOnlineTime).TotalMinutes >= CheckOnlineIntervalMinutes)
                    {
                        _lastCheckOnlineTime = DateTime.Now;
                        try
                        {
                            new BaseUserLogonManager(_currentUserInfo).CheckOnline();
                        }
                        catch (Exception ex)
                        {
                            //写异常日志
                            LogUtil.WriteException(ex);
                        }
                    }
                }
            }

            try
            {
                if (isPersistCookie)
                {
                    ApplyPersistCookieLimit();
                }
                var status = Status.Ok;
                var statusMessage = string.Empty;
                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;
                //登录验证
                var openId = Business.WebUtil.GetOpenId();
                var userInfo = Business.WebUtil.Logon(userName, password, openId, permissionCode, Utils.GetIp(), BaseSystemInfo.SystemCode, isPersistCookie, false, false, out status, out statusMessage);
                // 登录结果
                if (userInfo != null)
                {
                    LoginGuard.ClearFailure(failKey, LoginFailWindow);
                    //检查用户所在公司
                    if (!ValidateUtil.IsInt(userInfo.CompanyId))
                    {
                        WebUtil.Logout(false, userInfo);
                        context.Response.Write(new AshxResult().Fail("用户所属公司未设置，请联系管理员！"));
                        return;
                    }
                    //检查用户所在分公司
                    if (!ValidateUtil.IsInt(userInfo.SubCompanyId))
                    {
                        Business.WebUtil.Logout(false, userInfo);
                        context.Response.Write(new AshxResult().Fail("用户所属分公司未设置，请联系管理员！"));
                        return;
                    }
                    //检查用户所在部门
                    if (!ValidateUtil.IsInt(userInfo.DepartmentId))
                    {
                        Business.WebUtil.Logout(false, userInfo);
                        context.Response.Write(new AshxResult().Fail("用户所属部门未设置，请联系管理员！"));
                        return;
                    }
                    if (!BaseSystemInfo.CustomerCompanyId.IsNullOrEmpty() && !BaseSystemInfo.CustomerCompanyId.Equals(userInfo.CompanyId) && !userInfo.IsAdministrator)
                    {
                        Business.WebUtil.Logout(false, userInfo);
                        context.Response.Write(new AshxResult().Fail("本系统仅限" + BaseSystemInfo.CustomerCompanyName + "的用户登录！"));
                        return;
                    }
                    //初始化一下系统设置
                    //var systemSetting = new SystemSettingManager(userInfo).GetSystemSetting();
                    //判断一下是否已经登录
                    //登录时，需要把用户的操作权限，用户模块权限重新获取，提高程序的运行效率
                    Business.WebUtil.GetUserPermissionList(userInfo, userInfo.Id, BaseSystemInfo.SystemCode);
                    //登录成功,重新定向到跳转的页面
                    //Page.Response.Redirect(ReturnUrl);
                    //若为单点登录，把 OpenId 一并带过去；仅允许本站相对地址，防止开放重定向及 OpenId 泄露到外部站点
                    if (!IsLocalUrl(returnUrl))
                    {
                        returnUrl = string.Empty;
                    }
                    else if (!userInfo.OpenId.IsNullOrEmpty() && returnUrl.IndexOf("OpenId=", StringComparison.OrdinalIgnoreCase) < 0)
                    {
                        returnUrl = returnUrl + (returnUrl.IndexOf('?') > 0 ? "&" : "?") + "OpenId=" + userInfo.OpenId;
                    }
                    // 将最终跳转地址回写给前端（data 字段），由前端再次校验为本地地址后跳转
                    context.Response.Write(new AshxResult().Success("登录成功！系统拼命加载中...", returnUrl));
                    return;
                }
                else
                {
                    var failCount = LoginGuard.RecordFailure(failKey, LoginFailWindow);
                    LogUtil.WriteLog("UserLogin 登录失败 ip=" + clientIp + ", userName=" + userName + ", status=" + status + ", message=" + statusMessage + ", failCount=" + failCount, "Login");
                    if (statusMessage.Contains("服务未开始"))
                    {
                        context.Response.Write(new AshxResult().Fail("您的账号还未生效，请稍后登录！"));
                    }
                    else if (statusMessage.Contains("服务过期"))
                    {
                        context.Response.Write(new AshxResult().Fail("您的账号已过期，请联系客服续费！"));
                    }
                    else if (statusMessage.Contains("用户已经在线"))
                    {
                        context.Response.Write(new AshxResult().Fail("登录失败：" + statusMessage + "，请先退出您在其它设备的登录！"));
                    }
                    else if (statusMessage.Contains("用户账号被锁定"))
                    {
                        context.Response.Write(new AshxResult().Fail("登录失败：" + statusMessage + ""));
                    }
                    else
                    {
                        context.Response.Write(new AshxResult().Fail("登录失败：" + statusMessage + "，请注意：用户名和密码区分大小写！"));
                    }
                    return;
                }
            }
            catch (Exception ex)
            {
                context.Response.Write(new AshxResult().Fail(HttpUtility.HtmlEncode(ex.Message) + "，请重试！"));
                return;
            }

        }
        #endregion

        #region LDAPUserLogin
        private void LdapUserLogin(HttpContext context)
        {
            //Get Parameters
            var returnUrl = RequestUtil.GetString("returnUrl");
            var userName = RequestUtil.GetString("userName");
            var password = RequestUtil.GetString("password");
            var persistCookie = RequestUtil.GetString("persistCookie");
            var isPersistCookie = false;
            if (!BaseSystemInfo.IsWindowsAuthentication)
            {
                context.Response.Write(new AshxResult().Fail("未启用此登录功能！"));
                return;
            }
            if (userName.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("请输入用户名！"));
                return;
            }
            if (password.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("请输入登录密码！"));
                return;
            }
            if (!persistCookie.IsNullOrEmpty())
            {
                bool.TryParse(RequestUtil.GetString("persistCookie"), out isPersistCookie);
            }
            //失败次数限制与频率限制，防止撞库
            var clientIp = Utils.GetIp();
            if (!LoginGuard.IsAllowed("ldapuserlogin:ip:" + clientIp, LoginMaxAttemptsPerIp, LoginFailWindow, out var ipRetryAfter))
            {
                LogUtil.WriteLog("LdapUserLogin 触发频率限制 ip=" + clientIp + ", userName=" + userName, "Login");
                context.Response.Write(new AshxResult().Fail("登录尝试过于频繁，请 " + LoginGuard.ToWaitMinutes(ipRetryAfter) + " 分钟后再试！"));
                return;
            }
            var failKey = "ldapuserlogin:user:" + userName.Trim().ToLowerInvariant() + ":" + clientIp;
            if (LoginGuard.IsLocked(failKey, LoginMaxFailCount, LoginFailWindow, out var lockRetryAfter))
            {
                LogUtil.WriteLog("LdapUserLogin 登录失败次数过多已临时锁定 ip=" + clientIp + ", userName=" + userName, "Login");
                context.Response.Write(new AshxResult().Fail("登录失败次数过多，请 " + LoginGuard.ToWaitMinutes(lockRetryAfter) + " 分钟后再试！"));
                return;
            }
            var ldapPath = BaseSystemInfo.LdapPath;
            var ldapDomain = BaseSystemInfo.LdapDomain;
            try
            {
                if (isPersistCookie)
                {
                    ApplyPersistCookieLimit();
                }
                var status = Status.Ok;
                var statusMessage = string.Empty;

                //有什么权限的人才可以登录到系统
                var permissionCode = string.Empty;

                //登录验证
                var openId = Business.WebUtil.GetOpenId();
                var userInfo = Business.WebUtil.LogonByLdap(ldapDomain, ldapPath, BaseSystemInfo.SystemCode, userName, password, openId, permissionCode, isPersistCookie, false, out status, out statusMessage);

                //登录结果
                if (userInfo != null)
                {
                    LoginGuard.ClearFailure(failKey, LoginFailWindow);
                    //登录时，需要把用户的操作权限，用户模块权限重新获取，提高程序的运行效率
                    Business.WebUtil.GetUserPermissionList(userInfo, userInfo.Id, BaseSystemInfo.SystemCode);
                    //登录成功,重新定向到跳转的页面
                    //Page.Response.Redirect(ReturnUrl);
                    //若为单点登录，把 OpenId 一并带过去；仅允许本站相对地址，防止开放重定向及 OpenId 泄露到外部站点
                    if (!IsLocalUrl(returnUrl))
                    {
                        returnUrl = string.Empty;
                    }
                    else if (!userInfo.OpenId.IsNullOrEmpty() && returnUrl.IndexOf("OpenId=", StringComparison.OrdinalIgnoreCase) < 0)
                    {
                        returnUrl = returnUrl + (returnUrl.IndexOf('?') > 0 ? "&" : "?") + "OpenId=" + userInfo.OpenId;
                    }
                    // 将最终跳转地址回写给前端（data 字段），由前端再次校验为本地地址后跳转
                    context.Response.Write(new AshxResult().Success("登录成功！正在载入系统页面中...", returnUrl));
                    return;
                }
                else
                {
                    var failCount = LoginGuard.RecordFailure(failKey, LoginFailWindow);
                    LogUtil.WriteLog("LdapUserLogin 登录失败 ip=" + clientIp + ", userName=" + userName + ", status=" + status + ", message=" + statusMessage + ", failCount=" + failCount, "Login");
                    context.Response.Write(new AshxResult().Fail("请检查您的用户名和密码！"));
                    return;
                }
            }
            catch (Exception ex)
            {
                context.Response.Write(new AshxResult().Fail(HttpUtility.HtmlEncode(ex.Message) + "，请重试！"));
                return;
            }
        }
        #endregion

        #region ResetPassword
        private void ResetPassword(HttpContext context)
        {
            //验证码
            var verifyCode = RequestUtil.GetString("VerifyCode");
            var email = RequestUtil.GetString("Email").Trim();

            if (string.IsNullOrWhiteSpace(verifyCode))
            {
                context.Response.Write(new AshxResult().Fail("请输入验证码！"));
                return;
            }
            if (HttpContext.Current != null && HttpContext.Current.Session["VerifyCode"] != null && !HttpContext.Current.Session["VerifyCode"].ToString().IsNullOrEmpty())
            {
                if (!verifyCode.Equals(HttpContext.Current.Session["VerifyCode"].ToString(), StringComparison.OrdinalIgnoreCase))
                {
                    context.Response.Write(new AshxResult().Fail("请输入正确的验证码！"));
                    return;
                }
                //一次性验证码，校验通过后立即移除，防止被重放
                HttpContext.Current.Session.Remove("VerifyCode");
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("请刷新验证码，并重新输入！"));
                return;
            }

            if (email.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("请输入您的邮箱地址！"));
                return;
            }
            if (!ValidateUtil.IsEmail(email))
            {
                context.Response.Write(new AshxResult().Fail("请输入正确的邮箱地址！"));
                return;
            }
            //这里是检查邮件服务器是否设置了，若没设置就没必要发送邮件了
            if (BaseSystemInfo.MailServer.IsNullOrEmpty() || BaseSystemInfo.MailUserName.IsNullOrEmpty() || BaseSystemInfo.MailPassword.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("系统邮件服务器未设置，请联系管理员重置密码！"));
                return;
            }

            var result = false;
            try
            {
                var status = Status.Ok;
                var statusMessage = string.Empty;
                var newPassword = string.Empty;
                result = Business.WebUtil.ResetPassword(email, out status, out statusMessage, out newPassword);
                if (result)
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
                    if (!new BaseMessageQueueManager(BaseSystemInfo.UserInfo).Add(entity).IsNullOrEmpty())
                    {
                        context.Response.Write(new AshxResult().Success("您的新密码已经重置并发送到邮箱，请检查邮件！"));
                        return;
                    }
                    else
                    {
                        context.Response.Write(new AshxResult().Fail("邮件发送失败，请重试或联系管理员重置密码！"));
                        return;
                    }

                }
                else
                {
                    context.Response.Write(new AshxResult().Fail("操作失败：" + statusMessage + ""));
                    return;
                }
            }
            catch (Exception ex)
            {
                context.Response.Write(new AshxResult().Fail(HttpUtility.HtmlEncode(ex.Message) + "，请重试！"));
                return;
            }
        }
        #endregion
        /// <summary>
        /// 读取 appSettings 配置，缺失或为空时返回默认值
        /// </summary>
        private static string GetAppSetting(string key, string defaultValue)
        {
            var value = ConfigurationManager.AppSettings[key];
            return value.IsNullOrEmpty() ? defaultValue : value.Trim();
        }

        /// <summary>
        /// 限制“记住我”持久 Cookie 的最长有效期，避免配置值过大（或为 0/负数）导致长期有效凭证
        /// </summary>
        private static void ApplyPersistCookieLimit()
        {
            var persistDays = GetAppSetting("CookieExpires", MaxPersistCookieDays.ToString()).ToInt();
            if (persistDays <= 0 || persistDays > MaxPersistCookieDays)
            {
                persistDays = MaxPersistCookieDays;
            }
            BaseSystemInfo.CookieExpires = persistDays;
        }

        /// <summary>
        /// 新用户注册试用天数：读取 appSettings:RegisterTrialDays（默认 30 天，最大 365 天）
        /// </summary>
        private static int GetRegisterTrialDays()
        {
            var days = GetAppSetting("RegisterTrialDays", "30").ToInt();
            if (days <= 0)
            {
                days = 30;
            }
            if (days > 365)
            {
                days = 365;
            }
            return days;
        }

        /// <summary>
        /// 新用户注册默认角色编号：读取 appSettings:RegisterDefaultRoleIds（逗号分隔，默认 49）
        /// </summary>
        private static string[] GetRegisterRoleIds()
        {
            var config = GetAppSetting("RegisterDefaultRoleIds", "49");
            if (config.IsNullOrEmpty())
            {
                return new string[0];
            }
            return config.Split(new[] { ',', ';' }, StringSplitOptions.RemoveEmptyEntries)
                .Select(x => x.Trim())
                .Where(x => x.Length > 0)
                .ToArray();
        }

        /// <summary>
        /// 日志中脱敏手机号（保留前 3 后 4 位）
        /// </summary>
        private static string MaskMobile(string mobile)
        {
            if (string.IsNullOrEmpty(mobile) || mobile.Length < 7)
            {
                return "****";
            }
            return mobile.Substring(0, 3) + "****" + mobile.Substring(mobile.Length - 4);
        }

        /// <summary>
        /// 判断是否为本站相对地址（拒绝绝对 URL、协议相对 URL、反斜杠路径及脚本协议）
        /// </summary>
        private static bool IsLocalUrl(string url)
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

        public bool IsReusable => false;
    }
}
