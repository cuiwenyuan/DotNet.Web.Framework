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
/// BaseUserContactShow
/// 显示用户联系方式
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseUserContactShow : BasePage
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
        var entity = new BaseUserContactManager(UserInfo).GetEntity(Id);
        if (entity == null)
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
            Page.Response.End();
        }
        else if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && UserInfo.CompanyId.ToInt() != entity.CompanyId && entity.CompanyId != 0)
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
            Page.Response.End();
        }
        else
        {

            //if (entity.UserId != null)
            //{
                lblUserId.Text = Server.HtmlEncode(entity.UserId.ToString());
            //}

            //if (entity.ShowEmail != null)
            //{
                lblShowEmail.Text = Server.HtmlEncode(entity.ShowEmail.ToString());
            //}

            if (entity.Email != null)
            {
                var canViewEmail = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled
                    || entity.UserId.ToString() == UserInfo.Id
                    || entity.ShowEmail == 1;
                lblEmail.Text = canViewEmail ? Server.HtmlEncode(entity.Email).Replace("\r\n", "<br />") : "不公开";
            }

            //if (entity.EmailValidated != null)
            //{
                lblEmailValidated.Text = Server.HtmlEncode(entity.EmailValidated.ToString());
            //}

            //if (entity.ShowMobile != null)
            //{
                lblShowMobile.Text = Server.HtmlEncode(entity.ShowMobile.ToString());
            //}

            if (entity.Mobile != null)
            {
                var canViewMobile = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled
                    || entity.UserId.ToString() == UserInfo.Id
                    || entity.ShowMobile == 1;
                lblMobile.Text = canViewMobile ? Server.HtmlEncode(entity.Mobile).Replace("\r\n", "<br />") : "不公开";
            }

            //if (entity.MobileValidated != null)
            //{
                lblMobileValidated.Text = Server.HtmlEncode(entity.MobileValidated.ToString());
            //}

            if (entity.MobileValidatedTime != null)
            {
                lblMobileValidatedTime.Text = ((DateTime)entity.MobileValidatedTime).ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.ShortNumber != null)
            {
                lblShortNumber.Text = Server.HtmlEncode(entity.ShortNumber).Replace("\r\n", "<br />");
            }

            if (entity.Telephone != null)
            {
                lblTelephone.Text = Server.HtmlEncode(entity.Telephone).Replace("\r\n", "<br />");
            }

            if (entity.Extension != null)
            {
                lblExtension.Text = Server.HtmlEncode(entity.Extension).Replace("\r\n", "<br />");
            }

            if (entity.Qq != null)
            {
                lblQq.Text = Server.HtmlEncode(entity.Qq).Replace("\r\n", "<br />");
            }

            if (entity.Ww != null)
            {
                lblWw.Text = Server.HtmlEncode(entity.Ww).Replace("\r\n", "<br />");
            }

            if (entity.Im != null)
            {
                lblIm.Text = Server.HtmlEncode(entity.Im).Replace("\r\n", "<br />");
            }

            if (entity.WeChat != null)
            {
                lblWeChat.Text = Server.HtmlEncode(entity.WeChat).Replace("\r\n", "<br />");
            }

            //if (entity.WeChatValidated != null)
            //{
                lblWeChatValidated.Text = Server.HtmlEncode(entity.WeChatValidated.ToString());
            //}

            if (entity.WeChatOpenId != null)
            {
                lblWeChatOpenId.Text = Server.HtmlEncode(entity.WeChatOpenId).Replace("\r\n", "<br />");
            }

            //if (entity.CompanyId != null)
            //{
                lblCompanyId.Text = Server.HtmlEncode(entity.CompanyId.ToString());
            //}

            if (entity.CompanyEmail != null)
            {
                lblCompanyEmail.Text = Server.HtmlEncode(entity.CompanyEmail).Replace("\r\n", "<br />");
            }

            if (entity.EmergencyContact != null)
            {
                lblEmergencyContact.Text = Server.HtmlEncode(entity.EmergencyContact).Replace("\r\n", "<br />");
            }

            if (entity.EmergencyMobile != null)
            {
                lblEmergencyMobile.Text = Server.HtmlEncode(entity.EmergencyMobile).Replace("\r\n", "<br />");
            }

            if (entity.EmergencyTelephone != null)
            {
                lblEmergencyTelephone.Text = Server.HtmlEncode(entity.EmergencyTelephone).Replace("\r\n", "<br />");
            }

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
        var module = "BaseUserContact";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionShow || PermissionView || PermissionDisplay))
        {
            allowAccess = true;
        }
        //判断是否含有以本模块编码开头的角色
        if (!allowAccess && IsUserHasRoleStartWith("BaseBaseUserContact"))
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
            ReturnUrl = "BaseUserContactAdmin.aspx";
        }
        if (ReturnUrl.Contains("Layer"))
        {
            Msg.LayerAlert("正在关闭...", false, true, 500);
        }
        else
        {
            Page.Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(ReturnUrl));
        }
    }
}

