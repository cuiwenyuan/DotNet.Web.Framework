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
    /// BaseException
    /// </summary>
    public class BaseException : IHttpHandler, IRequiresSessionState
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
            if (!CheckAction("BaseException.List", "获取清单"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看清单！"));
                return;
            }
            var recordCount = 0;
            var list = new List<BaseExceptionEntity>();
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
                list = new BaseExceptionManager(_currentUserInfo).GetDataTableByPage(string.Empty, string.Empty,
                string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize,
                sortExpression: sortExpression, sortDirection: sortDirection, showDisabled: false, showDeleted: false).ToList<BaseExceptionEntity>();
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
            if (!CheckAction("BaseException.View", "获取实体"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看！"));
                return;
            }
            BaseExceptionEntity entity = null;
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
                entity = new BaseExceptionManager(_currentUserInfo).GetEntity(id);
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
            if (!CheckAction("BaseException.Add", "添加"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加！"));
                return;
            }
            //获取参数
            //子系统编码
            var systemCode = RequestUtil.GetString("SystemCode");
            //事件编号
            var eventId = RequestUtil.GetInt("EventId", 0);
            //类别
            var category = RequestUtil.GetString("Category");
            //优先级
            var priority = RequestUtil.GetInt("Priority", 0);
            //严重级别
            var severity = RequestUtil.GetString("Severity");
            //标题
            var title = RequestUtil.GetString("Title");
            //时间戳
            var timestamp = RequestUtil.GetString("Timestamp");
            //机器名
            var machineName = RequestUtil.GetString("MachineName");
            //IP地址
            var ipAddress = RequestUtil.GetString("IpAddress");
            //应用域
            var appDomainName = RequestUtil.GetString("AppDomainName");
            //进程编号
            var processId = RequestUtil.GetString("ProcessId");
            //进程名
            var processName = RequestUtil.GetString("ProcessName");
            //线程名
            var threadName = RequestUtil.GetString("ThreadName");
            //线程编号
            var win32ThreadId = RequestUtil.GetString("Win32ThreadId");
            //消息
            var message = RequestUtil.GetString("Message");
            //格式化消息
            var formattedMessage = RequestUtil.GetString("FormattedMessage");

            var result = string.Empty;
            var entity = new BaseExceptionEntity();
            var manager = new BaseExceptionManager(_currentUserInfo);
            entity.SystemCode = Utils.DropHtml(systemCode);
            entity.EventId = eventId;
            entity.Category = Utils.DropHtml(category);
            entity.Priority = priority;
            entity.Severity = Utils.DropHtml(severity);
            entity.Title = Utils.DropHtml(title);
            entity.Timestamp = DateTime.Parse(timestamp);
            entity.MachineName = Utils.DropHtml(machineName);
            entity.IpAddress = Utils.DropHtml(ipAddress);
            entity.AppDomainName = Utils.DropHtml(appDomainName);
            entity.ProcessId = Utils.DropHtml(processId);
            entity.ProcessName = Utils.DropHtml(processName);
            entity.ThreadName = Utils.DropHtml(threadName);
            entity.Win32ThreadId = Utils.DropHtml(win32ThreadId);
            entity.Message = Utils.DropHtml(message);
            entity.FormattedMessage = Utils.DropHtml(formattedMessage);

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
            if (!CheckAction("BaseException.Edit", "修改"))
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
            var manager = new BaseExceptionManager(_currentUserInfo);
            var entity = manager.GetEntity(id);
            if (entity == null)
            {
                context.Response.Write(new AshxResult().Fail("请选择正确的记录！"));
                return;
            }
            //子系统编码
            var systemCode = RequestUtil.GetString("SystemCode");
            //事件编号
            var eventId = RequestUtil.GetInt("EventId", 0);
            //类别
            var category = RequestUtil.GetString("Category");
            //优先级
            var priority = RequestUtil.GetInt("Priority", 0);
            //严重级别
            var severity = RequestUtil.GetString("Severity");
            //标题
            var title = RequestUtil.GetString("Title");
            //时间戳
            var timestamp = RequestUtil.GetString("Timestamp");
            //机器名
            var machineName = RequestUtil.GetString("MachineName");
            //IP地址
            var ipAddress = RequestUtil.GetString("IpAddress");
            //应用域
            var appDomainName = RequestUtil.GetString("AppDomainName");
            //进程编号
            var processId = RequestUtil.GetString("ProcessId");
            //进程名
            var processName = RequestUtil.GetString("ProcessName");
            //线程名
            var threadName = RequestUtil.GetString("ThreadName");
            //线程编号
            var win32ThreadId = RequestUtil.GetString("Win32ThreadId");
            //消息
            var message = RequestUtil.GetString("Message");
            //格式化消息
            var formattedMessage = RequestUtil.GetString("FormattedMessage");

            var result = 0;
            entity.SystemCode = Utils.DropHtml(systemCode);
            entity.EventId = eventId;
            entity.Category = Utils.DropHtml(category);
            entity.Priority = priority;
            entity.Severity = Utils.DropHtml(severity);
            entity.Title = Utils.DropHtml(title);
            entity.Timestamp = DateTime.Parse(timestamp);
            entity.MachineName = Utils.DropHtml(machineName);
            entity.IpAddress = Utils.DropHtml(ipAddress);
            entity.AppDomainName = Utils.DropHtml(appDomainName);
            entity.ProcessId = Utils.DropHtml(processId);
            entity.ProcessName = Utils.DropHtml(processName);
            entity.ThreadName = Utils.DropHtml(threadName);
            entity.Win32ThreadId = Utils.DropHtml(win32ThreadId);
            entity.Message = Utils.DropHtml(message);
            entity.FormattedMessage = Utils.DropHtml(formattedMessage);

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
            if (!CheckAction("BaseException.Delete", "删除"))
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
            //if (new BaseExceptionManager(_currentUserInfo).IsUsed(ids, BaseExceptionEntity.CurrentTableName, BaseExceptionEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new BaseExceptionManager(_currentUserInfo);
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
            if (!CheckAction("BaseException.UndoDelete", "撤销删除"))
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
            var manager = new BaseExceptionManager(_currentUserInfo);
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
            if (!CheckAction("BaseException.Enable", "启用"))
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
            var manager = new BaseExceptionManager(_currentUserInfo);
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
            if (!CheckAction("BaseException.Disable", "禁用"))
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
            var manager = new BaseExceptionManager(_currentUserInfo);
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
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseExceptionAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseExceptionAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseExceptionOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseExceptionOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseExceptionOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseExceptionOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseExceptionOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseExceptionOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseBaseExceptionGuest") ||
                    basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseExceptionOperator") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseExceptionAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseExceptionSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseBaseExceptionAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

