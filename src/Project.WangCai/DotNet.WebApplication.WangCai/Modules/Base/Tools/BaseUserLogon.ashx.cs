using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.SessionState;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;

namespace DotNet.WebApplication.Modules.Base.Tools
{

    /// <summary>
    /// BaseUserLogon
    /// </summary>
    public class BaseUserLogon : IHttpHandler, IRequiresSessionState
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
            switch (action)
            {
                //获取清单
                case "getlist":
                    GetList(context);
                    break;
                //获取实体
                case "getentity":
                    GetEntity(context);
                    break;
                //添加
                case "add":
                    Add(context);
                    break;
                //修改
                case "edit":
                    Edit(context);
                    break;
                //删除
                case "delete":
                    Delete(context);
                    break;
                //撤销删除
                case "undodelete":
                    UndoDelete(context);
                    break;
                //启用
                case "enable":
                    Enable(context);
                    break;
                //禁用
                case "disable":
                    Disable(context);
                    break;
                //默认
                default:
                    Default(context);
                    break;
            }
        }

        #region GetList获取清单
        private void GetList(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.List", "获取清单"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看清单！"));
                return;
            }
            var recordCount = 0;
            var list = new List<BaseUserLogonEntity>();
            //获取参数
            var pageNo = RequestUtil.GetInt("pageNo", 1);
            var pageSize = RequestUtil.GetInt("pageSize", 20);
            if (pageSize < 0 || pageSize > 10000)
            {
                context.Response.Write(new AshxResult().Fail("请提供合法的每页记录数！"));
                return;
            }
            var startTime = RequestUtil.GetString("startTime");
            if (!startTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(startTime))
            {
                context.Response.Write(new AshxResult().Fail("请提供合法的开始时间！"));
                return;
            }
            var endTime = RequestUtil.GetString("endTime");
            if (!endTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(endTime))
            {
                context.Response.Write(new AshxResult().Fail("请提供合法的结束日期！"));
                return;
            }
            var searchKey = RequestUtil.GetString("searchKey");
            var sortExpression = RequestUtil.GetString("sortExpression");
            if (sortExpression.IsNullOrEmpty())
            {
                sortExpression = "Id";
            }
            var sortDirection = RequestUtil.GetString("sortDirection");
            if (sortDirection.IsNullOrEmpty())
            {
                sortDirection = "DESC";
            }

            try
            {
                list = new BaseUserLogonManager(_currentUserInfo).GetDataTableByPage(string.Empty, string.Empty,
                string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize,
                sortExpression: sortExpression, sortDirection: sortDirection, showDisabled: false, showDeleted: false).ToList<BaseUserLogonEntity>();
                context.Response.Write(new AshxResult().Success("获取成功！", list));
                return;
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);
                context.Response.Write(new AshxResult().Fail("获取失败，请重试！", string.Empty));
                return;
            }
        }
        #endregion

        #region GetEntity获取实体
        private void GetEntity(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.View", "获取实体"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看！"));
                return;
            }
            BaseUserLogonEntity entity = null;
            //获取参数
            //编号
            var id = RequestUtil.GetInt("Id", 0);
            if (id == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请选择记录编号！"));
                return;
            }
            else
            {
                entity = new BaseUserLogonManager(_currentUserInfo).GetEntity(id);
                if (entity == null)
                {
                    context.Response.Write(new AshxResult().Success("记录不存在！", string.Empty));
                    return;
                }
            }

            context.Response.Write(new AshxResult().Success("获取成功！", entity));
            return;
        }
        #endregion

        #region Add添加
        private void Add(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.Add", "添加"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加！"));
                return;
            }
            //获取参数
            //用户编号
            var userId = RequestUtil.GetInt("UserId", 0);
            if (userId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入用户编号！"));
                return;
            }
            //用户密码
            var userPassword = RequestUtil.GetString("UserPassword");
            //单点登录标识
            var openId = RequestUtil.GetString("OpenId");
            if (openId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入单点登录标识！"));
                return;
            }
            //允许登录时间开始
            var allowStartTime = RequestUtil.GetString("AllowStartTime");
            //允许登录时间结束
            var allowEndTime = RequestUtil.GetString("AllowEndTime");
            //暂停用户开始日期
            var lockStartTime = RequestUtil.GetString("LockStartTime");
            //暂停用户结束日期
            var lockEndTime = RequestUtil.GetString("LockEndTime");
            //第一次访问时间
            var firstVisitTime = RequestUtil.GetString("FirstVisitTime");
            //上一次访问时间
            var previousVisitTime = RequestUtil.GetString("PreviousVisitTime");
            //最后访问时间
            var lastVisitTime = RequestUtil.GetString("LastVisitTime");
            //最后修改密码日期
            var changePasswordTime = RequestUtil.GetString("ChangePasswordTime");
            //登录次数
            var logonCount = RequestUtil.GetInt("LogonCount", 0);
            if (logonCount == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入登录次数！"));
                return;
            }
            //是否并发用户
            var concurrentUser = RequestUtil.GetInt("ConcurrentUser", 0);
            if (concurrentUser == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入是否并发用户！"));
                return;
            }
            //展示次数
            var showCount = RequestUtil.GetInt("ShowCount", 0);
            if (showCount == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入展示次数！"));
                return;
            }
            //密码连续错误次数
            var passwordErrorCount = RequestUtil.GetInt("PasswordErrorCount", 0);
            if (passwordErrorCount == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入密码连续错误次数！"));
                return;
            }
            //在线状态
            var userOnline = RequestUtil.GetInt("UserOnline", 0);
            if (userOnline == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入在线状态！"));
                return;
            }
            //IP访问限制
            var checkIpAddress = RequestUtil.GetInt("CheckIpAddress", 0);
            if (checkIpAddress == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入IP访问限制！"));
                return;
            }
            //验证码
            var verificationCode = RequestUtil.GetString("VerificationCode");
            //登录IP地址
            var ipAddress = RequestUtil.GetString("IpAddress");
            //登录MAC地址
            var macAddress = RequestUtil.GetString("MacAddress");
            //密码提示问题
            var question = RequestUtil.GetString("Question");
            //密码提示答案
            var answerQuestion = RequestUtil.GetString("AnswerQuestion");
            //密码加盐
            var salt = RequestUtil.GetString("Salt");
            //OpenId过期时间
            var openIdTimeoutTime = RequestUtil.GetString("OpenIdTimeoutTime");
            //子系统编码
            var systemCode = RequestUtil.GetString("SystemCode");
            //IP地址所在位置名称
            var ipAddressName = RequestUtil.GetString("IpAddressName");
            //密码强度
            var passwordStrength = RequestUtil.GetInt("PasswordStrength", 0);
            //电脑名
            var computerName = RequestUtil.GetString("ComputerName");
            //是否需要修改密码
            var needModifyPassword = RequestUtil.GetInt("NeedModifyPassword", 0);
            if (needModifyPassword == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入是否需要修改密码！"));
                return;
            }

            var result = string.Empty;
            var entity = new BaseUserLogonEntity();
            var manager = new BaseUserLogonManager(_currentUserInfo);
            entity.UserId = userId;
            entity.UserPassword = Utils.DropHtml(userPassword);
            entity.OpenId = Utils.DropHtml(openId);
            entity.AllowStartTime = DateTime.Parse(allowStartTime);
            entity.AllowEndTime = DateTime.Parse(allowEndTime);
            entity.LockStartTime = DateTime.Parse(lockStartTime);
            entity.LockEndTime = DateTime.Parse(lockEndTime);
            entity.FirstVisitTime = DateTime.Parse(firstVisitTime);
            entity.PreviousVisitTime = DateTime.Parse(previousVisitTime);
            entity.LastVisitTime = DateTime.Parse(lastVisitTime);
            entity.ChangePasswordTime = DateTime.Parse(changePasswordTime);
            entity.LogonCount = logonCount;
            entity.ConcurrentUser = concurrentUser;
            entity.ShowCount = showCount;
            entity.PasswordErrorCount = passwordErrorCount;
            entity.UserOnline = userOnline;
            entity.CheckIpAddress = checkIpAddress;
            entity.VerificationCode = Utils.DropHtml(verificationCode);
            entity.IpAddress = Utils.DropHtml(ipAddress);
            entity.MacAddress = Utils.DropHtml(macAddress);
            entity.Question = Utils.DropHtml(question);
            entity.AnswerQuestion = Utils.DropHtml(answerQuestion);
            entity.Salt = Utils.DropHtml(salt);
            entity.OpenIdTimeoutTime = DateTime.Parse(openIdTimeoutTime);
            entity.SystemCode = Utils.DropHtml(systemCode);
            entity.IpAddressName = Utils.DropHtml(ipAddressName);
            entity.PasswordStrength = passwordStrength;
            entity.ComputerName = Utils.DropHtml(computerName);
            entity.NeedModifyPassword = needModifyPassword;

            result = manager.AddEntity(entity);
            if (!result.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Success("保存成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("保存失败，请重试！"));
                return;
            }
        }
        #endregion

        #region Edit修改
        private void Edit(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.Edit", "修改"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限修改！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetInt("id", 0);
            if (id == 0)
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var manager = new BaseUserLogonManager(_currentUserInfo);
            var entity = manager.GetEntity(id);
            if (entity == null)
            {
                context.Response.Write(new AshxResult().Fail("请选择正确的记录！"));
                return;
            }
            //用户编号
            var userId = RequestUtil.GetInt("UserId", 0);
            if (userId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入用户编号！"));
                return;
            }
            //用户密码
            var userPassword = RequestUtil.GetString("UserPassword");
            //单点登录标识
            var openId = RequestUtil.GetString("OpenId");
            if (openId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入单点登录标识！"));
                return;
            }
            //允许登录时间开始
            var allowStartTime = RequestUtil.GetString("AllowStartTime");
            //允许登录时间结束
            var allowEndTime = RequestUtil.GetString("AllowEndTime");
            //暂停用户开始日期
            var lockStartTime = RequestUtil.GetString("LockStartTime");
            //暂停用户结束日期
            var lockEndTime = RequestUtil.GetString("LockEndTime");
            //第一次访问时间
            var firstVisitTime = RequestUtil.GetString("FirstVisitTime");
            //上一次访问时间
            var previousVisitTime = RequestUtil.GetString("PreviousVisitTime");
            //最后访问时间
            var lastVisitTime = RequestUtil.GetString("LastVisitTime");
            //最后修改密码日期
            var changePasswordTime = RequestUtil.GetString("ChangePasswordTime");
            //登录次数
            var logonCount = RequestUtil.GetInt("LogonCount", 0);
            if (logonCount == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入登录次数！"));
                return;
            }
            //是否并发用户
            var concurrentUser = RequestUtil.GetInt("ConcurrentUser", 0);
            if (concurrentUser == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入是否并发用户！"));
                return;
            }
            //展示次数
            var showCount = RequestUtil.GetInt("ShowCount", 0);
            if (showCount == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入展示次数！"));
                return;
            }
            //密码连续错误次数
            var passwordErrorCount = RequestUtil.GetInt("PasswordErrorCount", 0);
            if (passwordErrorCount == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入密码连续错误次数！"));
                return;
            }
            //在线状态
            var userOnline = RequestUtil.GetInt("UserOnline", 0);
            if (userOnline == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入在线状态！"));
                return;
            }
            //IP访问限制
            var checkIpAddress = RequestUtil.GetInt("CheckIpAddress", 0);
            if (checkIpAddress == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入IP访问限制！"));
                return;
            }
            //验证码
            var verificationCode = RequestUtil.GetString("VerificationCode");
            //登录IP地址
            var ipAddress = RequestUtil.GetString("IpAddress");
            //登录MAC地址
            var macAddress = RequestUtil.GetString("MacAddress");
            //密码提示问题
            var question = RequestUtil.GetString("Question");
            //密码提示答案
            var answerQuestion = RequestUtil.GetString("AnswerQuestion");
            //密码加盐
            var salt = RequestUtil.GetString("Salt");
            //OpenId过期时间
            var openIdTimeoutTime = RequestUtil.GetString("OpenIdTimeoutTime");
            //子系统编码
            var systemCode = RequestUtil.GetString("SystemCode");
            //IP地址所在位置名称
            var ipAddressName = RequestUtil.GetString("IpAddressName");
            //密码强度
            var passwordStrength = RequestUtil.GetInt("PasswordStrength", 0);
            //电脑名
            var computerName = RequestUtil.GetString("ComputerName");
            //是否需要修改密码
            var needModifyPassword = RequestUtil.GetInt("NeedModifyPassword", 0);
            if (needModifyPassword == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入是否需要修改密码！"));
                return;
            }

            var result = 0;
            entity.UserId = userId;
            entity.UserPassword = Utils.DropHtml(userPassword);
            entity.OpenId = Utils.DropHtml(openId);
            entity.AllowStartTime = DateTime.Parse(allowStartTime);
            entity.AllowEndTime = DateTime.Parse(allowEndTime);
            entity.LockStartTime = DateTime.Parse(lockStartTime);
            entity.LockEndTime = DateTime.Parse(lockEndTime);
            entity.FirstVisitTime = DateTime.Parse(firstVisitTime);
            entity.PreviousVisitTime = DateTime.Parse(previousVisitTime);
            entity.LastVisitTime = DateTime.Parse(lastVisitTime);
            entity.ChangePasswordTime = DateTime.Parse(changePasswordTime);
            entity.LogonCount = logonCount;
            entity.ConcurrentUser = concurrentUser;
            entity.ShowCount = showCount;
            entity.PasswordErrorCount = passwordErrorCount;
            entity.UserOnline = userOnline;
            entity.CheckIpAddress = checkIpAddress;
            entity.VerificationCode = Utils.DropHtml(verificationCode);
            entity.IpAddress = Utils.DropHtml(ipAddress);
            entity.MacAddress = Utils.DropHtml(macAddress);
            entity.Question = Utils.DropHtml(question);
            entity.AnswerQuestion = Utils.DropHtml(answerQuestion);
            entity.Salt = Utils.DropHtml(salt);
            entity.OpenIdTimeoutTime = DateTime.Parse(openIdTimeoutTime);
            entity.SystemCode = Utils.DropHtml(systemCode);
            entity.IpAddressName = Utils.DropHtml(ipAddressName);
            entity.PasswordStrength = passwordStrength;
            entity.ComputerName = Utils.DropHtml(computerName);
            entity.NeedModifyPassword = needModifyPassword;

            result = manager.UpdateEntity(entity);
            if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("保存成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("保存失败，请重试！"));
                return;
            }
        }
        #endregion

        #region Delete删除
        private void Delete(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.Delete", "删除"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限删除！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            //是否被用过
            //if (new BaseUserLogonManager(_currentUserInfo).IsUsed(ids, BaseUserLogonEntity.CurrentTableName, BaseUserLogonEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new BaseUserLogonManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.SetDeleted(ids, true, true);
            //result = manager.SetDeleted(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("删除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("删除成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("删除失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region UndoDelete撤销删除
        private void UndoDelete(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.UndoDelete", "撤销删除"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限撤销删除！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            var manager = new BaseUserLogonManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.UndoSetDeleted(ids, true, true);
            //result = manager.UndoSetDeleted(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("撤销删除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("撤销删除成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("撤销删除失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region Enable启用
        private void Enable(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.Enable", "启用"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限启用！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            var manager = new BaseUserLogonManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.SetEnabled(ids, true, true);
            //result = manager.SetEnabled(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("启用成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("启用成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("启用失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region Disable禁用
        private void Disable(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseUserLogon.Disable", "禁用"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限禁用！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            var manager = new BaseUserLogonManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.SetDisabled(ids, true);
            //result = manager.SetDisabled(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("禁用成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("禁用成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("禁用失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region Default默认
        private void Default(HttpContext context)
        {
            context.Response.Write(new AshxResult().Fail("未找到您要的操作！"));
            return;
        }
        #endregion

        #region 检查操作权限
        private bool CheckAction(string code, string message)
        {
            var result = false;
            var basePage = new BasePage();
            //管理员
            if (_currentUserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled)
            {
                result = true;
            }
            if (!result && basePage.IsAuthorized(code))
            {
                result = true;
            }
            if (!result && code.EndsWith(".Audit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserLogonAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserLogonAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserLogonOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserLogonOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserLogonOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserLogonOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserLogonOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserLogonOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseBaseUserLogonGuest") ||
                    basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserLogonOperator") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserLogonAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseUserLogonSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseBaseUserLogonAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

