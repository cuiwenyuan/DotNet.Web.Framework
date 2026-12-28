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
    /// 模块菜单操作 API
    /// </summary>
    public partial class BaseModuleController : ApiController
    {
        #region AddRole新增角色

        /// <summary>
        /// 为指定菜单模块新增角色
        /// </summary>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="roleId">角色编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>roleId和moduleId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage AddRole(string moduleId, string roleId, string systemCode = null)
        {
            var result = 0;
            string[] moduleIds = null;
            string[] roleIds = null;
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
            if (isValid && !systemCode.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：systemCode";
                baseResult.StatusMessage = "未提供SystemCode";
            }
            if (isValid && !moduleId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：moduleId";
                baseResult.StatusMessage = "未提供RoleId";
            }
            else
            {
                moduleIds = moduleId.Split(',');
                foreach (var i in moduleIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：moduleId";
                        baseResult.StatusMessage += "角色编号" + i + "格式有误！";
                    }
                }
            }
            if (isValid && !roleId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：roleId";
                baseResult.StatusMessage = "未提供RoleId";
            }
            else
            {
                roleIds = roleId.Split(',');
                foreach (var i in roleIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：roleId";
                        baseResult.StatusMessage += "角色编号" + i + "格式有误！";
                    }
                }
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseModuleAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.AddRole"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var recordCount = moduleIds.Count() * roleIds.Count();
                result = new BasePermissionManager(userInfo).GrantRole(BaseSystemInfo.SystemCode, roleIds, moduleIds);
                if (result == recordCount)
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

        #region RemoveRole移除角色

        /// <summary>
        /// 为指定菜单模块移除角色
        /// </summary>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="roleId">角色编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>roleId和moduleId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage RemoveRole(string moduleId, string roleId, string systemCode = null)
        {
            var result = 0;
            string[] moduleIds = null;
            string[] roleIds = null;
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
            if (isValid && !systemCode.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：systemCode";
                baseResult.StatusMessage = "未提供SystemCode";
            }
            if (isValid && !moduleId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：moduleId";
                baseResult.StatusMessage = "未提供RoleId";
            }
            else
            {
                moduleIds = moduleId.Split(',');
                foreach (var i in moduleIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：moduleId";
                        baseResult.StatusMessage += "角色编号" + i + "格式有误！";
                    }
                }
            }
            if (isValid && !roleId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：roleId";
                baseResult.StatusMessage = "未提供RoleId";
            }
            else
            {
                roleIds = roleId.Split(',');
                foreach (var i in roleIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：roleId";
                        baseResult.StatusMessage += "角色编号" + i + "格式有误！";
                    }
                }
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseModuleAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.RemoveRole"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var recordCount = moduleIds.Count() * roleIds.Count();
                result = new BasePermissionManager(userInfo).RevokeRole(BaseSystemInfo.SystemCode, roleIds, moduleIds);
                if (result == recordCount)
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

        #region AddUser新增用户

        /// <summary>
        /// 为指定菜单模块新增用户
        /// </summary>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="userId">用户编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>userId和moduleId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage AddUser(string moduleId, string userId, string systemCode = null)
        {
            var result = 0;
            string[] moduleIds = null;
            string[] userIds = null;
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
            if (isValid && !systemCode.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：systemCode";
                baseResult.StatusMessage = "未提供SystemCode";
            }
            if (isValid && !moduleId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：moduleId";
                baseResult.StatusMessage = "未提供UserId";
            }
            else
            {
                moduleIds = moduleId.Split(',');
                foreach (var i in moduleIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：moduleId";
                        baseResult.StatusMessage += "用户编号" + i + "格式有误！";
                    }
                }
            }
            if (isValid && !userId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userId";
                baseResult.StatusMessage = "未提供UserId";
            }
            else
            {
                userIds = userId.Split(',');
                foreach (var i in userIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：userId";
                        baseResult.StatusMessage += "用户编号" + i + "格式有误！";
                    }
                }
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseModuleAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.AddUser"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var recordCount = moduleIds.Count() * userIds.Count();
                result = new BasePermissionManager(userInfo).GrantUser(BaseSystemInfo.SystemCode, userIds, moduleIds);
                if (result == recordCount)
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

        #region RemoveUser移除用户

        /// <summary>
        /// 为指定菜单模块移除用户
        /// </summary>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="userId">用户编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>userId和moduleId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage RemoveUser(string moduleId, string userId, string systemCode = null)
        {
            var result = 0;
            string[] moduleIds = null;
            string[] userIds = null;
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
            if (isValid && !systemCode.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：systemCode";
                baseResult.StatusMessage = "未提供SystemCode";
            }
            if (isValid && !moduleId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：moduleId";
                baseResult.StatusMessage = "未提供UserId";
            }
            else
            {
                moduleIds = moduleId.Split(',');
                foreach (var i in moduleIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：moduleId";
                        baseResult.StatusMessage += "用户编号" + i + "格式有误！";
                    }
                }
            }
            if (isValid && !userId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userId";
                baseResult.StatusMessage = "未提供UserId";
            }
            else
            {
                userIds = userId.Split(',');
                foreach (var i in userIds)
                {
                    if (!ValidateUtil.IsInt(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误：userId";
                        baseResult.StatusMessage += "用户编号" + i + "格式有误！";
                    }
                }
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseModuleAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.RemoveUser"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var recordCount = moduleIds.Count() * userIds.Count();
                result = new BasePermissionManager(userInfo).RevokeUser(BaseSystemInfo.SystemCode, userIds, moduleIds);
                if (result == recordCount)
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
        /// 新增模块菜单操作记录
        /// </summary>
        /// <param name="entity">模块菜单操作实体</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>BaseModule Entity备注</remarks>
        /// <returns>编号</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Add([FromBody] BaseModuleEntity entity, string systemCode = null)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.Add"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var entityBase = new BaseModuleEntity();
                PrepareEntity(entity, entityBase);

                if (systemCode.IsNullOrEmpty())
                {
                    entity.SystemCode = BaseSystemInfo.SystemCode;
                    systemCode = BaseSystemInfo.SystemCode;
                }
                result = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).UniqueAdd(entityBase, out Status status);

                if (!result.IsNullOrEmpty())
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = status.ToString();
                    baseResult.StatusMessage = status.ToDescription();
                }
                else
                {
                    baseResult.RecordCount = 0;
                    baseResult.Status = false;
                    baseResult.StatusCode = status.ToString();
                    baseResult.StatusMessage = status.ToDescription();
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
        /// 删除模块菜单操作记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Delete(string id, string systemCode = null)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.Delete"))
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
                if (systemCode.IsNullOrEmpty())
                {
                    systemCode = BaseSystemInfo.SystemCode;
                }
                var result = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).SetDeleted(ids, checkAllowDelete: true);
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
        /// 撤销删除模块菜单操作记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage UndoDelete(string id, string systemCode = null)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.UndoDelete"))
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
                if (systemCode.IsNullOrEmpty())
                {
                    systemCode = BaseSystemInfo.SystemCode;
                }
                var result = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).UndoSetDeleted(ids);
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
        /// 启用模块菜单操作记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Enable(string id, string systemCode = null)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.Enable"))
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
                if (systemCode.IsNullOrEmpty())
                {
                    systemCode = BaseSystemInfo.SystemCode;
                }
                var result = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).SetEnabled(ids);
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
        /// 禁用模块菜单操作记录
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Disable(string id, string systemCode = null)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.Disable"))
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
                if (systemCode.IsNullOrEmpty())
                {
                    systemCode = BaseSystemInfo.SystemCode;
                }
                var result = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).SetDisabled(ids);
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
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>注意实体参数</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage Update([FromBody] BaseModuleEntity entity, string systemCode = null)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.Update"))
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
                if (systemCode.IsNullOrEmpty())
                {
                    systemCode = BaseSystemInfo.SystemCode;
                }
                //获取最新数据
                var entityBase = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).GetEntity(entity.Id);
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

                    if (systemCode.IsNullOrEmpty())
                    {
                        entity.SystemCode = BaseSystemInfo.SystemCode;
                        systemCode = BaseSystemInfo.SystemCode;
                    }

                    result = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).UniqueUpdate(entityBase, out Status status);

                    if (result > 0)
                    {
                        baseResult.Status = true;
                        baseResult.RecordCount = 1;
                        baseResult.StatusCode = status.ToString();
                        baseResult.StatusMessage = status.ToDescription();
                    }
                    else
                    {
                        baseResult.Status = false;
                        baseResult.StatusCode = status.ToString();
                        baseResult.StatusMessage = status.ToDescription();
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
        /// 获取指定编号模块菜单操作明细
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <returns>模块菜单操作明细</returns>
        [HttpGet]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<BaseModuleEntity>))]
        public HttpResponseMessage Get(int id, string systemCode = null)
        {


            var baseResult = new BaseResult();
            BaseModuleEntity entity = null;
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.Display") && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.View"))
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
                if (systemCode.IsNullOrEmpty())
                {
                    systemCode = BaseSystemInfo.SystemCode;
                }
                entity = new BaseModuleManager(userInfo, BaseManager.GetModuleTableName(systemCode)).GetEntity(id);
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

            var jsonResult = new JsonResult<BaseModuleEntity>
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
        /// 获取模块（菜单、操作）表清单
        /// </summary>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="categoryCode">类别编号</param>
        /// <param name="showInvisible">是否显示隐藏</param>
        /// <param name="isMenu">是否菜单(1/0)</param>
        /// <param name="parentId">父节点编号</param>
        /// <param name="showDisabled">是否显示禁用</param>
        /// <param name="showDeleted">是否显示已删除</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>模块（菜单、操作）表清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<BaseModuleEntity>>))]
        public HttpResponseMessage List(string systemCode = null, string categoryCode = null, bool showInvisible = false, string isMenu = null, string parentId = null, bool showDisabled = true, bool showDeleted = true, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            var list = new List<BaseModuleEntity>();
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseModule.List"))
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
                    list = new BaseModuleManager(userInfo).GetDataTableByPage(systemCode, categoryCode, null, null, null, null, showInvisible, isMenu, parentId, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: showDisabled, showDeleted: showDeleted).ToList<BaseModuleEntity>();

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

            var jsonResult = new JsonResult<List<BaseModuleEntity>>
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

        #region UserList获取用户清单

        /// <summary>
        /// 获取用户（未）拥有的用户清单
        /// </summary>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="isOwned">是否拥有</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>用户账号清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<BaseUserEntity>>))]
        public HttpResponseMessage UserList(string moduleId, string systemCode = null, bool isOwned = true, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            var list = new List<BaseUserEntity>();
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            if (isValid && !ValidateUtil.IsInt(moduleId))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：roleId";
                baseResult.StatusMessage = "请提供正确的角色编号：";
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.List"))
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
                    list = new BaseUserManager(userInfo).GetDataTableByPage(systemCode, null, null, null, null, isOwned ? moduleId : null, isOwned ? moduleId : null, false, false, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: false, showDeleted: false).ToList<BaseUserEntity>();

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

            var jsonResult = new JsonResult<List<BaseUserEntity>>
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

        #region RoleList获取角色清单

        /// <summary>
        /// 获取用户（未）拥有的角色清单
        /// </summary>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="isOwned">是否拥有</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>角色清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<BaseRoleEntity>>))]
        public HttpResponseMessage RoleList(string moduleId, string systemCode = null, bool isOwned = true, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            var list = new List<BaseRoleEntity>();
            var baseResult = new BaseResult();
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            if (isValid && !ValidateUtil.IsInt(moduleId))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userId";
                baseResult.StatusMessage = "请提供正确的用户编号：";
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseRole.List"))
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
                    list = new BaseRoleManager(userInfo).GetDataTableByPage(systemCode, null, null, null, isOwned ? moduleId : null, isOwned ? moduleId : null, false, null, null, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: false, showDeleted: false).ToList<BaseRoleEntity>();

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

            var jsonResult = new JsonResult<List<BaseRoleEntity>>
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
        private static void PrepareEntity(BaseModuleEntity entity, BaseModuleEntity entityBase)
        {
            entityBase.SystemCode = entity.SystemCode;
            entityBase.ParentId = entity.ParentId;
            entityBase.Code = entity.Code;
            entityBase.Name = entity.Name;
            entityBase.CategoryCode = entity.CategoryCode;
            entityBase.ImageUrl = entity.ImageUrl;
            entityBase.ImageIndex = entity.ImageIndex;
            entityBase.SelectedImageIndex = entity.SelectedImageIndex;
            entityBase.NavigateUrl = entity.NavigateUrl;
            entityBase.Target = entity.Target;
            entityBase.FormName = entity.FormName;
            entityBase.AssemblyName = entity.AssemblyName;
            entityBase.PermissionScopeTables = entity.PermissionScopeTables;
            entityBase.IsMenu = entity.IsMenu;
            entityBase.IsPublic = entity.IsPublic;
            entityBase.IsExpand = entity.IsExpand;
            entityBase.IsScope = entity.IsScope;
            entityBase.IsVisible = entity.IsVisible;
            entityBase.AllowEdit = entity.AllowEdit;
            entityBase.AllowDelete = entity.AllowDelete;
            entityBase.LastCall = entity.LastCall;
            entityBase.WebBrowser = entity.WebBrowser;
            entityBase.AuthorizedDays = entity.AuthorizedDays;
            entityBase.Description = entity.Description;

        }

        #endregion
    }
}


