//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Business;
using DotNet.Util;
using DotNet.Model;

/// <remarks>
/// UserPassword
/// 修改密码
///
/// 2016-07-24 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-07-24</date>
/// </author>
/// </remarks>
public partial class BaseUserPassword : BasePage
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

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        GetParameter();
        //设置控件状态
        SetControl();
        //显示实体
        ShowEntity();
    }
    #endregion

    #region private void SetControl() 设置控件状态
    /// <summary>
    /// 设置控件状态
    /// </summary>
    private void SetControl()
    {
        //是否采用了提交功能
        if (!Id.IsNullOrEmpty())
        {
            btnConfirm.Visible = false;
            //btnReturn.Visible = true;
        }
        else
        {
            btnConfirm.Visible = true;
            //btnReturn.Visible = true;
        }
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        url = HttpUtility.UrlEncode(url.Replace("User/UserPassword", "User/UserList"));
        WebUtil.CheckIsLogon(url);
        //获得页面的权限
        GetPermissions();
        if (!Page.IsPostBack)
        {
            //页面初次加载时的动作
            DoPageLoad();
            //新建的时候才绑定
            if (Id.IsNullOrEmpty())
            {
                //默认绑定当前登录用户为入库人
                //txtBaseUserUserName.Text = UserInfo.UserName;
                //txtBaseUserDate.Text = DateTime.Now.ToString(BaseSystemInfo.DateFormat);
                //ddlFromWarehouseCode.SelectedValue = "BP";
            }
            //全局设定只读
            //ddlTypeId.Enabled = false;
            //ddlFromWarehouseCode.Enabled = false;
        }
    }

    #region private void GetPermissions() 获得页面的权限
    /// <summary>
    /// 获得页面的权限
    /// </summary>
    private void GetPermissions()
    {
        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //是系统管理员可以编辑
        if (!allowAccess && UserInfo.IsAdministrator)
        {
            allowAccess = true;
        }
        //判断权限是否是子系统管理员
        if (!allowAccess && IsUserInRole(BaseSystemInfo.UserRolePrefix + "Admin"))
        {
            allowAccess = true;
        }
        //判断权限是否是本模块管理员
        if (!allowAccess && (IsUserInRole(BaseSystemInfo.UserRolePrefix + "SystemSettingAdmin") || IsUserInRole(BaseSystemInfo.UserRolePrefix + "UserAdmin")))
        {
            allowAccess = true;
        }
        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion

    #region private void ShowEntity()
    /// <summary>
    /// 显示实体
    /// </summary>
    private void ShowEntity()
    {
        //已经提交的不可以更新
        var allowEdit = true;

        if (!Id.IsNullOrEmpty())
        {
            var entity = new BaseUserManager(UserInfo).GetEntity(Id);
            if (entity != null)
            {
                // hdUserId.Value = entity.UserId;
                // lblUserName.Text = Server.HtmlEncode(entity.UserName);
                // hdOrganizationId.Value = entity.DepartmentId;
                // lblOrganizationName.Text = Server.HtmlEncode(entity.DepartmentName);

                lblUserName.Text = Server.HtmlEncode(entity.UserName);
                lblRealName.Text = Server.HtmlEncode(entity.RealName);
                lblCode.Text = Server.HtmlEncode(entity.Code);
                lblNickName.Text = Server.HtmlEncode(entity.NickName);



                //是否被用过
                //if (new BaseUserManager(UserInfo).IsUsed(Id))
                //{
                //    txtName.Attributes.Add("readonly", "readonly");
                //}
                //已审核或已取消的不能修改主要信息
                //if (entity.IsAudited==1 || entity.IsCancelled==1)
                //{
                //ddlBPCode.Enabled = false;
                //txtPaymentUserName.Attributes.Add("readonly", "readonly");
                //allowEdit = false;
                //}
                //是系统管理员可以编辑
                //if (!allowEdit && UserInfo.IsAdministrator)
                //{
                //    allowEdit = true;
                //}
            }
            else
            {
                //重新定向到内容没找到页面
                Page.Response.Redirect(WebUtil.NotFoundPage);
            }
        }

        if (Id.IsNullOrEmpty())
        {
            allowEdit = false;
        }
        btnConfirm.Visible = allowEdit;
    }
    #endregion

    #region private bool CheckInput()
    /// <summary>
    /// 检查输入的有效性
    /// </summary>
    /// <returns>有效</returns>
    private bool CheckInput(string newPassword, string confirmPassword)
    {
        var checkInput = string.Empty;
        // 密码验证：非空与长度检查任何情况下都必须执行
        if (newPassword.Length == 0)
        {
            checkInput = "<script>alert('提示信息：新密码不能为空。');document.all['txtNewPassword'].focus();</script>";
            Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
            return false;
        }
        if (newPassword.Length < 6 || newPassword.Length > 30)
        {
            checkInput = "<script>alert('提示信息：密码长度必须为6-30位。');document.all['txtNewPassword'].focus();</script>";
            Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
            return false;
        }
        if (BaseSystemInfo.CheckPasswordStrength && !System.Text.RegularExpressions.Regex.IsMatch(newPassword, @"(?=.*[0-9])(?=.*[a-zA-Z]).{6,30}"))
        {
            checkInput = "<script>alert('提示信息：密码必须同时包含字母和数字（6-30位）。');document.all['txtNewPassword'].focus();</script>";
            Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
            return false;
        }
        if (confirmPassword.Length == 0)
        {
            checkInput = "<script>alert('提示信息：确认密码不能为空。');document.all['txtConfirmPassword'].focus();</script>";
            Page.ClientScript.RegisterStartupScript(GetType(), "Message", checkInput);
            return false;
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

    #region private void BatchSetPassword() 设置密码
    /// <summary>
    /// 设置密码
    /// </summary>
    private void ResetPassword()
    {
        var result = 0;
        // 赋值
        var newPassword = txtNewPassword.Text;
        var confirmPassword = txtConfirmPassword.Text;
        // 密码验证
        if (!CheckInput(newPassword, confirmPassword))
        {
            return;
        }
        // 更新数据
        try
        {
            var userManager = new BaseUserManager(UserInfo);
            if (ValidateUtil.IsInt(Id))
            {
                if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && BaseUserManager.IsAdministrator(Id))
                {
                    Msg.LayerAlert("提示信息：无权重置超级管理员的密码！", true);
                    return;
                }
                result = userManager.SetPassword(Id, newPassword);
                if (result > 0)
                {
                    //弹出消息，并自动关闭弹出窗口
                    Msg.LayerAlert(userManager.GetStateMessage(), false, true);
                }
                else
                {
                    Msg.LayerAlert(userManager.GetStateMessage(), true);
                }
            }
            else
            {
                Msg.LayerAlert("未选择要修改密码的用户！", true);
            }
        }
        catch (Exception ex)
        {
            LogException(ex);
            Msg.LayerAlert("修改密码失败，请稍后重试！", true);
        }
    }
    #endregion

    protected void btnConfirm_Click(object sender, EventArgs e)
    {
        // 设置密码
        ResetPassword();
    }
}
