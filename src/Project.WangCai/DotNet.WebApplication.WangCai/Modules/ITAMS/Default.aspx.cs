using System;
using DotNet.Business;
using DotNet.Util;

namespace DotNet.WebApplication.Modules.ITAMS
{
    public partial class Default : BasePage
    {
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
            //读取参数
            //GetParameter();
            //绑定业务下拉框数据
            //SetDdl();
            try
            {
                //从数据库读取参数，每页显示几条
                //GetDataBaseParameter();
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

        #region private void Search() 查询
        /// <summary>
        /// 查询
        /// </summary>
        private void Search()
        {
            //gvList.PageIndex = 0;
            //myNavigator.PageIndex = 0;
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

            litHardwareAsset.Text = new HardwareAssetManager(UserInfo).GetActiveTotalCount().ToString();
            litApplicationAsset.Text = new ApplicationAssetManager(UserInfo).GetActiveTotalCount().ToString();
            litDomainAsset.Text = new DomainAssetManager(UserInfo).GetActiveTotalCount().ToString();
            litServerAsset.Text = new ServerAssetManager(UserInfo).GetActiveTotalCount().ToString();

            litNewIssue.Text = new IssueManager(UserInfo).GetActiveTotalCount(days: 7).ToString();
            litHardwareAssetMaintenance.Text = new HardwareAssetMaintenanceManager(UserInfo).GetActiveTotalCount(days: 30).ToString();
            litHardwareAssetChangeLog.Text = new HardwareAssetChangeLogManager(UserInfo).GetActiveTotalCount(days: 30).ToString();
            litDatabaseAsset.Text = new DatabaseAssetManager(UserInfo).GetActiveTotalCount(days: 7).ToString();
        }
        #endregion

        #region private void GetPermissions() 获得页面的权限
        /// <summary>
        /// 获得页面的权限
        /// </summary>
        private void GetPermissions()
        {
            //操作权限
            var module = "ServerAsset";
            GetActionPermission(module);

            //var allowAccess = true;
            var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;

            //判断权限是否是子系统管理员
            if (!allowAccess && (IsUserInRole("ITAMSAdmin")))
            {
                allowAccess = true;
            }
            //判断权限是否是本模块访客
            if (!allowAccess && (IsUserInRole("ITAMSGuest")))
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
}