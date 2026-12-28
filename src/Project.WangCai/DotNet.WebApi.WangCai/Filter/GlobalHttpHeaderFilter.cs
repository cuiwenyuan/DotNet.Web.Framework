using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http.Description;
using DotNet.Util;
using Swashbuckle.Swagger;

namespace DotNet.WebApi
{
    /// <summary>
    /// 全局Http过滤器
    /// </summary>
    public class GlobalHttpHeaderFilter : IOperationFilter
    {
        /// <summary>
        /// 自定义全局参数，特别是可以放Header上
        /// </summary>
        /// <param name="operation"></param>
        /// <param name="schemaRegistry"></param>
        /// <param name="apiDescription"></param>
        public void Apply(Operation operation, SchemaRegistry schemaRegistry, ApiDescription apiDescription)
        {
            if (operation.parameters == null)
            {
                operation.parameters = new List<Parameter>();
            }
            if (BaseSystemInfo.JwtEnabled)
            {
                operation.parameters.Add(new Parameter
                {
                    name = "Authorization",
                    @in = "header",
                    description = "Bearer JWT（必填，匿名访问API除外）",
                    @default = "Bearer token",
                    required = true,
                    type = "string"
                });
            }
            else
            {
                operation.parameters.Add(new Parameter
                {
                    name = "userId",
                    @in = "header",
                    description = "用户编号（必填，匿名访问API除外）",
                    required = false,
                    type = "string"
                });
                operation.parameters.Add(new Parameter
                {
                    name = "openId",
                    @in = "header",
                    description = "用户OpenId（必填，匿名访问API除外）",
                    required = false,
                    type = "string"
                });
            }

            //operation.parameters.Add(new Parameter
            //{
            //    name = "userInfo",
            //    @in = "header",
            //    description = "用户信息实体JSON字符串",
            //    required = false,
            //    type = "string"
            //});
            operation.parameters.Add(new Parameter
            {
                name = "appId",
                @in = "header",
                description = "应用Id",
                required = false,
                type = "string"
            });
            operation.parameters.Add(new Parameter
            {
                name = "appKey",
                //@in = "query",
                @in = "header",
                description = "appKey",
                required = true,
                type = "string"
            });
            operation.parameters.Add(new Parameter
            {
                name = "appSecret",
                //@in = "query",
                @in = "header",
                description = "appSecret",
                required = true,
                type = "string"
            });
        }
    }
}