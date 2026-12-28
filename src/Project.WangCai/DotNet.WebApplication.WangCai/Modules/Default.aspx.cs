using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Business;
using DotNet.Util;

namespace DotNet.WebApplication.Modules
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

        #region private void DoSearch() 获取列表
        /// <summary>
        /// 获取列表
        /// </summary>
        private void DoSearch()
        {
            //string startTime = txtStartTime.Text;
            //string endTime = txtEndTime.Text;
            


        }
        #endregion

        #region private void GetPermissions() 获得页面的权限
        /// <summary>
        /// 获得页面的权限
        /// </summary>
        private void GetPermissions()
        {
            //var allowAccess = true;
            var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
            //判断是否包含本模块角色编码的关键字
            if (!allowAccess && IsUserHasRoleContains("Common"))
            {
                allowAccess = true;
            }
            //判断是否包含本模块角色编码的关键字
            if (!allowAccess && IsUserHasRoleContains("SPWMS"))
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