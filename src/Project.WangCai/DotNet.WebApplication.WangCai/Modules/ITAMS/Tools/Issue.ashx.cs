using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.SessionState;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;

namespace DotNet.WebApplication.Modules.ITAMS.Tools
{

    /// <summary>
    /// Issue
    /// </summary>
    public class Issue : IHttpHandler, IRequiresSessionState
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
            if (!CheckAction("Issue.List", "获取清单"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看清单！"));
                return;
            }
            var recordCount = 0;
            var list = new List<IssueEntity>();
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
                list = new IssueManager(_currentUserInfo).GetDataTableByPage(string.Empty, string.Empty,
                string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize,
                sortExpression: sortExpression, sortDirection: sortDirection, showDisabled: false, showDeleted: false).ToList<IssueEntity>();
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
            if (!CheckAction("Issue.View", "获取实体"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看！"));
                return;
            }
            IssueEntity entity = null;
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
                entity = new IssueManager(_currentUserInfo).GetEntity(id);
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
            if (!CheckAction("Issue.Add", "添加"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加！"));
                return;
            }
            //获取参数
            //主题
            var subject = RequestUtil.GetString("Subject");
            if (subject.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入主题！"));
                return;
            }
            //类型编号
            var categoryId = RequestUtil.GetInt("CategoryId", 0);
            if (categoryId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入类型编号！"));
                return;
            }
            //描述
            var description = RequestUtil.GetString("Description");
            //报告人
            var reportBy = RequestUtil.GetString("ReportBy");
            if (reportBy.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入报告人！"));
                return;
            }
            //报告日期
            var reportTime = RequestUtil.GetString("ReportTime");
            if (reportTime.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入报告日期！"));
                return;
            }
            //故障开始时间
            var startTime = RequestUtil.GetString("StartTime");
            if (startTime.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入故障开始时间！"));
                return;
            }
            //故障排除时间
            var endTime = RequestUtil.GetString("EndTime");
            if (endTime.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入故障排除时间！"));
                return;
            }
            //负责人
            var owner = RequestUtil.GetString("Owner");
            if (owner.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入负责人！"));
                return;
            }
            //解决方案
            var solution = RequestUtil.GetString("Solution");
            if (solution.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入解决方案！"));
                return;
            }
            //附件
            var attachment = RequestUtil.GetString("Attachment");

            var result = string.Empty;
            var entity = new IssueEntity();
            var manager = new IssueManager(_currentUserInfo);
            entity.Subject = Utils.DropHtml(subject);
            entity.CategoryId = categoryId;
            entity.Description = Utils.DropHtml(description);
            entity.ReportBy = Utils.DropHtml(reportBy);
            entity.ReportTime = DateTime.Parse(reportTime);
            entity.StartTime = DateTime.Parse(startTime);
            entity.EndTime = DateTime.Parse(endTime);
            entity.Owner = Utils.DropHtml(owner);
            entity.Solution = Utils.DropHtml(solution);
            entity.Attachment = Utils.DropHtml(attachment);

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
            if (!CheckAction("Issue.Edit", "修改"))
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
            var manager = new IssueManager(_currentUserInfo);
            var entity = manager.GetEntity(id);
            if (entity == null)
            {
                context.Response.Write(new AshxResult().Fail("请选择正确的记录！"));
                return;
            }
            //主题
            var subject = RequestUtil.GetString("Subject");
            if (subject.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入主题！"));
                return;
            }
            //类型编号
            var categoryId = RequestUtil.GetInt("CategoryId", 0);
            if (categoryId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入类型编号！"));
                return;
            }
            //描述
            var description = RequestUtil.GetString("Description");
            //报告人
            var reportBy = RequestUtil.GetString("ReportBy");
            if (reportBy.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入报告人！"));
                return;
            }
            //报告日期
            var reportTime = RequestUtil.GetString("ReportTime");
            if (reportTime.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入报告日期！"));
                return;
            }
            //故障开始时间
            var startTime = RequestUtil.GetString("StartTime");
            if (startTime.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入故障开始时间！"));
                return;
            }
            //故障排除时间
            var endTime = RequestUtil.GetString("EndTime");
            if (endTime.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入故障排除时间！"));
                return;
            }
            //负责人
            var owner = RequestUtil.GetString("Owner");
            if (owner.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入负责人！"));
                return;
            }
            //解决方案
            var solution = RequestUtil.GetString("Solution");
            if (solution.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入解决方案！"));
                return;
            }
            //附件
            var attachment = RequestUtil.GetString("Attachment");

            var result = 0;
            entity.Subject = Utils.DropHtml(subject);
            entity.CategoryId = categoryId;
            entity.Description = Utils.DropHtml(description);
            entity.ReportBy = Utils.DropHtml(reportBy);
            entity.ReportTime = DateTime.Parse(reportTime);
            entity.StartTime = DateTime.Parse(startTime);
            entity.EndTime = DateTime.Parse(endTime);
            entity.Owner = Utils.DropHtml(owner);
            entity.Solution = Utils.DropHtml(solution);
            entity.Attachment = Utils.DropHtml(attachment);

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
            if (!CheckAction("Issue.Delete", "删除"))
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
            //if (new IssueManager(_currentUserInfo).IsUsed(ids, IssueEntity.CurrentTableName, IssueEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new IssueManager(_currentUserInfo);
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
            if (!CheckAction("Issue.UndoDelete", "撤销删除"))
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
            var manager = new IssueManager(_currentUserInfo);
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
            if (!CheckAction("Issue.Enable", "启用"))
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
            var manager = new IssueManager(_currentUserInfo);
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
            if (!CheckAction("Issue.Disable", "禁用"))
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
            var manager = new IssueManager(_currentUserInfo);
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
            // 管理员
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
                if (basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSIssueAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSIssueAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSIssueOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSIssueOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSIssueOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSIssueOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSIssueOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSIssueOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("ITAMSGuest") || basePage.IsUserInRole("ITAMSGuest") || basePage.IsUserInRole("ITAMSIssueGuest") ||
                    basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSIssueOperator") ||
                    basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSIssueAuditor") ||
                    basePage.IsUserInRole("ITAMSSupervisor") || basePage.IsUserInRole("ITAMSSupervisor") || basePage.IsUserInRole("ITAMSIssueSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("ITAMSAdmin") || basePage.IsUserInRole("ITAMSAdmin") || basePage.IsUserInRole("ITAMSIssueAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

