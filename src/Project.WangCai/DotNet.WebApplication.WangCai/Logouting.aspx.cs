//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Threading;
using DotNet.Business;
using DotNet.Util;

public partial class Logouting : BasePage
{
    #region private void GetParameter() 获取参数
    /// <summary>
    /// 获取参数
    /// </summary>
    private void GetParameter()
    {
        if (Page.Request["ReturnUrl"] != null)
        {
            hfReturnUrl.Value = Page.Request["ReturnUrl"];
        }
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            // 获取参数
            GetParameter();
            // 退出登录
            WebUtil.Logout(false, UserInfo);
        }
    }

    protected void btnConfirm_Click(object sender, EventArgs e)
    {
        if (!hfReturnUrl.Value.IsNullOrEmpty())
        {
            try
            {
                // 跳转页面
                Page.Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(hfReturnUrl.Value), false);
            }
            catch (ThreadAbortException ex)
            {
                LogException(ex);
            }
        }
    }
}
