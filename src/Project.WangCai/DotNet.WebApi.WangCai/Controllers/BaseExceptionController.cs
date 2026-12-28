using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using DotNet.Business;
using DotNet.Model;
using DotNet.Util;
using Swashbuckle.Swagger.Annotations;

namespace DotNet.WebApi.Controllers
{
    /// <summary>
    /// 系统异常 API
    /// </summary>
    public partial class BaseExceptionController : ApiController
    {
        #region TotalCount获取记录数

        /// <summary>
        /// 获取记录数
        /// </summary>
        /// <remarks></remarks>
        /// <returns>数量</returns>
        [HttpGet]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage TotalCount(int days = 0, bool currentWeek = false, bool currentMonth = false, bool currentQuarter = false, bool currentYear = false, string startTime = null, string endTime = null)
        {
            

            var baseResult = new BaseResult();
            var isValid = true;
            var result = 0;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }

            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                result = new BaseExceptionManager(userInfo).GetTotalCount(days: days, currentWeek: currentWeek, currentMonth: currentMonth, currentQuarter: currentQuarter, currentYear: currentYear, startTime: startTime, endTime: endTime);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else
                {
                    baseResult.RecordCount = 0;
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = Status.Error.ToDescription();
                }
            }

            var jsonResult = new JsonResult<int>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = result
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Add新增记录

        /// <summary>
        /// 新增系统异常记录
        /// </summary>
        /// <param name="entity">系统异常实体</param>
        /// <remarks>BaseException Entity备注</remarks>
        /// <returns>编号</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Add([FromBody] BaseExceptionEntity entity)
        {
            var result = string.Empty;
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }

            //Get Parameter
            if (isValid && entity == null)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：entity";
                baseResult.StatusMessage = "请提交正确的数据";
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseException.Add"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var entityBase = new BaseExceptionEntity();
                PrepareEntity(entity, entityBase);

                result = new BaseExceptionManager(userInfo).Add(entityBase);
                if (!result.IsNullOrEmpty())
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkAdd.ToString();
                    baseResult.StatusMessage = Status.OkAdd.ToDescription();
                }
                else
                {
                    baseResult.RecordCount = 0;
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = Status.Error.ToDescription();
                }
            }

            var jsonResult = new JsonResult<string>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = result
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Delete删除记录

        /// <summary>
        /// 删除系统异常记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Delete(string id)
        {
            

            var baseResult = new BaseResult();
            var isValid = true;
            string[] ids = null;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseException.Delete"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            //Get Parameter
            if (isValid && !id.IsNullOrEmpty())
            {
                ids = id.Split(',');
                foreach (var i in ids)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：id";
                        baseResult.StatusMessage = "请选择正确的编号：" + i;
                    }
                }
            }
            else
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：id";
                baseResult.StatusMessage = "请选择正确的编号";
            }
            if (isValid)
            {
                var result = new BaseExceptionManager(userInfo).SetDeleted(ids);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkDelete.ToString();
                    baseResult.StatusMessage = Status.OkDelete.ToDescription();
                }
                else
                {
                    baseResult.RecordCount = 0;
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = Status.Error.ToDescription();
                }
            }

            var jsonResult = new JsonResult<bool>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = baseResult.Status
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region Get获取明细
        /// <summary>
        /// 获取指定编号系统异常明细
        /// </summary>
        /// <param name="id">编号</param>
        /// <returns>系统异常明细</returns>
        [HttpGet]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseExceptionEntity>))]
        public HttpResponseMessage Get(int id)
        {
            

            var baseResult = new BaseResult();
            BaseExceptionEntity entity = null;
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseException.Display") && !ApiContext.IsAuthorized(userInfo.Id, "BaseException.View"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid && id <= 0)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：id";
                baseResult.StatusMessage = "请选择正确的编号";
            }
            if (isValid)
            {
                entity = new BaseExceptionManager(userInfo).GetEntity(id);
                if (entity != null)
                {
                    baseResult.RecordCount = 1;
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else
                {
                    baseResult.StatusCode = Status.NotFound.ToString();
                    baseResult.StatusMessage = Status.NotFound.ToDescription();
                }
            }

            var jsonResult = new JsonResult<BaseExceptionEntity>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = entity
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region List获取清单

        /// <summary>
        /// 获取系统异常清单
        /// </summary>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>系统异常清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<BaseExceptionEntity>>))]
        public HttpResponseMessage List(string systemCode = null, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            var list = new List<BaseExceptionEntity>();
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseException.List"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }

            var paging = BaseUtil.GetPaging(pageNo: pageNo, pageSize: pageSize, sortExpression: sortExpression, sortDirection: sortDirection);

            if (isValid && !startTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(startTime))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：startTime";
                baseResult.StatusMessage = "请提供合法的开始时间";
            }
            if (isValid && !endTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(endTime))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：endTime";
                baseResult.StatusMessage = "请提供合法的结束时间";
            }

            if (isValid)
            {
                try
                {
                    list = new BaseExceptionManager(userInfo).GetDataTableByPage(string.Empty, string.Empty,
                        string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: false, showDeleted: false).ToList<BaseExceptionEntity>();

                    baseResult.RecordCount = recordCount;
                    baseResult.PageCount = (int)Math.Ceiling((double)recordCount / paging.PageSize);
                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                catch (Exception ex)
                {
                    LogUtil.WriteException(ex);
                }
            }

            var jsonResult = new JsonResult<List<BaseExceptionEntity>>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                PageCount = baseResult.PageCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = list
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region PrepareEntity为要保存的实体赋值

        /// <summary>
        /// 为要保存的实体赋值
        /// </summary>
        /// <param name="entity">实体</param>
        /// <param name="entityBase">实体</param>
        private static void PrepareEntity(BaseExceptionEntity entity, BaseExceptionEntity entityBase)
        {
            entityBase.SystemCode = entity.SystemCode;
            entityBase.EventId = entity.EventId;
            entityBase.Category = entity.Category;
            entityBase.Priority = entity.Priority;
            entityBase.Severity = entity.Severity;
            entityBase.Title = entity.Title;
            entityBase.Timestamp = entity.Timestamp;
            entityBase.MachineName = entity.MachineName;
            entityBase.IpAddress = entity.IpAddress;
            entityBase.AppDomainName = entity.AppDomainName;
            entityBase.ProcessId = entity.ProcessId;
            entityBase.ProcessName = entity.ProcessName;
            entityBase.ThreadName = entity.ThreadName;
            entityBase.Win32ThreadId = entity.Win32ThreadId;
            entityBase.Message = entity.Message;
            entityBase.FormattedMessage = entity.FormattedMessage;

        }

        #endregion
    }
}


