using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Threading;
using System.Web;
using System.Web.Http.Controllers;
using System.Web.Http.Filters;
using DotNet.Util;

namespace DotNet.WebApi
{
    /// <summary>
    /// 性能监控，可以在相关Controller的Action增加[Monitor]属性标注，也可以在WebApiConfig中config.Filters.Add(new MonitorAttribute());
    /// </summary>
    [AttributeUsage(AttributeTargets.Class | AttributeTargets.Method, AllowMultiple = true)]
    public class MonitorAttribute : ActionFilterAttribute
    {
        ///// <summary>
        ///// 性能监控属性
        ///// </summary>
        //public MonitorAttribute()
        //{

        //}
        /// <summary>
        /// 全局请求编号（每次服务重启会重计算）
        /// </summary>
        private static Int64 GlobalRequestId { get; set; } = 1L;
        /// <summary>
        /// Stopwatch
        /// </summary>
        private Stopwatch _sw = new Stopwatch();

        /// <summary>
        /// 开始执行时
        /// </summary>
        /// <param name="actionContext"></param>
        public override void OnActionExecuting(HttpActionContext actionContext)
        {
            var requestId = GlobalRequestId++;
            HttpContext.Current.Items["WebApiMonitorRequestId"] = requestId;
            var controllerName = actionContext.ActionDescriptor.ControllerDescriptor.ControllerName;
            var actionName = actionContext.ActionDescriptor.ActionName;

            var actionArguments = JsonUtil.ObjectToJson(actionContext.ActionArguments);
            var requestParameters = ApiContext.GetRequestParameters();
            if (actionContext.ActionDescriptor.GetCustomAttributes<MonitorContentIgnoredAttribute>().Count > 0)
            {
                actionArguments = "ContentIgnored";
                requestParameters = ApiContext.GetRequestParameters(false);
            }

            if (BaseSystemInfo.WebApiMonitorEnabled)
            {
                var startTime = DateTime.Now.ToString(BaseSystemInfo.DateTimeLongFormat);
                LogUtil.WriteLog($"{requestId},{controllerName}.{actionName},{Utils.GetIp()},{requestParameters},{actionArguments},Start time: {startTime}", BaseSystemInfo.WebApiMonitorFolder);
            }
            _sw.Restart();
            base.OnActionExecuting(actionContext);
        }
        /// <summary>
        /// 执行完毕后
        /// </summary>
        /// <param name="actionExecutedContext"></param>
        public override void OnActionExecuted(HttpActionExecutedContext actionExecutedContext)
        {
            base.OnActionExecuted(actionExecutedContext);
            _sw.Stop();
            var milliseconds = _sw.Elapsed.TotalMilliseconds;
            var endTime = DateTime.Now.ToString(BaseSystemInfo.DateTimeLongFormat);

            var controllerName = actionExecutedContext.ActionContext.ActionDescriptor.ControllerDescriptor.ControllerName;
            var actionName = actionExecutedContext.ActionContext.ActionDescriptor.ActionName;
            var actionArguments = JsonUtil.ObjectToJson(actionExecutedContext.ActionContext.ActionArguments);
            var requestParameters = ApiContext.GetRequestParameters();
            if (actionExecutedContext.ActionContext.ActionDescriptor.GetCustomAttributes<MonitorContentIgnoredAttribute>().Count > 0)
            {
                actionArguments = "ContentIgnored";
                requestParameters = ApiContext.GetRequestParameters(false);
            }
            var requestId = HttpContext.Current.Items["WebApiMonitorRequestId"].ToLong();
            if (BaseSystemInfo.WebApiMonitorEnabled)
            {
                LogUtil.WriteLog($"{requestId},{controllerName}.{actionName},{Utils.GetIp()},{requestParameters},{actionArguments},{actionExecutedContext.Response.Content.ReadAsStringAsync().Result},End time: {endTime},Elapsed time: {milliseconds}ms", BaseSystemInfo.WebApiMonitorFolder);
                // 写入仿csv格式，方便统计分析
                LogUtil.WriteLog($"{requestId},{endTime},{milliseconds}ms,{controllerName}.{actionName},{Utils.GetIp()},{requestParameters},{actionArguments}", BaseSystemInfo.WebApiMonitorFolder, logFileNamePattern: "yyyy-MM-dd");
            }
            if (BaseSystemInfo.WebApiSlowMonitorEnabled && BaseSystemInfo.WebApiSlowResponseMilliseconds <= milliseconds)
            {
                LogUtil.WriteLog($"{requestId},{controllerName}.{actionName},{Utils.GetIp()},{requestParameters},{actionArguments},{actionExecutedContext.Response.Content.ReadAsStringAsync().Result},End time: {endTime},Elapsed time: {milliseconds}ms", BaseSystemInfo.WebApiSlowMonitorFolder);
            }

        }
    }
}