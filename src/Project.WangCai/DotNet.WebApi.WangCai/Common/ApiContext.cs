using System;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Configuration;
using System.Globalization;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Web;
using System.Web.Caching;
using System.Web.SessionState;
using DotNet.Business;
using DotNet.Model;
using DotNet.Util;

namespace DotNet.WebApi
{
    /// <summary>
    /// ApiContext
    /// </summary>
    public class ApiContext
    {
        private const string ContextItemKey = "ApiContext.Current";

        /// <summary>
        /// 获取当前操作上下文（按 HTTP 请求隔离，存储于 HttpContext.Items，请求结束自动释放，杜绝线程池复用串号）
        /// </summary>
        public static ApiContext Current
        {
            get
            {
                var httpContext = HttpContext.Current;
                if (httpContext == null)
                {
                    return new ApiContext();
                }
                var oContext = httpContext.Items[ContextItemKey] as ApiContext;
                if (oContext == null)
                {
                    oContext = new ApiContext();
                    httpContext.Items[ContextItemKey] = oContext;
                }
                return oContext;
            }
        }

        #region 请求级缓存

        // ApiContext.Current 按 HTTP 请求保存在 HttpContext.Items 中，以下字段只在当前请求内有效，
        // 避免同一请求中多次解码 JWT、重复查库与重复获取权限集合
        private bool _jwtResolved;
        private bool _jwtValidated;
        private int _jwtUserId;
        private string _jwtOpenId;

        private bool _userInfoResolved;
        private BaseUserInfo _cachedUserInfo;
        private List<BaseModuleEntity> _cachedPermissions;
        private string _cachedPermissionKey;

        private void EnsureJwtResolved()
        {
            if (_jwtResolved)
            {
                return;
            }
            _jwtResolved = true;
            if (!BaseSystemInfo.JwtEnabled)
            {
                return;
            }
            var token = Token;
            if (token.IsNullOrEmpty())
            {
                return;
            }
            _jwtValidated = WebUtil.DecodeJwt(token, out string json, out _jwtUserId, out _jwtOpenId);
        }

        /// <summary>
        /// 获取当前请求的 JWT 解码结果（与鉴权过滤器共享，避免重复验签）
        /// </summary>
        public bool TryGetJwt(out int userId, out string openId)
        {
            EnsureJwtResolved();
            userId = _jwtUserId;
            openId = _jwtOpenId;
            return BaseSystemInfo.JwtEnabled && _jwtValidated;
        }

        private List<BaseModuleEntity> GetUserPermissionListCached(string userId)
        {
            var key = (userId ?? string.Empty) + "|" + BaseSystemInfo.SystemCode;
            if (_cachedPermissions == null || !string.Equals(_cachedPermissionKey, key, StringComparison.Ordinal))
            {
                _cachedPermissions = WebUtil.GetUserPermissionList(GetUserInfo(), userId, BaseSystemInfo.SystemCode) ?? new List<BaseModuleEntity>();
                _cachedPermissionKey = key;
            }
            return _cachedPermissions;
        }

        #endregion

        #region Http上下文 及 相关属性
        /// <summary>
        /// Http上下文
        /// </summary>
        public HttpContext ContextHttp => HttpContext.Current;

        /// <summary>
        /// 输出对象
        /// </summary>
        public HttpResponse Response => ContextHttp.Response;

        /// <summary>
        /// 请求对象
        /// </summary>
        public HttpRequest Request => ContextHttp.Request;

        /// <summary>
        /// Session对象
        /// </summary>
        HttpSessionState Session => ContextHttp.Session;

        /// <summary>
        /// Cookie对象
        /// </summary>
        HttpCookieCollection Cookie => ContextHttp.Request.Cookies;

        #endregion

        /// <summary>
        /// 获取全部请求参数，get和post的 简化版
        /// </summary>
        /// <param name="includeParameters">包含参数</param>
        /// <returns></returns>
        public static string GetRequestParameters(bool includeParameters = true)
        {
            var request = HttpContext.Current.Request;
            var absoluteUri = request.Url.AbsoluteUri;
            if (!includeParameters)
            {
                return absoluteUri.Replace(request.Url.Query, "");
            }

            // URL 已带查询串时无需解析 query/form（避免无谓的 ParseUrl 与 POST 表单读取）
            if (absoluteUri.Contains("?"))
            {
                return absoluteUri;
            }

            var list = new List<string>();
            NameValueCollection nvc;
            string baseUrl;
            ParseUrl(request.Url.Query, out baseUrl, out nvc);
            foreach (var key in nvc.AllKeys)
            {
                list.Add(key + "=" + nvc[key]);
            }

            var form = request.Form;
            foreach (var key in form.AllKeys)
            {
                list.Add(key + "=" + form[key]);
            }
            return list.Count > 0 ? absoluteUri + "?" + string.Join("&", list) : absoluteUri;
        }

        /// <summary>
        /// 分析 url 字符串中的参数信息
        /// 针对get请求的
        /// </summary>
        /// <param name="url">输入的 URL</param>
        /// <param name="baseUrl">输出 URL 的基础部分</param>
        /// <param name="nvc">输出分析后得到的 (参数名,参数值) 的集合</param>
        public static void ParseUrl(string url, out string baseUrl, out NameValueCollection nvc)
        {
            if (url == null)
            {
                throw new ArgumentNullException("url");
            }
            nvc = new NameValueCollection();
            baseUrl = "";
            if (url == "")
            {
                return;
            }
            var questionMarkIndex = url.IndexOf('?');
            if (questionMarkIndex == -1)
            {
                baseUrl = url;
                return;
            }
            baseUrl = url.Substring(0, questionMarkIndex);
            if (questionMarkIndex == url.Length - 1)
            {
                return;
            }
            var ps = url.Substring(questionMarkIndex + 1);
            // 手工解析与原正则 (^|&)?(\w+)=([^&]+)(&|$)? 等价，
            // 避免每次调用 new Regex(..., RegexOptions.Compiled) 动态生成 IL 与加载动态程序集
            foreach (var pair in ps.Split('&'))
            {
                var equalIndex = pair.IndexOf('=');
                while (equalIndex >= 0 && equalIndex < pair.Length - 1)
                {
                    // 与原正则一致：key 是紧邻 '=' 左侧的连续 \w+，其前的非单词字符不影响匹配
                    var start = equalIndex - 1;
                    while (start >= 0 && IsWordChar(pair[start]))
                    {
                        start--;
                    }
                    if (start < equalIndex - 1)
                    {
                        nvc.Add(pair.Substring(start + 1, equalIndex - start - 1).ToLower(), pair.Substring(equalIndex + 1));
                        break;
                    }
                    // 当前 '=' 左侧无 \w+（如 "=x=1"），继续向后寻找下一个匹配位置
                    equalIndex = pair.IndexOf('=', equalIndex + 1);
                }
            }
        }

        /// <summary>
        /// 等价于正则表达式中的 \w（\p{L}\p{Nd}\p{Pc}）
        /// </summary>
        private static bool IsWordChar(char c)
        {
            var category = CharUnicodeInfo.GetUnicodeCategory(c);
            return category == UnicodeCategory.UppercaseLetter
                || category == UnicodeCategory.LowercaseLetter
                || category == UnicodeCategory.TitlecaseLetter
                || category == UnicodeCategory.ModifierLetter
                || category == UnicodeCategory.OtherLetter
                || category == UnicodeCategory.DecimalDigitNumber
                || category == UnicodeCategory.ConnectorPunctuation;
        }

        /// <summary>
        /// 系统编号
        /// </summary>
        public string SystemCode => Request.Headers["systemCode"] ?? Request["systemCode"] ?? BaseSystemInfo.SystemCode;

        /// <summary>
        /// 权限编号
        /// </summary>
        public string PermissionCode => Request.Headers["permissionCode"] ?? Request["permissionCode"];

        /// <summary>
        /// 访问接口的用户编号UserId
        /// </summary>
        public string UserId
        {
            get
            {
                if (BaseSystemInfo.JwtEnabled)
                {
                    EnsureJwtResolved();
                    return _jwtValidated ? _jwtUserId.ToString() : string.Empty;
                }
                return Request.Headers["userId"] ?? Request["userId"];
            }
        }

        /// <summary>
        /// 访问接口的应用传来AppId
        /// </summary>
        public string OpenId
        {
            get
            {
                if (BaseSystemInfo.JwtEnabled)
                {
                    EnsureJwtResolved();
                    return _jwtValidated ? _jwtOpenId : string.Empty;
                }
                return Request.Headers["openId"] ?? Request["openId"];
            }
        }

        /// <summary>
        /// 访问接口的应用传来的Header中的Authorization
        /// </summary>
        public string Authorization => Request.Headers["Authorization"] ?? string.Empty;

        /// <summary>
        /// 访问接口的应用传来的Header中Authorization的Jwt
        /// </summary>
        public string Token
        {
            get
            {
                var token = string.Empty;
                var authorization = Authorization;
                const string bearerPrefix = "Bearer ";
                if (!authorization.IsNullOrEmpty() && authorization.Length > bearerPrefix.Length && authorization.StartsWith(bearerPrefix, StringComparison.OrdinalIgnoreCase))
                {
                    token = authorization.Substring(bearerPrefix.Length).Trim();
                }
                return token;
            }

        }

        /// <summary>
        /// 访问接口的应用传来AppId
        /// </summary>
        public string AppId => Request.Headers["appId"] ?? Request["appId"];

        /// <summary>
        /// 访问接口的应用传来AppKey
        /// </summary>
        public string AppKey => Request.Headers["appKey"] ?? Request["appKey"];

        /// <summary>
        /// 访问接口的应用传来AppSecret
        /// </summary>
        public string AppSecret => Request.Headers["appSecret"] ?? Request["appSecret"];

        ///// <summary>
        ///// 获取当前调接口的用户
        ///// 通过接口AppKey和AppSecret获取的用户
        ///// </summary>
        ///// <returns></returns>
        //public BaseUserInfo ApiUserInfo
        //{
        //    get
        //    {
        //        BaseUserInfo userInfo = null;
        //        var userEntity = BaseUserManager.GetEntityByCodeByCache(AppKey);
        //        if (userEntity != null)
        //        {
        //            if (BaseServicesLicenseManager.CheckServiceByCache(userEntity.Id, AppSecret))
        //            {
        //                userInfo = new BaseUserInfo();
        //                userInfo.Id = userEntity.Id;
        //                userInfo.RealName = userEntity.RealName;
        //                userInfo.UserName = userEntity.UserName;
        //                userInfo.IpAddress = Business.WebUtil.GetIpAddress(true);
        //            }
        //        }
        //        return userInfo;
        //    }
        //}

        /// <summary>
        /// 获取userInfo参数传来的的用户
        /// </summary>
        /// <returns></returns>
        //Header不支持中文，请求端如果是C#的Header里先做一个HttpUtility.UrlEncode,js客户端用encodeURI()
        public string UserInfo => Request.Headers["userInfo"] != null ? HttpUtility.UrlDecode(Request.Headers["userInfo"]) : Request["userInfo"];

        /// <summary>
        /// 获取登录用户信息（根据UserId和OpenId）
        /// </summary>
        /// <returns></returns>
        public static BaseUserInfo GetUserInfo()
        {
            var context = Current;
            if (context._userInfoResolved)
            {
                return context._cachedUserInfo;
            }
            var currentUserId = context.UserId;
            var currentOpenId = context.OpenId;

            //BaseUserInfo userInfo = null;
            var userInfo = new BaseUserInfo();
            //优先从UserId和OpenId获取
            if (ValidateUtil.IsInt(currentUserId) && !currentOpenId.IsNullOrEmpty())
            {
                //先看一下当前登录的用户
                if (!BaseSystemInfo.JwtEnabled && WebUtil.UserIsLogon() && WebUtil.GetUserInfo().Id.Equals(currentUserId, StringComparison.OrdinalIgnoreCase) && WebUtil.GetUserInfo().OpenId.Equals(currentOpenId, StringComparison.OrdinalIgnoreCase))
                {
                    userInfo = WebUtil.GetUserInfo();
                }
                else
                {
                    var userManager = new BaseUserManager();

                    if (!BaseSystemInfo.JwtEnabled)
                    {
                        // 老版本程序，要根据OpenId进行登录一下
                        //userInfo = userManager.LogonByOpenId(currentOpenId, Current.SystemCode).UserInfo;
                        var entityUser = userManager.GetEntityByOpenId(currentOpenId);
                        if (entityUser != null)
                        {
                            var entityUserLogon = new BaseUserLogonManager().GetEntityByUserId(currentUserId);
                            if (entityUserLogon != null && entityUserLogon.OpenId.Equals(currentOpenId, StringComparison.OrdinalIgnoreCase))
                            {
                                userInfo = userManager.ConvertToUserInfo(entityUser, entityUserLogon);
                            }
                            else
                            {
                                userInfo = new BaseUserInfo();
                            }
                        }
                    }
                    else
                    {
                        // 使用JWT认证方式，从数据库中读取
                        //TODO 此处如果量大的时候，需要从Redis里获取
                        var entityUser = userManager.GetEntity(currentUserId);
                        if (entityUser != null)
                        {
                            var entityUserLogon = new BaseUserLogonManager().GetEntityByUserId(currentUserId);
                            if (entityUserLogon != null && entityUserLogon.OpenId.Equals(currentOpenId, StringComparison.OrdinalIgnoreCase))
                            {
                                userInfo = userManager.ConvertToUserInfo(entityUser, entityUserLogon);
                            }
                            else
                            {
                                userInfo = new BaseUserInfo();
                            }
                        }
                    }

                    //判断用户Id
                    if (userInfo != null && !currentUserId.Equals(userInfo.Id))
                    {
                        userInfo = new BaseUserInfo();
                    }
                }

            }
            //再从UserInfo字符串尝试转换过来，只有当UserId和OpenId都为空的时候，兼容一些老得程序
            if (!BaseSystemInfo.JwtEnabled && userInfo != null && userInfo.Id.IsNullOrEmpty() && !Current.UserInfo.IsNullOrEmpty() && currentUserId.IsNullOrEmpty() && currentOpenId.IsNullOrEmpty())
            {
                userInfo = BaseUserInfo.Deserialize(Current.UserInfo);
            }
            //最后从服务器的Session和本地Cookie读取，只有当UserId和OpenId及UserInfo都为空的时候，兼容一些老得程序
            if (!BaseSystemInfo.JwtEnabled && userInfo != null && userInfo.Id.IsNullOrEmpty() && Current.UserInfo.IsNullOrEmpty() && currentUserId.IsNullOrEmpty() && currentOpenId.IsNullOrEmpty())
            {
                userInfo = WebUtil.GetUserInfo();
            }
            // 仅缓存有效登录用户；未登录时不缓存，避免同一请求内后续完成登录后读到空对象
            if (userInfo != null && !userInfo.Id.IsNullOrEmpty())
            {
                context._userInfoResolved = true;
                context._cachedUserInfo = userInfo;
            }
            return userInfo;
        }

        #region 业务库连接
        /// <summary>
        /// 业务库连接
        /// </summary>
        public static IDbHelper BusinessDbHelper => DbHelperFactory.Create(BaseSystemInfo.BusinessDbType, BaseSystemInfo.BusinessDbConnection);

        #endregion

        #region 用户中心库连接
        /// <summary>
        /// 用户中心库连接
        /// </summary>
        public static IDbHelper UserCenterDbHelper => DbHelperFactory.Create(BaseSystemInfo.UserCenterDbType, BaseSystemInfo.UserCenterDbConnection);

        #endregion

        #region 用户权限判断

        #region 用户是否拥有某个角色（按编码）
        /// <summary>
        /// 用户是否拥有某个角色（按编码）
        /// </summary>
        /// <param name="roleCode">角色编码</param>
        /// <returns>是否拥有指定角色</returns>
        public static bool IsUserInRole(string roleCode)
        {
            var result = false;
            var userInfo = GetUserInfo();
            if (userInfo != null)
            {
                result = new BaseUserManager(userInfo).IsInRoleByCode(userInfo.Id, roleCode);
            }
            return result;
        }
        #endregion

        #region 用户是否拥有包含指定关键字的角色编码
        /// <summary>
        /// 用户是否拥有包含指定关键字的角色编码
        /// </summary>
        /// <param name="searchKey">关键字</param>
        /// <returns>是否拥有指定关键字的角色</returns>
        public static bool IsUserHasRoleContains(string searchKey)
        {
            var result = false;
            var userInfo = GetUserInfo();
            if (userInfo != null)
            {
                result = new BaseUserManager(userInfo).IsHasRoleCodeContains(userInfo.Id, searchKey);
            }
            return result;
        }
        #endregion

        #region 用户是否拥有以指定关键字开始的角色编码
        /// <summary>
        /// 用户是否拥有以指定关键字开始的角色编码
        /// </summary>
        /// <param name="searchKey">关键字</param>
        /// <returns>是否拥有指定关键字的角色</returns>
        public static bool IsUserHasRoleStartWith(string searchKey)
        {
            var result = false;
            var userInfo = GetUserInfo();
            if (userInfo != null)
            {
                result = new BaseUserManager(userInfo).IsHasRoleCodeStartWith(userInfo.Id, searchKey);
            }
            return result;
        }
        #endregion

        #region 是否有相应的权限

        /// <summary>
        /// 是否有相应的权限
        /// </summary>
        /// <param name="userId"></param>
        /// <param name="permissionCode"></param>
        /// <returns></returns>
        public static bool IsAuthorized(string userId, string permissionCode)
        {
            var userInfo = GetUserInfo();
            var result = false;
            //是超级管理员,就不用继续判断权限了
            if (userInfo.IsAdministrator)
            {
                return true;
            }
            if (!result)
            {
                result = Current.GetUserPermissionListCached(userId).Any(entity => !entity.Code.IsNullOrEmpty() && entity.Code.Equals(permissionCode, StringComparison.OrdinalIgnoreCase));
            }
            return result;
        }

        #endregion

        #region 是否有相应的模块权限

        /// <summary>
        /// 是否有相应的模块权限
        /// </summary>
        /// <param name="moduleUrl"></param>
        /// <param name="userId"></param>
        /// <returns>是否有权限</returns>
        public static bool IsUrlAuthorized(string moduleUrl, string userId = null)
        {
            var result = false;
            var userInfo = GetUserInfo();
            if (userInfo.IsAdministrator)
            {
                return true;
            }
            if (userId.IsNullOrEmpty())
            {
                userId = userInfo.Id;
            }

            result = Current.GetUserPermissionListCached(userId).Any(entity => !entity.NavigateUrl.IsNullOrEmpty() && (entity.NavigateUrl.Equals(moduleUrl, StringComparison.OrdinalIgnoreCase) || moduleUrl.StartsWith(entity.NavigateUrl)));
            return result;
        }
        #endregion

        #region 是否有相应的模块权限
        /// <summary>
        /// 是否有相应的模块权限
        /// </summary>
        /// <param name="moduleCode">模块编号</param>
        /// <param name="userId">判断谁的权限</param>
        /// <returns>是否有权限</returns>
        public static bool IsModuleAuthorized(string moduleCode, string userId = null)
        {
            var result = false;
            var userInfo = GetUserInfo();
            // 默认就当是判断本用户的权限吧，否则这个程序太复杂了
            if (userInfo.IsAdministrator)
            {
                return true;
            }
            if (userId.IsNullOrEmpty())
            {
                userId = userInfo.Id;
            }
            result = Current.GetUserPermissionListCached(userId).Any(entity => !entity.Code.IsNullOrEmpty() && entity.Code.Equals(moduleCode, StringComparison.OrdinalIgnoreCase));

            return result;
        }
        #endregion

        #endregion
    }
}
