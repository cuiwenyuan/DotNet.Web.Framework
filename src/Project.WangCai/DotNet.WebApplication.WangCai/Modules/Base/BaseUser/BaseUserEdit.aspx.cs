//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Data;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;
//using DotNet.Business;

/// <remarks>
/// BaseUserEdit
/// 编辑用户账号
///
/// 2016-08-11 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-08-11</date>
/// </author>
/// </remarks>
public partial class BaseUserEdit : BasePage
{
    public string Province = string.Empty;
    public string City = string.Empty;
    public string District = string.Empty;

    /// <summary>
    /// LayerIndex
    /// </summary>
    private string LayerIndex
    {
        get => hfLayerIndex.Value;
        set => hfLayerIndex.Value = value;
    }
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
        //获取参数
        GetParameter();
        //绑定业务下拉框数据
        SetDdl();
        //设置控件状态
        SetControl();
        //显示实体
        ShowEntity();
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
        //GetOrganizationDataTable(ddlSubCompanyId, true, UserInfo.CompanyId, "SubCompany");
        //GetOrganizationDataTable(ddlDepartmentId, true, UserInfo.SubCompanyId, "Department");
        //GetOrganizationDataTable(ddlSubDepartmentId, true, UserInfo.DepartmentId, "SubDepartment");
        //GetOrganizationDataTable(ddlWorkgroupId, true, UserInfo.SubDepartmentId, "Workgroup");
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
            //btnAdd.Visible = false;
            btnUpdate.Visible = true;
            //btnReturn.Visible = true;
        }
        else
        {
            //btnAdd.Visible = true;
            btnUpdate.Visible = false;
            //btnReturn.Visible = true;
        }
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        url = HttpUtility.UrlEncode(url.Replace("UserAdmin/UserEdit", "UserAdmin/UserAdmin"));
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
        //操作权限
        var module = "BaseUser";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseUserAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块主管
        if (!allowAccess && (IsUserInRole("BaseSupervisor") || IsUserInRole("BaseBaseUserSupervisor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块审核员
        if (!allowAccess && (IsUserInRole("BaseAuditor") || IsUserInRole("BaseBaseUserAuditor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseUserOperator")))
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
            if (entity == null)
            {
                //重新定向到内容没找到页面
                Page.Response.Redirect(WebUtil.NotFoundPage);
                Page.Response.End();
            }
            //else if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && UserInfo.CompanyId.ToInt() != entity.UserCompanyId && entity.UserCompanyId != 0)
            //{
                ////重新定向到拒绝访问页面
                //Page.Response.Redirect(WebUtil.AccessDenyPage);
                //Page.Response.End();
            //}
            else
            {
                // hdUserId.Value = entity.UserId;
                // lblUserName.Text = Server.HtmlEncode(entity.UserName);
                // hdOrganizationId.Value = entity.DepartmentId;
                // lblOrganizationName.Text = Server.HtmlEncode(entity.DepartmentName);
                txtUserName.Text = entity.UserName;
                txtRealName.Text = entity.RealName;
                txtNickName.Text = entity.NickName;
                txtCode.Text = entity.Code;
                if (entity.CompanyId > 0)
                {
                    ddlCompanyId.SelectedValue = entity.CompanyId.ToString();
                    GetOrganizationDataTable(ddlSubCompanyId, true, entity.CompanyId.ToString(), "SubCompany");

                }
                if (entity.SubCompanyId > 0)
                {
                    ddlSubCompanyId.SelectedValue = entity.SubCompanyId.ToString();
                    GetOrganizationDataTable(ddlDepartmentId, true, entity.SubCompanyId.ToString(), "Department");

                }
                if (entity.DepartmentId > 0)
                {
                    ddlDepartmentId.SelectedValue = entity.DepartmentId.ToString();
                    GetOrganizationDataTable(ddlSubDepartmentId, true, entity.DepartmentId.ToString(), "SubDepartment");
                }
                if (entity.SubDepartmentId > 0)
                {
                    ddlSubDepartmentId.SelectedValue = entity.SubDepartmentId.ToString();
                    GetOrganizationDataTable(ddlWorkgroupId, true, entity.SubDepartmentId.ToString(), "Workgroup");
                }

                if (entity.WorkgroupId > 0)
                {
                    ddlWorkgroupId.SelectedValue = entity.WorkgroupId.ToString();
                }
                txtBirthday.Text = entity.Birthday?.ToString(BaseSystemInfo.DateFormat);
                rdblGender.SelectedValue = entity.Gender;
                txtHomeAddress.Text = entity.HomeAddress;
                hfProvince.Value = entity.Province;
                hfCity.Value = entity.City;
                hfDistrict.Value = entity.District;

                Province = entity.Province;
                City = entity.City;
                District = entity.District;

                var entityUserLogon = new BaseUserLogonManager(UserInfo).GetEntityByUserId(Id);
                if (entityUserLogon != null)
                {
                    if (entityUserLogon.AllowStartTime != null)
                    {
                        txtAllowStartTime.Text = DateTime.Parse(entityUserLogon.AllowStartTime.ToString()).ToString(BaseSystemInfo.DateFormat);
                    }

                    if (entityUserLogon.AllowEndTime != null)
                    {
                        txtAllowEndTime.Text = DateTime.Parse(entityUserLogon.AllowEndTime.ToString()).ToString(BaseSystemInfo.DateFormat);
                    }
                }


                txtDescription.Text = entity.Description;


                var entityUserContact = new BaseUserContactManager(UserInfo).GetEntityByUserId(Id);
                if (entityUserContact != null)
                {
                    txtEmail.Text = entityUserContact.Email;
                    txtQQ.Text = entityUserContact.Qq;
                    txtTelephone.Text = entityUserContact.Telephone;
                    txtExtension.Text = entityUserContact.Extension;
                    txtMobile.Text = entityUserContact.Mobile;
                    txtShortNumber.Text = entityUserContact.ShortNumber;
                    txtWeChat.Text = entityUserContact.WeChat;
                    txtEmergencyContact.Text = entityUserContact.EmergencyContact;
                    //ddlCompany.SelectedValue = entityUserContact.CompanyId;
                }

                //是否被用过
                //if (new BaseUserManager(UserInfo).IsUsed(Id))
                //{
                //    txtName.Attributes.Add("readonly", "readonly");
                //}
                //已审核或已取消的不能修改主要信息
                //if (entity.IsAudited == 1 || entity.IsCancelled == 1)
                //{
                //    //ddlBPCode.Enabled = false;
                //    //txtPaymentUserName.Attributes.Add("readonly", "readonly");
                //    allowEdit = false;
                //}
                //是系统管理员可以编辑
                //if (!allowEdit && UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled)
                //{
                //    allowEdit = true;
                //}
            }

        }
        else
        {
            allowEdit = false;

        }
        btnUpdate.Visible = allowEdit;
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

    private BaseUserEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new BaseUserEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new BaseUserManager(UserInfo).GetEntity(Id);
            if (entity == null)
            {
                //记录可能已被他人删除，避免后续对 null 实体赋值抛空引用
                Page.Response.Redirect(WebUtil.NotFoundPage);
                Page.Response.End();
                return null;
            }
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //entity.Enabled = 0;
        }

        //entity.UserFrom = txtUserFrom.Text;
        entity.UserName = txtUserName.Text.Trim();
        entity.RealName = txtRealName.Text;
        entity.NickName = txtNickName.Text;
        entity.Code = txtCode.Text;
        //entity.IDCard = txtIDCard.Text;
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

        entity.CompanyId = ddlCompanyId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlCompanyId.SelectedValue))
        {
            var entityCompany = new BaseOrganizationManager(UserInfo).GetEntity(ddlCompanyId.SelectedValue.ToInt());
            if (entityCompany != null) entity.CompanyName = entityCompany.Name;
        }
        entity.SubCompanyId = ddlSubCompanyId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlSubCompanyId.SelectedValue))
        {
            var entitySubCompany = new BaseOrganizationManager(UserInfo).GetEntity(ddlSubCompanyId.SelectedValue.ToInt());
            if (entitySubCompany != null) entity.SubCompanyName = entitySubCompany.Name;
        }
        else
        {
            entity.SubCompanyName = "";
        }
        entity.DepartmentId = ddlDepartmentId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlDepartmentId.SelectedValue))
        {
            var entityDepartment = new BaseOrganizationManager(UserInfo).GetEntity(ddlDepartmentId.SelectedValue.ToInt());
            if (entityDepartment != null) entity.DepartmentName = entityDepartment.Name;
        }
        else
        {
            entity.DepartmentName = "";
        }
        entity.SubDepartmentId = ddlSubDepartmentId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlSubDepartmentId.SelectedValue))
        {
            var entitySubDepartment = new BaseOrganizationManager(UserInfo).GetEntity(ddlSubDepartmentId.SelectedValue.ToInt());
            if (entitySubDepartment != null) entity.SubDepartmentName = entitySubDepartment.Name;
        }
        else
        {
            entity.SubDepartmentName = "";
        }
        entity.WorkgroupId = ddlWorkgroupId.SelectedValue.ToInt();
        if (ValidateUtil.IsInt(ddlWorkgroupId.SelectedValue))
        {
            var entityWorkgroup = new BaseOrganizationManager(UserInfo).GetEntity(ddlWorkgroupId.SelectedValue.ToInt());
            if (entityWorkgroup != null) entity.WorkgroupName = entityWorkgroup.Name;
        }
        else
        {
            entity.WorkgroupName = "";
        }

        //entity.WorkCategory = txtWorkCategory.Text;
        //if (!(txtSecurityLevel.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.SecurityLevel = txtSecurityLevel.Text.ToInt(); 
        //}

        //entity.Title = txtTitle.Text;
        //entity.Duty = txtDuty.Text;
        //entity.Lang = txtLang.Text;
        entity.Gender = rdblGender.SelectedValue;
        if (ValidateUtil.IsDateTime(txtBirthday.Text))
        {
            entity.Birthday = txtBirthday.Text.ToDateTime();
        }
        //if (!(txtScore.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.Score = txtScore.Text.ToInt(); 
        //}

        //if (!(txtFans.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.Fans = txtFans.Text.ToInt(); 
        //}

        entity.HomeAddress = txtHomeAddress.Text;
        entity.Province = hfProvince.Value.Trim();
        entity.City = hfCity.Value.Trim();
        entity.District = hfDistrict.Value.Trim();
        //entity.Signature = txtSignature.Text;
        //entity.Theme = txtTheme.Text;
        //if (!(txtIsStaff.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.IsStaff = txtIsStaff.Text.ToInt(); 
        //}

        //if (!(txtIsVisible.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.IsVisible = txtIsVisible.Text.ToInt(); 
        //}

        //entity.Province = txtProvince.Text;
        //entity.City = txtCity.Text;
        //entity.District = txtDistrict.Text;
        entity.Description = txtDescription.Text;
        //entity.ManagerId = ddlTransferUserId.SelectedValue.ToInt();
        //entity.ManagerName = ddlManagerId.SelectedItem.Text;
        //if (!(txtIsAdministrator.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.IsAdministrator = txtIsAdministrator.Text.ToInt(); 
        //}

        //if (!(txtIsCheckBalance.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.IsCheckBalance = txtIsCheckBalance.Text.ToInt(); 
        //}

        //if (!(txtManagerAuditStatus.Text).IsNullOrEmpty()) 
        //{ 
        //    entity.ManagerAuditStatus = txtManagerAuditStatus.Text.ToInt(); 
        //}

        //if ((txtManagerAuditDate.Text).IsNullOrEmpty()) 
        //{
        //    entity.ManagerAuditDate = null; 
        //} 
        //else 
        //{ 
        //    entity.ManagerAuditDate = DateTime.Parse(txtManagerAuditDate.Text); 
        //}


        return entity;
    }
    #region 获取用户登录信息
    /// <summary>
    /// 获取用户注册信息
    /// </summary>
    /// <returns>用户实体</returns>
    private BaseUserLogonEntity GetUserLogonEntity()
    {
        var entity = new BaseUserLogonEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new BaseUserLogonManager(UserInfo).GetEntityByUserId(Id);

            if (ValidateUtil.IsDateTime(txtAllowStartTime.Text))
            {
                entity.AllowStartTime = DateTime.Parse(txtAllowStartTime.Text);
            }
            else
            {
                entity.AllowStartTime = null;
            }

            if (ValidateUtil.IsDateTime(txtAllowEndTime.Text))
            {
                entity.AllowEndTime = DateTime.Parse(txtAllowEndTime.Text);
            }
            else
            {
                entity.AllowEndTime = DateTime.Now.AddYears(50);
            }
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
        var entity = new BaseUserContactManager(UserInfo).GetEntityByUserId(Id);
        if (entity == null)
        {
            entity = new BaseUserContactEntity();
        }

        if (ValidateUtil.IsInt(Id))
        {
            entity.UserId = Id.ToInt();
        }
        if (ValidateUtil.IsEmail(txtEmail.Text.Trim()))
        {
            entity.Email = txtEmail.Text.Trim();
        }
        entity.Qq = txtQQ.Text;
        entity.Telephone = txtTelephone.Text;
        entity.Extension = txtExtension.Text;
        if (ValidateUtil.IsMobile(txtMobile.Text.Trim()))
        {
            entity.Mobile = txtMobile.Text.Trim();
        }
        entity.ShortNumber = txtShortNumber.Text;
        entity.WeChat = txtWeChat.Text;
        entity.EmergencyContact = txtEmergencyContact.Text;
        entity.CompanyId = ddlCompanyId.SelectedValue.ToInt();
        return entity;
    }
    #endregion

    #region private BaseUserOrganizationEntity GetUserOrganizationEntity() 获取用户组织信息
    /// <summary>
    /// 获取用户组织信息
    /// </summary>
    /// <returns>用户实体</returns>
    private BaseUserOrganizationEntity GetUserOrganizationEntity()
    {
        var entity = new BaseUserOrganizationEntity();
        if (ValidateUtil.IsInt(Id))
        {
            entity.Id = Id.ToInt();
        }
        if (ValidateUtil.IsInt(ddlCompanyId.SelectedValue))
        {
            entity.CompanyId = ddlCompanyId.SelectedValue.ToInt();
        }
        if (ValidateUtil.IsInt(ddlDepartmentId.SelectedValue))
        {
            entity.DepartmentId = ddlDepartmentId.SelectedValue.ToInt();
        }
        return entity;
    }
    #endregion

    /// <summary>
    /// 添加实体
    /// </summary>
    /// <param name="submit">提交</param>
    /// <param name="enabled">直接生效</param>
    /// <returns>主键</returns>
    private string Add(bool submit = false, bool enabled = false)
    {
        var entity = GetEntity();
        //这里是直接提交的功能
        if (submit)
        {
            //直接生效
            //entity.Enabled = 1;
        }
        else
        {
            //entity.AuditStatus = AuditStatus.Draft.ToString();
        }
        Id = new BaseUserManager(UserInfo).AddUser(entity);

        return Id;
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        //检查页面的输入
        if (!CheckInput())
        {
            return;
        }
        //添加
        SaveEntity(false);
        var redirectUrl = ReturnUrl;
        if (redirectUrl.IsNullOrEmpty())
        {
            redirectUrl = "BaseUserAdmin.aspx";
        }
        if (redirectUrl.Contains("Layer"))
        {
            Msg.LayerAlert("保存成功!", false, true, 1500);
        }
        //关闭页面
        //WebUtil.CloseWindow(true);
        //无提示转向
        //Page.Response.Redirect(redirectUrl);
        //默认提示转向
        //Msg.ShowAlert("保存成功!", redirectUrl);
        //Layer提示转向
        Msg.LayerAlert("保存成功!", redirectUrl);
    }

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
        //不能修改往来单位编码
        userEntity.Code = txtCode.Text;
        //不能修改隶属单位
        //userEntity.CompanyId = ddlCompanyId.SelectedValue.ToInt();
        //if (ValidateUtil.IsInt(ddlCompanyId.SelectedValue))
        //{
        //    var entityCompany = new BaseOrganizationManager(UserInfo).GetEntity(ddlCompanyId.SelectedValue.ToInt());
        //    if (entityCompany != null) userEntity.CompanyName = entityCompany.Name;
        //}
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
            userEntity.Birthday = txtBirthday.Text.ToDateTime();
        }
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
        if (ValidateUtil.IsMobile(txtMobile.Text.Trim()))
        {
            userContactEntity.Mobile = txtMobile.Text.Trim();
        }
        userContactEntity.Telephone = txtTelephone.Text;
        if (ValidateUtil.IsEmail(txtEmail.Text.Trim()))
        {
            userContactEntity.Email = txtEmail.Text.Trim();
        }
        userContactEntity.Qq = txtQQ.Text;
        return userContactEntity;
    }
    #endregion

    /// <summary>
    /// 更新实体
    /// </summary>
    /// <returns>影响行数</returns>
    private int Update()
    {
        var result = 0;
        //BaseUserEntity entity = GetEntity();
        //return new BaseUserManager(UserInfo).Update(entity);
        var statusMessage = string.Empty;
        //更新到数据库
        var userEntity = GetEntity();
        var userLogonEntity = GetUserLogonEntity();
        var userContactEntity = GetUserContactEntity();
        var userOrganizationEntity = GetUserOrganizationEntity();

        try
        {

            var userManager = new BaseUserManager(UserInfo);

            userEntity = GetEntity(userEntity);
            result = userManager.UpdateEntity(userEntity);

            if (result > 0)
            {
                var userLogonManager = new BaseUserLogonManager(UserInfo);
                userLogonManager.UpdateEntity(userLogonEntity);

                var userContactManager = new BaseUserContactManager(UserInfo);
                userContactEntity = GetEntity(userContactEntity);
                userContactManager.AddOrUpdate(userContactEntity);
            }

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
                WebUrl = "UserEdit.aspx",
                Service = "UpdateEntity",
                Description = "修改用户信息",
                ClientIp = Utils.GetIp()
            };
            var logManager = new BaseLogManager(UserInfo);
            logManager.Add(logEntity);

        }
        catch (Exception ex)
        {
            LogException(ex);
            Msg.LayerAlert(ex.Message, true);
        }

        return result;
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        //检查页面的输入
        if (!CheckInput())
        {
            return;
        }
        //更新
        SaveEntity();
        var redirectUrl = ReturnUrl;
        if (redirectUrl.IsNullOrEmpty())
        {
            redirectUrl = "BaseUserAdmin.aspx";
        }
        if (redirectUrl.Contains("Layer"))
        {
            Msg.LayerAlert("保存成功!", false, false);
        }
        //关闭页面
        //WebUtil.CloseWindow(true);
        //无提示转向
        //Page.Response.Redirect(redirectUrl);
        //默认提示转向
        //Msg.ShowAlert("保存成功!", redirectUrl);
        //Layer提示转向
        //Msg.LayerAlert("保存成功!", redirectUrl);

        Msg.LayerAlert("保存成功!", false, true);
    }

    private string SaveEntity(bool submit = false)
    {
        if (Id.IsNullOrEmpty())
        {
            //取消新增，只允许修改
            //Id = Add(submit);
        }
        else
        {
            Update();
        }
        return Id;
    }

    protected void btnReturn_Click(object sender, EventArgs e)
    {
        if (ReturnUrl.IsNullOrEmpty())
        {
            ReturnUrl = "BaseUserAdmin.aspx";
        }
        if (ReturnUrl.Contains("Layer"))
        {
            Msg.LayerAlert("正在关闭...", false, true, 500);
        }
        else
        {
            Page.Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(ReturnUrl));
        }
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
