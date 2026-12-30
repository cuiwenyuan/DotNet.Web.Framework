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
            //仅允许跳转到本站相对地址，防止开放重定向及将 OpenId 泄露到外部站点
            if (ReturnUrl.IsNullOrEmpty() || !IsLocalUrl(ReturnUrl))
            {
                ReturnUrl = "Default.aspx";
            }
            // 若是单点登录，还需要把OpenId传递过去，这样在其他子网站里可以获取到OpenId，而不是用户名密码了，可以进行加密登录了
            if (!userInfo.OpenId.IsNullOrEmpty())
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
            Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(ReturnUrl), false);
        }
    }

    /// <summary>
    /// 判断是否为本站相对地址（拒绝绝对 URL、协议相对 URL、反斜杠路径及脚本协议）
    /// </summary>
    private static bool IsLocalUrl(string url)
    {
        if (url.IsNullOrEmpty())
        {
            return false;
        }
        url = url.Trim();
        if (url.IndexOf('\0') >= 0 || url.IndexOf('\r') >= 0 || url.IndexOf('\n') >= 0)
        {
            return false;
        }
        if (url.StartsWith("\\\\") || url.StartsWith("//") || url.StartsWith("/\\") || url.StartsWith("\\"))
        {
            return false;
        }
        //冒号若出现在路径/查询/锚点之前，说明带有协议（如 http:、javascript:），一律拒绝
        var colonIndex = url.IndexOf(':');
        if (colonIndex >= 0)
        {
            var cutIndex = url.IndexOfAny(new[] { '/', '?', '#' });
            if (cutIndex < 0 || colonIndex < cutIndex)
            {
                return false;
            }
        }
        return true;
    }
    #endregion
}
