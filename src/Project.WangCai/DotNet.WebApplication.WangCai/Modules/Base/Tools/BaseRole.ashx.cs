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
    /// BaseRole
    /// </summary>
    public class BaseRole : IHttpHandler, IRequiresSessionState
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
                //添加用户
                case "adduser":
                    AddUser(context);
                    break;
                //移除用户
                case "removeuser":
                    RemoveUser(context);
                    break;
                //添加菜单模块
                case "addmodule":
                    AddModule(context);
                    break;
                //移除菜单模块
                case "removemodule":
                    RemoveModule(context);
                    break;
                //默认
                default:
                    Default(context);
                    break;
            }
        }

        #region Delete删除
        private void Delete(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonRole.Delete", "删除"))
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
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            //是否被用过
            //if (new BaseRoleManager(_currentUserInfo).IsUsed(ids))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            //BaseRoleManager manager = new BaseRoleManager(_currentUserInfo);
            var manager = new BaseRoleManager(_currentUserInfo, BaseManager.GetRoleTableName(systemCode));
            //result = manager.SetDeleted(ids, true, true);
            //考虑AllowDelete
            var parameters = new List<KeyValuePair<string, object>>();
            parameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldEnabled, 0));
            parameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldDeleted, 1));

            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldAllowDelete, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldId, i));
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
            if (!CheckAction("CommonRole.UndoDelete", "撤销删除"))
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
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var recordCount = ids.Count();
            var result = 0;
            //BaseRoleManager manager = new BaseRoleManager(_currentUserInfo);
            var manager = new BaseRoleManager(_currentUserInfo, BaseManager.GetRoleTableName(systemCode));
            //result = manager.UndoSetDeleted(ids, true, true);
            //考虑AllowDelete
            var parameters = new List<KeyValuePair<string, object>>();
            parameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldEnabled, 1));
            parameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldDeleted, 0));

            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldAllowDelete, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldId, i));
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
            if (!CheckAction("CommonRole.Lock", "锁定"))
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
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var recordCount = ids.Count();
            var result = 0;
            //BaseRoleManager manager = new BaseRoleManager(_currentUserInfo);
            var manager = new BaseRoleManager(_currentUserInfo, BaseManager.GetRoleTableName(systemCode));
            //result = manager.Update(BaseUtil.FieldId, ids, new KeyValuePair<string, object>(BaseRoleEntity.FieldEnabled, 0));
            //考虑AllowEdit
            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldAllowEdit, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldId, i));
                result += manager.Update(whereParameters, new KeyValuePair<string, object>(BaseRoleEntity.FieldEnabled, 0));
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
            if (!CheckAction("CommonRole.Unlock", "解锁"))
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
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var recordCount = ids.Count();
            var result = 0;
            //BaseRoleManager manager = new BaseRoleManager(_currentUserInfo);
            var manager = new BaseRoleManager(_currentUserInfo, BaseManager.GetRoleTableName(systemCode));
            //result = manager.Update(BaseUtil.FieldId, ids, new KeyValuePair<string, object>(BaseRoleEntity.FieldEnabled, 1));
            //考虑AllowEdit
            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldAllowEdit, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseRoleEntity.FieldId, i));
                result += manager.Update(whereParameters, new KeyValuePair<string, object>(BaseRoleEntity.FieldEnabled, 1));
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

        #region AddUser添加用户
        private void AddUser(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonRole.AddUser", "添加用户"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加用户！"));
                return;
            }
            //获取参数
            var userId = RequestUtil.GetString("userId");
            if (userId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择用户，请重试！"));
                return;
            }
            var userIds = userId.Split(',');
            foreach (var i in userIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("用户编号格式有误，请重试！"));
                    return;
                }
            }
            var roleId = RequestUtil.GetString("roleId");
            if (roleId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择角色，请重试！"));
                return;
            }
            var roleIds = roleId.Split(',');
            foreach (var i in roleIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("角色编号格式有误，请重试！"));
                    return;
                }
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var recordCount = userIds.Count() * roleIds.Count();
            var result = 0;
            var manager = new BaseUserManager();
            result = manager.AddToRole(BaseSystemInfo.SystemCode, userIds, roleIds, true);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("用户添加成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("用户添加成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("用户添加失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region RemoveUser移除用户
        private void RemoveUser(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonRole.RemoveUser", "移除用户"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限移除用户！"));
                return;
            }
            //获取参数
            var userId = RequestUtil.GetString("userId");
            if (userId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择用户，请重试！"));
                return;
            }
            var userIds = userId.Split(',');
            foreach (var i in userIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("用户编号格式有误，请重试！"));
                    return;
                }
            }
            var roleId = RequestUtil.GetString("roleId");
            if (roleId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择角色，请重试！"));
                return;
            }
            var roleIds = roleId.Split(',');
            foreach (var i in roleIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("角色编号格式有误，请重试！"));
                    return;
                }
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var recordCount = userIds.Count() * roleIds.Count();
            var result = 0;
            var manager = new BaseUserManager();
            result = manager.RemoveFromRole(systemCode, userIds, roleIds);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("用户移除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("用户移除成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("用户移除失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region AddModule添加菜单模块
        private void AddModule(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonRole.AddModule", "添加菜单模块"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加菜单模块！"));
                return;
            }
            //获取参数
            var moduleId = RequestUtil.GetString("moduleId");
            if (moduleId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择菜单模块，请重试！"));
                return;
            }
            var moduleIds = moduleId.Split(',');
            foreach (var i in moduleIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("菜单模块编号格式有误，请重试！"));
                    return;
                }
            }
            var roleId = RequestUtil.GetString("roleId");
            if (roleId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择角色，请重试！"));
                return;
            }
            var roleIds = roleId.Split(',');
            foreach (var i in roleIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("角色编号格式有误，请重试！"));
                    return;
                }
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var recordCount = moduleIds.Count() * roleIds.Count();
            var result = 0;
            var manager = new BasePermissionManager(_currentUserInfo);
            result = manager.GrantRole(BaseSystemInfo.SystemCode, roleIds, moduleIds);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("菜单模块添加成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("菜单模块添加成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("菜单模块添加失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region RemoveModule移除菜单模块
        private void RemoveModule(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonRole.RemoveModule", "移除菜单模块"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限移除菜单模块！"));
                return;
            }
            //获取参数
            var moduleId = RequestUtil.GetString("moduleId");
            if (moduleId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择菜单模块，请重试！"));
                return;
            }
            var moduleIds = moduleId.Split(',');
            foreach (var i in moduleIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("菜单模块编号格式有误，请重试！"));
                    return;
                }
            }
            var roleId = RequestUtil.GetString("roleId");
            if (roleId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择角色，请重试！"));
                return;
            }
            var roleIds = roleId.Split(',');
            foreach (var i in roleIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("角色编号格式有误，请重试！"));
                    return;
                }
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var recordCount = moduleIds.Count() * roleIds.Count();
            var result = 0;
            var manager = new BasePermissionManager(_currentUserInfo);
            result = manager.RevokeRole(systemCode, roleIds, moduleIds);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("菜单模块移除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("菜单模块移除成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("菜单模块移除失败" + (recordCount - result) + "条，请重试！"));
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
            //操作权限
            if (!result && basePage.IsAuthorized(code))
            {
                result = true;
            }
            //按照操作判断
            if (!result && code.Contains("Audit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") ||
                    basePage.IsUserInRole("BaseBaseRoleAuditor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && code.Contains("UndoAudit"))
            {
                if (basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && code.Contains("Cancel"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") ||
                    basePage.IsUserInRole("BaseBaseRoleAuditor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && code.Contains("UndoCancel"))
            {
                if (basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && code.Contains("Delete"))
            {
                //允许删除
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") ||
                    basePage.IsUserInRole("BaseBaseRoleOperator") || basePage.IsUserInRole("BaseAuditor") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseRoleAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && code.Contains("UndoDelete"))
            {
                //允许撤销删除
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") ||
                    basePage.IsUserInRole("BaseBaseRoleOperator") || basePage.IsUserInRole("BaseAuditor") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseRoleAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (code.Contains("Add") || code.Contains("Save")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") ||
                    basePage.IsUserInRole("BaseBaseRoleOperator") || basePage.IsUserInRole("BaseAuditor") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseRoleAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (code.Contains("Edit") || code.Contains("Get")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") ||
                    basePage.IsUserInRole("BaseBaseRoleOperator") || basePage.IsUserInRole("BaseAuditor") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseRoleAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") ||
                    basePage.IsUserInRole("BaseBaseRoleSupervisor"))
                {
                    result = true;
                }
            }
            //子系统、父/子模块管理员
            if (!result && (basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseAdmin") ||
                basePage.IsUserInRole("BaseBaseRoleAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

