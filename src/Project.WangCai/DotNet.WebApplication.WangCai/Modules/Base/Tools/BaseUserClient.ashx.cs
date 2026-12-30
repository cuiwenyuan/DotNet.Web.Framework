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
    /// BaseUserClient云用户自己管理自己的用户
    /// </summary>
    public class BaseUserClient : IHttpHandler, IRequiresSessionState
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
            if (_currentUserInfo == null)
            {
                context.Response.Write(new AshxResult().Fail("登录会话已过期，请重新登录后再试！"));
                return;
            }
            //取得处事类型
            var action = RequestUtil.GetQueryString("action").ToLower();
            //写操作强制 POST 并校验同源（读操作白名单内放行 GET）
            if (!DotNet.WebApplication.Tools.AshxWriteGuard.Guard(context, action))
            {
                return;
            }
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
                //添加角色
                case "addrole":
                    AddRole(context);
                    break;
                //移除角色
                case "removerole":
                    RemoveRole(context);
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
            if (!CheckAction("CommonUser.Delete", "删除"))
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
            var manager = new BaseUserManager();
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
                    return;
                }
                
            }
            var recordCount = ids.Count();
            var result = 0;
            result = manager.SetDeleted(ids, true, true);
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
            if (!CheckAction("CommonUser.UndoDelete", "撤销删除"))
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
            var manager = new BaseUserManager();
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            result = manager.UndoSetDeleted(ids, true, true);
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
            if (!CheckAction("CommonUser.Lock", "锁定"))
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
            var manager = new BaseUserManager();
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            result = new BaseUserLogonManager(_currentUserInfo).Lock(ids);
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
            if (!CheckAction("CommonUser.Unlock", "解锁"))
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
            var manager = new BaseUserManager();
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            result = new BaseUserLogonManager(_currentUserInfo).Unlock(ids);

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

        #region AddRole添加角色
        private void AddRole(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.AddRole", "添加角色"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加角色！"));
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
            var manager = new BaseUserManager();
            foreach (var i in userIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("用户编号格式有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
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
            //非超级管理员只能给本公司用户分配本人也拥有的角色，防止借批量授权提权到管理员角色
            var currentIsSuperAdmin = _currentUserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
            if (!currentIsSuperAdmin)
            {
                var roleManager = new BaseRoleManager();
                var basePage = new BasePage();
                foreach (var rId in roleIds)
                {
                    var roleEntity = roleManager.GetEntity(rId.ToInt());
                    if (roleEntity == null || !basePage.IsUserInRole(roleEntity.Code))
                    {
                        context.Response.Write(new AshxResult().Fail("您只能分配本人拥有的角色，无权分配其他角色！"));
                        return;
                    }
                }
            }
            var recordCount = userIds.Count() * roleIds.Count();
            var result = 0;
            result = manager.AddToRole(BaseSystemInfo.SystemCode, userIds, roleIds, true);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("角色添加成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("角色添加成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("角色添加失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region RemoveRole删除角色
        private void RemoveRole(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.RemoveRole", "移除角色"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限移除角色！"));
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
            var manager = new BaseUserManager();
            foreach (var i in userIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("用户编号格式有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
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
            var recordCount = userIds.Count() * roleIds.Count();
            var result = 0;
            result = manager.RemoveFromRole(BaseSystemInfo.SystemCode, userIds, roleIds);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("角色移除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("角色移除成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("角色移除失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region AddModule添加菜单模块
        private void AddModule(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.AddModule", "添加菜单模块"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加菜单模块！"));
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
            var manager = new BaseUserManager();
            foreach (var i in userIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("用户编号格式有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
                    return;
                }
            }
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
            var recordCount = userIds.Count() * moduleIds.Count();
            var result = 0;
            var managerPermission = new BasePermissionManager(_currentUserInfo);
            result = managerPermission.GrantUser(BaseSystemInfo.SystemCode, userIds, moduleIds);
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
            if (!CheckAction("CommonUser.RemoveModule", "移除菜单模块"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限移除菜单模块！"));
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
            var manager = new BaseUserManager();
            foreach (var i in userIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("用户编号格式有误，请重试！"));
                    return;
                }
                else if (!IsOperableCompanyUser(manager.GetEntity(i)))
                {
                    context.Response.Write(new AshxResult().Fail("所选用户不存在或不属于本公司，您只能操作本公司用户！"));
                    return;
                }
            }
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
            var recordCount = userIds.Count() * moduleIds.Count();
            var result = 0;
            var managerPermission = new BasePermissionManager(_currentUserInfo);
            result = managerPermission.RevokeUser(BaseSystemInfo.SystemCode, userIds, moduleIds);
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

        #region 本公司用户判断（CompanyId int 与 CurrentUserInfo.CompanyId string 统一转 int 比较）
        private bool IsOperableCompanyUser(BaseUserEntity targetUser)
        {
            return targetUser != null
                && _currentUserInfo != null
                && targetUser.CompanyId == _currentUserInfo.CompanyId.ToInt();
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
                return result;
            }
            //按照操作判断
            //子模块管理员
            if (!result && basePage.IsUserInRole(BaseSystemInfo.UserRolePrefix + "Admin"))
            {
                result = true;
                return result;
            }
            //本模块管理员
            if (!result && (basePage.IsUserInRole(BaseSystemInfo.UserRolePrefix + "SystemSettingAdmin") || basePage.IsUserInRole(BaseSystemInfo.UserRolePrefix + "UserAdmin")))
            {
                result = true;
                return result;
            }
            //操作权限
            if (!result && basePage.IsAuthorized(code))
            {
                result = true;
                return result;
            }
            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}
