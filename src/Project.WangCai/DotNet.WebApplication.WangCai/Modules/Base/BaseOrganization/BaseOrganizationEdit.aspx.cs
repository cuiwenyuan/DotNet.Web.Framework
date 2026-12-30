//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Web;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;
//using DotNet.Business;

/// <remarks>
/// BaseOrganizationEdit
/// 编辑组织机构
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseOrganizationEdit : BasePage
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

    /// <summary>
    /// 子系统
    /// </summary>
    private string SystemCode
    {
        get => hfSystemCode.Value;
        set => hfSystemCode.Value = value;
    }

    /// <summary>
    /// 父级
    /// </summary>
    private string ParentId
    {
        get => hfParentId.Value;
        set => hfParentId.Value = value;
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
        if (Page.Request["SystemCode"] != null)
        {
            hfSystemCode.Value = Page.Request["SystemCode"];
        }
        if (Page.Request["ParentId"] != null)
        {
            hfParentId.Value = Page.Request["ParentId"];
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
        // 绑定子系统
        //WebUtil.BindBaseSystem(UserInfo, ddlSystemCode, addEmptyItem: false);


        //绑定父级组织机构
        //BaseOrganizationManager managerOrganization = new BaseOrganizationManager(UserInfo);
        //var dtOrganization = managerOrganization.GetDataTable(new KeyValuePair<string, object>(BaseOrganizationEntity.FieldEnabled, 1), new KeyValuePair<string, object>(BaseOrganizationEntity.FieldDeleted, 0));
        //WebUtil.SetDropDownList(ddlParentId, dtOrganization, "Id", "Name", "Code", true);
        //树形组织机构
        GetOrganizationTree(ddlParentId, true, false);
        //设置属性组织默认值
        if (!ParentId.IsNullOrEmpty())
        {
            WebUtil.SetDropDownListValue(ddlParentId, ParentId);
        }
        //组织机构类型
        WebUtil.BindBaseOrganizationCategory(UserInfo, ddlCategoryCode);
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
        //直接隐藏掉
        btnReturn.Visible = false;
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        url = HttpUtility.UrlEncode(url.Replace("OrganizationAdmin/OrganizationEdit", "OrganizationAdmin/OrganizationAdmin"));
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
                //默认绑定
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
        var module = "BaseOrganization";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseOrganizationAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseOrganizationOperator")))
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
            var manager = new BaseOrganizationManager(UserInfo);
            var entity = manager.GetEntity(Id);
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
                // hdParentId.Value = entity.ParentId;
                if (entity.ParentId > 0)
                {
                    WebUtil.SetDropDownListValue(ddlParentId, entity.ParentId.ToString());
                }
                txtCode.Text = entity.Code;
                txtName.Text = entity.Name;
                if (!entity.CategoryCode.IsNullOrEmpty())
                {
                    WebUtil.SetDropDownListValue(ddlCategoryCode, entity.CategoryCode);
                }

                txtDescription.Text = entity.Description;

                //是否被用过
                //if (new BaseOrganizationManager(UserInfo).IsUsed(Id))
                //{
                //    txtName.Attributes.Add("readonly", "readonly");
                //}
                //是系统管理员可以编辑
                //if (!allowEdit && UserInfo.IsAdministrator)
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

        //if (!ValidateUtil.IsInt(ddlOrganizationId.SelectedValue))
        //{
        //    MessageBox.ShowAlert("组织机构主键,格式不正确。");
        //    ddlOrganizationId.Focus();
        //    return false;
        //}

        //if ((txtCode.Text.Trim()).IsNullOrEmpty())
        //{
        //    MessageBox.ShowAlert("请输入组织机构编号。");
        //    txtName.Focus();
        //    return false;
        //}

        if (txtName.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("请输入组织机构名称。");
            txtName.Focus();
            return false;
        }

        return result;
    }
    #endregion

    private BaseOrganizationEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new BaseOrganizationEntity();
        if (!Id.IsNullOrEmpty())
        {
            //entity = new BaseOrganizationManager(UserInfo).GetEntity(Id);
            var manager = new BaseOrganizationManager(UserInfo);
            entity = manager.GetEntity(Id);
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //entity.Enabled = 0;
        }
        if (ValidateUtil.IsInt(ddlParentId.SelectedValue))
        {
            entity.ParentId = ddlParentId.SelectedValue.ToInt();
        }
        entity.Code = txtCode.Text.Trim();
        entity.Name = txtName.Text;

        if (!ddlCategoryCode.SelectedValue.IsNullOrEmpty())
        {
            entity.CategoryCode = ddlCategoryCode.SelectedValue;
        }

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
        //Id = new BaseOrganizationManager(UserInfo).Add(entity);
        var manager = new BaseOrganizationManager(UserInfo);
        var status = Status.Ok;

        var result = manager.UniqueAdd(entity, out status);
        status = manager.Status;
        if (status == Status.OkAdd)
        {
            Msg.LayerAlert("保存成功!", false, true);
        }
        else if (status == Status.ErrorCodeExist)
        {
            Msg.LayerAlert("组织机构编码已存在同名记录，请重试!", true);
        }
        else if (status == Status.ErrorNameExist)
        {
            Msg.LayerAlert("组织机构名称已存在同名记录，请重试!", true);
        }
        else
        {
            Msg.LayerAlert("提交保存出错，请重试!", true);
        }

        return result;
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
            redirectUrl = "BaseOrganizationAdmin.aspx";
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
        //return new BaseOrganizationManager(UserInfo).Update(entity);
        var manager = new BaseOrganizationManager(UserInfo);
        var status = Status.Ok;
        var result = manager.UniqueUpdate(entity, out status);

        if (status == Status.OkUpdate)
        {
            Msg.LayerAlert("修改保存成功!", false, true);
        }
        else if (status == Status.ErrorChanged)
        {
            Msg.LayerAlert("数据已被他人修改!", true);
        }
        else if (status == Status.ErrorCodeExist)
        {
            Msg.LayerAlert("组织机构编码已存在同名记录，无法保存修改!", true);
        }
        else if (status == Status.ErrorNameExist)
        {
            Msg.LayerAlert("组织机构名称已存在同名记录，无法保存修改!", true);
        }
        else if (status == Status.ErrorDeleted)
        {
            Msg.LayerAlert("记录被他人删除，无法保存修改!", true);
        }
        else
        {
            Msg.LayerAlert("无法保存修改，请重试!", true);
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
            redirectUrl = "BaseOrganizationAdmin.aspx";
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
            ReturnUrl = "BaseOrganizationAdmin.aspx";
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
}
