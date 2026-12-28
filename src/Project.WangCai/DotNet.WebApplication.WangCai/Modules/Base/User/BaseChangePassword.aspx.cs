//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;
//using DotNet.Business;

/// <remarks>
/// BaseChangePassword
/// 修改密码
///
/// 2016-08-11 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-08-11</date>
/// </author>
/// </remarks>
public partial class BaseChangePassword : BasePage
{
    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        try
        {
            // WebUtil.CheckIsLogon();

            // 获取操作员信息
            GetUserInfo();
        }
        catch (Exception ex)
        {
            LogException(ex);
            throw;
        }
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        //WebUtil.CheckIsLogon(url);
        WebUtil.CheckIsLogon();
        if (!Page.IsPostBack)
        {
            // 页面初次加载时的动作
            DoPageLoad();
        }
    }

    #region private void GetUserInfo() 获取操作员信息
    /// <summary>
    /// 获取操作员信息
    /// </summary>
    private void GetUserInfo()
    {
        lblUserName.Text = UserInfo.UserName;
        lblRealName.Text = UserInfo.RealName;
        // lblDepartmentName.Text = UserInfo.DepartmentName;
    }
    #endregion


    #region private bool CheckInput(string oldPassword, string newPassword, string confirmPassword) 检查页面上的输入
    /// <summary>
    /// 检查页面上的输入
    /// </summary>
    /// <param name="oldPassword">原始密码</param>
    /// <param name="newPassword">新密码</param>
    /// <param name="confirmPassword">确认密码</param>
    /// <returns>是否成功</returns>
    private bool CheckInput(string oldPassword, string newPassword, string confirmPassword)
    {
        var checkInput = string.Empty;
        // 密码验证
        if (!BaseSystemInfo.CheckPasswordStrength)
        {
            if (oldPassword.Length == 0)
            {
                checkInput = "<script>alert('提示信息：原始密码不能为空。');document.all['txtOldPassword'].focus();</script>";
                Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
                return false;
            }
            if (newPassword.Length == 0)
            {
                checkInput = "<script>alert('提示信息：新密码不能为空。');document.all['txtNewPassword'].focus();</script>";
                Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
                return false;
            }
            if (confirmPassword.Length == 0)
            {
                checkInput = "<script>alert('提示信息：确认密码不能为空。');document.all['txtConfirmPassword'].focus();</script>";
                Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
                return false;
            }
        }
        if (newPassword != confirmPassword)
        {
            checkInput = "<script>alert('提示信息：新密码跟确认密码不同。');document.all['txtNewPassword'].focus();</script>";
            Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
            return false;
        }
        return true;
    }
    #endregion

    #region private void UserChangePassword() 更改密码
    /// <summary>
    /// 更改密码
    /// </summary>
    private void UserChangePassword()
    {
        // 赋值
        var oldPassword = txtOldPassword.Text;
        var newPassword = txtNewPassword.Text;
        var confirmPassword = txtConfirmPassword.Text;
        // 密码验证
        if (!CheckInput(oldPassword, newPassword, confirmPassword))
        {
            return;
        }
        // 更新数据
        try
        {
            var userManager = new BaseUserManager(UserInfo);
            var userInfo = userManager.ChangePassword(UserInfo.Id.ToString(), oldPassword, newPassword);
            if (userManager.StatusCode.Equals(Status.ChangePasswordOk.ToString()))
            {
                // 重新写入Cookie，待完成
                //UserInfo = (CurrentUserInfo)userInfo;
                //WebUtil.SaveCookie(userInfo);
            }
            userManager.StatusMessage = userManager.GetStateMessage(userManager.StatusCode);
            // 增加日志
            var logEntity = new BaseLogEntity()
            {
                UserId = UserInfo.UserId,
                RealName = UserInfo.RealName,
                WebUrl = "BaseChangePassword.aspx",
                Service = "ChangePassword",
                Description = "修改密码",
                ClientIp = Utils.GetIp()
            };
            var logManager = new BaseLogManager(UserInfo);
            logManager.Add(logEntity);

            if (userManager.StatusCode.Equals(Status.ChangePasswordOk.ToString()))
            {
                Msg.LayerAlert(userManager.GetStateMessage(), WebUtil.UserLogoutPage);
            }
            else
            {
                Msg.LayerAlert(userManager.GetStateMessage(), true);
            }
        }
        catch (Exception ex)
        {
            LogException(ex);
            Msg.LayerAlert(ex.Message, true);
        }
    }
    #endregion

    protected void btnConfirm_Click(object sender, EventArgs e)
    {
        // 更改密码
        UserChangePassword();
    }

    protected void btnUserInfo_Click(object sender, EventArgs e)
    {
        Page.Response.Redirect("BaseUserInfo.aspx");
    }
}