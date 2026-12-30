//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using DotNet.Business;
using DotNet.Util;

/// <summary>
/// Login
/// 登录系统，单点登录部分
///
/// 修改记录
///
///		2013-02-09 版本：2.0 JiRiGaLa 整理调试数据库的打开关闭情况。
///		2012-01-29 版本：1.0 JiRiGaLa 整理实现多系统的统一登录功能。
///
/// 版本：2.0
///
/// <author>
///		<name>Troy.Cui</name>
///		<date>2013-02-09</date>
/// </author>
/// </summary>
public partial class Login : BasePage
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
        // 仅允许本站相对地址，防止开放重定向
        if (ReturnUrl.IsNullOrEmpty() || !IsLocalUrl(ReturnUrl))
        {
            ReturnUrl = "Default.aspx";
        }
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
        // 仅允许本站相对地址，防止开放重定向
        if (ReturnUrl.IsNullOrEmpty() || !IsLocalUrl(ReturnUrl))
        {
            ReturnUrl = "Default.aspx";
        }
        //　判断是否登录了？
        if (WebUtil.UserIsLogon())
        {
            var userInfo = WebUtil.GetUserInfo();
            // 若是单点登录，还需要把OpenId传递过去，这样在其他子网站里可以获取到OpenId，而不是用户名密码了，可以进行加密登录了
            //if (!ReturnUrl.IsNullOrEmpty() && !(userInfo.OpenId).IsNullOrEmpty())
            //{
            //    if (ReturnUrl.IndexOf('?') > 0)
            //    {
            //        ReturnUrl = ReturnUrl + "&OpenId=" + userInfo.OpenId;
            //    }
            //    else
            //    {
            //        ReturnUrl = ReturnUrl + "?OpenId=" + userInfo.OpenId;
            //    }
            //}
            Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(ReturnUrl), false);
        }
        else
        {
            //启用Windows域认证
            if (BaseSystemInfo.IsWindowsAuthentication && System.Web.HttpContext.Current != null && System.Web.HttpContext.Current.User != null && System.Web.HttpContext.Current.User.Identity != null)
            {
                var domainUserName = System.Web.HttpContext.Current.User.Identity.Name;
                var authenticationType = System.Web.HttpContext.Current.User.Identity.AuthenticationType;

                if (!domainUserName.IsNullOrEmpty())
                {
                    Response.Write("域账号：" + Server.HtmlEncode(domainUserName) + "<br/>");
                    Response.Write("认证类型：" + Server.HtmlEncode(authenticationType) + "<br/>");

                    //这一段代码也可以不用，直接从domainUserName截取出来/后的用户名
                    //var userName = domainUserName.Split('\\')[1];
                    //var user = DomainUtil.GetDomainUserInfo(domainUserName);
                    //if (user != null)
                    //{
                    //    Response.Write("登录名：" + user.SamAccountName + "<br/>");
                    //    Response.Write("短名称：" + user.GivenName + "<br/>");
                    //    Response.Write("名称：" + user.Cn + "<br/>");
                    //    Response.Write("邮件：" + user.Email + "<br/>");

                    //var userName = user.SamAccountName;

                    //上述代码也可以不用，直接从domainUserName截取出来/后的用户名
                    // 兼容不含域前缀（缺少反斜杠）的账号名，避免 Split[1] 越界
                    var userName = domainUserName;
                    var slashIndex = domainUserName.LastIndexOf('\\');
                    if (slashIndex >= 0 && slashIndex < domainUserName.Length - 1)
                    {
                        userName = domainUserName.Substring(slashIndex + 1);
                    }
                    if (!userName.IsNullOrEmpty())
                    {
                        //自动登录
                        var status = Status.Ok;
                        var statusMessage = string.Empty;

                        //有什么权限的人才可以登录到系统
                        var permissionCode = string.Empty;

                        //登录验证
                        var openId = WebUtil.GetOpenId();
                        var userInfo = WebUtil.LogonWindowsAuthentication(BaseSystemInfo.SystemCode, userName, permissionCode, true, false, out status, out statusMessage);
                        //登录结果
                        if (userInfo != null)
                        {
                            //登录时，需要把用户的操作权限，用户模块权限重新获取，提高程序的运行效率
                            WebUtil.GetUserPermissionList(userInfo, userInfo.Id, BaseSystemInfo.SystemCode);
                            //登录成功,重新定向到跳转的页面
                            Page.Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(ReturnUrl));
                        }
                        else
                        {
                            Response.Write("Windows登录错误：业务系统不存在用户：" + Server.HtmlEncode(userName) + "<br/>");
                        }
                    }
                }
            }


            // 设置为保存密码，默认是不保存密码
            GetParameters();
            if (!Request.QueryString["UserName"].IsNullOrEmpty())
            {
                txtUserName.Value = Request.QueryString["UserName"];
            }
            else
            {
                // WebUtil.CheckCookie();
                //BaseUserInfo userInfo = WebUtil.CheckCookie();
                //if (userInfo != null)
                //{
                //    // 其实这里表明已经成功登录了，现在是允许重复登录才好一些，这样系统出错的概率会少很多
                //}
            }
            // 焦点是停留在哪里的设置
            if (txtUserName.Value.IsNullOrEmpty())
            {
                txtUserName.Focus();
            }
            else
            {
                txtPassword.Focus();
            }
        }
    }
    #endregion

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

}
