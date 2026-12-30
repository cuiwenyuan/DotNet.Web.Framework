//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;

/// <remarks>
/// Register
/// 注册
///
/// 2016-07-24 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-07-24</date>
/// </author>
/// </remarks>
public partial class BaseUserAdd : BasePage
{
    /// <summary>
    /// 注册用户需要审核
    /// </summary>
    private bool _checkRegisterUser = false;

    /// <summary>
    /// LayerIndex
    /// </summary>
    private string LayerIndex
    {
        get => hfLayerIndex.Value;
        set => hfLayerIndex.Value = value;
    }
    /// <summary>
    /// LayerType
    /// </summary>
    private string LayerType
    {
        get => hfLayerType.Value;
        set => hfLayerType.Value = value;
    }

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
            hfReturnUrl.Value = Page.Request["ReturnUrl"];
        }
        //if (Page.Request["Role"] != null)
        //{
        //    ddlRole.SelectedValue = Page.Request["Role"].ToString();
        //}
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

    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        url = HttpUtility.UrlEncode(url.Replace("User/UserAdd", "User/UserList"));
        WebUtil.CheckIsLogon(url);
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

    #region private bool CheckInput()
    /// <summary>
    /// 检查输入的有效性
    /// </summary>
    /// <returns>有效</returns>
    private bool CheckInput()
    {
        var result = true;
        if (txtUserName.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("提示信息:请输入用户名。");
            txtUserName.Focus();
            return false;
        }

        if (!ValidateUtil.IsMobile(txtUserName.Text.Trim()))
        {
            MessageBox.ShowAlert("提示信息:请使用手机号码作为用户名。");
            txtUserName.Focus();
            return false;
        }

        if (txtPassword.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("提示信息:请输入密码。");
            txtPassword.Focus();
            return false;
        }

        if (txtConfirmPassword.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("提示信息:请再次输入密码。");
            txtConfirmPassword.Focus();
            return false;
        }

        if (!txtPassword.Text.Trim().Equals(txtConfirmPassword.Text.Trim()))
        {
            MessageBox.ShowAlert("提示信息:确认密码不正确，请重新输入。");
            txtConfirmPassword.Focus();
            return false;
        }

        //if ((txtEmail.Text.Trim()).IsNullOrEmpty())
        //{
        //    MessageBox.ShowAlert("提示信息:请再次输入邮箱。");
        //    txtEmail.Focus();
        //    return false;
        //}

        if (!txtEmail.Text.Trim().IsNullOrEmpty())
        {
            if (!ValidateUtil.IsEmail(txtEmail.Text.Trim()))
            {
                MessageBox.ShowAlert("提示信息:邮箱格式不正确。");
                txtEmail.Focus();
                return false;
            }
        }

        return result;
    }
    #endregion

    #region private BaseUserEntity GetUserEntity() 获取用户注册信息
    /// <summary>
    /// 获取用户注册信息
    /// </summary>
    /// <returns>用户实体</returns>
    private BaseUserEntity GetUserEntity()
    {
        var entity = new BaseUserEntity();
        entity.UserName = txtUserName.Text.Trim();        
        entity.RealName = txtRealName.Text;
        if (!entity.RealName.IsNullOrEmpty())
        {
            entity.SimpleSpelling = StringUtil.GetSimpleSpelling(entity.RealName);
            entity.QuickQuery = StringUtil.GetPinyin(entity.RealName);
        }
        else
        {
            entity.SimpleSpelling = string.Empty;
            entity.QuickQuery = string.Empty;
        }
        entity.NickName = txtNickName.Text;
        entity.Code = txtCode.Text;
        entity.Gender = rdblGender.SelectedValue;
        if (ValidateUtil.IsDateTime(txtBirthday.Text))
        {
            entity.Birthday = txtBirthday.Text.ToDateTime();
        }

        //公司信息默认为当前用户所在公司
        entity.CompanyId = UserInfo.CompanyId.ToInt();
        entity.CompanyName = UserInfo.CompanyName;
        entity.SubCompanyId = UserInfo.SubCompanyId.ToInt();
        entity.SubCompanyName = UserInfo.SubCompanyName;
        entity.DepartmentId = UserInfo.DepartmentId.ToInt();
        entity.DepartmentName = UserInfo.DepartmentName;
        entity.SubDepartmentId = UserInfo.SubDepartmentId.ToInt();
        entity.SubDepartmentName = UserInfo.SubDepartmentName;
        entity.WorkgroupId = UserInfo.WorkgroupId.ToInt();
        entity.WorkgroupName = UserInfo.WorkgroupName;

        entity.HomeAddress = txtHomeAddress.Text;
        entity.Province = hfProvince.Value.Trim();
        entity.City = hfCity.Value.Trim();
        entity.District = hfDistrict.Value.Trim();
        entity.Description = txtDescription.Text;
        entity.Enabled = _checkRegisterUser ? 0 : 1;
        if (_checkRegisterUser)
        {
            entity.AuditStatus = AuditStatus.WaitForAudit.ToString();
        }
        return entity;
    }
    #endregion

    #region 获取用户登录信息
    /// <summary>
    /// 获取用户注册信息
    /// </summary>
    /// <returns>用户实体</returns>
    private BaseUserLogonEntity GetUserLogonEntity()
    {
        var entity = new BaseUserLogonEntity();
        entity.UserPassword = txtPassword.Text;
        if (ValidateUtil.IsDateTime(txtAllowStartTime.Text))
        {
            entity.AllowStartTime = DateTime.Parse(txtAllowStartTime.Text);
        }
        else
        {
            entity.AllowStartTime = DateTime.Now;
        }

        if (ValidateUtil.IsDateTime(txtAllowEndTime.Text))
        {
            entity.AllowEndTime = DateTime.Parse(txtAllowEndTime.Text);
        }
        else
        {
            entity.AllowEndTime = DateTime.Now.AddYears(50);
        }

        return entity;
    }
    #endregion

    #region private BaseUserContactEntity GetUserContactEntity() 获取用户联系信息
    /// <summary>
    /// 获取用户注册信息
    /// </summary>
    /// <returns>用户实体</returns>
    private BaseUserContactEntity GetUserContactEntity()
    {
        var entity = new BaseUserContactEntity
        {
            Email = txtEmail.Text,
            Qq = txtQQ.Text,
            Telephone = txtTelephone.Text,
            Extension = txtExtension.Text,
            Mobile = txtMobile.Text,
            ShortNumber = txtShortNumber.Text,
            WeChat = txtWeChat.Text,
            EmergencyContact = txtEmergencyContact.Text,
            CompanyId = UserInfo.CompanyId.ToInt()
        };
        return entity;
    }
    #endregion

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        if (!CheckInput())
        {
            return;
        }
        try
        {
            var status = Status.Ok;
            var statusMessage = string.Empty;
            //默认是需要审核
            var userEntity = GetUserEntity();
            var userLogonEntity = GetUserLogonEntity();
            var userContactEntity = GetUserContactEntity();

            var userManager = new BaseUserManager(UserInfo);

            var entity = userManager.GetEntityByUserName(userEntity.UserName);
            if (entity != null)
            {
                status = Status.UserDuplicate;
                statusMessage = userManager.GetStateMessage();
            }
            else
            {
                var userId = userManager.AddUser(userEntity, userLogonEntity);
                status = userManager.Status;
                statusMessage = userManager.GetStateMessage();
                if (!userId.IsNullOrEmpty() && status == Status.OkAdd && userContactEntity != null)
                {
                    userContactEntity.UserId = userId.ToInt();
                    var userContactManager = new BaseUserContactManager(BaseSystemInfo.UserInfo);
                    userContactManager.Add(userContactEntity);
                }

                if (status == Status.OkAdd)
                {
                    //分配角色
                }
            }
            // 注册结果
            if (status == Status.OkAdd)
            {
                //弹出消息，并自动关闭弹出窗口
                Msg.LayerAlert(statusMessage, false, true);
            }
            else
            {
                Msg.LayerAlert(statusMessage, true);
            }

        }
        catch (Exception ex)
        {
            LogException(ex);
            Msg.LayerAlert("操作失败，请稍后重试或联系管理员！", true);
        }
    }
}
