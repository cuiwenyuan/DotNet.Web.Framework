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
/// BaseExceptionShow
/// 显示系统异常
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseExceptionShow : BasePage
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
    /// 上一条记录代码
    /// </summary>
    private string PreviousId
    {
        set => hfPreviousId.Value = value;
        get => hfPreviousId.Value;
    }

    /// <summary>
    /// 下一条记录代码
    /// </summary>
    private string NextId
    {
        set => hfNextId.Value = value;
        get => hfNextId.Value;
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
        var manager = new BaseExceptionManager(UserInfo);
        var entity = manager.GetEntity(Id);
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
            int previousId, nextId;
            manager.GetPreviousAndNextId(Id.ToInt(), out previousId, out nextId);
            PreviousId = previousId.ToString();
            NextId = nextId.ToString();

            if (entity.CreateTime != null)
            {
                lblCreateTime.Text = entity.CreateTime.ToString(BaseSystemInfo.DateTimeFormat);
            }

            if (entity.CreateBy != null)
            {
                lblCreateBy.Text = Server.HtmlEncode(entity.CreateBy);
            }

            //if (entity.EventId != null)
            //{
            //    lblEventId.Text = Server.HtmlEncode(entity.EventId.ToString());
            //}
            //if (entityBaseExceptionEvent.Name != null)
            //{
            //    lblEventName.Text = entityBaseExceptionEvent.Name;
            //}
            if (entity.Category != null)
            {
                lblCategory.Text = Server.HtmlEncode(entity.Category).Replace("\r\n", "<br />");
            }

            if (entity.Priority != null)
            {
                lblPriority.Text = Server.HtmlEncode(entity.Priority.ToString());
            }

            if (entity.Severity != null)
            {
                lblSeverity.Text = Server.HtmlEncode(entity.Severity).Replace("\r\n", "<br />");
            }

            if (entity.Title != null)
            {
                lblTitle.Text = Server.HtmlEncode(entity.Title).Replace("\r\n", "<br />");
            }

            if (entity.Timestamp != null)
            {
                lblTimestamp.Text = ((DateTime) entity.Timestamp).ToString(BaseSystemInfo.DateTimeFormat)
                    .Replace("\r\n", "<br />");
            }

            if (entity.MachineName != null)
            {
                lblMachineName.Text = Server.HtmlEncode(entity.MachineName).Replace("\r\n", "<br />");
            }

            if (entity.IpAddress != null)
            {
                lblIPAddress.Text = Server.HtmlEncode(entity.IpAddress).Replace("\r\n", "<br />");
            }

            if (entity.AppDomainName != null)
            {
                lblAppDomainName.Text = Server.HtmlEncode(entity.AppDomainName).Replace("\r\n", "<br />");
            }

            if (entity.ProcessId != null)
            {
                lblProcessId.Text = Server.HtmlEncode(entity.ProcessId).Replace("\r\n", "<br />");
            }

            if (entity.ProcessName != null)
            {
                lblProcessName.Text = Server.HtmlEncode(entity.ProcessName).Replace("\r\n", "<br />");
            }

            if (entity.ThreadName != null)
            {
                lblThreadName.Text = Server.HtmlEncode(entity.ThreadName).Replace("\r\n", "<br />");
            }

            if (entity.Win32ThreadId != null)
            {
                lblWin32ThreadId.Text = Server.HtmlEncode(entity.Win32ThreadId).Replace("\r\n", "<br />");
            }

            if (entity.Message != null)
            {
                lblMessage.Text = Server.HtmlEncode(entity.Message).Replace("\r\n", "<br />");
            }

            if (entity.FormattedMessage != null)
            {
                lblFormattedMessage.Text = Server.HtmlEncode(entity.FormattedMessage).Replace("\r\n", "<br />");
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
            //btnReturn.Visible = false;
        }
        else
        {
            //btnReturn.Visible = true;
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
        var module = "BaseException";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionShow || PermissionView || PermissionDisplay))
        {
            allowAccess = true;
        }
        //判断是否为系统自带的角色
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseOperator") || IsUserInRole("BaseAuditor") || IsUserInRole("BaseSupervisor") || IsUserInRole("BaseAdmin")))
        {
            allowAccess = true;
        }
        //判断是否含有以本模块编码开头的角色
        if (!allowAccess && IsUserHasRoleStartWith("BaseBaseException"))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseOperator") || IsUserInRole("BaseAuditor") || IsUserInRole("BaseSupervisor") || IsUserInRole("BaseAdmin")))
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
            ReturnUrl = "BaseExceptionAdmin.aspx";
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
	
    protected void btnPrevious_Click(object sender, EventArgs e)
    {
        // 上一条
        Page.Response.Redirect("ExceptionShow.aspx?Id=" + PreviousId);
    }

    protected void btnNext_Click(object sender, EventArgs e)
    {
        // 下一条
        Page.Response.Redirect("ExceptionShow.aspx?Id=" + NextId);
    }
	
	
}
