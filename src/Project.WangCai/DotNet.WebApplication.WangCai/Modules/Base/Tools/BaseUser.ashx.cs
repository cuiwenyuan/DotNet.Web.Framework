using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.SessionState;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;

namespace DotNet.WebApplication.Modules.Base.Tools
{

    /// <summary>
    /// BaseUser
    /// </summary>
    public class BaseUser : IHttpHandler, IRequiresSessionState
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
                //DailyUserReport统计
                case "dailyuserreport":
                    DailyUserReport(context);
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
                //锁定
                case "lock":
                    Lock(context);
                    break;
                //解锁
                case "unlock":
                    Unlock(context);
                    break;
                //强制下线
                case "forceoffline":
                    ForceOffline(context);
                    break;
                //设置管理员
                case "setadministrator":
                    SetAdministrator(context);
                    break;
                //撤销管理员
                case "undosetadministrator":
                    UndoSetAdministrator(context);
                    break;
                //设置并发
                case "setconcurrentuser":
                    SetConcurrentUser(context);
                    break;
                //撤销并发
                case "undosetconcurrentuser":
                    UndoSetConcurrentUser(context);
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
                //添加菜单模块
                case "copypermission":
                    CopyPermission(context);
                    break;
                //默认
                default:
                    Default(context);
                    break;
            }
        }

        #region 获取每日用户报表DailyUserReport
        private void DailyUserReport(HttpContext context)
        {
            //检查操作权限（与 Base/Default.aspx 首页门槛一致：管理员、BaseAdmin、BaseGuest 及以上角色）
            if (!CheckAction("BaseUser.Get", "每日用户报表"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看每日用户报表！"));
                return;
            }
            //devbridgeAutocomplete dataType默认为text，只要输出为json格式的字符串即可
            //context.Response.ContentType = "application/json";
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
                context.Response.Write(new AshxResult().Fail("系统启用日期格式不正确！"));
                return;
            }
            var endTime = RequestUtil.GetString("SystemEndDate");
            if (!endTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(endTime))
            {
                context.Response.Write(new AshxResult().Fail("系统到期日期格式不正确！"));
                return;
            }
            if (!startTime.IsNullOrEmpty() && !endTime.IsNullOrEmpty() && DateTime.Parse(startTime) > DateTime.Parse(endTime))
            {
                context.Response.Write(new AshxResult().Fail("开始日期不能大于结束日期！"));
                return;
            }
            //查询条件
            var query = RequestUtil.GetQueryString("query");
            var dt = new BaseUserManager().DailyUserReport(days, startTime, endTime);
            //if (dt == null)
            //{
            //    context.Response.Write("{ \"info\":\"没有数据\", \"status\":\"n\" }");
            //    return;
            //}
            //手工拼 JSON 时必须保证 data 部分一定为合法 JSON：
            //dt 为 null 时原来会输出 {"data": }（非法 JSON），序列化异常时同样会输出半截内容
            var dataJson = "[]";
            try
            {
                if (dt != null)
                {
                    var json = JsonUtil.DataTableToJson(dt);
                    if (!json.IsNullOrEmpty())
                    {
                        dataJson = json;
                    }
                }
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);
                dataJson = "[]";
            }
            context.Response.ContentType = "application/json";
            context.Response.Write("{\"data\":" + dataJson + "}");
        }
        #endregion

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
            var manager = new BaseUserManager(_currentUserInfo);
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
            if (!CheckAction("BaseUser.UndoDelete", "撤销删除"))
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
            var manager = new BaseUserManager(_currentUserInfo);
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
            if (!CheckAction("BaseUser.Enable", "启用"))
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
            var manager = new BaseUserManager(_currentUserInfo);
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
            if (!CheckAction("BaseUser.Disable", "禁用"))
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
            var manager = new BaseUserManager(_currentUserInfo);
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

        #region ForceOffline强制下线
        private void ForceOffline(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.ForceOffline", "强制下线"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限强制下线！"));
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
            result = manager.ForceOffline(ids);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("强制下线成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("强制下线成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("强制下线失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region Admin设置管理员
        private void SetAdministrator(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.SetAdministrator", "设置管理员"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限设置管理员！"));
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
            var manager = new BaseUserManager();
            result = manager.SetAdministrator(ids);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("设置管理员成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("设置管理员成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("设置管理员失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region UndoSetAdministrator撤销管理员
        private void UndoSetAdministrator(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.UndoSetAdministrator", "撤销管理员"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限撤销管理员！"));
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
            var manager = new BaseUserManager();
            result = manager.UndoSetAdministrator(ids);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("撤销管理员成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("撤销管理员成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("撤销管理员失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region SetConcurrentUser设置并发用户
        private void SetConcurrentUser(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.ConcurrentUser", "设置并发用户"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限设置并发用户！"));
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
            result = manager.SetConcurrentUser(ids);

            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("设置并发用户成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("设置并发用户成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("设置并发用户失败" + (recordCount - result) + "条，请重试！"));
                return;
            }
        }
        #endregion

        #region UndoSetConcurrentUser撤销设置并发用户
        private void UndoSetConcurrentUser(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.UndoSetConcurrentUser", "撤销设置并发用户"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限撤销设置并发用户！"));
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
            result = manager.UndoSetConcurrentUser(ids);

            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("撤销设置并发用户成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("撤销设置并发用户成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("撤销设置并发用户失败" + (recordCount - result) + "条，请重试！"));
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
            var recordCount = userIds.Count() * roleIds.Count();
            var result = 0;
            var manager = new BaseUserManager();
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
            var recordCount = userIds.Count() * roleIds.Count();
            var result = 0;
            var manager = new BaseUserManager();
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

        #region CopyPermission复制权限
        private void CopyPermission(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("CommonUser.CopyPermission", "复制权限"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限复制权限！"));
                return;
            }
            //获取参数
            var systemCode = RequestUtil.GetString("systemCode");
            if (systemCode.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择子系统，请重试！"));
                return;
            }
            var targetUserId = RequestUtil.GetString("targetUserId");
            if (targetUserId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择目标用户，请重试！"));
                return;
            }
            var targetUserIds = targetUserId.Split(',');
            foreach (var i in targetUserIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("用户编号格式有误，请重试！"));
                    return;
                }
            }
            var referenceUserId = RequestUtil.GetString("referenceUserId");
            if (referenceUserId.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("未选择要参考的用户，请重试！"));
                return;
            }
            var referenceUserIds = referenceUserId.Split(',');
            foreach (var i in referenceUserIds)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("参考用户编号格式有误，请重试！"));
                    return;
                }
            }
            var recordCount = targetUserIds.Count() * referenceUserIds.Count();
            var result = 0;
            var manager = new BaseUserManager(_currentUserInfo);
            result = manager.CopyPermission(systemCode, referenceUserIds, targetUserIds);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("用户权限复制成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("用户权限复制成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("用户权限复制失败" + (recordCount - result) + "条，请重试！"));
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
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseBaseUserGuest") ||
                    basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserOperator") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseUserSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseBaseUserAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}
