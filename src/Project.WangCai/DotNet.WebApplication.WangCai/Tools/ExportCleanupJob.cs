using System;
using System.IO;
using DotNet.Util;
using FluentScheduler;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// 过期导出文件与日志文件清理任务（应用启动立即执行一次，并每天重复执行）
    /// </summary>
    public class ExportCleanupJob : IJob
    {
        public void Execute()
        {
            CleanupNow();
        }

        /// <summary>
        /// 立即清理一次过期的 ExportFiles 与 Log 目录文件
        /// </summary>
        public static void CleanupNow()
        {
            try
            {
                var exportFilesPath = System.Web.Hosting.HostingEnvironment.MapPath("~/ExportFiles/");
                if (!string.IsNullOrEmpty(exportFilesPath))
                {
                    if (!Directory.Exists(exportFilesPath))
                    {
                        Directory.CreateDirectory(exportFilesPath);
                    }
                    var exportFilesStoreMaxDays = new XmlConfigUtil().GetValue("ExportFilesStoreMaxDays", "7", "Global");
                    Utils.EmptyFolder(exportFilesPath, fileExtension: null, days: exportFilesStoreMaxDays.ToInt());
                }
                var logPath = System.Web.Hosting.HostingEnvironment.MapPath("~/Log/");
                if (!string.IsNullOrEmpty(logPath))
                {
                    if (!Directory.Exists(logPath))
                    {
                        Directory.CreateDirectory(logPath);
                    }
                    var logStoreMaxDays = new XmlConfigUtil().GetValue("LogStoreMaxDays", "90", "Global");
                    Utils.EmptyFolder(logPath, fileExtension: null, days: logStoreMaxDays.ToInt());
                }
            }
            catch (Exception ex)
            {
                try { LogUtil.WriteException(ex); } catch { }
            }
        }
    }

    /// <summary>
    /// 过期文件清理调度注册
    /// </summary>
    public class ExportCleanupRegistry : Registry
    {
        public ExportCleanupRegistry()
        {
            Schedule<ExportCleanupJob>().ToRunNow().AndEvery(1).Days();
        }
    }
}
