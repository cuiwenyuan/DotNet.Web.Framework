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
    /// BaseOrganization
    /// </summary>
    public class BaseOrganization : IHttpHandler, IRequiresSessionState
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
                //删除
                case "delete":
                    Delete(context);
                    break;
                //撤销删除
                case "undodelete":
                    UndoDelete(context);
                    break;
                //锁定
                case "lock":
                    Lock(context);
                    break;
                //解锁
                case "unlock":
                    Unlock(context);
                    break;
                //置顶
                case "settop":
                    SetTop(context);
                    break;
                //上移
                case "setup":
                    SetUp(context);
                    break;
                //下移
                case "setdown":
                    SetDown(context);
                    break;
                //置底
                case "setbottom":
                    SetBottom(context);
                    break;
                default:
                    Default(context);
                    break;
            }
        }

        #region Delete删除
        private void Delete(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.Delete", "删除"))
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
            //if (new BaseOrganizationManager(_currentUserInfo).IsUsed(ids, BaseOrganizationEntity.CurrentTableName, BaseOrganizationEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new BaseOrganizationManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            //result = manager.SetDeleted(ids, true, true);
            //考虑AllowDelete
            var parameters = new List<KeyValuePair<string, object>>();
            parameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldEnabled, 0));
            parameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldDeleted, 1));

            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldId, i));
                result += manager.Update(whereParameters, parameters);
            }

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
                context.Response.Write(new AshxResult().Fail("删除失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region UndoDelete撤销删除
        private void UndoDelete(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.UndoDelete", "撤销删除"))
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
            //BaseOrganizationManager manager = new BaseOrganizationManager(_currentUserInfo);
            var manager = new BaseOrganizationManager(_currentUserInfo);
            //result = manager.UndoSetDeleted(ids, true, true);
            //考虑AllowDelete
            var parameters = new List<KeyValuePair<string, object>>();
            parameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldEnabled, 1));
            parameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldDeleted, 0));

            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldId, i));
                result += manager.Update(whereParameters, parameters);
            }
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
                context.Response.Write(new AshxResult().Fail("撤销删除失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region Lock锁定
        private void Lock(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.Lock", "锁定"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限锁定！"));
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
            //BaseOrganizationManager manager = new BaseOrganizationManager(_currentUserInfo);
            var manager = new BaseOrganizationManager(_currentUserInfo);
            //result = manager.Update(BaseUtil.FieldId, ids, new KeyValuePair<string, object>(BaseOrganizationEntity.FieldEnabled, 0));
            //考虑AllowEdit
            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldId, i));
                result += manager.Update(whereParameters, new KeyValuePair<string, object>(BaseOrganizationEntity.FieldEnabled, 0));
            }
            if (result > 0)
            {
                manager.RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("锁定成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("锁定成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("锁定失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region Unlock解除锁定
        private void Unlock(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.Unlock", "锁定"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限解除锁定！"));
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
            //BaseOrganizationManager manager = new BaseOrganizationManager(_currentUserInfo);
            var manager = new BaseOrganizationManager(_currentUserInfo);
            //result = manager.Update(BaseUtil.FieldId, ids, new KeyValuePair<string, object>(BaseOrganizationEntity.FieldEnabled, 1));
            //考虑AllowEdit
            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldId, i));
                result += manager.Update(whereParameters, new KeyValuePair<string, object>(BaseOrganizationEntity.FieldEnabled, 1));
            }
            if (result > 0)
            {
                manager.RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("解除锁定成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("解除锁定成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("解除锁定失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region SetTop置顶
        private void SetTop(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.Edit", "置顶"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限置顶！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            var categoryCode = RequestUtil.GetString("CategoryCode");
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
            foreach (var i in ids)
            {
                result += new BaseOrganizationManager(_currentUserInfo).SetTop(i);
            }
            if (result > 0)
            {
                new BaseOrganizationManager(_currentUserInfo).RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("置顶成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("置顶成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("置顶失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region SetUp上移
        private void SetUp(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.Edit", "上移"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限上移！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            var categoryCode = RequestUtil.GetString("CategoryCode");
            var parentId = RequestUtil.GetString("ParentId");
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
            if (parentId.IsNullOrEmpty())
            {
                parentId = " ParentId = 0";
            }
            else if (ValidateUtil.IsInt(parentId) && parentId.ToInt() == 0)
            {
                parentId = " ParentId = 0";
            }
            else if (ValidateUtil.IsInt(parentId) && parentId.ToInt() > 0)
            {
                parentId = " ParentId = " + parentId;
            }
            else
            {
                parentId = string.Empty;
            }
            var recordCount = ids.Count();
            var result = 0;
            foreach (var i in ids)
            {
                result += new BaseOrganizationManager(_currentUserInfo).SetUp(i, parentId);
            }
            if (result > 0)
            {
                new BaseOrganizationManager(_currentUserInfo).RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("上移成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("上移成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("上移失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region SetDown下移
        private void SetDown(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.Edit", "下移"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限下移！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            var categoryCode = RequestUtil.GetString("CategoryCode");
            var parentId = RequestUtil.GetString("ParentId");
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
            if(parentId.IsNullOrEmpty())
            {
                parentId = " ParentId = 0";
            }
            else if (ValidateUtil.IsInt(parentId) && parentId.ToInt() == 0)
            {
                parentId = " ParentId = 0";
            }
            else if(ValidateUtil.IsInt(parentId) && parentId.ToInt() > 0)
            {
                parentId = " ParentId = " + parentId;
            }
            else
            {
                parentId = string.Empty;
            }
            var recordCount = ids.Count();
            var result = 0;
            foreach (var i in ids)
            {
                result += new BaseOrganizationManager(_currentUserInfo).SetDown(i, parentId);
            }
            if (result > 0)
            {
                new BaseOrganizationManager(_currentUserInfo).RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("下移成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("下移成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("下移失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region SetBottom置底
        private void SetBottom(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseOrganization.Edit", "置底"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限置底！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            var categoryCode = RequestUtil.GetString("CategoryCode");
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
            foreach (var i in ids)
            {
                result += new BaseOrganizationManager(_currentUserInfo).SetBottom(i);
            }
            if (result > 0)
            {
                new BaseOrganizationManager(_currentUserInfo).RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("置底成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("置底成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("置底失败" + (recordCount - result) + "条，请重试！"));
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
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseOrganizationAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseOrganizationAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseOrganizationOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseOrganizationOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseOrganizationOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseOrganizationOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseOrganizationOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseOrganizationOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseBaseOrganizationGuest") ||
                    basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseOrganizationOperator") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseOrganizationAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseOrganizationSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseBaseOrganizationAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

