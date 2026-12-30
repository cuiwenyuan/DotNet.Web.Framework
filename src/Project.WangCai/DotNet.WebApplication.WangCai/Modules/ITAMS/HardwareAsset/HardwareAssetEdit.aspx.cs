//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2023, DotNet.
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
/// HardwareAssetEdit
/// 编辑硬件资产
///
/// 2022-03-01 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2022-03-01</date>
/// </author>
/// </remarks>
public partial class HardwareAssetEdit : BasePage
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

    #region private void GetParameter() 读取参数
    /// <summary>
    /// 读取参数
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
        var dt = new HardwareAssetTypeManager(UserInfo).GetDataTable();
        WebUtil.SetDropDownList(ddlTypeId, dt, "Id", "Name", "SortCode", true);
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
        //判断页面权限
        GetPermissions();
        if (!Page.IsPostBack)
        {
            //页面初次加载时的动作
            DoPageLoad();
            //新建的时候才绑定
            if (Id.IsNullOrEmpty())
            {
                //默认绑定当前登录用户为入库人
                //txtHardwareAssetUserName.Text = UserInfo.UserName;
                //txtHardwareAssetDate.Text = DateTime.Now.ToString(BaseSystemInfo.DateFormat);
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
        var module = "HardwareAsset";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("ITAMSAdmin") || IsUserInRole("ITAMSHardwareAssetAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSHardwareAssetOperator")))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSAdmin")))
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
            var entity = new HardwareAssetManager(UserInfo).GetEntity(Id);
            if (entity == null)
            {
                //重新定向到内容没找到页面
                Page.Response.Redirect(WebUtil.NotFoundPage);
                Page.Response.End();
            }
            //else if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !UserInfo.CompanyId.Equals(entity.UserCompanyId.ToString()) && entity.UserCompanyId != 0)
            //{
                ////重新定向到拒绝访问页面
                //Page.Response.Redirect(WebUtil.AccessDenyPage);
                //Page.Response.End();
            //}
            else
            {

                txtAssetCode.Text = entity.AssetCode;
                txtAssetName.Text = entity.AssetName;
                txtCurrentCompany.Text = entity.CurrentCompany;
                txtCurrentDepartment.Text = entity.CurrentDepartment;
                txtCurrentLocation.Text = entity.CurrentLocation;
                txtCurrentOwner.Text = entity.CurrentOwner;
                txtCurrentUserName.Text = entity.CurrentUserName;
                txtCurrentUser.Text = entity.CurrentUser;
                ddlTypeId.SelectedValue = entity.TypeId.ToString();
                txtBrand.Text = entity.Brand;
                txtModel.Text = entity.Model;
                txtInternalCode.Text = entity.InternalCode;
                txtFixAssetCode.Text = entity.FixAssetCode;
                if (entity.PurchaseDate != null)
                {
                    txtPurchaseDate.Text = ((DateTime)entity.PurchaseDate).ToString(BaseSystemInfo.DateFormat);
                }

                txtPurchasePrice.Text = entity.PurchasePrice.ToString();
                txtFirstUser.Text = entity.FirstUser;
                txtServiceTag.Text = entity.ServiceTag;
                txtExpressServiceTag.Text = entity.ExpressServiceTag;
                txtOs.Text = entity.Os;
                txtCpu.Text = entity.Cpu;
                txtHardDisk.Text = entity.HardDisk;
                txtMemory.Text = entity.Memory;
                txtMonitor.Text = entity.Monitor;
                txtConfiguration.Text = entity.Configuration;
                ddlCurrentStatus.SelectedValue = entity.CurrentStatus;
                txtSupplierCode.Text = entity.SupplierCode;
                txtSupplierName.Text = entity.SupplierName;
                txtRemark.Text = entity.Remark;
                ddlIsScraped.SelectedValue = entity.IsScraped.ToString();
                if (entity.ScrapedDate != null)
                {
                    txtScrapedDate.Text = ((DateTime)entity.ScrapedDate).ToString(BaseSystemInfo.DateFormat);
                }


                //是否被用过
                //if (new HardwareAssetManager(UserInfo).IsUsed(Id, HardwareAssetEntity.CurrentTableName, HardwareAssetEntity.FieldId, checkUserCompany: false))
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

        if ((txtAssetName.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("资产名称,不能为空。");
            txtAssetName.Focus();
            return false;
        }

        if ((ddlTypeId.SelectedValue).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("类别编号,未选择。");
            ddlTypeId.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(ddlTypeId.SelectedValue))
        {
            MessageBox.ShowAlert("类别编号,格式不正确。");
            ddlTypeId.Focus();
            return false;
        }

        if ((txtPurchaseDate.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("采购日期,不能为空。");
            txtPurchaseDate.Focus();
            return false;
        }

        if (!ValidateUtil.IsNumeric(txtPurchasePrice.Text))
        {
            MessageBox.ShowAlert("采购价格,格式不正确。");
            txtPurchasePrice.Focus();
            return false;
        }

        //if ((txtCurrentStatus.Text.Trim()).IsNullOrEmpty())
        //{
        //    MessageBox.ShowAlert("当前状态,不能为空。");
        //    txtCurrentStatus.Focus();
        //    return false;
        //}

        if ((ddlCurrentStatus.SelectedValue.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("当前状态,不能为空。");
            ddlCurrentStatus.Focus();
            return false;
        }

        if ((ddlIsScraped.SelectedValue).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("是否报废,未选择。");
            ddlIsScraped.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(ddlIsScraped.SelectedValue))
        {
            MessageBox.ShowAlert("是否报废,格式不正确。");
            ddlIsScraped.Focus();
            return false;
        }

        //判断编码是否唯一
        //if (!new HardwareAssetManager(UserInfo).IsUnique(txtName.Text.Trim(), Id, HardwareAssetEntity.FieldName, checkUserCompany: false))
        //{
        //    MessageBox.ShowAlert("名称已存在唯一值！");
        //    txtName.Focus();
        //    return false;
        //}
        return result;
    }
    #endregion

    private HardwareAssetEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new HardwareAssetEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new HardwareAssetManager(UserInfo).GetEntity(Id);
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //entity.Enabled = 0;
        }

        entity.AssetCode = txtAssetCode.Text;
        entity.AssetName = txtAssetName.Text;
        entity.CurrentCompany = txtCurrentCompany.Text;
        entity.CurrentDepartment = txtCurrentDepartment.Text;
        entity.CurrentLocation = txtCurrentLocation.Text;
        entity.CurrentOwner = txtCurrentOwner.Text;
        entity.CurrentUserName = txtCurrentUserName.Text;
        entity.CurrentUser = txtCurrentUser.Text;
        entity.TypeId = int.Parse(ddlTypeId.SelectedValue);
        entity.TypeName = ddlTypeId.SelectedItem.Text;
        entity.Brand = txtBrand.Text;
        entity.Model = txtModel.Text;
        entity.InternalCode = txtInternalCode.Text;
        entity.FixAssetCode = txtFixAssetCode.Text;
        if ((txtPurchaseDate.Text).IsNullOrEmpty())
        {
            entity.PurchaseDate = DateTime.Now;
        }
        else
        {
            entity.PurchaseDate = DateTime.Parse(txtPurchaseDate.Text);
        }

        if (!(txtPurchasePrice.Text).IsNullOrEmpty())
        {
            entity.PurchasePrice = decimal.Parse(txtPurchasePrice.Text);
        }

        entity.FirstUser = txtFirstUser.Text;
        entity.ServiceTag = txtServiceTag.Text;
        entity.ExpressServiceTag = txtExpressServiceTag.Text;
        entity.Os = txtOs.Text;
        entity.Cpu = txtCpu.Text;
        entity.HardDisk = txtHardDisk.Text;
        entity.Memory = txtMemory.Text;
        entity.Monitor = txtMonitor.Text;
        entity.Configuration = txtConfiguration.Text;
        entity.CurrentStatus = ddlCurrentStatus.SelectedValue;
        entity.SupplierCode = txtSupplierCode.Text;
        entity.SupplierName = txtSupplierName.Text;
        entity.Remark = txtRemark.Text;
        if (ValidateUtil.IsInt(ddlIsScraped.SelectedValue))
        {
            entity.IsScraped = int.Parse(ddlIsScraped.SelectedValue);
        }

        if ((txtScrapedDate.Text).IsNullOrEmpty())
        {
            //entity.ScrapedDate = DateTime.Now;
        }
        else
        {
            entity.ScrapedDate = DateTime.Parse(txtScrapedDate.Text);
        }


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
        Id = new HardwareAssetManager(UserInfo).Add(entity);
        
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
            redirectUrl = "HardwareAssetAdmin.aspx";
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
        new HardwareAssetManager(UserInfo).AddChangeLog(entity.Id, entity);
        return new HardwareAssetManager(UserInfo).Update(entity);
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
            redirectUrl = "HardwareAssetAdmin.aspx";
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
            ReturnUrl = "HardwareAssetAdmin.aspx";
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

