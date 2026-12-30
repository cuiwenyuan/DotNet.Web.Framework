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
    /// 用户账号 API
    /// </summary>
    public partial class BaseUserController : ApiController
    {
        #region RegistrationCount获取注册用户数

        /// <summary>
        /// 获取注册用户数
        /// </summary>
        /// <remarks></remarks>
        /// <returns>数量</returns>
        [HttpGet]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage RegistrationCount(int days = 0, bool currentWeek = false, bool currentMonth = false, bool currentQuarter = false, bool currentYear = false, string startTime = null, string endTime = null)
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
                result = new BaseUserManager(userInfo).GetRegistrationCount(days: days, currentWeek: currentWeek, currentMonth: currentMonth, currentQuarter: currentQuarter, currentYear: currentYear, startTime: startTime, endTime: endTime);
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

        #region ActiveTotalCount获取有效用户数

        /// <summary>
        /// 获取有效用户数(AU:Active User)
        /// </summary>
        /// <remarks></remarks>
        /// <returns>数量</returns>
        [HttpGet]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage ActiveTotalCount()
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
                result = new BaseUserManager(userInfo).GetActiveTotalCount();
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

        #region ActiveUserCount获取活跃用户人数

        /// <summary>
        /// 获取活跃用户人数
        /// </summary>
        /// <remarks>(DAU:Daily Active User,MAU:Monthly Active User,)</remarks>
        /// <returns>数量</returns>
        [HttpGet]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage ActiveUserCount(int days = 0, bool currentWeek = false, bool currentMonth = false, bool currentQuarter = false, bool currentYear = false, string startTime = null, string endTime = null)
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
                result = new BaseUserLogonManager(userInfo).GetLogonCount(days: days, currentWeek: currentWeek, currentMonth: currentMonth, currentQuarter: currentQuarter, currentYear: currentYear, startTime: startTime, endTime: endTime);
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

        #region ForceOffline强制下线

        /// <summary>
        /// 强制下线
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage ForceOffline(string id)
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
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.ForceOffline"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var result = new BaseUserLogonManager(userInfo).ForceOffline(ids);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkOperation.ToString();
                    baseResult.StatusMessage = Status.OkOperation.ToDescription();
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

        #region SetAdministrator设置超级管理员

        /// <summary>
        /// 设置超级管理员
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage SetAdministrator(string id)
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
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var result = new BaseUserManager(userInfo).SetAdministrator(ids);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkOperation.ToString();
                    baseResult.StatusMessage = Status.OkOperation.ToDescription();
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

        #region UndoSetAdministrator撤销设置超级管理员

        /// <summary>
        /// 撤销设置超级管理员
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage UndoSetAdministrator(string id)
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
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var result = new BaseUserManager(userInfo).UndoSetAdministrator(ids);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkOperation.ToString();
                    baseResult.StatusMessage = Status.OkOperation.ToDescription();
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

        #region SetConcurrentUser设置并发用户

        /// <summary>
        /// 设置并发用户
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage SetConcurrentUser(string id)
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
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.SetConcurrentUser"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var result = new BaseUserLogonManager(userInfo).SetConcurrentUser(ids);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkOperation.ToString();
                    baseResult.StatusMessage = Status.OkOperation.ToDescription();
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

        #region UndoSetConcurrentUser撤销设置并发用户

        /// <summary>
        /// 撤销设置并发用户
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage UndoSetConcurrentUser(string id)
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
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.UndoSetConcurrentUser"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var result = new BaseUserLogonManager(userInfo).UndoSetConcurrentUser(ids);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkOperation.ToString();
                    baseResult.StatusMessage = Status.OkOperation.ToDescription();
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

        #region Lock锁定

        /// <summary>
        /// 锁定
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="minutes">锁定分钟数</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Lock(string id, int minutes = 60)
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
            if (isValid && (minutes < 1 || minutes > 1440))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：minutes";
                baseResult.StatusMessage = "锁定分钟数必须在1~1440分钟之间";
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.Lock"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                foreach (var i in ids)
                {
                    if (i == userInfo.Id || BaseUserManager.IsAdministrator(i))
                    {
                        isValid = false;
                        baseResult.StatusCode = "权限禁止";
                        baseResult.StatusMessage = "不允许锁定超级管理员或当前登录账号";
                        break;
                    }
                }
            }
            if (isValid)
            {
                var result = new BaseUserLogonManager(userInfo).Lock(ids, minutes);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkOperation.ToString();
                    baseResult.StatusMessage = Status.OkOperation.ToDescription();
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

        #region Unlock解除锁定

        /// <summary>
        /// 解除锁定
        /// </summary>
        /// <param name="id">编号</param>
        /// <remarks>主键编号</remarks>
        /// <returns>是否成功</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<bool>))]
        public HttpResponseMessage Unlock(string id)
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
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.Unlock"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var result = new BaseUserLogonManager(userInfo).Unlock(ids);
                if (result > 0)
                {
                    baseResult.Status = true;
                    baseResult.RecordCount = 1;
                    baseResult.StatusCode = Status.OkOperation.ToString();
                    baseResult.StatusMessage = Status.OkOperation.ToDescription();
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

        #region AddRole新增角色

        /// <summary>
        /// 为指定用户新增角色
        /// </summary>
        /// <param name="userId">用户编号</param>
        /// <param name="roleId">角色编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>roleId和userId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage AddRole(string userId, string roleId, string systemCode = null)
        {
            var result = 0;
            string[] userIds = null;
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseUserAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.AddRole"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var recordCount = userIds.Count() * roleIds.Count();
                result = new BaseUserManager(userInfo).AddToRole(BaseSystemInfo.SystemCode, userIds, roleIds, true);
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
        /// 为指定用户移除角色
        /// </summary>
        /// <param name="userId">用户编号</param>
        /// <param name="roleId">角色编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>roleId和userId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage RemoveRole(string userId, string roleId, string systemCode = null)
        {
            var result = 0;
            string[] userIds = null;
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseUserAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.RemoveRole"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var recordCount = userIds.Count() * roleIds.Count();
                result = new BaseUserManager(userInfo).RemoveFromRole(BaseSystemInfo.SystemCode, userIds, roleIds);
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

        #region AddModule新增菜单模块

        /// <summary>
        /// 为指定用户新增菜单模块
        /// </summary>
        /// <param name="userId">用户编号</param>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>userId和moduleId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage AddModule(string userId, string moduleId, string systemCode = null)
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
                baseResult.StatusMessage = "未提供ModuleId";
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
                        baseResult.StatusMessage += "菜单模块编号" + i + "格式有误！";
                    }
                }
            }
            if (isValid && !userId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userId";
                baseResult.StatusMessage = "未提供RoleId";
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseUserAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.AddModule"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            if (isValid)
            {
                var recordCount = moduleIds.Count() * userIds.Count();
                result = new BasePermissionManager(userInfo).GrantRole(BaseSystemInfo.SystemCode, userIds, moduleIds);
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

        #region RemoveModule移除菜单模块

        /// <summary>
        /// 为指定用户移除菜单模块
        /// </summary>
        /// <param name="userId">用户编号</param>
        /// <param name="moduleId">菜单模块编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <remarks>userId和moduleId支持多个用英文逗号分割即可</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        //[ApiExplorerSettings(IgnoreApi = true)]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage RemoveModule(string userId, string moduleId, string systemCode = null)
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
                baseResult.StatusMessage = "未提供ModuleId";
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
                        baseResult.StatusMessage += "菜单模块编号" + i + "格式有误！";
                    }
                }
            }
            if (isValid && !userId.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userId";
                baseResult.StatusMessage = "未提供RoleId";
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsUserInRole("BaseUserAdmin") && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.RemoveModule"))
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

        #region Enable启用记录

        /// <summary>
        /// 启用用户账号记录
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.Enable"))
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
                var result = new BaseUserManager(userInfo).SetEnabled(ids);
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
        /// 禁用用户账号记录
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.Disable"))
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
                var result = new BaseUserManager(userInfo).SetDisabled(ids);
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

        #region Add新增用户

        /// <summary>
        /// Add新增用户
        /// </summary>
        /// <param name="entity">用户信息实体</param>
        /// <remarks>返回结果</remarks>
        /// <returns>Id</returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<string>))]
        public HttpResponseMessage Add([FromBody] InputBaseUserEntity entity)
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
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.Add"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            //Get Parameter
            if (isValid && entity == null)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：entity";
                baseResult.StatusMessage = "请提供用户信息！";
            }
            if (isValid && entity.Id > 0)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：id";
                baseResult.StatusMessage = "请选择正确的编号";
            }
            //用户名
            if (isValid && string.IsNullOrWhiteSpace(entity.UserName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userName";
                baseResult.StatusMessage = "请输入用户名！";
            }
            //用户名必须为手机
            if (isValid && BaseSystemInfo.UserNameForceMobileNumber && !ValidateUtil.IsMobile(entity.UserName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userName";
                baseResult.StatusMessage = "必须使用手机号码作为用户名！";
            }
            //手机
            if (isValid && !ValidateUtil.IsMobile(entity.Mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请输入正确的手机号码！";
            }
            //公司
            if (isValid && string.IsNullOrWhiteSpace(entity.CompanyName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：公司";
                baseResult.StatusMessage = "请输入公司名称！";
            }
            //密码
            if (isValid && string.IsNullOrWhiteSpace(entity.Password))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请输入密码！";
            }
            if (isValid && entity.Password.Length < BaseSystemInfo.PasswordMiniLength)
            {
                isValid = false;
                baseResult.StatusCode = "Validation Failed";
                baseResult.StatusMessage = "密码长度须大于" + BaseSystemInfo.PasswordMiniLength + "位";
            }
            if (isValid && string.IsNullOrWhiteSpace(entity.ConfirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            if (isValid && !entity.Password.Equals(entity.ConfirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            //邮箱
            if (isValid && !string.IsNullOrWhiteSpace(entity.Email) && !ValidateUtil.IsEmail(entity.Email))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：邮箱";
                baseResult.StatusMessage = "请输入正确的电子邮箱！";
            }

            if (isValid)
            {
                //判断手机是否被注册过
                var entityUser = new BaseUserManager(BaseSystemInfo.UserInfo).GetEntityByUserName(entity.UserName);
                if (entityUser != null)
                {
                    isValid = false;
                    baseResult.StatusCode = "参数错误：userName";
                    baseResult.StatusMessage = "您填写的用户名已存在！";
                }
            }

            if (isValid)
            {
                var status = Status.Ok;
                var statusMessage = string.Empty;

                var userEntity = new BaseUserEntity
                {
                    UserFrom = entity.UserFrom,
                    //用户名
                    UserName = entity.UserName,
                    //真实姓名
                    RealName = entity.RealName,
                    SimpleSpelling = StringUtil.GetSimpleSpelling(entity.RealName),
                    QuickQuery = StringUtil.GetPinyin(entity.RealName),
                    NickName = entity.NickName,
                    Code = entity.Code,
                    Gender = entity.Gender,
                    Birthday = entity.Birthday,
                    //公司编号
                    CompanyId = entity.CompanyId,
                    //公司名称
                    CompanyName = entity.CompanyName,
                    //子公司编号
                    SubCompanyId = entity.SubCompanyId,
                    //子公司编号
                    SubCompanyName = "总部",
                    DepartmentId = entity.DepartmentId,
                    DepartmentName = entity.DepartmentName,
                    SubDepartmentId = entity.SubDepartmentId,
                    SubDepartmentName = entity.SubDepartmentName,
                    WorkgroupId = entity.WorkgroupId,
                    WorkgroupName = entity.WorkgroupName,
                    HomeAddress = entity.HomeAddress,
                    //省份
                    Province = entity.Province,
                    //城市
                    City = entity.City,
                    //地区
                    District = entity.District,
                    //职位
                    Title = entity.Title,
                    //备注与描述
                    Description = entity.Description

                };
                var userLogonEntity = new BaseUserLogonEntity
                {
                    //用户密码
                    UserPassword = entity.Password,
                    AllowStartTime = entity.AllowStartTime,
                    AllowEndTime = entity.AllowEndTime,
                    //可以并发
                    ConcurrentUser = entity.ConcurrentUser
                };
                var userContactEntity = new BaseUserContactEntity
                {
                    CompanyId = entity.CompanyId,
                    Email = entity.Email,
                    Qq = entity.Qq,
                    Mobile = entity.Mobile,
                    Telephone = entity.Telephone,
                    Extension = entity.Extension,
                    ShortNumber = entity.ShortNumber,
                    WeChat = entity.WeChat,
                    EmergencyContact = entity.EmergencyContact
                };

                var userManager = new BaseUserManager(userInfo);
                var userId = userManager.AddUser(userEntity, userLogonEntity);
                status = userManager.Status;
                statusMessage = userManager.GetStateMessage();
                if (!userId.IsNullOrEmpty() && status == Status.OkAdd)
                {
                    result = userId;
                    userContactEntity.UserId = userId.ToInt();
                    new BaseUserContactManager(userInfo).Add(userContactEntity);
                }

                if (status == Status.OkAdd)
                {
                    //增加日志
                    var logEntity = new BaseLogEntity
                    {
                        UserId = userId.ToInt(),
                        RealName = userEntity.RealName,
                        Service = "AddUser",
                        Description = "新增用户"
                    };
                    new BaseLogManager(userInfo).Add(logEntity);

                    baseResult.Status = true;
                    baseResult.StatusCode = Status.Ok.ToString();
                    baseResult.StatusMessage = Status.Ok.ToDescription();
                }
                else
                {
                    baseResult.StatusCode = status.ToString();
                    baseResult.StatusMessage = statusMessage;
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

        #region Update更新用户

        /// <summary>
        /// Update更新用户
        /// </summary>
        /// <param name="entity">用户信息实体</param>
        /// <remarks>返回结果</remarks>
        /// <returns>影响的行数</returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<int>))]
        public HttpResponseMessage Update([FromBody] InputBaseUserEntity entity)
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
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.Update"))
            {
                isValid = false;
                baseResult.StatusCode = "权限禁止";
                baseResult.StatusMessage = "您无权操作";
            }
            //Get Parameter
            if (isValid && entity == null)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：entity";
                baseResult.StatusMessage = "请提供用户信息！";
            }

            if (isValid && entity.Id <= 0)
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：id";
                baseResult.StatusMessage = "请选择正确的编号";
            }
            //用户名
            if (isValid && string.IsNullOrWhiteSpace(entity.UserName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userName";
                baseResult.StatusMessage = "请输入用户名！";
            }
            //用户名必须为手机
            if (isValid && BaseSystemInfo.UserNameForceMobileNumber && !ValidateUtil.IsMobile(entity.UserName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userName";
                baseResult.StatusMessage = "必须使用手机号码作为用户名！";
            }
            //手机
            if (isValid && !ValidateUtil.IsMobile(entity.Mobile))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：手机";
                baseResult.StatusMessage = "请输入正确的手机号码！";
            }
            //公司
            if (isValid && string.IsNullOrWhiteSpace(entity.CompanyName))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：公司";
                baseResult.StatusMessage = "请输入公司名称！";
            }
            //密码
            if (isValid && string.IsNullOrWhiteSpace(entity.Password))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请输入密码！";
            }
            if (isValid && string.IsNullOrWhiteSpace(entity.ConfirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            if (isValid && !entity.Password.Equals(entity.ConfirmPassword))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：密码";
                baseResult.StatusMessage = "请再次输入密码！";
            }
            //邮箱
            if (isValid && !string.IsNullOrWhiteSpace(entity.Email) && !ValidateUtil.IsEmail(entity.Email))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：邮箱";
                baseResult.StatusMessage = "请输入正确的电子邮箱！";
            }

            BaseUserEntity entityBaseUser = null;
            BaseUserLogonEntity entityBaseUserLogon = null;
            BaseUserContactEntity entityBaseUserContact = null;

            if (isValid)
            {
                //获取最新数据
                entityBaseUser = new BaseUserManager(userInfo).GetEntity(entity.Id);
                if (entityBaseUser == null)
                {
                    isValid = false;
                    baseResult.StatusCode = "参数错误";
                    baseResult.StatusMessage = "请选择正确的记录";
                }
                else
                {
                    entityBaseUserLogon = new BaseUserLogonManager(userInfo).GetEntityByUserId(entity.Id);
                    if (entityBaseUserLogon == null)
                    {
                        isValid = false;
                        baseResult.StatusCode = "参数错误";
                        baseResult.StatusMessage = "请选择正确的记录";
                    }
                    else
                    {
                        entityBaseUserContact = new BaseUserContactManager(userInfo).GetEntityByUserId(entity.Id);
                        if (entityBaseUserContact == null)
                        {
                            entityBaseUserContact = new BaseUserContactEntity
                            {
                                UserId = entity.Id
                            };
                        }
                    }
                }
            }

            if (isValid)
            {
                #region entityBaseUser
                //用户名
                entityBaseUser.UserName = entity.UserName;
                //真实姓名
                entityBaseUser.RealName = entity.RealName;
                entityBaseUser.SimpleSpelling = StringUtil.GetSimpleSpelling(entity.RealName);
                entityBaseUser.QuickQuery = StringUtil.GetPinyin(entity.RealName);
                entityBaseUser.NickName = entity.NickName;
                entityBaseUser.Code = entity.Code;
                entityBaseUser.Gender = entity.Gender;
                entityBaseUser.Birthday = entity.Birthday;
                //公司编号
                entityBaseUser.CompanyId = entity.CompanyId;
                //公司名称
                entityBaseUser.CompanyName = entity.CompanyName;
                //子公司编号
                entityBaseUser.SubCompanyId = entity.SubCompanyId;
                //子公司编号
                entityBaseUser.SubCompanyName = entity.SubCompanyName;
                entityBaseUser.DepartmentId = entity.DepartmentId;
                entityBaseUser.DepartmentName = entity.DepartmentName;
                entityBaseUser.SubDepartmentId = entity.SubDepartmentId;
                entityBaseUser.SubDepartmentName = entity.SubDepartmentName;
                entityBaseUser.WorkgroupId = entity.WorkgroupId;
                entityBaseUser.WorkgroupName = entity.WorkgroupName;
                entityBaseUser.HomeAddress = entity.HomeAddress;
                //省份
                entityBaseUser.Province = entity.Province;
                //城市
                entityBaseUser.City = entity.City;
                //地区
                entityBaseUser.District = entity.District;
                //职位
                entityBaseUser.Title = entity.Title;
                //备注与描述
                entityBaseUser.Description = entity.Description;

                #endregion

                #region entityBaseUserLogon

                entityBaseUserLogon.AllowStartTime = entity.AllowStartTime;
                entityBaseUserLogon.AllowEndTime = entity.AllowEndTime;
                //修复：密码已通过确认校验，必须写回登录表，否则修改密码永远不会生效
                entityBaseUserLogon.UserPassword = entity.Password;

                #endregion

                #region entityBaseUserContact

                entityBaseUserContact.CompanyId = entity.CompanyId;
                entityBaseUserContact.Email = entity.Email;
                entityBaseUserContact.Qq = entity.Qq;
                entityBaseUserContact.Mobile = entity.Mobile;
                entityBaseUserContact.Telephone = entity.Telephone;
                entityBaseUserContact.Extension = entity.Extension;
                entityBaseUserContact.ShortNumber = entity.ShortNumber;
                entityBaseUserContact.WeChat = entity.WeChat;
                entityBaseUserContact.EmergencyContact = entity.EmergencyContact;

                #endregion

                // 用户/登录/联系/日志四表更新使用同一事务，任一步失败整体回滚
                var dbHelper = ApiContext.BusinessDbHelper;
                dbHelper.BeginTransaction();
                try
                {
                    var userManager = new BaseUserManager(dbHelper, userInfo);
                    result = userManager.UpdateEntity(entityBaseUser);
                    if (result > 0)
                    {
                        new BaseUserLogonManager(dbHelper, userInfo).UpdateEntity(entityBaseUserLogon);
                        new BaseUserContactManager(dbHelper, userInfo).AddOrUpdate(entityBaseUserContact);

                        //增加日志
                        var logEntity = new BaseLogEntity
                        {
                            UserId = entity.Id,
                            RealName = entityBaseUser.RealName,
                            Service = "UpdateUser",
                            Description = "更新用户"
                        };
                        new BaseLogManager(dbHelper, userInfo).Add(logEntity);
                        dbHelper.CommitTransaction();

                        baseResult.Status = true;
                        baseResult.StatusCode = Status.OkUpdate.ToString();
                        baseResult.StatusMessage = Status.OkUpdate.ToDescription();
                    }
                    else
                    {
                        dbHelper.RollbackTransaction();
                        baseResult.StatusCode = Status.Error.ToString();
                        baseResult.StatusMessage = Status.Error.ToDescription();
                    }
                }
                catch (Exception ex)
                {
                    dbHelper.RollbackTransaction();
                    LogUtil.WriteException(ex);
                    result = 0;
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "更新用户失败";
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
        /// 获取指定编号用户账号明细
        /// </summary>
        /// <param name="id">编号</param>
        /// <returns>用户账号明细</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<ViewBaseUserEntity>))]
        public HttpResponseMessage Get(int id)
        {


            var baseResult = new BaseResult();
            ViewBaseUserEntity entity = null;
            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //判断权限
            if (isValid && !(userInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled) && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.Display") && !ApiContext.IsAuthorized(userInfo.Id, "BaseUser.View"))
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
                var entityBaseUser = new BaseUserManager(userInfo).GetEntity(id);
                if (entityBaseUser != null)
                {
                    entity = new ViewBaseUserEntity();
                    //用户名
                    entity.UserName = entityBaseUser.UserName;
                    //真实姓名
                    entity.RealName = entityBaseUser.RealName;
                    entity.SimpleSpelling = entityBaseUser.SimpleSpelling;
                    entity.QuickQuery = entityBaseUser.QuickQuery;
                    entity.NickName = entityBaseUser.NickName;
                    entity.AvatarUrl = entityBaseUser.AvatarUrl;
                    entity.Code = entityBaseUser.Code;
                    entity.Gender = entityBaseUser.Gender;
                    entity.Birthday = entityBaseUser.Birthday;
                    //公司编号
                    entity.CompanyId = entityBaseUser.CompanyId;
                    //公司名称
                    entity.CompanyName = entityBaseUser.CompanyName;
                    //子公司编号
                    entity.SubCompanyId = entityBaseUser.SubCompanyId;
                    //子公司编号
                    entity.SubCompanyName = entityBaseUser.SubCompanyName;
                    entity.DepartmentId = entityBaseUser.DepartmentId;
                    entity.DepartmentName = entityBaseUser.DepartmentName;
                    entity.SubDepartmentId = entityBaseUser.SubDepartmentId;
                    entity.SubDepartmentName = entityBaseUser.SubDepartmentName;
                    entity.WorkgroupId = entityBaseUser.WorkgroupId;
                    entity.WorkgroupName = entityBaseUser.WorkgroupName;
                    entity.HomeAddress = entityBaseUser.HomeAddress;
                    //省份
                    entity.Province = entityBaseUser.Province;
                    //城市
                    entity.City = entityBaseUser.City;
                    //地区
                    entity.District = entityBaseUser.District;
                    //职位
                    entity.Title = entityBaseUser.Title;
                    //备注与描述
                    entity.Description = entityBaseUser.Description;

                    var entityBaseUserLogon = new BaseUserLogonManager(userInfo).GetEntityByUserId(id);
                    if (entityBaseUserLogon != null)
                    {
                        entity.AllowStartTime = entityBaseUserLogon.AllowStartTime;
                        entity.AllowEndTime = entityBaseUserLogon.AllowEndTime;
                    }
                    //联系信息应始终加载，而不是仅在登录信息为空时才加载
                    var entityBaseUserContact = new BaseUserContactManager(userInfo).GetEntityByUserId(id);
                    if (entityBaseUserContact != null)
                    {
                        entity.Email = entityBaseUserContact.Email;
                        entity.Qq = entityBaseUserContact.Qq;
                        entity.Mobile = entityBaseUserContact.Mobile;
                        entity.Telephone = entityBaseUserContact.Telephone;
                        entity.Extension = entityBaseUserContact.Extension;
                        entity.ShortNumber = entityBaseUserContact.ShortNumber;
                        entity.WeChat = entityBaseUserContact.WeChat;
                        entity.EmergencyContact = entityBaseUserContact.EmergencyContact;
                    }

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

            var jsonResult = new JsonResult<ViewBaseUserEntity>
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
        /// 获取用户账号清单
        /// </summary>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="organizationId">组织机构编号</param>
        /// <param name="roleId">角色编号</param>
        /// <param name="showInvisible">是否显示隐藏</param>
        /// <param name="disabledUserOnly">是否仅禁用用户</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>用户账号清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<ViewBaseUserEntity>>))]
        public HttpResponseMessage List(string systemCode = null, string organizationId = null, string roleId = null, bool showInvisible = false, bool disabledUserOnly = false, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
        {


            var recordCount = 0;
            var list = new List<ViewBaseUserEntity>();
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
                    list = new BaseUserManager(userInfo).GetDataTableByPage(systemCode, organizationId, userInfo.Id, roleId, null, null, null, showInvisible, disabledUserOnly, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: false, showDeleted: false).ToAnyList<ViewBaseUserEntity>();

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

            var jsonResult = new JsonResult<List<ViewBaseUserEntity>>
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
        /// <param name="userId">用户编号</param>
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
        public HttpResponseMessage RoleList(string userId, string systemCode = null, bool isOwned = true, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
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
            if (isValid && !ValidateUtil.IsInt(userId))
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
                    list = new BaseRoleManager(userInfo).GetDataTableByPage(systemCode, null, isOwned ? userId : null, isOwned ? userId : null, null, null, false, null, null, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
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

        #region ModuleList获取菜单模块清单

        /// <summary>
        /// 获取用户（未）拥有的菜单模块清单
        /// </summary>
        /// <param name="userId">用户编号</param>
        /// <param name="systemCode">子系统编码</param>
        /// <param name="isOwned">是否拥有</param>
        /// <param name="parentId">父节点编号</param>
        /// <param name="isMenu">是否菜单(1/0)</param>
        /// <param name="startTime">开始时间</param>
        /// <param name="endTime">结束时间</param>
        /// <param name="searchKey">搜索关键字</param>
        /// <param name="pageNo">页码</param>
        /// <param name="pageSize">每页显示的记录数</param>
        /// <param name="sortExpression">排序表达式（ORDER BY后的字段或多个字段）</param>
        /// <param name="sortDirection">排序方向（DESC或ASC）</param>
        /// <returns>模块菜单操作清单</returns>
        [HttpGet]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<List<BaseModuleEntity>>))]
        public HttpResponseMessage ModuleList(string userId, string systemCode = null, bool isOwned = true, string parentId = null, string isMenu = null, string startTime = null, string endTime = null, string searchKey = null, int pageNo = 1, int pageSize = 20, string sortExpression = null, string sortDirection = null)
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
            if (isValid && !ValidateUtil.IsInt(userId))
            {
                isValid = false;
                baseResult.StatusCode = "参数错误：userId";
                baseResult.StatusMessage = "请提供正确的用户编号：";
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
                    list = new BaseModuleManager(userInfo).GetDataTableByPage(systemCode, null, isOwned ? userId : null, isOwned ? null : userId, null, null, false, isMenu, parentId, startTime, endTime, searchKey, out recordCount, pageNo: paging.PageNo, pageSize: paging.PageSize,
                        sortExpression: paging.SortExpression, sortDirection: paging.SortDirection, showDisabled: false, showDeleted: false).ToList<BaseModuleEntity>();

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

        #region PrepareEntity为要保存的实体赋值

        /// <summary>
        /// 为要保存的实体赋值
        /// </summary>
        /// <param name="entity">实体</param>
        /// <param name="entityBase">实体</param>
        private static void PrepareEntity(BaseUserEntity entity, BaseUserEntity entityBase)
        {
            entityBase.UserFrom = entity.UserFrom;
            entityBase.UserName = entity.UserName;
            entityBase.RealName = entity.RealName;
            entityBase.NickName = entity.NickName;
            entityBase.Code = entity.Code;
            entityBase.EmployeeNumber = entity.EmployeeNumber;
            entityBase.IdCard = entity.IdCard;
            entityBase.QuickQuery = entity.QuickQuery;
            entityBase.SimpleSpelling = entity.SimpleSpelling;
            entityBase.CompanyId = entity.CompanyId;
            entityBase.CompanyCode = entity.CompanyCode;
            entityBase.CompanyName = entity.CompanyName;
            entityBase.SubCompanyId = entity.SubCompanyId;
            entityBase.SubCompanyName = entity.SubCompanyName;
            entityBase.DepartmentId = entity.DepartmentId;
            entityBase.DepartmentName = entity.DepartmentName;
            entityBase.SubDepartmentId = entity.SubDepartmentId;
            entityBase.SubDepartmentName = entity.SubDepartmentName;
            entityBase.WorkgroupId = entity.WorkgroupId;
            entityBase.WorkgroupName = entity.WorkgroupName;
            entityBase.WorkCategory = entity.WorkCategory;
            entityBase.SecurityLevel = entity.SecurityLevel;
            entityBase.Title = entity.Title;
            entityBase.Duty = entity.Duty;
            entityBase.Lang = entity.Lang;
            entityBase.Gender = entity.Gender;
            entityBase.Birthday = entity.Birthday;
            entityBase.Score = entity.Score;
            entityBase.Fans = entity.Fans;
            entityBase.HomeAddress = entity.HomeAddress;
            entityBase.Signature = entity.Signature;
            entityBase.Theme = entity.Theme;
            entityBase.IsStaff = entity.IsStaff;
            entityBase.IsVisible = entity.IsVisible;
            entityBase.Country = entity.Country;
            entityBase.State = entity.State;
            entityBase.Province = entity.Province;
            entityBase.City = entity.City;
            entityBase.District = entity.District;
            entityBase.ManagerUserId = entity.ManagerUserId;
            entityBase.IsAdministrator = entity.IsAdministrator;
            entityBase.IsCheckBalance = entity.IsCheckBalance;
            entityBase.Description = entity.Description;

        }

        #endregion
    }
}


