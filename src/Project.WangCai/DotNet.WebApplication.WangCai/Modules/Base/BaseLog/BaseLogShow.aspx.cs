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
/// BaseLogShow
/// 显示系统日志
///
/// 2021-07-07 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2021-07-07</date>
/// </author>
/// </remarks>
public partial class BaseLogShow : BasePage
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
        var entity = new BaseLogManager(UserInfo).GetEntity(Id);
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

            //if (entity.CompanyId != null)
            //{
                lblCompanyId.Text = Server.HtmlEncode(entity.CompanyId.ToString());
            //}

            //if (entity.UserId != null)
            //{
                lblUserId.Text = Server.HtmlEncode(entity.UserId.ToString());
            //}

            if (entity.UserName != null)
            {
                lblUserName.Text = Server.HtmlEncode(entity.UserName).Replace("\r\n", "<br />");
            }

            if (entity.RealName != null)
            {
                lblRealName.Text = Server.HtmlEncode(entity.RealName).Replace("\r\n", "<br />");
            }

            if (entity.Service != null)
            {
                lblService.Text = Server.HtmlEncode(entity.Service).Replace("\r\n", "<br />");
            }

            if (entity.TaskId != null)
            {
                lblTaskId.Text = Server.HtmlEncode(entity.TaskId).Replace("\r\n", "<br />");
            }

            if (entity.Parameters != null)
            {
                lblParameters.Text = Server.HtmlEncode(entity.Parameters).Replace("\r\n", "<br />");
            }

            if (entity.ClientIp != null)
            {
                lblClientIp.Text = Server.HtmlEncode(entity.ClientIp).Replace("\r\n", "<br />");
            }

            if (entity.ServerIp != null)
            {
                lblServerIp.Text = Server.HtmlEncode(entity.ServerIp).Replace("\r\n", "<br />");
            }

            if (entity.UrlReferrer != null)
            {
                lblUrlReferrer.Text = Server.HtmlEncode(entity.UrlReferrer).Replace("\r\n", "<br />");
            }

            if (entity.WebUrl != null)
            {
                lblWebUrl.Text = Server.HtmlEncode(entity.WebUrl).Replace("\r\n", "<br />");
            }

            //if (entity.ElapsedTicks != null)
            //{
                lblElapsedTicks.Text = Server.HtmlEncode(entity.ElapsedTicks.ToString());
            //}

            if (entity.StartTime != null)
            {
                lblStartTime.Text = ((DateTime)entity.StartTime).ToString(BaseSystemInfo.DateTimeFormat);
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
        var module = "BaseLog";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionShow || PermissionView || PermissionDisplay))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseLogAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块访客
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseLogGuest")))
        {
            allowAccess = true;
        }
        //判断权限是否含有父/本模块编码
        if (!allowAccess && (IsUserHasRoleContains("Common") || IsUserHasRoleContains("CommonLog")))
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
            ReturnUrl = "BaseLogAdmin.aspx";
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

