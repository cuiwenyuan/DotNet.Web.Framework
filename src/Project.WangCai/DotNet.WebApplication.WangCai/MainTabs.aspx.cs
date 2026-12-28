using System;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Business;

namespace DotNet.WebApplication
{
    public partial class MainTabs : BasePage
    {
        #region public string ReturnUrl 目的跳转页面
        public string ReturnUrl
        {
            get => hfReturnUrl.Value;
            set => hfReturnUrl.Value = value;
        }
        #endregion

        #region private void GetParameter() 获取参数
        /// <summary>
        /// 获取参数
        /// </summary>
        private void GetParameter()
        {
            ReturnUrl = GetReturnUrl();
        }
        #endregion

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
            //var allowAccess = true;
            //var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;

            //if (!allowAccess)
            //{
            //    Page.Response.Redirect(WebUtil.AccessDenyPage);
            //}
        }
        #endregion

        #region private void DoPageLoad() 页面初次加载时的动作
        /// <summary>
        /// 页面初次加载时的动作
        /// </summary>
        private void DoPageLoad()
        {
            // 获取参数
            GetParameter();

        }
        #endregion
    }
}