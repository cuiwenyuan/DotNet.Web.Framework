using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using DotNet.Business;
using DotNet.Util;
using Newtonsoft.Json;

namespace DotNet.WebApi.Controllers
{
    /// <summary>
    /// 版本API，用于客户端升级
    /// </summary>
    public class AppVersionController : ApiController
    {

        #region Get获取版本号

        /// <summary>
        /// 获取软件版本
        /// </summary>
        /// <param name="appName">App名称</param>
        /// <remarks>返回给定软件的版本信息</remarks>
        /// <returns></returns>
        [HttpGet]
        [AllowAnonymous]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<VersionInfo>))]
        public HttpResponseMessage Get(string appName)
        {
            LogUtil.WriteLog(ApiContext.GetRequestParameters());

            var baseResult = new BaseResult();
            var version = new VersionInfo();

            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();

            //Get Parameter
            if (appName.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：softwareName";
                baseResult.StatusMessage = "请提供软件名称";
            }

            if (isValid)
            {
                var entity = new AppVersionManager(userInfo).GetEntityByAppName(appName);

                if (entity != null)
                {
                    version.Version = entity.Version;
                    version.ApkUrl = entity.ApkUrl;
                    version.Note = entity.Note;
                    version.Url = entity.Url;

                    baseResult.RecordCount = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else
                {
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = Status.Error.ToDescription();
                }
                
            }

            var jsonResult = new JsonResult<VersionInfo>
            {
                ResultValue = baseResult.ResultValue,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = version
            };

            LogUtil.WriteLog(JsonConvert.SerializeObject(jsonResult));

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        /// <summary>
        /// 版本信息（配套GraceUI使用）
        /// </summary>
        public class VersionInfo
        {
            /// <summary>
            /// 版本号
            /// </summary>
            public string Version { get; set; }
            /// <summary>
            /// h5页面的地址
            /// </summary>
            public string Url { get; set; }
            /// <summary>
            /// apk 安装文件下载地址
            /// </summary>
            public string ApkUrl { get; set; }
            /// <summary>
            /// 更新提示
            /// </summary>
            public string Note { get; set; }
        }
    }
}

