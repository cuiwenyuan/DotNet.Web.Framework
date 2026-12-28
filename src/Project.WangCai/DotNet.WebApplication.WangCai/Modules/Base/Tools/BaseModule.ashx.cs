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
    /// BaseModule
    /// </summary>
    public class BaseModule : IHttpHandler, IRequiresSessionState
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
                //添加角色
                case "addrole":
                    AddRole(context);
                    break;
                //移除角色
                case "removerole":
                    RemoveRole(context);
                    break;
                //添加用户
                case "adduser":
                    AddUser(context);
                    break;
                //移除菜单模块
                case "removeuser":
                    RemoveUser(context);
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
            if (!CheckAction("BaseModule.Delete", "删除"))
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
            //if (new BaseModuleManager(_currentUserInfo).IsUsed(ids))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            //BaseModuleManager manager = new BaseModuleManager(_currentUserInfo);
            var manager = new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode));
            //result = manager.SetDeleted(ids, true, true);
            //考虑AllowDelete
            var parameters = new List<KeyValuePair<string, object>>();
            parameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldEnabled, 0));
            parameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldDeleted, 1));

            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldAllowDelete, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldId, i));
                result += manager.Update(whereParameters, parameters);
            }
            if (result > 0)
            {
                manager.RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("删除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("删除成功" + result + "条，删除失败" + (recordCount - result) + "条！"));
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
            if (!CheckAction("BaseModule.UndoDelete", "撤销删除"))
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
            //BaseModuleManager manager = new BaseModuleManager(_currentUserInfo);
            var manager = new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode));
            //result = manager.UndoSetDeleted(ids, true, true);
            //考虑AllowDelete
            var parameters = new List<KeyValuePair<string, object>>();
            parameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldEnabled, 1));
            parameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldDeleted, 0));

            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldAllowDelete, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldId, i));
                result += manager.Update(whereParameters, parameters);
            }
            if (result > 0)
            {
                manager.RemoveCache();
            }
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("撤销删除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("撤销删除成功" + result + "条，撤销删除失败" + (recordCount - result) + "条！"));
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
            if (!CheckAction("BaseModule.Lock", "锁定"))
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
            //BaseModuleManager manager = new BaseModuleManager(_currentUserInfo);
            var manager = new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode));
            //result = manager.Update(BaseUtil.FieldId, ids, new KeyValuePair<string, object>(BaseModuleEntity.FieldEnabled, 0));
            //考虑AllowEdit
            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldAllowEdit, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldId, i));
                result += manager.Update(whereParameters, new KeyValuePair<string, object>(BaseModuleEntity.FieldEnabled, 0));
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
                context.Response.Write(new AshxResult().Success("锁定成功" + result + "条，锁定失败" + (recordCount - result) + "条！"));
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
            if (!CheckAction("BaseModule.Unlock", "锁定"))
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
            //BaseModuleManager manager = new BaseModuleManager(_currentUserInfo);
            var manager = new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode));
            //result = manager.Update(BaseUtil.FieldId, ids, new KeyValuePair<string, object>(BaseModuleEntity.FieldEnabled, 1));
            //考虑AllowEdit
            var whereParameters = new List<KeyValuePair<string, object>>();
            foreach (var i in ids)
            {
                whereParameters.Clear();
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldAllowEdit, 1));
                whereParameters.Add(new KeyValuePair<string, object>(BaseModuleEntity.FieldId, i));
                result += manager.Update(whereParameters, new KeyValuePair<string, object>(BaseModuleEntity.FieldEnabled, 1));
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
                context.Response.Write(new AshxResult().Success("解除锁定成功" + result + "条，解除锁定失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("解除锁定失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region AddRole添加菜单模块
        private void AddRole(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseModule.AddRole", "添加角色"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加角色！"));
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
            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
            }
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

        #region RemoveRole移除角色
        private void RemoveRole(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseModule.RemoveRole", "移除角色块"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限移除角色！"));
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
            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
            }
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

        #region AddUser添加用户
        private void AddUser(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseModule.AddUser", "添加用户"))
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
            var manager = new BasePermissionManager(_currentUserInfo);
            result = manager.GrantUser(BaseSystemInfo.SystemCode, userIds, moduleIds);
            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
            }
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
            if (!CheckAction("BaseModule.RemoveUser", "移除用户"))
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
            var manager = new BasePermissionManager(_currentUserInfo);
            result = manager.RevokeUser(BaseSystemInfo.SystemCode, userIds, moduleIds);
            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
            }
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

        #region SetTop置顶
        private void SetTop(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("BaseModule.Edit", "置顶"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限置顶！"));
                return;
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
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
            if (ids.Length > 1)
            {
                context.Response.Write(new AshxResult().Fail("只能选择一条记录！"));
                return;
            }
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
                result += new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode)).SetTop(i);
            }
            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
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
            if (!CheckAction("BaseModule.Edit", "上移"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限上移！"));
                return;
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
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
            if (ids.Length > 1)
            {
                context.Response.Write(new AshxResult().Fail("只能选择一条记录！"));
                return;
            }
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
                result += new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode)).SetUp(i);
            }
            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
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
            if (!CheckAction("BaseModule.Edit", "下移"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限下移！"));
                return;
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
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
            if (ids.Length > 1)
            {
                context.Response.Write(new AshxResult().Fail("只能选择一条记录！"));
                return;
            }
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
                result += new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode)).SetDown(i);
            }
            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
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
            if (!CheckAction("BaseModule.Edit", "置底"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限置底！"));
                return;
            }
            //获取子系统
            var systemCode = RequestUtil.GetString("SystemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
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
            if (ids.Length > 1)
            {
                context.Response.Write(new AshxResult().Fail("只能选择一条记录！"));
                return;
            }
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
                result += new BaseModuleManager(_currentUserInfo, BaseManager.GetModuleTableName(systemCode)).SetBottom(i);
            }

            if (result > 0)
            {
                new BaseModuleManager(_currentUserInfo).RemoveCache();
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
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseModuleAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseModuleAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseModuleOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseModuleOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseModuleOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseModuleOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseModuleOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseModuleOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseBaseModuleGuest") ||
                    basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseModuleOperator") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseModuleAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseModuleSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseBaseModuleAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

