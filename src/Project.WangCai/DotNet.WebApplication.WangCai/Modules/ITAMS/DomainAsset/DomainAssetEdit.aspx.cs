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
/// DomainAssetEdit
/// 编辑域名资产
///
/// 2022-03-01 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2022-03-01</date>
/// </author>
/// </remarks>
public partial class DomainAssetEdit : BasePage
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
                //txtDomainAssetUserName.Text = UserInfo.UserName;
                //txtDomainAssetDate.Text = DateTime.Now.ToString(BaseSystemInfo.DateFormat);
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
        var module = "DomainAsset";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("ITAMSAdmin") || IsUserInRole("ITAMSDomainAssetAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSDomainAssetOperator")))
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
            var entity = new DomainAssetManager(UserInfo).GetEntity(Id);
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

                txtDomainName.Text = entity.DomainName;
                txtDomainGroup.Text = entity.DomainGroup;
                txtRegistrant.Text = entity.Registrant;
                txtRegistrar.Text = entity.Registrar;
                txtRegistrarUrl.Text = entity.RegistrarUrl;
                txtDNSServiceProvider.Text = entity.DNSServiceProvider;
                if (entity.RegistrationDate != null)
                {
                    txtRegistrationDate.Text = ((DateTime)entity.RegistrationDate).ToString(BaseSystemInfo.DateFormat);
                }

                if (entity.ExpirationDate != null)
                {
                    txtExpirationDate.Text = ((DateTime)entity.ExpirationDate).ToString(BaseSystemInfo.DateFormat);
                }

                txtContactEmail.Text = entity.ContactEmail;
                txtAdministratorAccount.Text = entity.AdministratorAccount;
                txtDescription.Text = entity.Description;

                //是否被用过
                //if (new DomainAssetManager(UserInfo).IsUsed(Id, DomainAssetEntity.CurrentTableName, DomainAssetEntity.FieldId, checkUserCompany: false))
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

        if ((txtDomainName.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("域名,不能为空。");
            txtDomainName.Focus();
            return false;
        }

        if ((txtRegistrant.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("注册主体,不能为空。");
            txtRegistrant.Focus();
            return false;
        }

        if ((txtRegistrar.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("注册商,不能为空。");
            txtRegistrar.Focus();
            return false;
        }

        if ((txtRegistrarUrl.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("注册商网址,不能为空。");
            txtRegistrarUrl.Focus();
            return false;
        }

        if ((txtDNSServiceProvider.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("DNS服务提供商,不能为空。");
            txtDNSServiceProvider.Focus();
            return false;
        }

        if ((txtRegistrationDate.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("注册日期,不能为空。");
            txtRegistrationDate.Focus();
            return false;
        }

        if ((txtExpirationDate.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("到期日期,不能为空。");
            txtExpirationDate.Focus();
            return false;
        }

        if ((txtContactEmail.Text.Trim()).IsNullOrEmpty())
        {
            MessageBox.ShowAlert("联系人邮箱,不能为空。");
            txtContactEmail.Focus();
            return false;
        }

        //判断编码是否唯一
        //if (!new DomainAssetManager(UserInfo).IsUnique(txtName.Text.Trim(), Id, DomainAssetEntity.FieldName, checkUserCompany: false))
        //{
        //    MessageBox.ShowAlert("名称已存在唯一值！");
        //    txtName.Focus();
        //    return false;
        //}
        return result;
    }
    #endregion

    private DomainAssetEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new DomainAssetEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new DomainAssetManager(UserInfo).GetEntity(Id);
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //entity.Enabled = 0;
        }

        entity.DomainName = txtDomainName.Text;
        entity.DomainGroup = txtDomainGroup.Text;
        entity.Registrant = txtRegistrant.Text;
        entity.Registrar = txtRegistrar.Text;
        entity.RegistrarUrl = txtRegistrarUrl.Text;
        entity.DNSServiceProvider = txtDNSServiceProvider.Text;
        if ((txtRegistrationDate.Text).IsNullOrEmpty())
        {
            entity.RegistrationDate = DateTime.Now;
        }
        else
        {
            entity.RegistrationDate = DateTime.Parse(txtRegistrationDate.Text);
        }

        if ((txtExpirationDate.Text).IsNullOrEmpty())
        {
            entity.ExpirationDate = DateTime.Now;
        }
        else
        {
            entity.ExpirationDate = DateTime.Parse(txtExpirationDate.Text);
        }

        entity.ContactEmail = txtContactEmail.Text;
        entity.AdministratorAccount = txtAdministratorAccount.Text;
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
        Id = new DomainAssetManager(UserInfo).Add(entity);
        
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
            redirectUrl = "DomainAssetAdmin.aspx";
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
        return new DomainAssetManager(UserInfo).Update(entity);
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
            redirectUrl = "DomainAssetAdmin.aspx";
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
            ReturnUrl = "DomainAssetAdmin.aspx";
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

