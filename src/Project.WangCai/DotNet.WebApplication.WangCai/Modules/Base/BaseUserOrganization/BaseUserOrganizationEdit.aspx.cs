//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;
//using DotNet.Business;

/// <remarks>
/// BaseUserOrganizationEdit
/// 编辑用户兼任
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseUserOrganizationEdit : BasePage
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
    /// 用户编号
    /// </summary>
    private string UserId
    {
        get => hfUserId.Value;
        set => hfUserId.Value = value;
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
        if (Page.Request["UserId"] != null)
        {
            UserId = Page.Request["UserId"];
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
        GetOrganizationDataTable(ddlCompanyId, true, "0", "Company");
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
            btnAdd.Visible = false;
            btnUpdate.Visible = true;
            btnReturn.Visible = true;
        }
        else
        {
            btnAdd.Visible = true;
            btnUpdate.Visible = false;
            btnReturn.Visible = true;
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
        //获得页面的权限
        GetPermissions();
        if (!Page.IsPostBack)
        {
            //页面初次加载时的动作
            DoPageLoad();
            //新建的时候才绑定
            if (!ValidateUtil.IsInt(UserId))
            {
                //重新定向到内容没找到页面
                Page.Response.Redirect(WebUtil.NotFoundPage);
                Page.Response.End();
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
        var module = "BaseUserOrganization";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseUserOrganizationAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseUserOrganizationOperator")))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseAdmin")))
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
            var entity = new BaseUserOrganizationManager(UserInfo).GetEntity(Id);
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
                txtDescription.Text = entity.Description;

                //是否被用过
                //if (new BaseUserOrganizationManager(UserInfo).IsUsed(Id, BaseUserOrganizationEntity.CurrentTableName, BaseUserOrganizationEntity.FieldId, checkUserCompany: false))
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

        if (hfUserId.Value.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("用户账户主键,不能为空。");
            hfUserId.Focus();
            return false;
        }

        if (ddlCompanyId.SelectedValue.IsNullOrEmpty())
        {
            MessageBox.ShowAlert("公司,不能为空。");
            ddlCompanyId.Focus();
            return false;
        }

        if (ddlSubCompanyId.SelectedValue.IsNullOrEmpty())
        {
            MessageBox.ShowAlert("公司,不能为空。");
            ddlSubCompanyId.Focus();
            return false;
        }

        //if (!ValidateUtil.IsInt(ddlWorkgroupId.SelectedValue))
        //{
        //    MessageBox.ShowAlert("工作组,格式不正确。");
        //    ddlWorkgroupId.Focus();
        //    return false;
        //}

        //判断编码是否唯一
        //if (!new BaseUserOrganizationManager(UserInfo).IsUnique(txtName.Text.Trim(), Id, BaseUserOrganizationEntity.FieldName, checkUserCompany: false))
        //{
        //    MessageBox.ShowAlert("名称已存在唯一值！");
        //    txtName.Focus();
        //    return false;
        //}
        return result;
    }
    #endregion

    private BaseUserOrganizationEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new BaseUserOrganizationEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new BaseUserOrganizationManager(UserInfo).GetEntity(Id);
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //entity.Enabled = 0;
        }

        if (!UserId.IsNullOrEmpty())
        {
            entity.UserId = UserId.ToInt();
        }

        if (ValidateUtil.IsInt(ddlCompanyId.SelectedValue))
        {
            entity.CompanyId = ddlCompanyId.SelectedValue.ToInt();
        }
        if (ValidateUtil.IsInt(ddlDepartmentId.SelectedValue))
        {
            entity.DepartmentId = ddlDepartmentId.SelectedValue.ToInt();
        }
        entity.SubCompanyId = ddlSubCompanyId.SelectedValue.ToInt();
        //if (ValidateUtil.IsInt(ddlSubCompanyId.SelectedValue))
        //{
        //    var entitySubCompany = new BaseOrganizationManager(UserInfo).GetEntity(ddlSubCompanyId.SelectedValue.ToInt());
        //    if (entitySubCompany != null) entity.SubCompanyName = entitySubCompany.Name;
        //}
        entity.DepartmentId = ddlDepartmentId.SelectedValue.ToInt();
        //if (ValidateUtil.IsInt(ddlDepartmentId.SelectedValue))
        //{
        //    var entityDepartment = new BaseOrganizationManager(UserInfo).GetEntity(ddlDepartmentId.SelectedValue.ToInt());
        //    if (entityDepartment != null) entity.DepartmentName = entityDepartment.Name;
        //}
        entity.SubDepartmentId = ddlSubDepartmentId.SelectedValue.ToInt();
        //if (ValidateUtil.IsInt(ddlSubDepartmentId.SelectedValue))
        //{
        //    var entitySubDepartment = new BaseOrganizationManager(UserInfo).GetEntity(ddlSubDepartmentId.SelectedValue.ToInt());
        //    if (entitySubDepartment != null) entity.SubDepartmentName = entitySubDepartment.Name;
        //}
        entity.WorkgroupId = ddlWorkgroupId.SelectedValue.ToInt();
        //if (ValidateUtil.IsInt(ddlWorkgroupId.SelectedValue))
        //{
        //    var entityWorkgroup = new BaseOrganizationManager(UserInfo).GetEntity(ddlWorkgroupId.SelectedValue.ToInt());
        //    if (entityWorkgroup != null) entity.WorkgroupName = entityWorkgroup.Name;
        //}
        entity.Description = txtDescription.Text;

        return entity;
    }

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
        Id = new BaseUserOrganizationManager(UserInfo).Add(entity);
        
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
            redirectUrl = "BaseUserOrganizationAdmin.aspx";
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

    /// <summary>
    /// 更新实体
    /// </summary>
    /// <returns>影响行数</returns>
    private int Update()
    {

        var entity = GetEntity();
        return new BaseUserOrganizationManager(UserInfo).Update(entity);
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
            redirectUrl = "BaseUserOrganizationAdmin.aspx";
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
        Msg.LayerAlert("保存成功!", redirectUrl);
    }

    private string SaveEntity(bool submit = false)
    {
        if (Id.IsNullOrEmpty())
        {
            Id = Add(submit);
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
            ReturnUrl = "BaseUserOrganizationAdmin.aspx";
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

