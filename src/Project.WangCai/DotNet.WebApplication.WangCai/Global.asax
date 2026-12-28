<%@ Application Language="C#" %>
<%@ Import Namespace="DotNet.Util" %>
<%@ Import Namespace="System.Configuration" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="DotNet.Business" %>

<script RunAt="server">

    void Application_Start(object sender, EventArgs e)
    {
        //在应用程序启动时运行的代码
        // 计算人数
        Application.Lock();
        Application["OnlineUsers"] = 0;
        Application.UnLock();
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
        //读取配置文件
        BaseConfiguration.GetSetting();

        //默认的启动路径
        //BaseSystemInfo.StartupPath = HttpContext.Current.Server.MapPath("~/");
        BaseSystemInfo.StartupPath = System.Web.Hosting.HostingEnvironment.MapPath("~/");
        //FluentScheduler任务调度
        FluentScheduler.JobManager.Initialize(new BaseMessageEmailRegistry());
        FluentScheduler.JobManager.Initialize(new BaseMessageApplicationRestartRegistry());
        FluentScheduler.JobManager.Initialize(new BaseMessageRefreshUserOnlineRegistry());
    }

    void Application_End(object sender, EventArgs e)
    {
        //在应用程序关闭时运行的代码
    }

    void Application_Error(object sender, EventArgs e)
    {
        //在出现未处理的错误时运行的代码
        var ex = Server.GetLastError().GetBaseException();
        var url = Request.Url.ToString();
        if (BaseSystemInfo.LogException)
        {
            //记录错误到数据库
            new BasePage().LogException(ex, url);
            //保存到文本文件
            var sb = PoolUtil.StringBuilder.Get();
            if (CurrentUserInfo != null)
            {
                sb.AppendLine("UserName:" + CurrentUserInfo.UserName);
            }
            sb.AppendLine("WebURL:" + url);
            sb.AppendLine("Date:" + DateTime.Now);
            sb.AppendLine("IP:" + Utils.GetIp());
            sb.AppendLine("Message:" + ex.Message);
            sb.AppendLine("Source:" + ex.Source);
            sb.AppendLine("StackTrace:" + ex.StackTrace);
            sb.AppendLine("TargetSite:" + ex.TargetSite);
            LogUtil.WriteLog(sb.Return(), "Exception");
        }
        //传递错误信息
        var error = "异常页面：" + url + "<br>异常信息：" + ex.Message;
        Application["error"] = error;
        Application["errorStack"] = "异常明细：" + ex;
        //清空错误，以使错误不要联级触发！
        Server.ClearError();
        //转到错误页面
        //Server.Transfer("~/Error.aspx");
        Response.Redirect("~/Error.aspx");
    }

    void Session_Start(object sender, EventArgs e)
    {

        //在新会话启动时运行的代码
        // 计算人数
        Application.Lock();
        if (Application["OnlineUsers"] == null)
        {
            Application["OnlineUsers"] = 0;
        }
        else
        {
            Application["OnlineUsers"] = (int)Application["OnlineUsers"] + 1;
        }
        Application.UnLock();
    }

    void Session_End(object sender, EventArgs e)
    {
        //在会话结束时运行的代码。 
        // 注意: 只有在 Web.config 文件中的 sessionstate 模式设置为
        // InProc 时，才会引发 Session_End 事件。如果会话模式
        //设置为 StateServer 或 SQLServer，则不会引发该事件。
        // 计算人数
        Application.Lock();
        if (Application["OnlineUsers"] == null)
        {
            Application["OnlineUsers"] = 0;
        }
        else
        {
            Application["OnlineUsers"] = (int)Application["OnlineUsers"] - 1;
        }
        Application.UnLock();
    }

    protected DateTime StartDateTime;

    protected void Application_BeginRequest(object sender, EventArgs e)
    {
        //SSO登录
        if (ConfigurationManager.AppSettings["SSO"] != null)
        {
            // Response.AddHeader("P3P", "CP=CAO PSA OUR");
            // Response.AddHeader("P3P", "CP=CURa ADMa DEVa PSAo PSDo OUR BUS UNI PUR INT DEM STA PRE COM NAV OTC NOI DSP COR"); 
            Response.AddHeader("P3P", "CP=\"CURa ADMa DEVa PSAo PSDo OUR BUS UNI PUR INT DEM STA PRE COM NAV OTC NOI DSP COR\"");
            // Response.AddHeader("p3p", "CP=\"IDC DSP COR ADM DEVi TAIi PSA PSD IVAi IVDi CONi HIS OUR IND CNT\"");
        }
        //开始执行时间
        StartDateTime = DateTime.Now;
    }
    protected BaseUserInfo CurrentUserInfo;
    protected void Application_AcquireRequestState(object sender, EventArgs e)
    {
        if (WebUtil.UserIsLogon())
        {
            CurrentUserInfo = WebUtil.GetUserInfo();
        }
    }

    protected void Application_EndRequest(object sender, EventArgs e)
    {
        var endDateTime = DateTime.Now;
        var ts = endDateTime - StartDateTime;
        //5秒以上的慢页面进行记录
        if (ts.TotalMilliseconds >= 5000)
        {
            var sb = PoolUtil.StringBuilder.Get();
            sb.Append("URL:" + HttpContext.Current.Request.Url + ",Parameters:" + HttpContext.Current.Request.QueryString + ",Loading time:" + ts.TotalMilliseconds + "ms");
            if (CurrentUserInfo != null)
            {
                sb.Append(",Current user:" + CurrentUserInfo.UserName);
            }
            LogUtil.WriteLog(sb.Return(), "Slow.Web");
        }

    }


</script>
