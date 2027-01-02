using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web;
using System.Web.Http;
using DotNet.Business;
using DotNet.Util;
using Swashbuckle.Swagger.Annotations;

namespace DotNet.WebApi.Controllers
{
    /// <summary>
    /// 缓存API
    /// </summary>
    public class MemoryCacheController : ApiController
    {
        #region List

        /// <summary>
        /// 获取内存缓存清单
        /// </summary>
        /// <param name="searchKey">缓存的Key</param>
        /// <returns></returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<string>>))]
        public HttpResponseMessage List(string searchKey = null)
        {
            var recordCount = 0;
            var list = new List<string>();
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            // 缓存键名包含 JwtOrigin:、RateLimitFail: 等敏感键，列表仅允许超级管理员查看（Delete 的匿名调用按既有约定保留）
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }

            if (isValid)
            {
                try
                {
                    //retrieve application Cache enumerator 
                    var enumerator = HttpRuntime.Cache.GetEnumerator();
                    //循环读取
                    while (enumerator.MoveNext())
                    {
                        if (enumerator.Key != null)
                        {
                            list.Add(enumerator.Key.ToString());
                            recordCount++;
                        }
                    }

                    baseResult.RecordCount = recordCount;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                catch (Exception ex)
                {
                    LogUtil.WriteException(ex);
                }
            }

            var jsonResult = new JsonResult<List<string>>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = list
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Delete删除
        /// <summary>
        /// 删除缓存
        /// </summary>
        /// <param name="key">缓存的Key</param>
        /// <returns></returns>
        //[HttpGet]
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        [AllowAnonymous]
        public HttpResponseMessage Delete(string key = null)
        {
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            //if ((userInfo.Id).IsNullOrEmpty())
            //{
            //    isValid = false;
            //    baseResult.StatusCode = Status.UserNotLogin.ToString();
            //    baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            //}

            if (isValid)
            {
                var list = new List<string>();
                //retrieve application Cache enumerator 
                var enumerator = HttpRuntime.Cache.GetEnumerator();
                //循环读取
                while (enumerator.MoveNext())
                {
                    if (enumerator.Key != null) list.Add(enumerator.Key.ToString());
                }
                //循环删除
                foreach (var k in list)
                {
                    if (key.IsNullOrEmpty())
                    {
                        HttpRuntime.Cache.Remove(k);
                    }
                    else
                    {
                        if (k.Equals(key))
                        {
                            HttpRuntime.Cache.Remove(k);
                        }
                    }

                }

                baseResult.Status = true;
                baseResult.StatusCode = Status.OkDelete.ToString();
                baseResult.StatusMessage = Status.OkDelete.ToDescription();
            }

            var jsonResult = new JsonResult<string>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = null
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion
    }
}

