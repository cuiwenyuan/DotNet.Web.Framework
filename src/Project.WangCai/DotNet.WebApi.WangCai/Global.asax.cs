using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Http;
using System.Web.Mvc;
using System.Web.Optimization;
using System.Web.Routing;
using DotNet.Util;
using FluentScheduler;
using Newtonsoft.Json.Serialization;

namespace DotNet.WebApi
{
    /// <summary>
    /// 
    /// </summary>
    public class WebApiApplication : System.Web.HttpApplication
    {
        /// <summary>
        /// 
        /// </summary>
        public override void Init()
        {
            //重载Global的Init()，可直接在Web API中使用Session，Cache和Application
            PostAuthorizeRequest += (y, z) => HttpContext.Current.SetSessionStateBehavior(System.Web.SessionState.SessionStateBehavior.Required);
            base.Init();
        }
        /// <summary>
        /// 
        /// </summary>
        protected void Application_Start()
        {
            //4.6.2 default using TLS1.2, below line can ben removed
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

            // 读取配置文件
            BaseConfiguration.GetSetting();
            try
            {
                var exportFilesPath = System.Web.Hosting.HostingEnvironment.MapPath("~/ExportFiles/");
                if (!Directory.Exists(exportFilesPath))
                {
                    Directory.CreateDirectory(exportFilesPath);
                }
                var exportFilesStoreMaxDays = new XmlConfigUtil().GetValue("ExportFilesStoreMaxDays", "7", "Global");
                Utils.EmptyFolder(exportFilesPath, fileExtension: null, days: exportFilesStoreMaxDays.ToInt());                
                var logPath = System.Web.Hosting.HostingEnvironment.MapPath("~/Log/");
                if (!Directory.Exists(logPath))
                {
                    Directory.CreateDirectory(logPath);
                }
                var logStoreMaxDays = new XmlConfigUtil().GetValue("LogStoreMaxDays", "90", "Global");
                Utils.EmptyFolder(logPath, fileExtension: null, days: logStoreMaxDays.ToInt());
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);
            }
            AreaRegistration.RegisterAllAreas();
            GlobalConfiguration.Configure(WebApiConfig.Register);
            FilterConfig.RegisterGlobalFilters(GlobalFilters.Filters);
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);

            // 方便写错误日志
            BaseSystemInfo.StartupPath = HttpContext.Current.Server.MapPath("~/") + "//";

            //FluentScheduler任务调度
            //JobManager.Initialize(new DotNet.Business.BaseMessageApplicationRestartRegistry());
            //JobManager.Initialize(new DotNet.Business.BaseMessageEmailRegistry());

        }
    }
}
