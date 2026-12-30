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
                lblAssetCode.Text = Server.HtmlEncode(entity.AssetCode).Replace("\r\n", "<br />");
            }

            if (entity.AssetName != null)
            {
                lblAssetName.Text = Server.HtmlEncode(entity.AssetName).Replace("\r\n", "<br />");
            }

            if (entity.CurrentCompany != null)
            {
                lblCurrentCompany.Text = Server.HtmlEncode(entity.CurrentCompany).Replace("\r\n", "<br />");
            }

            if (entity.CurrentDepartment != null)
            {
                lblCurrentDepartment.Text = Server.HtmlEncode(entity.CurrentDepartment).Replace("\r\n", "<br />");
            }

            if (entity.CurrentLocation != null)
            {
                lblCurrentLocation.Text = Server.HtmlEncode(entity.CurrentLocation).Replace("\r\n", "<br />");
            }

            if (entity.CurrentOwner != null)
            {
                lblCurrentOwner.Text = Server.HtmlEncode(entity.CurrentOwner).Replace("\r\n", "<br />");
            }

            if (entity.CurrentUserName != null)
            {
                lblCurrentUserName.Text = Server.HtmlEncode(entity.CurrentUserName).Replace("\r\n", "<br />");
            }

            if (entity.CurrentUser != null)
            {
                lblCurrentUser.Text = Server.HtmlEncode(entity.CurrentUser).Replace("\r\n", "<br />");
            }

            //if (entity.TypeId != null)
            //{
                lblTypeId.Text = Server.HtmlEncode(entity.TypeId.ToString());
            //}

            if (entity.TypeName != null)
            {
                lblTypeName.Text = Server.HtmlEncode(entity.TypeName).Replace("\r\n", "<br />");
            }

            if (entity.Brand != null)
            {
                lblBrand.Text = Server.HtmlEncode(entity.Brand).Replace("\r\n", "<br />");
            }

            if (entity.Model != null)
            {
                lblModel.Text = Server.HtmlEncode(entity.Model).Replace("\r\n", "<br />");
            }

            if (entity.InternalCode != null)
            {
                lblInternalCode.Text = Server.HtmlEncode(entity.InternalCode).Replace("\r\n", "<br />");
            }

            if (entity.FixAssetCode != null)
            {
                lblFixAssetCode.Text = Server.HtmlEncode(entity.FixAssetCode).Replace("\r\n", "<br />");
            }

            if (entity.PurchaseDate != null)
            {
                lblPurchaseDate.Text = ((DateTime)entity.PurchaseDate).ToString(BaseSystemInfo.DateFormat);
            }

            //if (entity.PurchasePrice != null)
            //{
                lblPurchasePrice.Text = Server.HtmlEncode(entity.PurchasePrice.ToString());
            //}

            if (entity.FirstUser != null)
            {
                lblFirstUser.Text = Server.HtmlEncode(entity.FirstUser).Replace("\r\n", "<br />");
            }

            if (entity.ServiceTag != null)
            {
                lblServiceTag.Text = Server.HtmlEncode(entity.ServiceTag).Replace("\r\n", "<br />");
            }

            if (entity.ExpressServiceTag != null)
            {
                lblExpressServiceTag.Text = Server.HtmlEncode(entity.ExpressServiceTag).Replace("\r\n", "<br />");
            }

            if (entity.Os != null)
            {
                lblOs.Text = Server.HtmlEncode(entity.Os).Replace("\r\n", "<br />");
            }

            if (entity.Cpu != null)
            {
                lblCpu.Text = Server.HtmlEncode(entity.Cpu).Replace("\r\n", "<br />");
            }

            if (entity.HardDisk != null)
            {
                lblHardDisk.Text = Server.HtmlEncode(entity.HardDisk).Replace("\r\n", "<br />");
            }

            if (entity.Memory != null)
            {
                lblMemory.Text = Server.HtmlEncode(entity.Memory).Replace("\r\n", "<br />");
            }

            if (entity.Monitor != null)
            {
                lblMonitor.Text = Server.HtmlEncode(entity.Monitor).Replace("\r\n", "<br />");
            }

            if (entity.Configuration != null)
            {
                lblConfiguration.Text = Server.HtmlEncode(entity.Configuration).Replace("\r\n", "<br />");
            }

            if (entity.CurrentStatus != null)
            {
                lblCurrentStatus.Text = Server.HtmlEncode(entity.CurrentStatus).Replace("\r\n", "<br />");
            }

            if (entity.SupplierCode != null)
            {
                lblSupplierCode.Text = Server.HtmlEncode(entity.SupplierCode).Replace("\r\n", "<br />");
            }

            if (entity.SupplierName != null)
            {
                lblSupplierName.Text = Server.HtmlEncode(entity.SupplierName).Replace("\r\n", "<br />");
            }

            if (entity.Remark != null)
            {
                lblRemark.Text = Server.HtmlEncode(entity.Remark).Replace("\r\n", "<br />");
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

