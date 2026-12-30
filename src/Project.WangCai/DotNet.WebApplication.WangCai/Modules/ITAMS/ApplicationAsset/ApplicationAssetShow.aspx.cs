//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2023, DotNet.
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
/// ApplicationAssetShow
/// 显示应用资产
///
/// 2022-03-01 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2022-03-01</date>
/// </author>
/// </remarks>
public partial class ApplicationAssetShow : BasePage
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

    #region private void GetParameter() 读取参数
    /// <summary>
    /// 读取参数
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
        var entity = new ApplicationAssetManager(UserInfo).GetEntity(Id);
        if (entity == null)
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
            Page.Response.End();
        }
        //else if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !UserInfo.CompanyId.Equals(entity.UserCompanyId.ToString()) && entity.UserCompanyId != 0)
        //{
            ////重新定向到内容没找到页面
            //Page.Response.Redirect(WebUtil.NotFoundPage);
            //Page.Response.End();
        //}
        else
        {

            if (entity.ApplicationCode != null)
            {
                lblApplicationCode.Text = Server.HtmlEncode(entity.ApplicationCode).Replace("\r\n", "<br />");
            }

            if (entity.ApplicationName != null)
            {
                lblApplicationName.Text = Server.HtmlEncode(entity.ApplicationName).Replace("\r\n", "<br />");
            }

            if (entity.ApplicationGroup != null)
            {
                lblApplicationGroup.Text = Server.HtmlEncode(entity.ApplicationGroup).Replace("\r\n", "<br />");
            }

            if (entity.ApplicationType != null)
            {
                lblApplicationType.Text = Server.HtmlEncode(entity.ApplicationType).Replace("\r\n", "<br />");
            }

            if (entity.ApplicationUrl != null)
            {
                lblApplicationUrl.Text = Server.HtmlEncode(entity.ApplicationUrl).Replace("\r\n", "<br />");
            }

            if (entity.ApplicationServer != null)
            {
                lblApplicationServer.Text = Server.HtmlEncode(entity.ApplicationServer).Replace("\r\n", "<br />");
            }

            if (entity.DatabaseServer != null)
            {
                lblDatabaseServer.Text = Server.HtmlEncode(entity.DatabaseServer).Replace("\r\n", "<br />");
            }

            if (entity.RedisServer != null)
            {
                lblRedisServer.Text = Server.HtmlEncode(entity.RedisServer).Replace("\r\n", "<br />");
            }

            if (entity.ApiServer != null)
            {
                lblApiServer.Text = Server.HtmlEncode(entity.ApiServer).Replace("\r\n", "<br />");
            }

            if (entity.Location != null)
            {
                lblLocation.Text = Server.HtmlEncode(entity.Location).Replace("\r\n", "<br />");
            }

            if (entity.Owner != null)
            {
                lblOwner.Text = Server.HtmlEncode(entity.Owner).Replace("\r\n", "<br />");
            }

            if (entity.Status != null)
            {
                lblStatus.Text = Server.HtmlEncode(entity.Status).Replace("\r\n", "<br />");
            }

            if (entity.SourceCode != null)
            {
                lblSourceCode.Text = Server.HtmlEncode(entity.SourceCode).Replace("\r\n", "<br />");
            }

            if (entity.Dependency != null)
            {
                lblDependency.Text = Server.HtmlEncode(entity.Dependency).Replace("\r\n", "<br />");
            }

            if (entity.ActivationDate != null)
            {
                lblActivationDate.Text = ((DateTime)entity.ActivationDate).ToString(BaseSystemInfo.DateFormat);
            }

            if (entity.ExpirationDate != null)
            {
                lblExpirationDate.Text = ((DateTime)entity.ExpirationDate).ToString(BaseSystemInfo.DateFormat);
            }

            if (entity.AdministratorAccount != null)
            {
                lblAdministratorAccount.Text = Server.HtmlEncode(entity.AdministratorAccount).Replace("\r\n", "<br />");
            }

            if (entity.TestAccount != null)
            {
                lblTestAccount.Text = Server.HtmlEncode(entity.TestAccount).Replace("\r\n", "<br />");
            }

            if (entity.Description != null)
            {
                lblDescription.Text = Server.HtmlEncode(entity.Description).Replace("\r\n", "<br />");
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
        //读取参数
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
        var module = "ApplicationAsset";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionShow || PermissionView || PermissionDisplay))
        {
            allowAccess = true;
        }
        //判断是否为系统自带的角色
        if (!allowAccess && (IsUserInRole("ITAMSGuest") || IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSAuditor") || IsUserInRole("ITAMSSupervisor") || IsUserInRole("ITAMSAdmin")))
        {
            allowAccess = true;
        }
        //判断是否含有以本模块编码开头的角色
        if (!allowAccess && (IsUserHasRoleStartWith("ITAMSApplicationAsset")))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("ITAMSGuest") || IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSAuditor") || IsUserInRole("ITAMSSupervisor") || IsUserInRole("ITAMSAdmin")))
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
            ReturnUrl = "ApplicationAssetAdmin.aspx";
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

