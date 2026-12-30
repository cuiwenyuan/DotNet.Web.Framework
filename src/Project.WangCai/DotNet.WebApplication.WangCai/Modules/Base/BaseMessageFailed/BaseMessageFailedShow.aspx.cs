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
/// BaseMessageFailedShow
/// 显示失败消息
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseMessageFailedShow : BasePage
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
        var entity = new BaseMessageFailedManager(UserInfo).GetEntity(Id);
        if (entity == null)
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
            Page.Response.End();
        }
        else if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && UserInfo.CompanyId.ToInt() != entity.UserCompanyId && entity.UserCompanyId != 0)
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
            Page.Response.End();
        }
        else
        {

            if (entity.Source != null)
            {
                lblSource.Text = Server.HtmlEncode(entity.Source).Replace("\r\n", "<br />");
            }

            if (entity.MessageType != null)
            {
                lblMessageType.Text = Server.HtmlEncode(entity.MessageType).Replace("\r\n", "<br />");
            }

            if (entity.Recipient != null)
            {
                lblRecipient.Text = Server.HtmlEncode(entity.Recipient).Replace("\r\n", "<br />");
            }

            if (entity.Subject != null)
            {
                lblSubject.Text = Server.HtmlEncode(entity.Subject).Replace("\r\n", "<br />");
            }

            if (entity.Body != null)
            {
                lblBody.Text = Server.HtmlEncode(entity.Body).Replace("\r\n", "<br />");
            }

            //if (entity.FailCount != null)
            //{
                lblFailCount.Text = Server.HtmlEncode(entity.FailCount.ToString());
            //}

            if (entity.Error != null)
            {
                lblError.Text = Server.HtmlEncode(entity.Error).Replace("\r\n", "<br />");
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
        var module = "BaseMessageFailed";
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
        if (!allowAccess && IsUserHasRoleStartWith("BaseBaseMessageFailed"))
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
            ReturnUrl = "BaseMessageFailedAdmin.aspx";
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

