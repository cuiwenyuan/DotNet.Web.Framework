//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Text;
using DotNet.Business;
using DotNet.Util;

public partial class Forgot : BasePage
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
    public void GetParameters()
    {
        ReturnUrl = GetReturnUrl();
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            DoPageLoad();
        }
    }

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        //　判断是否登录了？
        if (WebUtil.UserIsLogon())
        {
            var userInfo = WebUtil.GetUserInfo();
            // 若是单点登录，还需要把OpenId传递过去，这样在其他子网站里可以获取到OpenId，而不是用户名密码了，可以进行加密登录了
            if (!ReturnUrl.IsNullOrEmpty() && !userInfo.OpenId.IsNullOrEmpty())
            {
                if (ReturnUrl.IndexOf('?') > 0)
                {
                    ReturnUrl = ReturnUrl + "&OpenId=" + userInfo.OpenId;
                }
                else
                {
                    ReturnUrl = ReturnUrl + "?OpenId=" + userInfo.OpenId;
                }
            }
            Response.Redirect(ReturnUrl, false);
        }
    }
    #endregion
}
