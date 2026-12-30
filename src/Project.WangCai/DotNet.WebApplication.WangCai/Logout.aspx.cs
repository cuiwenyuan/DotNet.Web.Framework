//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Web.Security;

using DotNet.Business;
using DotNet.Util;

/// <summary>
/// Logout
/// 退出系统
///
/// 修改记录
///
///		2012-01-29 版本：1.0 JiRiGaLa 整理实现多系统的统一退出功能。
///
/// 版本：1.0
///
/// <author>
///		<name>Troy.Cui</name>
///		<date>2012-01-29</date>
/// </author>
/// </summary>
public partial class Logout : BasePage
{
    #region public string ReturnUrl 目的跳转页面
    public string ReturnUrl
    {
        get => hfReturnUrl.Value;
        set => hfReturnUrl.Value = value;
    }
    #endregion

    #region public void GetParameters() 获得页面参数
    /// <summary>
    /// 获得页面参数
    /// </summary>
    public void GetParameter()
    {
        if (Page.Request["ReturnUrl"] != null)
        {
            ReturnUrl = Page.Request["ReturnUrl"];
        }
        else
        {
            //if (Request.UrlReferrer != null)
            //{
            //    // 不是本页面时
            //    if (!(Request.UrlReferrer.ToString().IndexOf("Login.aspx", StringComparison.OrdinalIgnoreCase) > 0))
            //    {
            //        ReturnUrl = Request.UrlReferrer.ToString();
            //    }
            //}
        }
    }
    #endregion

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        GetParameter();
        WebUtil.Logout(false, UserInfo);
        // 重新定位到登录页面
        Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(ReturnUrl), true);
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            DoPageLoad();
        }
    }
}