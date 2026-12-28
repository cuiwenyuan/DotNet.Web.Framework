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
    /// BaseUserContact
    /// </summary>
    public class BaseUserContact : IHttpHandler, IRequiresSessionState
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
            if (!CheckAction("BaseUserContact.List", "获取清单"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看清单！"));
                return;
            }
            var recordCount = 0;
            var list = new List<BaseUserContactEntity>();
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
                list = new BaseUserContactManager(_currentUserInfo).GetDataTableByPage(string.Empty, string.Empty,
                string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize,
                sortExpression: sortExpression, sortDirection: sortDirection, showDisabled: false, showDeleted: false).ToList<BaseUserContactEntity>();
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
            if (!CheckAction("BaseUserContact.View", "获取实体"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看！"));
                return;
            }
            BaseUserContactEntity entity = null;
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
                entity = new BaseUserContactManager(_currentUserInfo).GetEntity(id);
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
            if (!CheckAction("BaseUserContact.Add", "添加"))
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
            //显示邮箱
            var showEmail = RequestUtil.GetInt("ShowEmail", 0);
            if (showEmail == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入显示邮箱！"));
                return;
            }
            //邮箱
            var email = RequestUtil.GetString("Email");
            //邮箱是否验证
            var emailValidated = RequestUtil.GetInt("EmailValidated", 0);
            if (emailValidated == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入邮箱是否验证！"));
                return;
            }
            //显示手机
            var showMobile = RequestUtil.GetInt("ShowMobile", 0);
            //手机
            var mobile = RequestUtil.GetString("Mobile");
            //手机是否验证
            var mobileValidated = RequestUtil.GetInt("MobileValidated", 0);
            if (mobileValidated == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入手机是否验证！"));
                return;
            }
            //手机验证时间
            var mobileValidatedTime = RequestUtil.GetString("MobileValidatedTime");
            //短号
            var shortNumber = RequestUtil.GetString("ShortNumber");
            //电话
            var telephone = RequestUtil.GetString("Telephone");
            //分机
            var extension = RequestUtil.GetString("Extension");
            //QQ
            var qq = RequestUtil.GetString("Qq");
            //旺旺
            var ww = RequestUtil.GetString("Ww");
            //即时通讯
            var im = RequestUtil.GetString("Im");
            //微信
            var weChat = RequestUtil.GetString("WeChat");
            //微信是否验证
            var weChatValidated = RequestUtil.GetInt("WeChatValidated", 0);
            if (weChatValidated == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入微信是否验证！"));
                return;
            }
            //微信OpenId
            var weChatOpenId = RequestUtil.GetString("WeChatOpenId");
            //公司主键
            var companyId = RequestUtil.GetInt("CompanyId", 0);
            if (companyId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入公司主键！"));
                return;
            }
            //公司邮箱
            var companyEmail = RequestUtil.GetString("CompanyEmail");
            //紧急联系人
            var emergencyContact = RequestUtil.GetString("EmergencyContact");
            //紧急联系手机
            var emergencyMobile = RequestUtil.GetString("EmergencyMobile");
            //紧急联系电话
            var emergencyTelephone = RequestUtil.GetString("EmergencyTelephone");

            var result = string.Empty;
            var entity = new BaseUserContactEntity();
            var manager = new BaseUserContactManager(_currentUserInfo);
            entity.UserId = userId;
            entity.ShowEmail = showEmail;
            entity.Email = Utils.DropHtml(email);
            entity.EmailValidated = emailValidated;
            entity.ShowMobile = showMobile;
            entity.Mobile = Utils.DropHtml(mobile);
            entity.MobileValidated = mobileValidated;
            entity.MobileValidatedTime = DateTime.Parse(mobileValidatedTime);
            entity.ShortNumber = Utils.DropHtml(shortNumber);
            entity.Telephone = Utils.DropHtml(telephone);
            entity.Extension = Utils.DropHtml(extension);
            entity.Qq = Utils.DropHtml(qq);
            entity.Ww = Utils.DropHtml(ww);
            entity.Im = Utils.DropHtml(im);
            entity.WeChat = Utils.DropHtml(weChat);
            entity.WeChatValidated = weChatValidated;
            entity.WeChatOpenId = Utils.DropHtml(weChatOpenId);
            entity.CompanyId = companyId;
            entity.CompanyEmail = Utils.DropHtml(companyEmail);
            entity.EmergencyContact = Utils.DropHtml(emergencyContact);
            entity.EmergencyMobile = Utils.DropHtml(emergencyMobile);
            entity.EmergencyTelephone = Utils.DropHtml(emergencyTelephone);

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
            if (!CheckAction("BaseUserContact.Edit", "修改"))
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
            var manager = new BaseUserContactManager(_currentUserInfo);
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
            //显示邮箱
            var showEmail = RequestUtil.GetInt("ShowEmail", 0);
            if (showEmail == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入显示邮箱！"));
                return;
            }
            //邮箱
            var email = RequestUtil.GetString("Email");
            //邮箱是否验证
            var emailValidated = RequestUtil.GetInt("EmailValidated", 0);
            if (emailValidated == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入邮箱是否验证！"));
                return;
            }
            //显示手机
            var showMobile = RequestUtil.GetInt("ShowMobile", 0);
            //手机
            var mobile = RequestUtil.GetString("Mobile");
            //手机是否验证
            var mobileValidated = RequestUtil.GetInt("MobileValidated", 0);
            if (mobileValidated == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入手机是否验证！"));
                return;
            }
            //手机验证时间
            var mobileValidatedTime = RequestUtil.GetString("MobileValidatedTime");
            //短号
            var shortNumber = RequestUtil.GetString("ShortNumber");
            //电话
            var telephone = RequestUtil.GetString("Telephone");
            //分机
            var extension = RequestUtil.GetString("Extension");
            //QQ
            var qq = RequestUtil.GetString("Qq");
            //旺旺
            var ww = RequestUtil.GetString("Ww");
            //即时通讯
            var im = RequestUtil.GetString("Im");
            //微信
            var weChat = RequestUtil.GetString("WeChat");
            //微信是否验证
            var weChatValidated = RequestUtil.GetInt("WeChatValidated", 0);
            if (weChatValidated == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入微信是否验证！"));
                return;
            }
            //微信OpenId
            var weChatOpenId = RequestUtil.GetString("WeChatOpenId");
            //公司主键
            var companyId = RequestUtil.GetInt("CompanyId", 0);
            if (companyId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入公司主键！"));
                return;
            }
            //公司邮箱
            var companyEmail = RequestUtil.GetString("CompanyEmail");
            //紧急联系人
            var emergencyContact = RequestUtil.GetString("EmergencyContact");
            //紧急联系手机
            var emergencyMobile = RequestUtil.GetString("EmergencyMobile");
            //紧急联系电话
            var emergencyTelephone = RequestUtil.GetString("EmergencyTelephone");

            var result = 0;
            entity.UserId = userId;
            entity.ShowEmail = showEmail;
            entity.Email = Utils.DropHtml(email);
            entity.EmailValidated = emailValidated;
            entity.ShowMobile = showMobile;
            entity.Mobile = Utils.DropHtml(mobile);
            entity.MobileValidated = mobileValidated;
            entity.MobileValidatedTime = DateTime.Parse(mobileValidatedTime);
            entity.ShortNumber = Utils.DropHtml(shortNumber);
            entity.Telephone = Utils.DropHtml(telephone);
            entity.Extension = Utils.DropHtml(extension);
            entity.Qq = Utils.DropHtml(qq);
            entity.Ww = Utils.DropHtml(ww);
            entity.Im = Utils.DropHtml(im);
            entity.WeChat = Utils.DropHtml(weChat);
            entity.WeChatValidated = weChatValidated;
            entity.WeChatOpenId = Utils.DropHtml(weChatOpenId);
            entity.CompanyId = companyId;
            entity.CompanyEmail = Utils.DropHtml(companyEmail);
            entity.EmergencyContact = Utils.DropHtml(emergencyContact);
            entity.EmergencyMobile = Utils.DropHtml(emergencyMobile);
            entity.EmergencyTelephone = Utils.DropHtml(emergencyTelephone);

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
            if (!CheckAction("BaseUserContact.Delete", "删除"))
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
            //if (new BaseUserContactManager(_currentUserInfo).IsUsed(ids, BaseUserContactEntity.CurrentTableName, BaseUserContactEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new BaseUserContactManager(_currentUserInfo);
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
            if (!CheckAction("BaseUserContact.UndoDelete", "撤销删除"))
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
            var manager = new BaseUserContactManager(_currentUserInfo);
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
            if (!CheckAction("BaseUserContact.Enable", "启用"))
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
            var manager = new BaseUserContactManager(_currentUserInfo);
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
            if (!CheckAction("BaseUserContact.Disable", "禁用"))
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
            var manager = new BaseUserContactManager(_currentUserInfo);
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
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserContactAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserContactAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserContactOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserContactOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserContactOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserContactOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserContactOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserContactOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseGuest") || basePage.IsUserInRole("BaseBaseUserContactGuest") ||
                    basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseOperator") || basePage.IsUserInRole("BaseBaseUserContactOperator") ||
                    basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseAuditor") || basePage.IsUserInRole("BaseBaseUserContactAuditor") ||
                    basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseSupervisor") || basePage.IsUserInRole("BaseBaseUserContactSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseAdmin") || basePage.IsUserInRole("BaseBaseUserContactAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

