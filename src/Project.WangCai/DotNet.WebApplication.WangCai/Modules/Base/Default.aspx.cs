using System;
using DotNet.Business;
using DotNet.Util;

namespace DotNet.WebApplication.Modules.Base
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
            //用户
            var userManager = new BaseUserManager(UserInfo);
            litActiveUser.Text = userManager.GetActiveTotalCount().ToString();
            litNewUser.Text = userManager.GetRegistrationCount(days: 7).ToString();
            //登录
            var userLogonManager = new BaseUserLogonManager(UserInfo);
            litLogon.Text = userLogonManager.GetLogonCount(days: 30).ToString();
            //在线
            //litOnline.Text = userLogonManager.GetOnlineCount();
            if (Application["OnlineUsers"] == null)
            {
                litOnline.Text = "1";
            }
            else
            {
                litOnline.Text = Application["OnlineUsers"].ToString();
            }

            //异常
            var exceptionManager = new BaseExceptionManager(UserInfo);
            litException.Text = exceptionManager.GetTotalCount(7);
            //失败消息
            var messageFailedManager = new BaseMessageFailedManager(UserInfo);
            litMessageFailed.Text = messageFailedManager.GetTotalCount(7);
            //消息队列
            var messageQueueManager = new BaseMessageQueueManager(UserInfo);
            litMessageQueue.Text = messageQueueManager.GetTotalCount(7);
            //成功消息
            var messageSucceedManager = new BaseMessageSucceedManager(UserInfo);
            litMessageSucceed.Text = messageSucceedManager.GetTotalCount(7);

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
            //判断权限是否是子系统管理员
            if (!allowAccess && IsUserInRole("BaseAdmin"))
            {
                allowAccess = true;
            }
            //判断权限是否是本模块访客
            if (!allowAccess && IsUserInRole("BaseGuest"))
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