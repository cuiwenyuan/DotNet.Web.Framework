using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using DotNet.Business;
using DotNet.Model;
using DotNet.Util;

namespace DotNet.WebApi.Controllers
{
    /// <summary>
    /// 数据库 API
    /// </summary>
    public partial class BaseDatabaseController : ApiController
    {
        #region TableSpaceList获取数据库表空间

        /// <summary>
        /// 获取数据库表空间
        /// </summary>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>字典清单</returns>
        [HttpGet]
        public HttpResponseMessage TableSpaceList(string systemCode = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            DataTable dt = null;
            IDbHelper currentDbHelper;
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseDatabase.List"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }

            var paging = BaseUtil.GetPaging(pageNo: pageNo, pageSize: pageSize, sortExpression: sortExpression, sortDirection: sortDirection);

            //先判断用户的子系统
            if (!systemCode.IsNullOrEmpty())
            {
                switch (systemCode)
                {
                    case "UserCenter":
                        currentDbHelper = ApiContext.UserCenterDbHelper;
                        break;
                    case "Business":
                        currentDbHelper = ApiContext.BusinessDbHelper;
                        break;
                    //case "Message":
                    //    currentDbHelper = ApiContext.MessageDbHelper;
                    //    break;
                    //case "WorkFlow":
                    //    currentDbHelper = ApiContext.WorkFlowDbHelper;
                    //    break;
                    //case "WebApp":
                    //    currentDbHelper = ApiContext.WebAppDbHelper;
                    //    break;
                    //case "BPM":
                    //    currentDbHelper = ApiContext.BpmDbHelper;
                    //    break;
                    //case "ERP":
                    //    currentDbHelper = ApiContext.ErpDbHelper;
                    //    break;
                    //case "WMS":
                    //    currentDbHelper = ApiContext.WmsDbHelper;
                    //    break;
                    //case "MES":
                    //    currentDbHelper = ApiContext.MesDbHelper;
                    //    break;
                    //case "HRM":
                    //    currentDbHelper = ApiContext.HrmDbHelper;
                    //    break;
                    //case "CRM":
                    //    currentDbHelper = ApiContext.CrmDbHelper;
                    //    break;
                    //case "OA":
                    //    currentDbHelper = ApiContext.OaDbHelper;
                    //    break;
                    //case "Label":
                    //    currentDbHelper = ApiContext.LabelDbHelper;
                    //    break;
                    //case "WebSite":
                    //    currentDbHelper = ApiContext.WebSiteDbHelper;
                    //    break;
                    //case "CMS":
                    //    currentDbHelper = ApiContext.CmsDbHelper;
                    //    break;
                    //case "FlowPortal":
                    //    currentDbHelper = ApiContext.FlowPortalDbHelper;
                    //    break;
                    //case "DealerPortal":
                    //    currentDbHelper = ApiContext.DealerPortalDbHelper;
                    //    break;
                    //case "CustomerPortal":
                    //    currentDbHelper = ApiContext.CustomerPortalDbHelper;
                    //    break;
                    //case "SupplierPortal":
                    //    currentDbHelper = ApiContext.SupplierPortalDbHelper;
                    //    break;
                    //case "Report":
                    //    currentDbHelper = ApiContext.ReportDbHelper;
                    //    break;
                    //case "SCM":
                    //    currentDbHelper = ApiContext.ScmDbHelper;
                    //    break;
                    //case "IMS":
                    //    currentDbHelper = ApiContext.ImsDbHelper;
                    //    break;
                    //case "ICS":
                    //    currentDbHelper = IcsDbHelper;
                    //    break;
                    //case "OMS":
                    //    currentDbHelper = ApiContext.OmsDbHelper;
                    //    break;
                    //case "Member":
                    //    currentDbHelper = ApiContext.MemberDbHelper;
                    //    break;
                    default:
                        currentDbHelper = ApiContext.UserCenterDbHelper;
                        break;
                }
            }
            else
            {
                currentDbHelper = ApiContext.BusinessDbHelper;
            }

            if (isValid)
            {
                try
                {
                    dt = new BaseDictionaryManager(currentDbHelper, userInfo).GetTableSpaceByPage(searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection);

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

            var jsonResult = new JsonResult<DataTable>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                PageCount = baseResult.PageCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = dt
            };



            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion
    }
}


