using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.SessionState;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;
using System.Data;

namespace DotNet.WebApplication.Modules.ITAMS.Tools
{

    /// <summary>
    /// DatabaseAsset
    /// </summary>
    public class DatabaseAsset : IHttpHandler, IRequiresSessionState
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
                //SummaryReport统计
                case "summaryreport":
                    SummaryReport(context);
                    break;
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

        #region 获取汇总报表SummaryReport
        private void SummaryReport(HttpContext context)
        {
            //检查操作权限（与 ITAMS/Default.aspx 首页门槛一致：管理员、ITAMSAdmin、ITAMSGuest 及以上角色）
            if (!CheckAction("DatabaseAsset.Get", "查看汇总报表"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看汇总报表！"));
                return;
            }
            //获取参数
            var days = RequestUtil.GetInt("Days", 30);
            if (days < 1 || days > 3660)
            {
                context.Response.Write(new AshxResult().Fail("查询天数必须在 1 到 3660 之间！"));
                return;
            }
            var startTime = RequestUtil.GetString("SystemStartDate");
            if (!startTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(startTime))
            {
                context.Response.Write(new AshxResult().Fail("开始日期格式不正确！"));
                return;
            }
            var endTime = RequestUtil.GetString("SystemEndDate");
            if (!endTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(endTime))
            {
                context.Response.Write(new AshxResult().Fail("结束日期格式不正确！"));
                return;
            }
            if (!startTime.IsNullOrEmpty() && !endTime.IsNullOrEmpty() && DateTime.Parse(startTime) > DateTime.Parse(endTime))
            {
                context.Response.Write(new AshxResult().Fail("开始日期不能大于结束日期！"));
                return;
            }
            var isExpired = RequestUtil.GetString("IsExpired");
            var group = RequestUtil.GetString("Group");
            DataTable dt = null;
            if (group.Equals("DatabaseType", StringComparison.OrdinalIgnoreCase))
            {
                dt = new DatabaseAssetManager().GetSummaryByDatabaseType(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isExpired: isExpired);
            }
            else
            {
                dt = new DatabaseAssetManager().GetSummaryByDatabaseType(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isExpired: isExpired);
            }

            //var sb = Pool.StringBuilder.Get();
            //sb.Append("{\"data\": ");
            //if (dt != null)
            //{
            //    sb.Append(JsonUtil.DataTableToJson(dt));
            //}
            //sb.Append("}");
            //context.Response.Write(sb.Put());

            context.Response.Write(new AshxResult().Success("获取成功！", dt));
            return;
        }
        #endregion

        #region GetList获取清单
        private void GetList(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("DatabaseAsset.List", "获取清单"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看清单！"));
                return;
            }
            var recordCount = 0;
            var list = new List<DatabaseAssetEntity>();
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
                list = new DatabaseAssetManager(_currentUserInfo).GetDataTableByPage(string.Empty, string.Empty,
                string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize,
                sortExpression: sortExpression, sortDirection: sortDirection, showDisabled: false, showDeleted: false).ToList<DatabaseAssetEntity>();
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
            if (!CheckAction("DatabaseAsset.View", "获取实体"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看！"));
                return;
            }
            DatabaseAssetEntity entity = null;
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
                entity = new DatabaseAssetManager(_currentUserInfo).GetEntity(id);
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
            if (!CheckAction("DatabaseAsset.Add", "添加"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加！"));
                return;
            }
            //获取参数
            //数据库编码
            var databaseCode = RequestUtil.GetString("DatabaseCode");
            if (databaseCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库编码！"));
                return;
            }
            //数据库名称
            var databaseName = RequestUtil.GetString("DatabaseName");
            //数据库服务器
            var databaseServer = RequestUtil.GetString("DatabaseServer");
            if (databaseServer.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库服务器！"));
                return;
            }
            //数据库分组
            var databaseGroup = RequestUtil.GetString("DatabaseGroup");
            //数据库类型
            var databaseType = RequestUtil.GetString("DatabaseType");
            if (databaseType.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库类型！"));
                return;
            }
            //数据库版本
            var databaseVersion = RequestUtil.GetString("DatabaseVersion");
            if (databaseVersion.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库版本！"));
                return;
            }
            //数据库大小
            var databaseSize = RequestUtil.GetString("DatabaseSize");
            //备份策略
            var backupStrategy = RequestUtil.GetString("BackupStrategy");
            //是否正式库
            var isProduction = RequestUtil.GetInt("IsProduction", 0);
            //if (isProduction == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入是否正式库！"));
                //return;
            //}
            //负责人
            var owner = RequestUtil.GetString("Owner");
            //状态
            var status = RequestUtil.GetString("Status");
            if (status.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入状态！"));
                return;
            }
            //启用日期
            var activationDate = RequestUtil.GetString("ActivationDate");
            //到期日期
            var expirationDate = RequestUtil.GetString("ExpirationDate");
            //管理员账户
            var administratorAccount = RequestUtil.GetString("AdministratorAccount");
            //描述
            var description = RequestUtil.GetString("Description");

            var result = string.Empty;
            var entity = new DatabaseAssetEntity();
            var manager = new DatabaseAssetManager(_currentUserInfo);
            entity.DatabaseCode = Utils.DropHtml(databaseCode);
            entity.DatabaseName = Utils.DropHtml(databaseName);
            entity.DatabaseServer = Utils.DropHtml(databaseServer);
            entity.DatabaseGroup = Utils.DropHtml(databaseGroup);
            entity.DatabaseType = Utils.DropHtml(databaseType);
            entity.DatabaseVersion = Utils.DropHtml(databaseVersion);
            entity.DatabaseSize = Utils.DropHtml(databaseSize);
            entity.BackupStrategy = Utils.DropHtml(backupStrategy);
            entity.IsProduction = isProduction;
            entity.Owner = Utils.DropHtml(owner);
            entity.Status = Utils.DropHtml(status);
            entity.ActivationDate = DateTime.Parse(activationDate);
            entity.ExpirationDate = DateTime.Parse(expirationDate);
            entity.AdministratorAccount = Utils.DropHtml(administratorAccount);
            entity.Description = Utils.DropHtml(description);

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
            if (!CheckAction("DatabaseAsset.Edit", "修改"))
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
            var manager = new DatabaseAssetManager(_currentUserInfo);
            var entity = manager.GetEntity(id);
            if (entity == null)
            {
                context.Response.Write(new AshxResult().Fail("请选择正确的记录！"));
                return;
            }
            //数据库编码
            var databaseCode = RequestUtil.GetString("DatabaseCode");
            if (databaseCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库编码！"));
                return;
            }
            //数据库名称
            var databaseName = RequestUtil.GetString("DatabaseName");
            //数据库服务器
            var databaseServer = RequestUtil.GetString("DatabaseServer");
            if (databaseServer.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库服务器！"));
                return;
            }
            //数据库分组
            var databaseGroup = RequestUtil.GetString("DatabaseGroup");
            //数据库类型
            var databaseType = RequestUtil.GetString("DatabaseType");
            if (databaseType.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库类型！"));
                return;
            }
            //数据库版本
            var databaseVersion = RequestUtil.GetString("DatabaseVersion");
            if (databaseVersion.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入数据库版本！"));
                return;
            }
            //数据库大小
            var databaseSize = RequestUtil.GetString("DatabaseSize");
            //备份策略
            var backupStrategy = RequestUtil.GetString("BackupStrategy");
            //是否正式库
            var isProduction = RequestUtil.GetInt("IsProduction", 0);
            //if (isProduction == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入是否正式库！"));
                //return;
            //}
            //负责人
            var owner = RequestUtil.GetString("Owner");
            //状态
            var status = RequestUtil.GetString("Status");
            if (status.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入状态！"));
                return;
            }
            //启用日期
            var activationDate = RequestUtil.GetString("ActivationDate");
            //到期日期
            var expirationDate = RequestUtil.GetString("ExpirationDate");
            //管理员账户
            var administratorAccount = RequestUtil.GetString("AdministratorAccount");
            //描述
            var description = RequestUtil.GetString("Description");

            var result = 0;
            entity.DatabaseCode = Utils.DropHtml(databaseCode);
            entity.DatabaseName = Utils.DropHtml(databaseName);
            entity.DatabaseServer = Utils.DropHtml(databaseServer);
            entity.DatabaseGroup = Utils.DropHtml(databaseGroup);
            entity.DatabaseType = Utils.DropHtml(databaseType);
            entity.DatabaseVersion = Utils.DropHtml(databaseVersion);
            entity.DatabaseSize = Utils.DropHtml(databaseSize);
            entity.BackupStrategy = Utils.DropHtml(backupStrategy);
            entity.IsProduction = isProduction;
            entity.Owner = Utils.DropHtml(owner);
            entity.Status = Utils.DropHtml(status);
            entity.ActivationDate = DateTime.Parse(activationDate);
            entity.ExpirationDate = DateTime.Parse(expirationDate);
            entity.AdministratorAccount = Utils.DropHtml(administratorAccount);
            entity.Description = Utils.DropHtml(description);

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
            if (!CheckAction("DatabaseAsset.Delete", "删除"))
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
            //if (new DatabaseAssetManager(_currentUserInfo).IsUsed(ids, DatabaseAssetEntity.CurrentTableName, DatabaseAssetEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new DatabaseAssetManager(_currentUserInfo);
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
            if (!CheckAction("DatabaseAsset.UndoDelete", "撤销删除"))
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
            var manager = new DatabaseAssetManager(_currentUserInfo);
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
            if (!CheckAction("DatabaseAsset.Enable", "启用"))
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
            var manager = new DatabaseAssetManager(_currentUserInfo);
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
            if (!CheckAction("DatabaseAsset.Disable", "禁用"))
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
            var manager = new DatabaseAssetManager(_currentUserInfo);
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
                if (basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSDatabaseAssetAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSDatabaseAssetAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSDatabaseAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSDatabaseAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSDatabaseAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSDatabaseAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSDatabaseAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSDatabaseAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("ITAMSGuest") || basePage.IsUserInRole("ITAMSGuest") || basePage.IsUserInRole("ITAMSDatabaseAssetGuest") ||
                    basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSDatabaseAssetOperator") ||
                    basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSDatabaseAssetAuditor") ||
                    basePage.IsUserInRole("ITAMSSupervisor") || basePage.IsUserInRole("ITAMSSupervisor") || basePage.IsUserInRole("ITAMSDatabaseAssetSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("ITAMSAdmin") || basePage.IsUserInRole("ITAMSAdmin") || basePage.IsUserInRole("ITAMSDatabaseAssetAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

