using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Net.Http.Formatting;
using System.Web.Http;
using System.Web.Http.Cors;
using DotNet.Util;
using Newtonsoft.Json;
using Newtonsoft.Json.Converters;
using Newtonsoft.Json.Serialization;

namespace DotNet.WebApi
{
    /// <summary>
    /// 
    /// </summary>
    public static class WebApiConfig
    {
        /// <summary>
        /// Register
        /// </summary>
        /// <param name="config"></param>
        public static void Register(HttpConfiguration config)
        {
            // Web API configuration and services

            // 发生异常时处理
            config.Filters.Add(new WebApiExceptionFilterAttribute());
            // 验证
            config.Filters.Add(new WebApiAuthorizationFilterAttribute());
            if (BaseSystemInfo.WebApiMonitorEnabled || BaseSystemInfo.WebApiSlowMonitorEnabled)
            {
                // WebApi性能监控
                config.Filters.Add(new MonitorAttribute());
            }

            //跨域配置
            var allowedOrigin = ConfigurationManager.AppSettings["cors:allowedOrigin"];
            var allowedHeaders = ConfigurationManager.AppSettings["cors:allowedHeaders"];
            var allowedMethods = ConfigurationManager.AppSettings["cors:allowedMethods"];
            var eca = new EnableCorsAttribute(allowedOrigin, allowedHeaders, allowedMethods)
            {
                SupportsCredentials = true
            };
            config.EnableCors(eca);

            // Web API routes
            config.MapHttpAttributeRoutes();

            config.Routes.MapHttpRoute(
                name: "DefaultApi",
                routeTemplate: "api/{controller}/{action}/{id}",
                defaults: new { id = RouteParameter.Optional }
            );


            #region XML和JSON设置

            //在请求的Url加上 ?$format=xml，便可以指定响应格式
            config.Formatters.XmlFormatter.AddQueryStringMapping("$format", "xml", "application/xml");
            config.Formatters.JsonFormatter.AddQueryStringMapping("$format", "json", "application/json");
            // 干掉XML序列化器
            config.Formatters.Remove(config.Formatters.XmlFormatter);

            // 解决json序列化时的循环引用问题
            config.Formatters.JsonFormatter.SerializerSettings.ReferenceLoopHandling = ReferenceLoopHandling.Ignore;
            // 关闭缩进以减少响应体体积与序列化开销（生产环境无需美化输出）
            config.Formatters.JsonFormatter.SerializerSettings.Formatting = Formatting.None;
            //对日期格式进行统一处理
            config.Formatters.JsonFormatter.SerializerSettings.Converters.Add(
            new IsoDateTimeConverter
            {
                DateTimeFormat = "yyyy-MM-dd HH:mm:ss"
            }
            );
            // IgnoreSerializableAttribute = true
            // 处理输出JSON中的__BackingField问题

            // 属性混合大小写，跟属性名同样的大小写形式，C#的风格
            //config.Formatters.JsonFormatter.SerializerSettings.ContractResolver = new DefaultContractResolver() { IgnoreSerializableAttribute = true };
            // 属性首字母小写形式，驼峰式，符合前端javascript要求
            config.Formatters.JsonFormatter.SerializerSettings.ContractResolver = new CamelCasePropertyNamesContractResolver() { IgnoreSerializableAttribute = true };
            // 属性全部小写
            //config.Formatters.JsonFormatter.SerializerSettings.ContractResolver = new UnderlineSplitContractResolver() { IgnoreSerializableAttribute = true };
            // 使用CamelCase命名法序列化webApi的返回结果
            //var jsonFormatter = config.Formatters.OfType<JsonMediaTypeFormatter>().First();
            //jsonFormatter.SerializerSettings.ContractResolver = new CamelCasePropertyNamesContractResolver();

            #endregion

            //输出错误（生产不向客户端泄露异常详情与堆栈）
            config.IncludeErrorDetailPolicy = IncludeErrorDetailPolicy.Never;
        }
    }
}
