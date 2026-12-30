//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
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
/// MetadataColumnShow
/// 显示元数据字段
///
/// 2025-07-23 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-07-23</date>
/// </author>
/// </remarks>
public partial class MetadataColumnShow : BasePage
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

    #region private void ShowEntity()
    /// <summary>
    /// 显示实体
    /// </summary>
    private void ShowEntity()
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
            ////重新定向到内容没找到页面
            //Page.Response.Redirect(WebUtil.NotFoundPage);
            //Page.Response.End();
        //}
        else
        {

            //if (entity.TableId != null)
            //{
                lblTableId.Text = Server.HtmlEncode(entity.TableId.ToString());
            //}
            //var entityMetadataColumnTable = new MetadataColumnTableManager(UserInfo).GetEntity(entity.TableId);
            //if (entityMetadataColumnTable?.Name != null)
            //{
            //    lblTableName.Text = entityMetadataColumnTable.Name;
            //}

            if (entity.TableName != null)
            {
                lblTableName.Text = Server.HtmlEncode(entity.TableName).Replace("\r\n", "<br />");
            }

            if (entity.ColumnName != null)
            {
                lblColumnName.Text = Server.HtmlEncode(entity.ColumnName).Replace("\r\n", "<br />");
            }

            if (entity.ColumnDescription != null)
            {
                lblColumnDescription.Text = Server.HtmlEncode(entity.ColumnDescription).Replace("\r\n", "<br />");
            }

            if (entity.PropertyName != null)
            {
                lblPropertyName.Text = Server.HtmlEncode(entity.PropertyName).Replace("\r\n", "<br />");
            }

            if (entity.PropertyDescription != null)
            {
                lblPropertyDescription.Text = Server.HtmlEncode(entity.PropertyDescription).Replace("\r\n", "<br />");
            }

            if (entity.LabelName != null)
            {
                lblLabelName.Text = Server.HtmlEncode(entity.LabelName).Replace("\r\n", "<br />");
            }

            if (entity.LabelChineseName != null)
            {
                lblLabelChineseName.Text = Server.HtmlEncode(entity.LabelChineseName).Replace("\r\n", "<br />");
            }

            if (entity.DomainType != null)
            {
                lblDomainType.Text = Server.HtmlEncode(entity.DomainType).Replace("\r\n", "<br />");
            }

            if (entity.DataType != null)
            {
                lblDataType.Text = Server.HtmlEncode(entity.DataType).Replace("\r\n", "<br />");
            }

            //if (entity.IsPrimaryKey != null)
            //{
                lblIsPrimaryKey.Text = entity.IsPrimaryKey.ToString() == "1" ? "是" : "否";
            //}

            //if (entity.IsIdentity != null)
            //{
                lblIsIdentity.Text = entity.IsIdentity.ToString() == "1" ? "是" : "否";
            //}

            //if (entity.AllowNull != null)
            //{
                lblAllowNull.Text = Server.HtmlEncode(entity.AllowNull.ToString());
            //}

            //if (entity.Length != null)
            //{
                lblLength.Text = Server.HtmlEncode(entity.Length.ToString());
            //}

            //if (entity.Precision != null)
            //{
                lblPrecision.Text = Server.HtmlEncode(entity.Precision.ToString());
            //}

            //if (entity.Scale != null)
            //{
                lblScale.Text = Server.HtmlEncode(entity.Scale.ToString());
            //}

            if (entity.DefaultValue != null)
            {
                lblDefaultValue.Text = Server.HtmlEncode(entity.DefaultValue).Replace("\r\n", "<br />");
            }

            if (entity.InputType != null)
            {
                lblInputType.Text = Server.HtmlEncode(entity.InputType).Replace("\r\n", "<br />");
            }

            //if (entity.IsIndexed != null)
            //{
                lblIsIndexed.Text = entity.IsIndexed.ToString() == "1" ? "是" : "否";
            //}

            if (entity.IndexType != null)
            {
                lblIndexType.Text = Server.HtmlEncode(entity.IndexType).Replace("\r\n", "<br />");
            }

            if (entity.Description != null)
            {
                lblDescription.Text = Server.HtmlEncode(entity.Description).Replace("\r\n", "<br />");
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
        //获取参数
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
        var module = "MetadataColumn";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionShow || PermissionView || PermissionDisplay))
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
            ReturnUrl = "MetadataColumnAdmin.aspx";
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

