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
/// MetadataTableShow
/// 显示元数据表
///
/// 2021-12-07 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2021-12-07</date>
/// </author>
/// </remarks>
public partial class GuidGenerator : BasePage
{
    #region private void ShowEntity()
    /// <summary>
    /// 显示实体
    /// </summary>
    private void ShowEntity()
    {

    }
    #endregion

    #region private void SetControl() 设置控件状态
    /// <summary>
    /// 设置控件状态
    /// </summary>
    private void SetControl()
    {

    }
    #endregion

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        //获取参数
        //GetParameter();
        //显示实体
        ShowEntity();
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
        var module = "GuidGenerator";
        GetActionPermission(module);

        var allowAccess = true;
        //var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && PermissionShow)
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("WangCaiMaAdmin") || IsUserInRole("WangCaiMaAdmin") || IsUserInRole("WangCaiMaMetadataTableAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块访客
        if (!allowAccess && (IsUserInRole("WangCaiMaGuest") || IsUserInRole("WangCaiMaGuest") || IsUserInRole("WangCaiMaMetadataTableGuest")))
        {
            allowAccess = true;
        }
        //判断权限是否含有父/本模块编码
        if (!allowAccess && (IsUserHasRoleContains("WangCaiMa") || IsUserHasRoleContains("WangCaiMaMetadataTable")))
        {
            allowAccess = true;
        }
        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion

}
