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
/// ServerAssetShow
/// 显示服务器资产
///
/// 2022-03-01 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2022-03-01</date>
/// </author>
/// </remarks>
public partial class ServerAssetShow : BasePage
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
        var entity = new ServerAssetManager(UserInfo).GetEntity(Id);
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

            if (entity.ServerCode != null)
            {
                lblServerCode.Text = Server.HtmlEncode(entity.ServerCode).Replace("\r\n", "<br />");
            }

            if (entity.ServerName != null)
            {
                lblServerName.Text = Server.HtmlEncode(entity.ServerName).Replace("\r\n", "<br />");
            }

            if (entity.ServerIp != null)
            {
                lblServerIp.Text = Server.HtmlEncode(entity.ServerIp).Replace("\r\n", "<br />");
            }

            if (entity.ServerGroup != null)
            {
                lblServerGroup.Text = Server.HtmlEncode(entity.ServerGroup).Replace("\r\n", "<br />");
            }

            if (entity.ServerType != null)
            {
                lblServerType.Text = Server.HtmlEncode(entity.ServerType).Replace("\r\n", "<br />");
            }

            if (entity.Location != null)
            {
                lblLocation.Text = Server.HtmlEncode(entity.Location).Replace("\r\n", "<br />");
            }

            if (entity.Os != null)
            {
                lblOs.Text = Server.HtmlEncode(entity.Os).Replace("\r\n", "<br />");
            }

            if (entity.Cpu != null)
            {
                lblCpu.Text = Server.HtmlEncode(entity.Cpu).Replace("\r\n", "<br />");
            }

            if (entity.HardDisk != null)
            {
                lblHardDisk.Text = Server.HtmlEncode(entity.HardDisk).Replace("\r\n", "<br />");
            }

            if (entity.Memory != null)
            {
                lblMemory.Text = Server.HtmlEncode(entity.Memory).Replace("\r\n", "<br />");
            }

            if (entity.Configuration != null)
            {
                lblConfiguration.Text = Server.HtmlEncode(entity.Configuration).Replace("\r\n", "<br />");
            }

            if (entity.Application != null)
            {
                lblApplication.Text = Server.HtmlEncode(entity.Application).Replace("\r\n", "<br />");
            }

            if (entity.Owner != null)
            {
                lblOwner.Text = Server.HtmlEncode(entity.Owner).Replace("\r\n", "<br />");
            }

            if (entity.Status != null)
            {
                lblStatus.Text = Server.HtmlEncode(entity.Status).Replace("\r\n", "<br />");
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
        var module = "ServerAsset";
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
        if (!allowAccess && (IsUserHasRoleStartWith("ITAMSServerAsset")))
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
            ReturnUrl = "ServerAssetAdmin.aspx";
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

