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
/// MetadataColumnEdit
/// 编辑元数据字段
///
/// 2025-07-23 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-07-23</date>
/// </author>
/// </remarks>
public partial class MetadataColumnEdit : BasePage
{
    /// <summary>
    /// 表编号
    /// </summary>
    private string TableId
    {
        get => hfTableId.Value;
        set => hfTableId.Value = value;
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
        if (Page.Request["TableId"] != null)
        {
            TableId = Page.Request["TableId"];
        }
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
            if (Id.IsNullOrEmpty())
            {
                //默认绑定当前登录用户为创建人
                //txtMetadataColumnUserName.Text = UserInfo.UserName;
                //txtMetadataColumnDate.Text = DateTime.Now.ToString(BaseSystemInfo.DateFormat);
                //ddlFromWarehouseCode.SelectedIndex = ddlFromWarehouseCode.Items.IndexOf(ddlFromWarehouseCode.Items.FindByValue("BP"));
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
        var module = "MetadataColumn";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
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
        if (!ValidateUtil.IsInt(TableId))
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
            Page.Response.End();
        }
        else
        {
            var entity = new MetadataTableManager(UserInfo).GetEntity(TableId);
            if (entity == null)
            {
                //重新定向到内容没找到页面
                Page.Response.Redirect(WebUtil.NotFoundPage);
                Page.Response.End();
            }
            else
            {
                litTableName.Text = entity.TableName;
                litTableDescription.Text = entity.TableDescription;
                var entityProject = new MetadataProjectManager(UserInfo).GetEntity(entity.ProjectId);
                if (entityProject == null)
                {
                    //重新定向到内容没找到页面
                    Page.Response.Redirect(WebUtil.NotFoundPage);
                    Page.Response.End();
                }
                else if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !UserInfo.CompanyId.Equals(entityProject.UserCompanyId.ToString()) && entityProject.UserCompanyId != 0)
                {
                    //重新定向到拒绝访问页面
                    Page.Response.Redirect(WebUtil.AccessDenyPage);
                    Page.Response.End();
                }
            }
        }

        if (!Id.IsNullOrEmpty())
        {
            var entity = new MetadataColumnManager(UserInfo).GetEntity(Id);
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

                //ddlTableId.SelectedIndex = ddlTableId.Items.IndexOf(ddlTableId.Items.FindByValue(entity.TableId.ToString()));
                txtColumnName.Text = entity.ColumnName;
                txtColumnDescription.Text = entity.ColumnDescription;
                txtPropertyName.Text = entity.PropertyName;
                txtPropertyDescription.Text = entity.PropertyDescription;
                txtLabelName.Text = entity.LabelName;
                txtLabelChineseName.Text = entity.LabelChineseName;
                txtDomainType.Text = entity.DomainType;
                txtDataType.Text = entity.DataType;
                ddlIsPrimaryKey.SelectedIndex = ddlIsPrimaryKey.Items.IndexOf(ddlIsPrimaryKey.Items.FindByValue(entity.IsPrimaryKey.ToString()));
                ddlIsIdentity.SelectedIndex = ddlIsIdentity.Items.IndexOf(ddlIsIdentity.Items.FindByValue(entity.IsIdentity.ToString()));
                txtAllowNull.Text = entity.AllowNull.ToString();
                txtLength.Text = entity.Length.ToString();
                txtPrecision.Text = entity.Precision.ToString();
                txtScale.Text = entity.Scale.ToString();
                txtDefaultValue.Text = entity.DefaultValue;
                txtInputType.Text = entity.InputType;
                ddlIsIndexed.SelectedIndex = ddlIsIndexed.Items.IndexOf(ddlIsIndexed.Items.FindByValue(entity.IsIndexed.ToString()));
                txtIndexType.Text = entity.IndexType;
                txtDescription.Text = entity.Description;
                //txtSortCode.Text = entity.SortCode.ToString();

                //是否被用过
                //if (new MetadataColumnManager(UserInfo).IsUsed(Id, MetadataColumnEntity.CurrentTableName, MetadataColumnEntity.FieldId, checkUserCompany: false))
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

        //if ((ddlTableId.SelectedValue).IsNullOrEmpty())
        //{
        //    MessageBox.ShowAlert("表编号,未选择。");
        //    ddlTableId.Focus();
        //    return false;
        //}

        //if (!ValidateUtil.IsInt(ddlTableId.SelectedValue))
        //{
        //    MessageBox.ShowAlert("表编号,格式不正确。");
        //    ddlTableId.Focus();
        //    return false;
        //}

        if (txtColumnName.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("字段/列名,不能为空。");
            txtColumnName.Focus();
            return false;
        }

        if (ddlIsPrimaryKey.SelectedValue.IsNullOrEmpty())
        {
            MessageBox.ShowAlert("主键,未选择。");
            ddlIsPrimaryKey.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(ddlIsPrimaryKey.SelectedValue))
        {
            MessageBox.ShowAlert("主键,格式不正确。");
            ddlIsPrimaryKey.Focus();
            return false;
        }

        if (ddlIsIdentity.SelectedValue.IsNullOrEmpty())
        {
            MessageBox.ShowAlert("自增,未选择。");
            ddlIsIdentity.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(ddlIsIdentity.SelectedValue))
        {
            MessageBox.ShowAlert("自增,格式不正确。");
            ddlIsIdentity.Focus();
            return false;
        }

        if (txtAllowNull.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("允许为空,不能为空。");
            txtAllowNull.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtAllowNull.Text))
        {
            MessageBox.ShowAlert("允许为空,格式不正确。");
            txtAllowNull.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtLength.Text))
        {
            MessageBox.ShowAlert("长度,格式不正确。");
            txtLength.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtPrecision.Text))
        {
            MessageBox.ShowAlert("精度,格式不正确。");
            txtPrecision.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtScale.Text))
        {
            MessageBox.ShowAlert("刻度,格式不正确。");
            txtScale.Focus();
            return false;
        }

        if (ddlIsIndexed.SelectedValue.IsNullOrEmpty())
        {
            MessageBox.ShowAlert("索引,未选择。");
            ddlIsIndexed.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(ddlIsIndexed.SelectedValue))
        {
            MessageBox.ShowAlert("索引,格式不正确。");
            ddlIsIndexed.Focus();
            return false;
        }

        //判断编码是否唯一
        //if (!new MetadataColumnManager(UserInfo).IsUnique(txtName.Text.Trim(), Id, MetadataColumnEntity.FieldName, checkUserCompany: false))
        //{
        //    MessageBox.ShowAlert("名称已存在唯一值！");
        //    txtName.Focus();
        //    return false;
        //}
        return result;
    }
    #endregion

    private MetadataColumnEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new MetadataColumnEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new MetadataColumnManager(UserInfo).GetEntity(Id);
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //entity.Enabled = 0;
        }

        entity.TableId = TableId.ToInt();
        entity.ColumnName = txtColumnName.Text;
        entity.ColumnDescription = txtColumnDescription.Text;
        entity.PropertyName = txtPropertyName.Text;
        entity.PropertyDescription = txtPropertyDescription.Text;
        entity.LabelName = txtLabelName.Text;
        entity.LabelChineseName = txtLabelChineseName.Text;
        entity.DomainType = txtDomainType.Text;
        entity.DataType = txtDataType.Text;
        if (ValidateUtil.IsInt(ddlIsPrimaryKey.SelectedValue))
        {
            entity.IsPrimaryKey = ddlIsPrimaryKey.SelectedValue.ToInt();
        }

        if (ValidateUtil.IsInt(ddlIsIdentity.SelectedValue))
        {
            entity.IsIdentity = ddlIsIdentity.SelectedValue.ToInt();
        }

        if (!txtAllowNull.Text.IsNullOrEmpty())
        {
            entity.AllowNull = txtAllowNull.Text.ToInt();
        }

        if (!txtLength.Text.IsNullOrEmpty())
        {
            entity.Length = txtLength.Text.ToInt();
        }

        if (!txtPrecision.Text.IsNullOrEmpty())
        {
            entity.Precision = txtPrecision.Text.ToInt();
        }

        if (!txtScale.Text.IsNullOrEmpty())
        {
            entity.Scale = txtScale.Text.ToInt();
        }

        entity.DefaultValue = txtDefaultValue.Text;
        entity.InputType = txtInputType.Text;
        if (ValidateUtil.IsInt(ddlIsIndexed.SelectedValue))
        {
            entity.IsIndexed = ddlIsIndexed.SelectedValue.ToInt();
        }

        entity.IndexType = txtIndexType.Text;
        entity.Description = txtDescription.Text;
        //if (ValidateUtil.IsInt(txtSortCode.Text))
        //{
            //entity.SortCode = txtSortCode.Text.ToInt();
        //}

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
        Id = new MetadataColumnManager(UserInfo).Add(entity);
        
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
            redirectUrl = "MetadataColumnAdmin.aspx";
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
        return new MetadataColumnManager(UserInfo).Update(entity);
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
            redirectUrl = "MetadataColumnAdmin.aspx";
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
            ReturnUrl = "MetadataColumnAdmin.aspx";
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

