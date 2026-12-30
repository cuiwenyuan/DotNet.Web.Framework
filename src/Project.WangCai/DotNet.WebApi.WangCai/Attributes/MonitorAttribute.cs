using System;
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
        private const string StopwatchKey = "WebApiMonitor.Stopwatch";
        private const string MonitorStateKey = "WebApiMonitor.State";

        /// <summary>
        /// 全局请求编号（每次服务重启会重计算）
        /// </summary>
        private static long _globalRequestId = 0L;

        /// <summary>
        /// 单次请求共享的监控状态，避免重复序列化与重复获取客户端 IP
        /// </summary>
        private sealed class MonitorState
        {
            public long RequestId { get; set; }
            public string ActionArguments { get; set; }
            public string RequestParameters { get; set; }
            public string ClientIp { get; set; }
        }

        private static bool MonitorEnabled =>
            BaseSystemInfo.WebApiMonitorEnabled || BaseSystemInfo.WebApiSlowMonitorEnabled;

        /// <summary>
        /// 开始执行时
        /// </summary>
        /// <param name="actionContext"></param>
        public override void OnActionExecuting(HttpActionContext actionContext)
        {
            if (!MonitorEnabled)
            {
                base.OnActionExecuting(actionContext);
                return;
            }

            // 原子递增，避免并发请求拿到重复编号
            var requestId = Interlocked.Increment(ref _globalRequestId);
            var httpContext = HttpContext.Current;
            if (httpContext != null)
            {
                httpContext.Items["WebApiMonitorRequestId"] = requestId;
            }

            // Stopwatch 和参数按请求存放在 Request.Properties 中，避免全局过滤器单例字段在并发请求间互相污染
            var stopwatch = Stopwatch.StartNew();
            actionContext.Request.Properties[StopwatchKey] = stopwatch;

            var ignoreContent = actionContext.ActionDescriptor.GetCustomAttributes<MonitorContentIgnoredAttribute>().Any();
            var state = new MonitorState
            {
                RequestId = requestId,
                // 请求参数只序列化一次，OnActionExecuted 直接复用
                ActionArguments = ignoreContent ? "ContentIgnored" : SensitiveLogMasker.Mask(JsonUtil.ObjectToJson(actionContext.ActionArguments)),
                RequestParameters = ignoreContent ? "ContentIgnored" : SensitiveLogMasker.Mask(ApiContext.GetRequestParameters(true)),
                ClientIp = BaseSystemInfo.WebApiMonitorEnabled ? Utils.GetIp() : null
            };
            actionContext.Request.Properties[MonitorStateKey] = state;

            if (BaseSystemInfo.WebApiMonitorEnabled)
            {
                var controllerName = actionContext.ActionDescriptor.ControllerDescriptor.ControllerName;
                var actionName = actionContext.ActionDescriptor.ActionName;
                var startTime = DateTime.Now.ToString(BaseSystemInfo.DateTimeLongFormat);
                LogUtil.WriteLog($"{state.RequestId},{controllerName}.{actionName},{state.ClientIp},{state.RequestParameters},{state.ActionArguments},Start time: {startTime}", BaseSystemInfo.WebApiMonitorFolder);
            }
            base.OnActionExecuting(actionContext);
        }

        /// <summary>
        /// 执行完毕后
        /// </summary>
        /// <param name="actionExecutedContext"></param>
        public override void OnActionExecuted(HttpActionExecutedContext actionExecutedContext)
        {
            base.OnActionExecuted(actionExecutedContext);

            if (!MonitorEnabled)
            {
                return;
            }

            var actionContext = actionExecutedContext.ActionContext;
            object swObj;
            var stopwatch = actionContext.Request.Properties.TryGetValue(StopwatchKey, out swObj) ? swObj as Stopwatch : null;
            if (stopwatch != null)
            {
                stopwatch.Stop();
            }
            var milliseconds = stopwatch != null ? stopwatch.Elapsed.TotalMilliseconds : 0d;

            object stateObj;
            var state = actionContext.Request.Properties.TryGetValue(MonitorStateKey, out stateObj) ? stateObj as MonitorState : null;
            if (state == null)
            {
                // 请求被前置过滤器短路而未进入 OnActionExecuting，仅记录摘要，避免再次序列化请求参数
                var itemsValue = HttpContext.Current?.Items["WebApiMonitorRequestId"];
                state = new MonitorState
                {
                    RequestId = itemsValue != null ? itemsValue.ToLong() : 0L,
                    ActionArguments = "NotCaptured",
                    RequestParameters = "NotCaptured",
                    ClientIp = null
                };
            }
            var clientIp = state.ClientIp ?? Utils.GetIp();

            var controllerName = actionContext.ActionDescriptor.ControllerDescriptor.ControllerName;
            var actionName = actionContext.ActionDescriptor.ActionName;
            // 不再调用 Response.Content.ReadAsStringAsync().Result：
            // 避免同步阻塞线程池、整包响应体内存拷贝，以及 Response/Content 为 null 时的空引用异常
            var response = actionExecutedContext.Response;
            var responseSummary = $"StatusCode: {(int)(response?.StatusCode ?? 0)}, ContentLength: {response?.Content?.Headers?.ContentLength}";

            if (BaseSystemInfo.WebApiMonitorEnabled)
            {
                var endTime = DateTime.Now.ToString(BaseSystemInfo.DateTimeLongFormat);
                LogUtil.WriteLog($"{state.RequestId},{controllerName}.{actionName},{clientIp},{state.RequestParameters},{state.ActionArguments},{responseSummary},End time: {endTime},Elapsed time: {milliseconds}ms", BaseSystemInfo.WebApiMonitorFolder);
                // 写入仿csv格式，方便统计分析
                LogUtil.WriteLog($"{state.RequestId},{endTime},{milliseconds}ms,{controllerName}.{actionName},{clientIp},{state.RequestParameters},{state.ActionArguments}", BaseSystemInfo.WebApiMonitorFolder, logFileNamePattern: "yyyy-MM-dd");
            }
            if (BaseSystemInfo.WebApiSlowMonitorEnabled && BaseSystemInfo.WebApiSlowResponseMilliseconds <= milliseconds)
            {
                var endTime = DateTime.Now.ToString(BaseSystemInfo.DateTimeLongFormat);
                LogUtil.WriteLog($"{state.RequestId},{controllerName}.{actionName},{clientIp},{state.RequestParameters},{state.ActionArguments},{responseSummary},End time: {endTime},Elapsed time: {milliseconds}ms", BaseSystemInfo.WebApiSlowMonitorFolder);
            }
        }
    }
}
