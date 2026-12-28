//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using DotNet.Business;

public partial class AccessDeny : BasePage
{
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
        if (Page.Request["ReturnUrl"] != null)
        {
            ReturnUrl = Page.Request["ReturnUrl"];
        }
    }
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            //获取参数
            GetParameter();
        }
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Page.Response.Redirect(WebUtil.DefaultPage);
    }
}