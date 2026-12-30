//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;
//using DotNet.Business;

/// <remarks>
/// BaseUserLogonShow
/// 显示用户登录信息
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseUserLogonShow : BasePage
{
    /// <summary>
    /// 主键
    /// </summary>
    private string Id
    {
        get => hfId.Value;
        set => hfId.Value = value;
    }

    /// <summary>
    /// 返回页面
    /// </summary>
    public string ReturnUrl
    {
        get => hfReturnUrl.Value;
        set => hfReturnUrl.Value = value;
    }

    #region private void GetParameter() 获取参数
    /// <summary>
    /// 获取参数
    /// </summary>
    private void GetParameter()
    {
        if (Page.Request["Id"] != null)
        {
            Id = Page.Request["Id"];
        }
        if (Page.Request["ReturnUrl"] != null)
        {
            ReturnUrl = Page.Request["ReturnUrl"];
        }
    }
    #endregion

    #region private void ShowEntity()
    /// <summary>
    /// 显示实体
    /// </summary>
    private void ShowEntity()
    {
        var entity = new BaseUserLogonManager(UserInfo).GetEntity(Id);
        if (entity == null)
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
            Page.Response.End();
        }
        //else if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && UserInfo.CompanyId.ToInt() != entity.UserCompanyId && entity.UserCompanyId != 0)
        //{
            ////重新定向到内容没找到页面
            //Page.Response.Redirect(WebUtil.NotFoundPage);
            //Page.Response.End();
        //}
        else
        {

            //if (entity.UserId != null)
            //{
                lblUserId.Text = Server.HtmlEncode(entity.UserId.ToString());
            //}

            if (entity.UserPassword != null)
            {
                lblUserPassword.Text = Server.HtmlEncode(entity.UserPassword).Replace("\r\n", "<br />");
            }

            if (entity.OpenId != null)
            {
                lblOpenId.Text = Server.HtmlEncode(entity.OpenId).Replace("\r\n", "<br />");
            }

            if (entity.AllowStartTime != null)
            {
                lblAllowStartTime.Text = ((DateTime)entity.AllowStartTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.AllowEndTime != null)
            {
                lblAllowEndTime.Text = ((DateTime)entity.AllowEndTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.LockStartTime != null)
            {
                lblLockStartTime.Text = ((DateTime)entity.LockStartTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.LockEndTime != null)
            {
                lblLockEndTime.Text = ((DateTime)entity.LockEndTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.FirstVisitTime != null)
            {
                lblFirstVisitTime.Text = ((DateTime)entity.FirstVisitTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.PreviousVisitTime != null)
            {
                lblPreviousVisitTime.Text = ((DateTime)entity.PreviousVisitTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.LastVisitTime != null)
            {
                lblLastVisitTime.Text = ((DateTime)entity.LastVisitTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.ChangePasswordTime != null)
            {
                lblChangePasswordTime.Text = ((DateTime)entity.ChangePasswordTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            //if (entity.LogonCount != null)
            //{
                lblLogonCount.Text = Server.HtmlEncode(entity.LogonCount.ToString());
            //}

            //if (entity.ConcurrentUser != null)
            //{
                lblConcurrentUser.Text = Server.HtmlEncode(entity.ConcurrentUser.ToString());
            //}

            //if (entity.ShowCount != null)
            //{
                lblShowCount.Text = Server.HtmlEncode(entity.ShowCount.ToString());
            //}

            //if (entity.PasswordErrorCount != null)
            //{
                lblPasswordErrorCount.Text = Server.HtmlEncode(entity.PasswordErrorCount.ToString());
            //}

            //if (entity.UserOnline != null)
            //{
                lblUserOnline.Text = Server.HtmlEncode(entity.UserOnline.ToString());
            //}

            //if (entity.CheckIpAddress != null)
            //{
                lblCheckIpAddress.Text = Server.HtmlEncode(entity.CheckIpAddress.ToString());
            //}

            if (entity.VerificationCode != null)
            {
                lblVerificationCode.Text = Server.HtmlEncode(entity.VerificationCode).Replace("\r\n", "<br />");
            }

            if (entity.IpAddress != null)
            {
                lblIpAddress.Text = Server.HtmlEncode(entity.IpAddress).Replace("\r\n", "<br />");
            }

            if (entity.MacAddress != null)
            {
                lblMacAddress.Text = Server.HtmlEncode(entity.MacAddress).Replace("\r\n", "<br />");
            }

            if (entity.Question != null)
            {
                lblQuestion.Text = Server.HtmlEncode(entity.Question).Replace("\r\n", "<br />");
            }

            if (entity.AnswerQuestion != null)
            {
                lblAnswerQuestion.Text = Server.HtmlEncode(entity.AnswerQuestion).Replace("\r\n", "<br />");
            }

            if (entity.Salt != null)
            {
                lblSalt.Text = Server.HtmlEncode(entity.Salt).Replace("\r\n", "<br />");
            }

            if (entity.OpenIdTimeoutTime != null)
            {
                lblOpenIdTimeoutTime.Text = ((DateTime)entity.OpenIdTimeoutTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.SystemCode != null)
            {
                lblSystemCode.Text = Server.HtmlEncode(entity.SystemCode).Replace("\r\n", "<br />");
            }

            if (entity.IpAddressName != null)
            {
                lblIpAddressName.Text = Server.HtmlEncode(entity.IpAddressName).Replace("\r\n", "<br />");
            }

            //if (entity.PasswordStrength != null)
            //{
                lblPasswordStrength.Text = Server.HtmlEncode(entity.PasswordStrength.ToString());
            //}

            if (entity.ComputerName != null)
            {
                lblComputerName.Text = Server.HtmlEncode(entity.ComputerName).Replace("\r\n", "<br />");
            }

            //if (entity.NeedModifyPassword != null)
            //{
                lblNeedModifyPassword.Text = Server.HtmlEncode(entity.NeedModifyPassword.ToString());
            //}

        }
    }
    #endregion

    #region private void SetControl() 设置控件状态
    /// <summary>
    /// 设置控件状态
    /// </summary>
    private void SetControl()
    {
        if (ReturnUrl.IsNullOrEmpty())
        {
            //这里显示关闭其实也不错
            //btnReturn.Text = "关闭";
            //btnReturn.OnClientClick = "window.close();";
            btnReturn.Visible = false;
        }
        else
        {
            btnReturn.Visible = true;
        }
    }
    #endregion

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        //获取参数
        GetParameter();
        if (Id.IsNullOrEmpty())
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
        }
        else
        {
            //显示实体
            ShowEntity();
        }
        // 设置控件状态
        SetControl();
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        //WebUtil.CheckIsLogon(url);
        WebUtil.CheckIsLogon();
        //获得页面的权限
        GetPermissions();
        if (!Page.IsPostBack)
        {
            //页面初次加载时的动作
            DoPageLoad();
        }
    }

    #region private void GetPermissions() 获得页面的权限
    /// <summary>
    /// 获得页面的权限
    /// </summary>
    private void GetPermissions()
    {
        //操作权限
        var module = "BaseUserLogon";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionShow || PermissionView || PermissionDisplay))
        {
            allowAccess = true;
        }
        //判断是否为系统自带的角色
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseOperator") || IsUserInRole("BaseAuditor") || IsUserInRole("BaseSupervisor") || IsUserInRole("BaseAdmin")))
        {
            allowAccess = true;
        }
        //判断是否含有以本模块编码开头的角色
        if (!allowAccess && IsUserHasRoleStartWith("BaseBaseUserLogon"))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseOperator") || IsUserInRole("BaseAuditor") || IsUserInRole("BaseSupervisor") || IsUserInRole("BaseAdmin")))
        {
            allowAccess = true;
        }
        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion

    protected void btnReturn_Click(object sender, EventArgs e)
    {
        if (ReturnUrl.IsNullOrEmpty())
        {
            ReturnUrl = "BaseUserLogonAdmin.aspx";
        }
        if (ReturnUrl.Contains("Layer"))
        {
            Msg.LayerAlert("正在关闭...", false, true, 500);
        }
        else
        {
            Page.Response.Redirect(ReturnUrl);
        }
    }
}

