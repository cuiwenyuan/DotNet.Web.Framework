using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.SessionState;
using System.Web;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;
using System.Data;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// 用户处理
    /// </summary>
    public class User : IHttpHandler, IRequiresSessionState
    {
        //当前用户
        CurrentUserInfo _currentUserInfo = null;

        public void ProcessRequest(HttpContext context)
        {
            if (!WebUtil.UserIsLogon())
            {
                context.Response.Write(new AshxResult().Fail("尚未登录或已登录超时，请先登录！"));
                return;
            }
            //获取当前用户
            if (HttpContext.Current != null && HttpContext.Current.Session != null)
            {
                _currentUserInfo = (CurrentUserInfo)HttpContext.Current.Session["UserInfo"];
            }
            //取得处事类型
            var action = RequestUtil.GetQueryString("action").ToLower();
            // 写操作校验请求来源，降低 CSRF 风险（浏览器跨站请求会携带 Origin/Referer；两者都缺失的非浏览器调用放行）
            if ((action == "changepassword" || action == "changeuserinfo" || action == "changecompany") && !IsSameOriginRequest(context))
            {
                context.Response.Write(new AshxResult().Fail("非法的请求来源！"));
                return;
            }
            switch (action)
            {
                //ChangePassword
                case "changepassword":
                    ChangePassword(context);
                    break;
                //ChangeUserInfo
                case "changeuserinfo":
                    ChangeUserInfo(context);
                    break;
                //ChangeCompany
                case "changecompany":
                    ChangeCompany(context);
                    break;
                //Refresh
                case "refresh":
                    Refresh(context);
                    break;
                //ClearServerCache
                case "clearservercache":
                    ClearServerCache(context);
                    break;
                //默认
                default:
                    Default(context);
                    break;
            }

        }
        
        #region ChangePassword修改密码
        private void ChangePassword(HttpContext context)
        {
            //获取参数
            var oldPassword = RequestUtil.GetString("OldPassword");
            var newPassword = RequestUtil.GetString("NewPassword");
            var confirmPassword = RequestUtil.GetString("ConfirmPassword");
  
            if (string.IsNullOrWhiteSpace(oldPassword))
            {
                context.Response.Write(new AshxResult().Fail("请输入旧密码！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(newPassword))
            {
                context.Response.Write(new AshxResult().Fail("请输入新密码！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(confirmPassword))
            {
                context.Response.Write(new AshxResult().Fail("请再次输入新密码！"));
                return;
            }
            if (!newPassword.Equals(confirmPassword))
            {
                context.Response.Write(new AshxResult().Fail("再次输入的新密码不一致！"));
                return;
            }
            var result = 0;
            var manager = new BaseUserManager();
            var userInfo = manager.ChangePassword(_currentUserInfo.Id, oldPassword, newPassword);
            if (manager.StatusCode.Equals(Status.ChangePasswordOk.ToString()))
            {
                result = 1;
                //重新写入Cookie
                _currentUserInfo = userInfo as CurrentUserInfo;
                Business.WebUtil.SaveCookie(userInfo);
            }
            var statusMessage = manager.GetStateMessage(manager.StatusCode);
            
            if (result == 1)
            {
                //增加日志
                if (_currentUserInfo != null)
                {
                    var entityLog = new BaseLogEntity
                    {
                        UserId = _currentUserInfo.Id.ToInt(),
                        RealName = _currentUserInfo.RealName,
                        Service = "ChangePassword",
                        Description = "修改密码"
                    };
                    var logManager = new BaseLogManager(_currentUserInfo);
                    logManager.Add(entityLog);
                }

                context.Response.Write(new AshxResult().Success("修改成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("修改失败："+ statusMessage + "，请重试！"));
                return;
            }
        }
        #endregion

        #region ChangeUserInfo修改用户信息
        private void ChangeUserInfo(HttpContext context)
        {
            //获取参数
            var realName = RequestUtil.GetString("RealName");
            var nickName = RequestUtil.GetString("NickName");
            var code = RequestUtil.GetString("Code");
            var gender = RequestUtil.GetString("Gender");
            var birthday = RequestUtil.GetString("Birthday");
            var departmentId = RequestUtil.GetString("DepartmentId");
            var mobile = RequestUtil.GetString("Mobile");
            var telephone = RequestUtil.GetString("Telephone");
            var extension = RequestUtil.GetString("Extension");
            var shortNumber = RequestUtil.GetString("ShortNumber");
            var email = RequestUtil.GetString("Email");
            var qq = RequestUtil.GetString("QQ");
            var weChat = RequestUtil.GetString("WeChat");

            if (string.IsNullOrWhiteSpace(realName) && string.IsNullOrWhiteSpace(nickName))
            {
                context.Response.Write(new AshxResult().Fail("请输入真实姓名或昵称！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(code))
            {
                context.Response.Write(new AshxResult().Fail("请输入员工编号！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(gender))
            {
                context.Response.Write(new AshxResult().Fail("请选择性别！"));
                return;
            }
            if (!gender.Equals("男") && !gender.Equals("女"))
            {
                context.Response.Write(new AshxResult().Fail("性别有误！"));
                return;
            }
            if (!ValidateUtil.IsDateTime(birthday))
            {
                context.Response.Write(new AshxResult().Fail("请选择的出生日期！"));
                return;
            }
            if (string.IsNullOrWhiteSpace(departmentId))
            {
                context.Response.Write(new AshxResult().Fail("请选择所在的部门！"));
                return;
            }
            //判断公司是否存在
            var entityDepartment = new BaseOrganizationManager(_currentUserInfo).GetEntity(departmentId);
            if (entityDepartment == null)
            {
                context.Response.Write(new AshxResult().Fail("您选择的部门不存在！"));
                return;
            }
            if (!ValidateUtil.IsMobile(mobile))
            {
                context.Response.Write(new AshxResult().Fail("请输入正确的手机号！"));
                return;
            }
            if (!ValidateUtil.IsTelephone(telephone))
            {
                context.Response.Write(new AshxResult().Fail("请输入正确的电话号码！"));
                return;
            }
            if (!ValidateUtil.IsEmail(email))
            {
                context.Response.Write(new AshxResult().Fail("请输入正确的邮箱地址！"));
                return;
            }
            

            var result = 0;
            var manager = new BaseUserManager();
            var entity = manager.GetEntity(_currentUserInfo.Id);
            if (entity != null)
            {
                entity.RealName = realName;
                entity.NickName = nickName;
                entity.Code = code;
                entity.Gender = gender;
                entity.Birthday = birthday.ToDateTime();
                entity.DepartmentId = departmentId.ToInt();
                entity.DepartmentName = entityDepartment.Name;
                result = manager.UpdateEntity(entity);
            }
            //联系方式
            var userContactManager = new BaseUserContactManager(_currentUserInfo);
            var entityUserContact = userContactManager.GetEntityByUserId(_currentUserInfo.Id);
            if (entityUserContact != null)
            {
                entityUserContact.Mobile = mobile;
                entityUserContact.Telephone = telephone;
                entityUserContact.Extension = extension;
                entityUserContact.ShortNumber = shortNumber;
                entityUserContact.Email = email;
                entityUserContact.Qq = qq;
                entityUserContact.WeChat = weChat;
                userContactManager.UpdateEntity(entityUserContact);
            }
            

            if (result == 1)
            {
                // 同步刷新会话与 Cookie 中的用户信息，避免当前会话仍显示旧的姓名/部门直到重新登录
                _currentUserInfo.RealName = realName;
                _currentUserInfo.NickName = nickName;
                _currentUserInfo.Code = code;
                _currentUserInfo.Gender = gender;
                _currentUserInfo.DepartmentId = departmentId;
                _currentUserInfo.DepartmentName = entityDepartment.Name;
                if (HttpContext.Current != null && HttpContext.Current.Session != null)
                {
                    HttpContext.Current.Session["UserInfo"] = _currentUserInfo;
                }
                Business.WebUtil.SaveCookie(_currentUserInfo, true);

                //增加日志
                var entityLog = new BaseLogEntity
                {
                    UserId = _currentUserInfo.Id.ToInt(),
                    RealName = _currentUserInfo.RealName,
                    Service = "ChangeUserInfo",
                    Description = "修改用户信息"
                };
                var logManager = new BaseLogManager(_currentUserInfo);
                logManager.Add(entityLog);

                context.Response.Write(new AshxResult().Success("修改成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("修改失败，请重试！"));
                return;
            }
        }
        #endregion

        #region ChangeCompany修改公司
        private void ChangeCompany(HttpContext context)
        {
            //获取参数
            var companyId = RequestUtil.GetString("companyId");
            if (string.IsNullOrWhiteSpace(companyId))
            {
                context.Response.Write(new AshxResult().Fail("请选择要切换的公司！"));
                return;
            }
            //判断公司是否存在
            var entityCompany = new BaseOrganizationManager(_currentUserInfo).GetEntity(companyId);
            if (entityCompany == null)
            {
                context.Response.Write(new AshxResult().Fail("您要切换的公司不存在！"));
                return;
            }
            //判断是否有权限切换公司：仅管理员可切换，防止任意用户越权修改自身所属公司
            if (!(_currentUserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限切换公司！"));
                return;
            }

            var result = 0;
            var manager = new BaseUserManager();
            var entity = manager.GetEntity(_currentUserInfo.Id);
            if (entity == null)
            {
                context.Response.Write(new AshxResult().Fail("当前用户不存在，无法切换公司！"));
                return;
            }
            entity.CompanyId = companyId.ToInt();
            entity.CompanyCode = entityCompany.CompanyCode;
            entity.CompanyName = entityCompany.Name;
            result = manager.UpdateEntity(entity);
            //联系方式
            var userContactManager = new BaseUserContactManager(_currentUserInfo);
            var entityUserContact = userContactManager.GetEntityByUserId(_currentUserInfo.Id);
            if (entityUserContact != null)
            {
                entityUserContact.CompanyId = companyId.ToInt();
                userContactManager.UpdateEntity(entityUserContact);
            }

            if (result == 1)
            {
                // 同步刷新会话与 Cookie 中的公司信息，避免必须重新登录才生效
                _currentUserInfo.CompanyId = companyId;
                _currentUserInfo.CompanyCode = entityCompany.CompanyCode;
                _currentUserInfo.CompanyName = entityCompany.Name;
                if (HttpContext.Current != null && HttpContext.Current.Session != null)
                {
                    HttpContext.Current.Session["UserInfo"] = _currentUserInfo;
                }
                Business.WebUtil.SaveCookie(_currentUserInfo, true);

                //增加日志
                var entityLog = new BaseLogEntity
                {
                    UserId = _currentUserInfo.Id.ToInt(),
                    RealName = _currentUserInfo.RealName,
                    Service = "ChangeCompany",
                    Description = "修改公司"
                };
                var logManager = new BaseLogManager(_currentUserInfo);
                logManager.Add(entityLog);

                context.Response.Write(new AshxResult().Success("修改成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("修改失败，请重试！"));
                return;
            }
        }
        #endregion

        #region Refresh在线状态刷新
        private void Refresh(HttpContext context)
        {
            var result = 0;
            var message = string.Empty;
            var userLogonManager = new BaseUserLogonManager(_currentUserInfo);
            try
            {
                // 全量在线巡检（CheckOnline，基础库注释为“服务器专用”）由服务端定时任务与登录节流负责，
                // 客户端心跳不再触发，否则 N 个在线用户每 60 秒会各触发一次全表巡检（O(N²)/分钟）
                //获取一下当前用户的最新状态
                var entity = userLogonManager.GetEntityByUserId(_currentUserInfo.UserId);
                if (entity == null)
                {
                    // 无在线记录（被清理/用户被删除），按强制下线处理
                    message = "forcelogout";
                    result = 0;
                }
                //离线时，强制退出，不管是否允许并发
                else if (entity.UserOnline == 0)
                {
                    //Business.WebUtil.Logout(false, _currentUserInfo);
                    //返回用户已被强制下线的信息
                    message = "forcelogout";
                    result = 0;
                }
                //不允许并发时，当前用户本地的OpenId和服务器上的最新的OpenId不一致，就强制退出
                else if (entity.ConcurrentUser == 0 && !string.Equals(entity.OpenId, _currentUserInfo.OpenId, StringComparison.Ordinal))
                {
                    //Business.WebUtil.Logout(false, _currentUserInfo);
                    //返回用户已在其它电脑重复登录的信息
                    message = "repeatlogin";
                    result = 0;
                }
                else
                {
                    //设置当前用户为在线，并更新最后访问时间
                    userLogonManager.Online(_currentUserInfo.UserId, 1, true);
                    result = 1;
                }
            }
            catch (Exception ex)
            {
                //写异常日志
                LogUtil.WriteException(ex);
            }

            if (result == 1)
            {
                context.Response.Write(new AshxResult().Success("刷新成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("" + message + ""));
                return;
            }
        }
        #endregion

        #region ClearServerCache清空服务器缓存
        private void ClearServerCache(HttpContext context)
        {
            new BasePage().ClearServerCache();
            context.Response.Write(new AshxResult().Success("服务器缓存清空成功！"));
            return;
        }
        #endregion

        #region Default默认
        private void Default(HttpContext context)
        {
            context.Response.Write(new AshxResult().Fail("未找到您要的操作！"));
            return;
        }
        #endregion

        #region IsSameOriginRequest校验请求来源
        /// <summary>
        /// 校验请求来源是否为本站（防 CSRF）：浏览器跨站请求会带 Origin/Referer，必须与当前站点主机、端口、协议一致；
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
        #endregion

        public bool IsReusable => false;
    }
}