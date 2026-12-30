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
/// BaseUserContactEdit
/// 编辑用户联系方式
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseUserContactEdit : BasePage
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
                //默认绑定当前登录用户为入库人
                //txtBaseUserContactUserName.Text = UserInfo.UserName;
                //txtBaseUserContactDate.Text = DateTime.Now.ToString(BaseSystemInfo.DateFormat);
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
        var module = "BaseUserContact";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseUserContactAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseUserContactOperator")))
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
            var entity = new BaseUserContactManager(UserInfo).GetEntity(Id);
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

                txtShowEmail.Text = entity.ShowEmail.ToString();
                txtEmail.Text = entity.Email;
                txtEmailValidated.Text = entity.EmailValidated.ToString();
                txtShowMobile.Text = entity.ShowMobile.ToString();
                txtMobile.Text = entity.Mobile;
                txtMobileValidated.Text = entity.MobileValidated.ToString();
                if (entity.MobileValidatedTime != null)
                {
                    txtMobileValidatedTime.Text = ((DateTime)entity.MobileValidatedTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                txtShortNumber.Text = entity.ShortNumber;
                txtTelephone.Text = entity.Telephone;
                txtExtension.Text = entity.Extension;
                txtQq.Text = entity.Qq;
                txtWw.Text = entity.Ww;
                txtIm.Text = entity.Im;
                txtWeChat.Text = entity.WeChat;
                txtWeChatValidated.Text = entity.WeChatValidated.ToString();
                txtWeChatOpenId.Text = entity.WeChatOpenId;
                txtCompanyEmail.Text = entity.CompanyEmail;
                txtEmergencyContact.Text = entity.EmergencyContact;
                txtEmergencyMobile.Text = entity.EmergencyMobile;
                txtEmergencyTelephone.Text = entity.EmergencyTelephone;

                //是否被用过
                //if (new BaseUserContactManager(UserInfo).IsUsed(Id, BaseUserContactEntity.CurrentTableName, BaseUserContactEntity.FieldId, checkUserCompany: false))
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

        if (txtUserId.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("用户编号,不能为空。");
            txtUserId.Focus();
            return false;
        }

        if (txtShowEmail.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("显示邮箱,不能为空。");
            txtShowEmail.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtShowEmail.Text))
        {
            MessageBox.ShowAlert("显示邮箱,格式不正确。");
            txtShowEmail.Focus();
            return false;
        }

        if (txtEmailValidated.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("邮箱是否验证,不能为空。");
            txtEmailValidated.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtEmailValidated.Text))
        {
            MessageBox.ShowAlert("邮箱是否验证,格式不正确。");
            txtEmailValidated.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtShowMobile.Text))
        {
            MessageBox.ShowAlert("显示手机,格式不正确。");
            txtShowMobile.Focus();
            return false;
        }

        if (txtMobileValidated.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("手机是否验证,不能为空。");
            txtMobileValidated.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtMobileValidated.Text))
        {
            MessageBox.ShowAlert("手机是否验证,格式不正确。");
            txtMobileValidated.Focus();
            return false;
        }

        if (txtWeChatValidated.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("微信是否验证,不能为空。");
            txtWeChatValidated.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtWeChatValidated.Text))
        {
            MessageBox.ShowAlert("微信是否验证,格式不正确。");
            txtWeChatValidated.Focus();
            return false;
        }

        if (txtCompanyId.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("公司主键,不能为空。");
            txtCompanyId.Focus();
            return false;
        }

        //判断编码是否唯一
        //if (!new BaseUserContactManager(UserInfo).IsUnique(txtName.Text.Trim(), Id, BaseUserContactEntity.FieldName, checkUserCompany: false))
        //{
        //    MessageBox.ShowAlert("名称已存在唯一值！");
        //    txtName.Focus();
        //    return false;
        //}
        return result;
    }
    #endregion

    private BaseUserContactEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new BaseUserContactEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new BaseUserContactManager(UserInfo).GetEntity(Id);
        }
        else
        {
            //这里是设置默认值的地方，新输入数据的
            //entity.Enabled = 0;
        }

        if (!txtUserId.Text.IsNullOrEmpty())
        {
            entity.UserId = txtUserId.Text.ToInt();
        }

        if (!txtShowEmail.Text.IsNullOrEmpty())
        {
            entity.ShowEmail = txtShowEmail.Text.ToInt();
        }

        entity.Email = txtEmail.Text;
        if (!txtEmailValidated.Text.IsNullOrEmpty())
        {
            entity.EmailValidated = txtEmailValidated.Text.ToInt();
        }

        if (!txtShowMobile.Text.IsNullOrEmpty())
        {
            entity.ShowMobile = txtShowMobile.Text.ToInt();
        }

        entity.Mobile = txtMobile.Text.Trim();
        if (!txtMobileValidated.Text.IsNullOrEmpty())
        {
            entity.MobileValidated = txtMobileValidated.Text.ToInt();
        }

        if (txtMobileValidatedTime.Text.IsNullOrEmpty())
        {
            entity.MobileValidatedTime = DateTime.Now;
        }
        else
        {
            entity.MobileValidatedTime = DateTime.Parse(txtMobileValidatedTime.Text);
        }

        entity.ShortNumber = txtShortNumber.Text;
        entity.Telephone = txtTelephone.Text;
        entity.Extension = txtExtension.Text;
        entity.Qq = txtQq.Text;
        entity.Ww = txtWw.Text;
        entity.Im = txtIm.Text;
        entity.WeChat = txtWeChat.Text;
        if (!txtWeChatValidated.Text.IsNullOrEmpty())
        {
            entity.WeChatValidated = txtWeChatValidated.Text.ToInt();
        }

        entity.WeChatOpenId = txtWeChatOpenId.Text;
        if (!txtCompanyId.Text.IsNullOrEmpty())
        {
            entity.CompanyId = txtCompanyId.Text.ToInt();
        }

        entity.CompanyEmail = txtCompanyEmail.Text;
        entity.EmergencyContact = txtEmergencyContact.Text;
        entity.EmergencyMobile = txtEmergencyMobile.Text;
        entity.EmergencyTelephone = txtEmergencyTelephone.Text;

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
        Id = new BaseUserContactManager(UserInfo).Add(entity);
        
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
            redirectUrl = "BaseUserContactAdmin.aspx";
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
        return new BaseUserContactManager(UserInfo).Update(entity);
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
            redirectUrl = "BaseUserContactAdmin.aspx";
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
            ReturnUrl = "BaseUserContactAdmin.aspx";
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

