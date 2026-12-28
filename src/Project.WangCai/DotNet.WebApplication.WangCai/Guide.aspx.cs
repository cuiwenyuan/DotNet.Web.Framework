//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Diagnostics;
using System.Reflection;
using System.Web.UI;

using DotNet.Business;
using DotNet.Util;

public partial class Guide : BasePage
{
    public string CurrentVersion = string.Empty;
    public string ServerIp = string.Empty;
    public string ServerMacAddress = string.Empty;
    public string ServerCpuSerialNumber = string.Empty;
    public string AccountAllowAccess = string.Empty;
    public string DatabaseSize = string.Empty;
    public string WebsiteSize = string.Empty;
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
            DoPageLoad();
        }
    }
    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        //获取参数
        //GetParameter();
        //绑定业务下拉框数据
        //SetDdl();
        try
        {
            //从数据库获取参数，每页显示几条
            //GetDatabaseParameter();
            //获取列表
            DoSearch();
        }
        catch (Exception exception)
        {
            LogException(exception);
            throw;
        }
    }
    #endregion

    #region private void SetDdl() 绑定业务表下拉框数据
    /// <summary>
    /// 绑定业务下拉框数据
    /// </summary>
    private void SetDdl()
    {
        //{DdlDetails}
    }
    #endregion

    #region private void Search() 查询
    /// <summary>
    /// 查询
    /// </summary>
    private void Search()
    {
        //gvList.PageIndex = PageIndex;
        //myNavigator.PageIndex = PageIndex;
        try
        {
            DoSearch();
        }
        catch (Exception ex)
        {
            LogException(ex);
            throw;
        }
        //是否读数据库出错了
        if (DatabaseError)
        {
            Msg.LayerAlert("数据库查询出错啦！", true);
        }
        //是否显示提示信息
        //if ((WebUtil.ShowInformation) && (gvList.Rows.Count == 0))
        //{
        //    Msg.LayerAlert("未找到符合条件的记录！", true);
        //}
    }
    #endregion

    #region private void DoSearch() 获取列表
    /// <summary>
    /// 获取列表
    /// </summary>
    private void DoSearch()
    {
        //string startTime = txtStartTime.Text;
        //string endTime = txtEndTime.Text;
        var assembly = Assembly.GetExecutingAssembly();
        var fileVersionInfo = FileVersionInfo.GetVersionInfo(assembly.Location);
        CurrentVersion = fileVersionInfo.FileVersion;

        ServerIp = MachineInfo.GetIpAddress();
        ServerMacAddress = MachineInfo.GetMacAddress();
        ServerCpuSerialNumber = MachineInfo.GetCpuSerialNo();

        var entity = new BaseUserLogonManager(UserInfo).GetEntityByUserId(UserInfo.Id);
        if (entity != null)
        {
            if (!entity.AllowStartTime.ToString().IsNullOrEmpty())
            {
                AccountAllowAccess += DateTime.Parse(entity.AllowStartTime.ToString()).ToString(BaseSystemInfo.DateFormat);
            }
            if (!entity.AllowEndTime.ToString().IsNullOrEmpty())
            {
                AccountAllowAccess += " - " + DateTime.Parse(entity.AllowEndTime.ToString()).ToString(BaseSystemInfo.DateFormat);
            }
            else
            {
                AccountAllowAccess += " - 永久";
            }

            if (entity.AllowStartTime.ToString().IsNullOrEmpty() && entity.AllowEndTime.ToString().IsNullOrEmpty())
            {
                AccountAllowAccess = "永久账号";
            }
        }

        //DatabaseSize = new SystemSettingManager(UserInfo).GetDatabaseSize().ToString("F3");
        WebsiteSize = (FileUtil.GetDirectorySize(Utils.GetMapPath("~/")) / (1024 * 1024 * 1024)).ToString("F3");
    }
    #endregion

    #region private void GetPermissions() 获得页面的权限
    /// <summary>
    /// 获得页面的权限
    /// </summary>
    private void GetPermissions()
    {
        var allowAccess = true;
        //var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断权限是否是子系统管理员
        if (!allowAccess && IsUserInRole(BaseSystemInfo.UserRolePrefix + "Admin"))
        {
            allowAccess = true;
        }
        //判断权限是否是本模块访客
        if (!allowAccess && IsUserInRole(BaseSystemInfo.UserRolePrefix + "Guest"))
        {
            allowAccess = true;
        }
        //判断当前用户角色是否已当前模块开头
        if (!allowAccess && IsUserHasRoleStartWith(BaseSystemInfo.UserRolePrefix))
        {
            allowAccess = true;
        }
        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion
}
