using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Business;
using DotNet.Util;

namespace DotNet.WebApplication.Modules.Base.Cache
{
    public partial class Default : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //判断是否登录
            var url = Request.Url.AbsolutePath.Remove(0, 1);
            //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
            //WebUtil.CheckIsLogon(url);
            Business.WebUtil.CheckIsLogon();
            //获得页面的权限
            GetPermissions();
            if (!Page.IsPostBack)
            {
                DoPageLoad();
            }
        }

        #region private void GetPermissions() 获得页面的权限
        /// <summary>
        /// 获得页面的权限
        /// </summary>
        private void GetPermissions()
        {
            PermissionAdmin = true;


            //var allowAccess = true;
            var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
            //判断权限是否是子系统管理员
            if (!allowAccess && IsUserInRole("BaseAdmin"))
            {
                allowAccess = true;
            }

            if (!allowAccess)
            {
                Page.Response.Redirect(WebUtil.AccessDenyPage);
            }
        }
        #endregion

        #region private void DoPageLoad() 页面初次加载时的动作
        /// <summary>
        /// 页面初次加载时的动作
        /// </summary>
        private void DoPageLoad()
        {
            try
            {
                //获取列表
                DoSearch();
            }
            catch (Exception ex)
            {
                LogException(ex);
                throw;
            }
        }
        #endregion

        #region private void DoSearch() 获取列表
        /// <summary>
        /// 获取列表
        /// </summary>
        private void DoSearch()
        {
            rptList.DataSource = ListServerCache();
            rptList.DataBind();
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

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearServerCache();
            var redirectUrl = "Default.aspx";
            Msg.LayerAlert("清空完毕！", redirectUrl, false);
        }
    }
}