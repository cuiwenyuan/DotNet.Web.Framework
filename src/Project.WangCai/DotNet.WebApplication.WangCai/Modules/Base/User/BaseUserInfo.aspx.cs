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
/// BaseUserInfo
/// 我的信息
///
/// 2016-08-11 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-08-11</date>
/// </author>
/// </remarks>
public partial class BaseUserInfo : BasePage
{
    public string Province = string.Empty;
    public string City = string.Empty;
    public string District = string.Empty;

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        try
        {
            //绑定业务下拉框数据
            SetDdl();
            ShowUser();
        }
        catch (Exception ex)
        {
            LogException(ex);
            throw;
        }
    }
    #endregion

    #region private void SetDdl() 绑定业务表下拉框数据
    /// <summary>
    /// 绑定业务下拉框数据
    /// </summary>
    private void SetDdl()
    {

        //GetOrganizationTree(ddlCompanyId, true, false);
        //GetOrganizationTree(ddlDepartmentId, true, false);

        GetOrganizationDataTable(ddlCompanyId, true, "0", "Company");
        //此处应该为当前编辑的用户所在的公司、子公司、部门、子部门等
        GetOrganizationDataTable(ddlSubCompanyId, true, UserInfo.CompanyId, "SubCompany");
        GetOrganizationDataTable(ddlDepartmentId, true, UserInfo.SubCompanyId, "Department");
        GetOrganizationDataTable(ddlSubDepartmentId, true, UserInfo.DepartmentId, "SubDepartment");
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
        var allowAccess = true;
        //var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断权限是否是子系统管理员
        if (!allowAccess && IsUserInRole("BaseAdmin"))
        {
            allowAccess = true;
        }
        //判断权限是否是本模块管理员
        if (!allowAccess && IsUserInRole("BaseUserAdmin"))
        {
            allowAccess = true;
        }
        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion

    #region private void ShowUser() 显示员工内容
    /// <summary>
    /// 显示员工内容
    /// </summary>
    private void ShowUser()
    {
        if (UserInfo.UserId > 0)
        {
            var userManager = new BaseUserManager(UserInfo);
            var userEntity = userManager.GetEntity(UserInfo.Id);
            ShowUser(userEntity);
            var userContactManager = new BaseUserContactManager(UserInfo);
            var userContactEntity = userContactManager.GetEntityByUserId(UserInfo.Id);
            if (userContactEntity != null)
            {
                ShowUser(userContactEntity);
            }
        }
        else
        {
            // 这条记录已经被删除了
            Page.Response.Redirect(WebUtil.NotFoundPage);
        }
    }
    #endregion

    #region private void ShowUser(BaseUserEntity userEntity) 显示员工内容
    /// <summary>
    /// 用户对象
    /// </summary>
    /// <param name="userEntity"></param>
    private void ShowUser(BaseUserEntity userEntity)
    {
        txtUserName.Text = userEntity.UserName;
        txtRealName.Text = userEntity.RealName;
        txtNickName.Text = userEntity.NickName;
        txtCode.Text = userEntity.Code;
        txtCode.Attributes.Add("readonly", "readonly");
        ddlCompanyId.Enabled = ddlSubCompanyId.Enabled = ddlDepartmentId.Enabled = ddlSubDepartmentId.Enabled = ddlWorkgroupId.Enabled = UserInfo.IsAdministrator;

        //初始化公司
        GetOrganizationDataTable(ddlCompanyId, true, "0", "Company");

        if (userEntity.CompanyId > 0)
        {
            ddlCompanyId.SelectedValue = userEntity.CompanyId.ToString();
            //初始化子公司
            GetOrganizationDataTable(ddlSubCompanyId, true, userEntity.CompanyId.ToString(), "SubCompany");
        }
        if (userEntity.SubCompanyId > 0)
        {
            ddlSubCompanyId.SelectedValue = userEntity.SubCompanyId.ToString();
            //初始化部门
            GetOrganizationDataTable(ddlDepartmentId, true, userEntity.SubCompanyId.ToString(), "Department");
        }
        if (userEntity.DepartmentId > 0)
        {
            ddlDepartmentId.SelectedValue = userEntity.DepartmentId.ToString();
            //初始化子部门
            GetOrganizationDataTable(ddlSubDepartmentId, true, userEntity.DepartmentId.ToString(), "SubDepartment");
        }
        if (userEntity.SubDepartmentId > 0)
        {
            ddlSubDepartmentId.SelectedValue = userEntity.SubDepartmentId.ToString();
            GetOrganizationDataTable(ddlWorkgroupId, true, userEntity.DepartmentId.ToString(), "Workgroup");
        }

        ddlWorkgroupId.SelectedValue = userEntity.WorkgroupId.ToString();

        txtBirthday.Text = userEntity.Birthday?.ToString(BaseSystemInfo.DateFormat);
        rdblGender.SelectedValue = userEntity.Gender;
        txtHomeAddress.Text = userEntity.HomeAddress;

        hfProvince.Value = userEntity.Province;
        hfCity.Value = userEntity.City;
        hfDistrict.Value = userEntity.District;

        Province = userEntity.Province;
        City = userEntity.City;
        District = userEntity.District;
    }
    #endregion

    #region private void ShowUser(BaseUserContactEntity userContactEntity) 显示员工内容
    /// <summary>
    /// 用户对象
    /// </summary>
    /// <param name="userContactEntity"></param>
    private void ShowUser(BaseUserContactEntity userContactEntity)
    {
        txtMobile.Text = userContactEntity.Mobile;
        txtTelephone.Text = userContactEntity.Telephone;
        txtEmail.Text = userContactEntity.Email;
        txtQQ.Text = userContactEntity.Qq;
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

        if (txtUserName.Text.IsNullOrEmpty())
        {
            MessageBox.ShowAlert("提示信息:请输入用户名。");
            txtUserName.Focus();
            return false;
        }
        return result;
    }
    #endregion

    #region private BaseUserEntity GetEntity(BaseUserEntity userEntity) 从窗体读取奖励实体
    /// <summary>
    /// 从窗体读取用户实体
    /// </summary>
    /// <returns>用户</returns>
    private BaseUserEntity GetEntity(BaseUserEntity userEntity)
    {
        //不能修改用户名
        //userEntity.UserName = txtUserName.Text;
        userEntity.RealName = txtRealName.Text;
        userEntity.NickName = txtNickName.Text;
        //普通用户不能修改往来单位编码
        if (UserInfo.IsAdministrator)
        {
            userEntity.Code = txtCode.Text;
        }
        //普通用户不能修改隶属单位
        if (UserInfo.IsAdministrator)
        {
            userEntity.CompanyId = ddlCompanyId.SelectedValue.ToInt();
            if (ValidateUtil.IsInt(ddlCompanyId.SelectedValue))
            {
                var entityCompany = new BaseOrganizationManager(UserInfo).GetEntity(ddlCompanyId.SelectedValue.ToInt());
                if (entityCompany != null) userEntity.CompanyName = entityCompany.Name;
            }
        }
        userEntity.SubCompanyId = ddlSubCompanyId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlSubCompanyId.SelectedValue))
        {
            var entitySubCompany = new BaseOrganizationManager(UserInfo).GetEntity(ddlSubCompanyId.SelectedValue.ToInt());
            if (entitySubCompany != null) userEntity.SubCompanyName = entitySubCompany.Name;
        }
        userEntity.DepartmentId = ddlDepartmentId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlDepartmentId.SelectedValue))
        {
            var entityDepartment = new BaseOrganizationManager(UserInfo).GetEntity(ddlDepartmentId.SelectedValue.ToInt());
            if (entityDepartment != null) userEntity.DepartmentName = entityDepartment.Name;
        }
        userEntity.SubDepartmentId = ddlSubDepartmentId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlSubDepartmentId.SelectedValue))
        {
            var entitySubDepartment = new BaseOrganizationManager(UserInfo).GetEntity(ddlSubDepartmentId.SelectedValue.ToInt());
            if (entitySubDepartment != null) userEntity.SubDepartmentName = entitySubDepartment.Name;
        }
        userEntity.WorkgroupId = ddlWorkgroupId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlWorkgroupId.SelectedValue))
        {
            var entityWorkgroup = new BaseOrganizationManager(UserInfo).GetEntity(ddlWorkgroupId.SelectedValue.ToInt());
            if (entityWorkgroup != null) userEntity.WorkgroupName = entityWorkgroup.Name;
        }
        userEntity.Gender = rdblGender.SelectedValue;
        if (ValidateUtil.IsDateTime(txtBirthday.Text))
        {
            userEntity.Birthday = txtBirthday.Text.ToDateTime(); ;
        }
        userEntity.HomeAddress = txtHomeAddress.Text;
        userEntity.Province = hfProvince.Value.Trim();
        userEntity.City = hfCity.Value.Trim();
        userEntity.District = hfDistrict.Value.Trim();

        return userEntity;
    }
    #endregion

    #region private BaseUserContactEntity GetEntity(BaseUserContactEntity userContactEntity) 从窗体读取奖励实体
    /// <summary>
    /// 从窗体读取用户实体
    /// </summary>
    /// <returns>用户</returns>
    private BaseUserContactEntity GetEntity(BaseUserContactEntity userContactEntity)
    {
        userContactEntity.Mobile = txtMobile.Text;
        userContactEntity.Telephone = txtTelephone.Text;
        userContactEntity.Email = txtEmail.Text;
        userContactEntity.Qq = txtQQ.Text;
        return userContactEntity;
    }
    #endregion

    #region private int DoUpdate() 保存用户信息
    /// <summary>
    /// 保存用户信息
    /// </summary>
    private int DoUpdate()
    {
        var returnValue = 0;
        // 检查页面的输入
        if (!CheckInput())
        {
            return returnValue;
        }
        try
        {

            var userManager = new BaseUserManager(UserInfo);
            if (UserInfo.UserId > 0)
            {
                var userEntity = userManager.GetEntity(UserInfo.Id);
                userEntity = GetEntity(userEntity);
                returnValue = userManager.UpdateEntity(userEntity);

                var userContactManager = new BaseUserContactManager(UserInfo);
                var userContactEntity = userContactManager.GetEntityByUserId(UserInfo.Id);
                if (userContactEntity == null)
                {
                    userContactEntity = new BaseUserContactEntity()
                    {
                        UserId = UserInfo.UserId
                    };
                }
                userContactEntity = GetEntity(userContactEntity);
                userContactManager.AddOrUpdate(userContactEntity);

                // 更新员工信息
                //if (userEntity.IsStaff.HasValue && userEntity.IsStaff > 0)
                //{
                //    BaseStaffManager staffManager = new BaseStaffManager(UserInfo);
                //    string staffId = staffManager.GetIdByUserId(userEntity.Id);
                //    BaseStaffEntity staffEntity = staffManager.GetEntity(staffId);
                //    staffEntity.UserName = userEntity.UserName;
                //    staffEntity.QQ = userContactEntity.QQ;
                //    staffEntity.Mobile = userContactEntity.Mobile;
                //    staffEntity.Telephone = userContactEntity.Telephone;
                //    staffEntity.Email = userContactEntity.Email;
                //    staffManager.Update(staffEntity);
                //}
                // 增加日志
                var logEntity = new BaseLogEntity()
                {
                    UserId = UserInfo.UserId,
                    RealName = UserInfo.RealName,
                    WebUrl = "BaseUserInfo.aspx",
                    Service = "UpdateEntity",
                    Description = "修改用户信息",
                    ClientIp = Utils.GetIp()
                };
                var logManager = new BaseLogManager(UserInfo);
                logManager.Add(logEntity);
            }
        }
        catch (Exception ex)
        {
            LogException(ex);
            Msg.LayerAlert(ex.Message, true);
        }

        return returnValue;
    }
    #endregion

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        var result = DoUpdate();
        //string redirectUrl = ReturnUrl;
        var redirectUrl = "";
        if (redirectUrl.IsNullOrEmpty())
        {
            redirectUrl = "BaseUserInfo.aspx";
        }
        if (result == 1)
        {
            Msg.LayerAlert("保存成功!", redirectUrl, false);
        }
        else
        {
            Msg.LayerAlert("保存失败，请重试!", redirectUrl, false);
        }
    }

    protected void btnChangePassword_Click(object sender, EventArgs e)
    {
        Page.Response.Redirect("BaseChangePassword.aspx");
    }
    protected void ddlCompanyId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        if (!string.IsNullOrWhiteSpace(ddlCompanyId.SelectedValue))
        {
            GetOrganizationDataTable(ddlSubCompanyId, true, ddlCompanyId.SelectedValue, "SubCompany");
            GetOrganizationDataTable(ddlDepartmentId, true, ddlSubCompanyId.SelectedValue, "Department");
            GetOrganizationDataTable(ddlSubDepartmentId, true, ddlDepartmentId.SelectedValue, "SubDepartment");
            GetOrganizationDataTable(ddlWorkgroupId, true, ddlSubDepartmentId.SelectedValue, "Workgroup");
        }
    }

    protected void ddlSubCompanyId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        if (!string.IsNullOrWhiteSpace(ddlSubCompanyId.SelectedValue))
        {
            GetOrganizationDataTable(ddlDepartmentId, true, ddlSubCompanyId.SelectedValue, "Department");
            GetOrganizationDataTable(ddlSubDepartmentId, true, ddlDepartmentId.SelectedValue, "SubDepartment");
            GetOrganizationDataTable(ddlWorkgroupId, true, ddlSubDepartmentId.SelectedValue, "Workgroup");
        }
    }

    protected void ddlDepartmentId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        if (!string.IsNullOrWhiteSpace(ddlDepartmentId.SelectedValue))
        {
            GetOrganizationDataTable(ddlSubDepartmentId, true, ddlDepartmentId.SelectedValue, "SubDepartment");
            GetOrganizationDataTable(ddlWorkgroupId, true, ddlSubDepartmentId.SelectedValue, "Workgroup");
        }

    }

    protected void ddlSubDepartmentId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        if (!string.IsNullOrWhiteSpace(ddlSubDepartmentId.SelectedValue))
        {
            GetOrganizationDataTable(ddlWorkgroupId, true, ddlSubDepartmentId.SelectedValue, "Workgroup");
        }
    }
}
