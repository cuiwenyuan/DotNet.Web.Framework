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
    /// 组织机构 API
    /// </summary>
    public partial class BaseOrganizationController : ApiController
    {
        #region Add新增记录

        /// <summary>
        /// 新增组织机构记录
        /// </summary>
        /// <param name="entity">组织机构实体</param>
        /// <remarks>BaseOrganization Entity备注</remarks>
        /// <returns>编号</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Add([FromBody] BaseOrganizationEntity entity)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.Add"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var entityBase = new BaseOrganizationEntity();
                PrepareEntity(entity, entityBase);

                result = new BaseOrganizationManager(userInfo).Add(entityBase);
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
        /// 删除组织机构记录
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.Delete"))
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
                var result = new BaseOrganizationManager(userInfo).SetDeleted(ids);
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

        #region UndoDelete撤销删除记录

        /// <summary>
        /// 撤销删除组织机构记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage UndoDelete(string id)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.UndoDelete"))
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
                baseResult.StatusCode = "参数错误：ids";
                baseResult.StatusMessage = "请选择正确的编号";
            }
            if (isValid)
            {
                var result = new BaseOrganizationManager(userInfo).UndoSetDeleted(ids);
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

        #region Enable启用记录

        /// <summary>
        /// 启用组织机构记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Enable(string id)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.Enable"))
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
                var result = new BaseOrganizationManager(userInfo).SetEnabled(ids);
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

        #region Disable禁用记录

        /// <summary>
        /// 禁用组织机构记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Disable(string id)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.Disable"))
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
                var result = new BaseOrganizationManager(userInfo).SetDisabled(ids);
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

        #region Update更新记录

        /// <summary>
        /// 更新记录
        /// </summary>
        /// <param name="entity">实体</param>
        /// <remarks>注意实体参数</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage Update([FromBody] BaseOrganizationEntity entity)
        {
            var result = 0;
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.Update"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            //Get Parameter
            if (isValid && entity.Id <= 0)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：id";
                baseResult.StatusMessage = "请选择正确的编号";
            }
            //if (isValid && (entity.Name).IsNullOrEmpty())
            //{
            //    isValid = false;
            //    baseResult.StatusCode = "参数错误";
            //    baseResult.StatusMessage = "请提供name";
            //}
            //else
            //{
            //    entity.Name = entity.Name.ToUpper().Trim().Replace(" ", "");
            //}
            //if (isValid && entity.Quantity <= 0)
            //{
            //    isValid = false;
            //    baseResult.StatusCode = "参数错误";
            //    baseResult.StatusMessage = "请输入数量";
            //}

            if (isValid)
            {
                //获取最新数据
                var entityBase = new BaseOrganizationManager(userInfo).GetEntity(entity.Id);
                if (entityBase == null)
                {
                    isValid = false;
                    baseResult.StatusCode = "参数错误";
                    baseResult.StatusMessage = "请选择正确的记录";
                }
                //else if (isValid && entityOld.IsCancelled == 1)
                //{
                //    isValid = false;
                //    baseResult.StatusCode = "状态错误";
                //    baseResult.StatusMessage = "对不起，无法操作已取消记录！";

                //}
                //else if (isValid && !userInfo.Id.Equals(entityOld.CreateUserId.ToString(), StringComparison.OrdinalIgnoreCase) && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
                //{
                //    isValid = false;
                //    baseResult.StatusCode = "操作受限";
                //    baseResult.StatusMessage = "请勿操作他人数据！";
                //}
                else
                {
                    //给实体赋值
                    PrepareEntity(entity, entityBase);
                    result = new BaseOrganizationManager(userInfo).Update(entityBase);
                    //自定义业务逻辑
                    //result = new BaseOrganizationManager(userInfo).Update(entityBase, out successCount);
                    if (result > 0)
                    {
                        baseResult.Status = true;
                        baseResult.RecordCount = 1;
                        baseResult.StatusCode = Status.OkUpdate.ToString();
                        baseResult.StatusMessage = Status.OkUpdate.ToDescription();
                    }
                    else
                    {
                        baseResult.Status = false;
                        baseResult.StatusCode = Status.Error.ToString();
                        baseResult.StatusMessage = Status.Error.ToDescription();
                    }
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

        #region Get获取明细
        /// <summary>
        /// 获取指定编号组织机构明细
        /// </summary>
        /// <param name="id">编号</param>
        /// <returns>组织机构明细</returns>
        [HttpGet]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseOrganizationEntity>))]
        public HttpResponseMessage Get(int id)
        {

            var baseResult = new BaseResult();
            BaseOrganizationEntity entity = null;
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.Display") && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.View"))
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
                entity = new BaseOrganizationManager(userInfo).GetEntity(id);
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

            var jsonResult = new JsonResult<BaseOrganizationEntity>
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
        /// 获取组织机构清单
        /// </summary>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="categoryCode">分类编码</param>
        /// <param name="companyId">查看公司主键</param>
        /// <param name="departmentId">查看部门主键</param>
        /// <param name="roleId">角色编号</param>
        /// <param name="roleIdExcluded">排除的角色编号</param>
        /// <param name="moduleId">模块编号</param>
        /// <param name="moduleIdExcluded">排除的模块编号</param>
        /// <param name="parentId">父节点编号</param>
        /// <param name="showDisabled">是否显示已禁用</param>
        /// <param name="showDeleted">是否显示已删除</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>组织机构清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<BaseOrganizationEntity>>))]
        public HttpResponseMessage List(string systemCode = null, string categoryCode = null, string companyId = null, string departmentId = null, string roleId = null, string roleIdExcluded = null, string moduleId = null, string moduleIdExcluded = null, string parentId = null, bool showDisabled = false, bool showDeleted = false, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            var list = new List<BaseOrganizationEntity>();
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseOrganization.List"))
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
                    list = new BaseOrganizationManager(userInfo).GetDataTableByPage(systemCode, categoryCode, companyId, departmentId, roleId, roleIdExcluded, moduleId, moduleIdExcluded, parentId, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: showDisabled, showDeleted: showDeleted).ToList<BaseOrganizationEntity>();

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

            var jsonResult = new JsonResult<List<BaseOrganizationEntity>>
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
        private static void PrepareEntity(BaseOrganizationEntity entity, BaseOrganizationEntity entityBase)
        {
            entityBase.ParentId = entity.ParentId;
            entityBase.ParentName = entity.ParentName;
            entityBase.Code = entity.Code;
            entityBase.Name = entity.Name;
            entityBase.ShortName = entity.ShortName;
            entityBase.StandardName = entity.StandardName;
            entityBase.StandardCode = entity.StandardCode;
            entityBase.QuickQuery = entity.QuickQuery;
            entityBase.SimpleSpelling = entity.SimpleSpelling;
            entityBase.CategoryCode = entity.CategoryCode;
            entityBase.OuterPhone = entity.OuterPhone;
            entityBase.InnerPhone = entity.InnerPhone;
            entityBase.Fax = entity.Fax;
            entityBase.PostalCode = entity.PostalCode;
            entityBase.Province = entity.Province;
            entityBase.City = entity.City;
            entityBase.District = entity.District;
            entityBase.CompanyId = entity.CompanyId;
            entityBase.CompanyCode = entity.CompanyCode;
            entityBase.CompanyName = entity.CompanyName;
            entityBase.Area = entity.Area;
            entityBase.CostCenter = entity.CostCenter;
            entityBase.FinancialCenter = entity.FinancialCenter;
            entityBase.Address = entity.Address;
            entityBase.Web = entity.Web;
            entityBase.Bank = entity.Bank;
            entityBase.BankAccount = entity.BankAccount;
            entityBase.Layer = entity.Layer;
            entityBase.Longitude = entity.Longitude;
            entityBase.Latitude = entity.Latitude;
            entityBase.ContainChildNodes = entity.ContainChildNodes;
            entityBase.IsInnerOrganization = entity.IsInnerOrganization;
            entityBase.ProvinceId = entity.ProvinceId;
            entityBase.CityId = entity.CityId;
            entityBase.DistrictId = entity.DistrictId;
            entityBase.StreetId = entity.StreetId;
            entityBase.Street = entity.Street;
            entityBase.CostCenterId = entity.CostCenterId;
            entityBase.FinancialCenterId = entity.FinancialCenterId;
            entityBase.Leader = entity.Leader;
            entityBase.LeaderMobile = entity.LeaderMobile;
            entityBase.Manager = entity.Manager;
            entityBase.ManagerMobile = entity.ManagerMobile;
            entityBase.EmergencyCall = entity.EmergencyCall;
            entityBase.BusinessPhone = entity.BusinessPhone;
            entityBase.Description = entity.Description;

        }

        #endregion
    }
}


