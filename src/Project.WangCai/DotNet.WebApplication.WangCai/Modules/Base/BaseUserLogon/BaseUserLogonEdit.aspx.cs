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
/// BaseUserLogonEdit
/// 编辑用户登录信息
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseUserLogonEdit : BasePage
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
                //txtBaseUserLogonUserName.Text = UserInfo.UserName;
                //txtBaseUserLogonDate.Text = DateTime.Now.ToString(BaseSystemInfo.DateFormat);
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
        var module = "BaseUserLogon";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionAdd || PermissionUpdate))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseUserLogonAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseUserLogonOperator")))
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
            var entity = new BaseUserLogonManager(UserInfo).GetEntity(Id);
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

                txtUserPassword.Text = entity.UserPassword;
                txtOpenId.Text = entity.OpenId;
                if (entity.AllowStartTime != null)
                {
                    txtAllowStartTime.Text = ((DateTime)entity.AllowStartTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                if (entity.AllowEndTime != null)
                {
                    txtAllowEndTime.Text = ((DateTime)entity.AllowEndTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                if (entity.LockStartTime != null)
                {
                    txtLockStartTime.Text = ((DateTime)entity.LockStartTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                if (entity.LockEndTime != null)
                {
                    txtLockEndTime.Text = ((DateTime)entity.LockEndTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                if (entity.FirstVisitTime != null)
                {
                    txtFirstVisitTime.Text = ((DateTime)entity.FirstVisitTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                if (entity.PreviousVisitTime != null)
                {
                    txtPreviousVisitTime.Text = ((DateTime)entity.PreviousVisitTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                if (entity.LastVisitTime != null)
                {
                    txtLastVisitTime.Text = ((DateTime)entity.LastVisitTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                if (entity.ChangePasswordTime != null)
                {
                    txtChangePasswordTime.Text = ((DateTime)entity.ChangePasswordTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                txtLogonCount.Text = entity.LogonCount.ToString();
                txtConcurrentUser.Text = entity.ConcurrentUser.ToString();
                txtShowCount.Text = entity.ShowCount.ToString();
                txtPasswordErrorCount.Text = entity.PasswordErrorCount.ToString();
                txtUserOnline.Text = entity.UserOnline.ToString();
                txtCheckIpAddress.Text = entity.CheckIpAddress.ToString();
                txtVerificationCode.Text = entity.VerificationCode;
                txtIpAddress.Text = entity.IpAddress;
                txtMacAddress.Text = entity.MacAddress;
                txtQuestion.Text = entity.Question;
                txtAnswerQuestion.Text = entity.AnswerQuestion;
                txtSalt.Text = entity.Salt;
                if (entity.OpenIdTimeoutTime != null)
                {
                    txtOpenIdTimeoutTime.Text = ((DateTime)entity.OpenIdTimeoutTime).ToString(BaseSystemInfo.DateTimeFormat);
                }

                txtSystemCode.Text = entity.SystemCode;
                txtIpAddressName.Text = entity.IpAddressName;
                txtPasswordStrength.Text = entity.PasswordStrength.ToString();
                txtComputerName.Text = entity.ComputerName;
                txtNeedModifyPassword.Text = entity.NeedModifyPassword.ToString();

                //是否被用过
                //if (new BaseUserLogonManager(UserInfo).IsUsed(Id, BaseUserLogonEntity.CurrentTableName, BaseUserLogonEntity.FieldId, checkUserCompany: false))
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

        if (txtOpenId.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("单点登录标识,不能为空。");
            txtOpenId.Focus();
            return false;
        }

        if (txtLogonCount.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("登录次数,不能为空。");
            txtLogonCount.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtLogonCount.Text))
        {
            MessageBox.ShowAlert("登录次数,格式不正确。");
            txtLogonCount.Focus();
            return false;
        }

        if (txtConcurrentUser.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("是否并发用户,不能为空。");
            txtConcurrentUser.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtConcurrentUser.Text))
        {
            MessageBox.ShowAlert("是否并发用户,格式不正确。");
            txtConcurrentUser.Focus();
            return false;
        }

        if (txtShowCount.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("展示次数,不能为空。");
            txtShowCount.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtShowCount.Text))
        {
            MessageBox.ShowAlert("展示次数,格式不正确。");
            txtShowCount.Focus();
            return false;
        }

        if (txtPasswordErrorCount.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("密码连续错误次数,不能为空。");
            txtPasswordErrorCount.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtPasswordErrorCount.Text))
        {
            MessageBox.ShowAlert("密码连续错误次数,格式不正确。");
            txtPasswordErrorCount.Focus();
            return false;
        }

        if (txtUserOnline.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("在线状态,不能为空。");
            txtUserOnline.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtUserOnline.Text))
        {
            MessageBox.ShowAlert("在线状态,格式不正确。");
            txtUserOnline.Focus();
            return false;
        }

        if (txtCheckIpAddress.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("IP访问限制,不能为空。");
            txtCheckIpAddress.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtCheckIpAddress.Text))
        {
            MessageBox.ShowAlert("IP访问限制,格式不正确。");
            txtCheckIpAddress.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtPasswordStrength.Text))
        {
            MessageBox.ShowAlert("密码强度,格式不正确。");
            txtPasswordStrength.Focus();
            return false;
        }

        if (txtNeedModifyPassword.Text.Trim().IsNullOrEmpty())
        {
            MessageBox.ShowAlert("是否需要修改密码,不能为空。");
            txtNeedModifyPassword.Focus();
            return false;
        }

        if (!ValidateUtil.IsInt(txtNeedModifyPassword.Text))
        {
            MessageBox.ShowAlert("是否需要修改密码,格式不正确。");
            txtNeedModifyPassword.Focus();
            return false;
        }

        //判断编码是否唯一
        //if (!new BaseUserLogonManager(UserInfo).IsUnique(txtName.Text.Trim(), Id, BaseUserLogonEntity.FieldName, checkUserCompany: false))
        //{
        //    MessageBox.ShowAlert("名称已存在唯一值！");
        //    txtName.Focus();
        //    return false;
        //}
        return result;
    }
    #endregion

    private BaseUserLogonEntity GetEntity()
    {
        //这里需要防止更新错数据，或者丢失数据，所以需要从数据库里读取一下整个类，比较安全
        var entity = new BaseUserLogonEntity();
        if (!Id.IsNullOrEmpty())
        {
            entity = new BaseUserLogonManager(UserInfo).GetEntity(Id);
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

        entity.UserPassword = txtUserPassword.Text;
        entity.OpenId = txtOpenId.Text;
        if (txtAllowStartTime.Text.IsNullOrEmpty())
        {
            entity.AllowStartTime = DateTime.Now;
        }
        else
        {
            entity.AllowStartTime = DateTime.Parse(txtAllowStartTime.Text);
        }

        if (txtAllowEndTime.Text.IsNullOrEmpty())
        {
            entity.AllowEndTime = DateTime.Now;
        }
        else
        {
            entity.AllowEndTime = DateTime.Parse(txtAllowEndTime.Text);
        }

        if (txtLockStartTime.Text.IsNullOrEmpty())
        {
            entity.LockStartTime = DateTime.Now;
        }
        else
        {
            entity.LockStartTime = DateTime.Parse(txtLockStartTime.Text);
        }

        if (txtLockEndTime.Text.IsNullOrEmpty())
        {
            entity.LockEndTime = DateTime.Now;
        }
        else
        {
            entity.LockEndTime = DateTime.Parse(txtLockEndTime.Text);
        }

        if (txtFirstVisitTime.Text.IsNullOrEmpty())
        {
            entity.FirstVisitTime = DateTime.Now;
        }
        else
        {
            entity.FirstVisitTime = DateTime.Parse(txtFirstVisitTime.Text);
        }

        if (txtPreviousVisitTime.Text.IsNullOrEmpty())
        {
            entity.PreviousVisitTime = DateTime.Now;
        }
        else
        {
            entity.PreviousVisitTime = DateTime.Parse(txtPreviousVisitTime.Text);
        }

        if (txtLastVisitTime.Text.IsNullOrEmpty())
        {
            entity.LastVisitTime = DateTime.Now;
        }
        else
        {
            entity.LastVisitTime = DateTime.Parse(txtLastVisitTime.Text);
        }

        if (txtChangePasswordTime.Text.IsNullOrEmpty())
        {
            entity.ChangePasswordTime = DateTime.Now;
        }
        else
        {
            entity.ChangePasswordTime = DateTime.Parse(txtChangePasswordTime.Text);
        }

        if (!txtLogonCount.Text.IsNullOrEmpty())
        {
            entity.LogonCount = txtLogonCount.Text.ToInt();
        }

        if (!txtConcurrentUser.Text.IsNullOrEmpty())
        {
            entity.ConcurrentUser = txtConcurrentUser.Text.ToInt();
        }

        if (!txtShowCount.Text.IsNullOrEmpty())
        {
            entity.ShowCount = txtShowCount.Text.ToInt();
        }

        if (!txtPasswordErrorCount.Text.IsNullOrEmpty())
        {
            entity.PasswordErrorCount = txtPasswordErrorCount.Text.ToInt();
        }

        if (!txtUserOnline.Text.IsNullOrEmpty())
        {
            entity.UserOnline = txtUserOnline.Text.ToInt();
        }

        if (!txtCheckIpAddress.Text.IsNullOrEmpty())
        {
            entity.CheckIpAddress = txtCheckIpAddress.Text.ToInt();
        }

        entity.VerificationCode = txtVerificationCode.Text;
        entity.IpAddress = txtIpAddress.Text;
        entity.MacAddress = txtMacAddress.Text;
        entity.Question = txtQuestion.Text;
        entity.AnswerQuestion = txtAnswerQuestion.Text;
        entity.Salt = txtSalt.Text;
        if (txtOpenIdTimeoutTime.Text.IsNullOrEmpty())
        {
            entity.OpenIdTimeoutTime = DateTime.Now;
        }
        else
        {
            entity.OpenIdTimeoutTime = DateTime.Parse(txtOpenIdTimeoutTime.Text);
        }

        entity.SystemCode = txtSystemCode.Text;
        entity.IpAddressName = txtIpAddressName.Text;
        if (!txtPasswordStrength.Text.IsNullOrEmpty())
        {
            entity.PasswordStrength = txtPasswordStrength.Text.ToInt();
        }

        entity.ComputerName = txtComputerName.Text;
        if (!txtNeedModifyPassword.Text.IsNullOrEmpty())
        {
            entity.NeedModifyPassword = txtNeedModifyPassword.Text.ToInt();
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
        Id = new BaseUserLogonManager(UserInfo).Add(entity);
        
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
            redirectUrl = "BaseUserLogonAdmin.aspx";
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
        return new BaseUserLogonManager(UserInfo).Update(entity);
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
            redirectUrl = "BaseUserLogonAdmin.aspx";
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
            ReturnUrl = "BaseUserLogonAdmin.aspx";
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

