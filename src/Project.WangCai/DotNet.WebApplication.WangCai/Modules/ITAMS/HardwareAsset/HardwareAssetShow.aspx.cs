//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2023, DotNet.
//-----------------------------------------------------------------

using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;
//using DotNet.Business;

/// <remarks>
/// HardwareAssetShow
/// 显示硬件资产
///
/// 2022-03-01 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2022-03-01</date>
/// </author>
/// </remarks>
public partial class HardwareAssetShow : BasePage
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

    #region private void ShowEntity()
    /// <summary>
    /// 显示实体
    /// </summary>
    private void ShowEntity()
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
            ////重新定向到内容没找到页面
            //Page.Response.Redirect(WebUtil.NotFoundPage);
            //Page.Response.End();
        //}
        else
        {

            if (entity.AssetCode != null)
            {
                lblAssetCode.Text = entity.AssetCode.Replace("\r\n", "<br />");
            }

            if (entity.AssetName != null)
            {
                lblAssetName.Text = entity.AssetName.Replace("\r\n", "<br />");
            }

            if (entity.CurrentCompany != null)
            {
                lblCurrentCompany.Text = entity.CurrentCompany.Replace("\r\n", "<br />");
            }

            if (entity.CurrentDepartment != null)
            {
                lblCurrentDepartment.Text = entity.CurrentDepartment.Replace("\r\n", "<br />");
            }

            if (entity.CurrentLocation != null)
            {
                lblCurrentLocation.Text = entity.CurrentLocation.Replace("\r\n", "<br />");
            }

            if (entity.CurrentOwner != null)
            {
                lblCurrentOwner.Text = entity.CurrentOwner.Replace("\r\n", "<br />");
            }

            if (entity.CurrentUserName != null)
            {
                lblCurrentUserName.Text = entity.CurrentUserName.Replace("\r\n", "<br />");
            }

            if (entity.CurrentUser != null)
            {
                lblCurrentUser.Text = entity.CurrentUser.Replace("\r\n", "<br />");
            }

            //if (entity.TypeId != null)
            //{
                lblTypeId.Text = entity.TypeId.ToString();
            //}

            if (entity.TypeName != null)
            {
                lblTypeName.Text = entity.TypeName.Replace("\r\n", "<br />");
            }

            if (entity.Brand != null)
            {
                lblBrand.Text = entity.Brand.Replace("\r\n", "<br />");
            }

            if (entity.Model != null)
            {
                lblModel.Text = entity.Model.Replace("\r\n", "<br />");
            }

            if (entity.InternalCode != null)
            {
                lblInternalCode.Text = entity.InternalCode.Replace("\r\n", "<br />");
            }

            if (entity.FixAssetCode != null)
            {
                lblFixAssetCode.Text = entity.FixAssetCode.Replace("\r\n", "<br />");
            }

            if (entity.PurchaseDate != null)
            {
                lblPurchaseDate.Text = ((DateTime)entity.PurchaseDate).ToString(BaseSystemInfo.DateFormat);
            }

            //if (entity.PurchasePrice != null)
            //{
                lblPurchasePrice.Text = entity.PurchasePrice.ToString();
            //}

            if (entity.FirstUser != null)
            {
                lblFirstUser.Text = entity.FirstUser.Replace("\r\n", "<br />");
            }

            if (entity.ServiceTag != null)
            {
                lblServiceTag.Text = entity.ServiceTag.Replace("\r\n", "<br />");
            }

            if (entity.ExpressServiceTag != null)
            {
                lblExpressServiceTag.Text = entity.ExpressServiceTag.Replace("\r\n", "<br />");
            }

            if (entity.Os != null)
            {
                lblOs.Text = entity.Os.Replace("\r\n", "<br />");
            }

            if (entity.Cpu != null)
            {
                lblCpu.Text = entity.Cpu.Replace("\r\n", "<br />");
            }

            if (entity.HardDisk != null)
            {
                lblHardDisk.Text = entity.HardDisk.Replace("\r\n", "<br />");
            }

            if (entity.Memory != null)
            {
                lblMemory.Text = entity.Memory.Replace("\r\n", "<br />");
            }

            if (entity.Monitor != null)
            {
                lblMonitor.Text = entity.Monitor.Replace("\r\n", "<br />");
            }

            if (entity.Configuration != null)
            {
                lblConfiguration.Text = entity.Configuration.Replace("\r\n", "<br />");
            }

            if (entity.CurrentStatus != null)
            {
                lblCurrentStatus.Text = entity.CurrentStatus.Replace("\r\n", "<br />");
            }

            if (entity.SupplierCode != null)
            {
                lblSupplierCode.Text = entity.SupplierCode.Replace("\r\n", "<br />");
            }

            if (entity.SupplierName != null)
            {
                lblSupplierName.Text = entity.SupplierName.Replace("\r\n", "<br />");
            }

            if (entity.Remark != null)
            {
                lblRemark.Text = entity.Remark.Replace("\r\n", "<br />");
            }

            //if (entity.IsScraped != null)
            //{
                lblIsScraped.Text = entity.IsScraped.ToString() == "1" ? "是" : "否";
            //}

            if (entity.ScrapedDate != null)
            {
                lblScrapedDate.Text = ((DateTime)entity.ScrapedDate).ToString(BaseSystemInfo.DateFormat);
            }

        }
    }
    #endregion

    #region private void SetControl() 设置控件状态
    /// <summary>
    /// 设置控件状态
    /// </summary>
    private void SetControl()
    {
        if (ReturnUrl.IsNullOrEmpty())
        {
            //这里显示关闭其实也不错
            //btnReturn.Text = "关闭";
            //btnReturn.OnClientClick = "window.close();";
            btnReturn.Visible = false;
        }
        else
        {
            btnReturn.Visible = true;
        }
    }
    #endregion

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        //读取参数
        GetParameter();
        if (Id.IsNullOrEmpty())
        {
            //重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
        }
        else
        {
            //显示实体
            ShowEntity();
        }
        // 设置控件状态
        SetControl();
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
        //操作权限
        var module = "HardwareAsset";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionShow || PermissionView || PermissionDisplay))
        {
            allowAccess = true;
        }
        //判断是否为系统自带的角色
        if (!allowAccess && (IsUserInRole("ITAMSGuest") || IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSAuditor") || IsUserInRole("ITAMSSupervisor") || IsUserInRole("ITAMSAdmin")))
        {
            allowAccess = true;
        }
        //判断是否含有以本模块编码开头的角色
        if (!allowAccess && (IsUserHasRoleStartWith("ITAMSHardwareAsset")))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("ITAMSGuest") || IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSAuditor") || IsUserInRole("ITAMSSupervisor") || IsUserInRole("ITAMSAdmin")))
        {
            allowAccess = true;
        }
        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion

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
            Page.Response.Redirect(ReturnUrl);
        }
    }
}

