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
/// ModuleBatchEdit
/// 编辑菜单模块
///
/// 2016-08-17 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-08-17</date>
/// </author>
/// </remarks>
public partial class BaseModuleBatchEdit : BasePage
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
        //绑定子系统
        WebUtil.BindBaseSystem(UserInfo, ddlSystemCode, addEmptyItem: false);
        //绑定菜单模块类型
        WebUtil.BindBaseModuleCategory(UserInfo, ddlCategoryCode);

        //绑定父级菜单模块
        //string systemCode = GetSystemCode();
        //BaseModuleManager managerModule = new BaseModuleManager(UserInfo, BaseManager.GetModuleTableName(systemCode));
        //var dtModule = managerModule.GetDataTable(new KeyValuePair<string, object>(BaseModuleEntity.FieldEnabled, 1), new KeyValuePair<string, object>(BaseModuleEntity.FieldDeleted, 0));
        //WebUtil.SetDropDownList(ddlParentId, dtModule, "Id", "Code", "Code", true);
        //绑定树形菜单模块
        GetModuleTree(SystemCode, ddlParentId, insertBlank: true, isMenu: "0");
        //设置属性组织默认值
        if (!ParentId.IsNullOrEmpty())
        {
            WebUtil.SetDropDownListValue(ddlParentId, ParentId);
        }

        WebUtil.BindBaseActionCategory(UserInfo, chklActionCategory);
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
        url = HttpUtility.UrlEncode(url.Replace("ModuleAdmin/ModuleBatchEdit", "ModuleAdmin/ModuleAdmin"));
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
                if (SystemCode.IsNullOrEmpty())
                {
                    WebUtil.SetDropDownListValue(ddlSystemCode, BaseSystemInfo.SystemCode);
                }
                else
                {
                    WebUtil.SetDropDownListValue(ddlSystemCode, SystemCode);
                }
                WebUtil.SetDropDownListValue(ddlCategoryCode, "Application");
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
        if (!allowAccess && IsUserInRole("BaseAdmin"))
        {
            allowAccess = true;
        }
        //判断权限是否是本模块管理员
        if (!allowAccess && IsUserInRole("BaseModuleAdmin"))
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
            //BaseModuleEntity entity = new BaseModuleManager(UserInfo).GetEntity(Id);
            var systemCode = GetSystemCode();
            var manager = new BaseModuleManager(UserInfo, BaseManager.GetModuleTableName(systemCode));
            var entity = manager.GetEntity(Id);
            if (entity != null
            // && !(entity.Id).IsNullOrEmpty()
            )
            {
                WebUtil.SetDropDownListValue(ddlSystemCode, SystemCode);
                // hdUserId.Value = entity.UserId;
                // lblUserName.Text = Server.HtmlEncode(entity.UserName);
                // hdParentId.Value = entity.ParentId;
                if (entity.ParentId > 0)
                {
                    WebUtil.SetDropDownListValue(ddlParentId, entity.ParentId.ToString());
                }
                txtCode.Text = entity.Code;
                txtName.Text = entity.Name;
                //txtNavigateUrl.Text = entity.NavigateUrl;
                //txtImageUrl.Text = entity.ImageUrl;
                //txtTarget.Text = entity.Target;
                //txtFormName.Text = entity.FormName;
                //txtAssemblyName.Text = entity.AssemblyName;
                if (!entity.CategoryCode.IsNullOrEmpty())
                {
                    WebUtil.SetDropDownListValue(ddlCategoryCode, entity.CategoryCode);
                }

                //chkIsMenu.Checked = entity.IsMenu == 1;
                //chkIsPublic.Checked = entity.IsPublic == 1;
                //chkIsExpand.Checked = entity.IsExpand == 1;

                chkAllowEdit.Checked = entity.AllowEdit == 1;
                chkAllowDelete.Checked = entity.AllowDelete == 1;
                chkIsVisible.Checked = entity.IsVisible == 1;
                txtDescription.Text = entity.Description;

                //是否被用过
                //if (new BaseModuleManager(UserInfo).IsUsed(Id))
                //{
                //    txtName.Attributes.Add("readonly", "readonly");
                //}
                //不允许编辑
                if (entity.AllowEdit == 0)
                {
                    //ddlBPCode.Enabled = false;
                    //txtPaymentUserName.Attributes.Add("readonly", "readonly");
                    allowEdit = false;
                }
                //是系统管理员可以编辑
                //if (!allowEdit && UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled)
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
        else
        {

            //重新定向到内容没找到页面
            //Page.Response.Redirect(WebUtil.NotFoundPage);
        }
        if (Id.IsNullOrEmpty())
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

        if (txtCode.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("请输入菜单模块编号。");
            txtName.Focus();
            return false;
        }

        if (txtName.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("请输入菜单模块名称。");
            txtName.Focus();
            return false;
        }

        return result;
    }
    #endregion

    private BaseModuleEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new BaseModuleEntity();
        if (!Id.IsNullOrEmpty())
        {
            //entity = new BaseModuleManager(UserInfo).GetEntity(Id);
            var systemCode = GetSystemCode();
            var manager = new BaseModuleManager(UserInfo, BaseManager.GetModuleTableName(systemCode));
            entity = manager.GetEntity(Id);
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //if (entity == null)
            //{
            //   entity = new BaseModuleEntity();
            //}
            //entity.Enabled = 0;
            //entity.Deleted = 0;
        }
        if (ValidateUtil.IsInt(ddlParentId.SelectedValue))
        {
            entity.ParentId = ddlParentId.SelectedValue.ToInt();
        }
        entity.Code = txtCode.Text.Trim();
        entity.Name = txtName.Text;

        //entity.NavigateUrl = txtNavigateUrl.Text;
        //entity.ImageUrl = txtImageUrl.Text;
        //entity.Target = txtTarget.Text;
        //entity.FormName = txtFormName.Text;
        //entity.AssemblyName = txtAssemblyName.Text;

        if (!ddlCategoryCode.SelectedValue.IsNullOrEmpty())
        {
            entity.CategoryCode = ddlCategoryCode.SelectedValue;
        }
        //非菜单
        entity.IsMenu = 0;
        entity.IsPublic = chkIsPublic.Checked ? 1 : 0;
        entity.IsExpand = 0;

        entity.AllowEdit = chkAllowEdit.Checked ? 1 : 0;
        entity.AllowDelete = chkAllowDelete.Checked ? 1 : 0;
        entity.IsVisible = chkIsVisible.Checked ? 1 : 0;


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
        //Id = new BaseModuleManager(UserInfo).Add(entity);
        var systemCode = GetSystemCode();
        entity.SystemCode = systemCode;
        var manager = new BaseModuleManager(UserInfo, BaseManager.GetModuleTableName(systemCode));
        var status = Status.Ok;
        //根据所选择的操作批量生成
        var entityAction = new BaseModuleEntity();
        var result = string.Empty;
        var j = 0;
        for (var i = 0; i < chklActionCategory.Items.Count; i++)
        {
            if (chklActionCategory.Items[i].Selected)
            {
                entityAction.SystemCode = entity.SystemCode;
                entityAction.ParentId = entity.ParentId;
                entityAction.Code = entity.Code + "." + chklActionCategory.Items[i].Value;
                entityAction.Name = entity.Name + "." + chklActionCategory.Items[i].Text;
                entityAction.CategoryCode = entity.CategoryCode;
                entityAction.ImageUrl = entity.ImageUrl;
                entityAction.ImageIndex = entity.ImageIndex;
                entityAction.SelectedImageIndex = entity.SelectedImageIndex;
                entityAction.NavigateUrl = entity.NavigateUrl;
                entityAction.Target = entity.Target;
                entityAction.FormName = entity.FormName;
                entityAction.AssemblyName = entity.AssemblyName;
                entityAction.SortCode = entity.SortCode;
                entityAction.Enabled = entity.Enabled;
                entityAction.Deleted = entity.Deleted;
                entityAction.IsMenu = entity.IsMenu;
                entityAction.IsPublic = entity.IsPublic;
                entityAction.IsExpand = entity.IsExpand;
                entityAction.IsScope = entity.IsScope;
                entityAction.IsVisible = entity.IsVisible;
                entityAction.LastCall = entity.LastCall;
                entityAction.AllowEdit = entity.AllowEdit;
                entityAction.AllowDelete = entity.AllowDelete;
                entityAction.Description = entity.Description;
                //entityAction.CreateTime = entity.CreateTime;
                //entityAction.CreateUserId = entity.CreateUserId;
                //entityAction.CreateBy = entity.CreateBy;
                //entityAction.UpdateTime = entity.UpdateTime;
                //entityAction.UpdateUserId = entity.UpdateUserId;
                //entityAction.UpdateBy = entity.UpdateBy;
                entityAction.AuthorizedDays = entityAction.AuthorizedDays;
                result = manager.UniqueAdd(entityAction, out status);

                if (status == Status.OkAdd)
                {
                    j++;
                }
            }
        }
        //if (status == Status.OkAdd)
        //{
        //    Msg.LayerAlert("保存成功!", false, true);
        //}
        //else if (status == Status.ErrorCodeExist)
        //{
        //    Msg.LayerAlert("编码已存在同名记录，请重试!", true, false);
        //}
        //else if (status == Status.ErrorNameExist)
        //{
        //    Msg.LayerAlert("名称已存在同名记录，请重试!", true, false);
        //}
        //else
        //{
        //    Msg.LayerAlert("提交保存出错，请重试!", true, false);
        //}
        var k = chklActionCategory.Items.Count;
        if (k == j)
        {
            Msg.LayerAlert("保存成功" + j + "条!", false, true);
        }
        else
        {
            Msg.LayerAlert("保存成功" + j + "条,失败" + (k - j) + "条!", false, true);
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
            redirectUrl = "BaseModuleAdmin.aspx";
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
        //return new BaseModuleManager(UserInfo).Update(entity);
        var systemCode = GetSystemCode();
        var manager = new BaseModuleManager(UserInfo, BaseManager.GetModuleTableName(systemCode));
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
            Msg.LayerAlert("菜单模块编码已存在同名记录，无法保存修改!", true);
        }
        else if (status == Status.ErrorNameExist)
        {
            Msg.LayerAlert("菜单模块名称已存在同名记录，无法保存修改!", true);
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
            redirectUrl = "BaseModuleAdmin.aspx";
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
        Page.Response.Redirect(DotNet.WebApplication.Tools.SafeRedirectHelper.GetSafeLocalUrl(ReturnUrl));
    }

    #region 获取子系统编码
    private string GetSystemCode()
    {
        //默认传递过来的系统编码
        var systemCode = SystemCode;

        if (Id.IsNullOrEmpty())
        {
            systemCode = ddlSystemCode.SelectedValue;
        }
        if (systemCode.IsNullOrEmpty())
        {
            systemCode = BaseSystemInfo.SystemCode;
        }
        return systemCode;
    }
    #endregion
}
