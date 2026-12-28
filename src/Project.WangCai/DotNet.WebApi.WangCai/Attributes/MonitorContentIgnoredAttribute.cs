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
    /// 性能监控请求内容忽略属性，可以在相关Controller的Action增加[MonitorIgnored]属性标注跳过性能监控日志
    /// </summary>
    [AttributeUsage(AttributeTargets.Class | AttributeTargets.Method, AllowMultiple = true)]
    public class MonitorContentIgnoredAttribute : ActionFilterAttribute
    {
        ///// <summary>
        ///// 性能监控属性
        ///// </summary>
        //public MonitorContentIgnoredAttribute()
        //{

        //}
    }
}