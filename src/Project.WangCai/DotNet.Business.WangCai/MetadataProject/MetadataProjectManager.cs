//-----------------------------------------------------------------------
// <copyright file="MetadataProjectManager.cs" company="DotNet">
//     Copyright (c) 2026, All rights reserved.
// </copyright>
//-----------------------------------------------------------------------

using System;
using System.Data;
using System.Data.Common;
using System.Collections.Generic;

namespace DotNet.Business
{
    using Model;
    using Business;
    using Util;

    /// <summary>
    /// MetadataProjectManager
    /// 元数据项目管理层
    /// 
    /// 修改记录
    /// 
    ///	2021-12-07 版本：1.0 Troy.Cui 创建文件。
    ///		
    /// <author>
    ///	<name>Troy.Cui</name>
    ///	<date>2021-12-07</date>
    /// </author> 
    /// </summary>
    public partial class MetadataProjectManager : BaseManager
    {
        #region public override DataTable GetDataTableByPage(string companyId, string departmentId, string userId, string startTime, string endTime, string searchKey, out int recordCount, int pageNo = 1, int pageSize = 20, string sortExpression = MetadataProjectEntity.FieldCreateTime, string sortDirection = "DESC", bool showDisabled = false, bool showDeleted = false)
        /// <summary>
        /// 按条件分页查询(带记录状态Enabled和删除状态Deleted)
        /// </summary>
        /// <param name="companyId">查看公司主键</param>
        /// <param name="departmentId">查看部门主键</param>
        /// <param name="userId">查看用户主键</param>
        /// <param name="startTime">创建开始时间</param>
        /// <param name="endTime">创建结束时间</param>
        /// <param name="searchKey">查询关键字</param>
        /// <param name="recordCount">记录数</param>
        /// <param name="pageNo">当前页</param>
        /// <param name="pageSize">每页显示</param>
        /// <param name="sortExpression">排序字段</param>
        /// <param name="sortDirection">排序方向</param>
        /// <param name="showDisabled">是否显示无效记录</param>
        /// <param name="showDeleted">是否显示已删除记录</param>
        /// <returns>数据表</returns>
        public override DataTable GetDataTableByPage(string companyId, string departmentId, string userId, string startTime, string endTime, string searchKey, out int recordCount, int pageNo = 1, int pageSize = 20, string sortExpression = MetadataProjectEntity.FieldCreateTime, string sortDirection = "DESC", bool showDisabled = true, bool showDeleted = true)
        {
            var sb = PoolUtil.StringBuilder.Get().Append(" 1 = 1");
            //是否显示无效记录
            if (!showDisabled)
            {
                sb.Append(" AND " + MetadataProjectEntity.FieldEnabled + " = 1");
            }
            //是否显示已删除记录
            if (!showDeleted)
            {
                sb.Append(" AND " + MetadataProjectEntity.FieldDeleted + " = 0");
            }

            if (ValidateUtil.IsInt(companyId))
            {
                //sb.Append(" AND " + MetadataProjectEntity.FieldCompanyId + " = " + companyId);
            }
            // 只有管理员才能看到所有的
            if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            {
                sb.Append(" AND (" + MetadataProjectEntity.FieldUserCompanyId + " = 0 OR " + MetadataProjectEntity.FieldUserCompanyId + " = " + UserInfo.CompanyId + ")");
            }
            if (ValidateUtil.IsInt(departmentId))
            {
                //sb.Append(" AND " + MetadataProjectEntity.FieldDepartmentId + " = " + departmentId);
            }
            if (ValidateUtil.IsInt(userId))
            {
                //sb.Append(" AND " + MetadataProjectEntity.FieldUserId + " = " + userId);
            }
            //创建时间
            if (ValidateUtil.IsDateTime(startTime))
            {
                sb.Append(" AND " + MetadataProjectEntity.FieldCreateTime + " >= " + dbHelper.ToDbTime(startTime));
            }
            if (ValidateUtil.IsDateTime(endTime))
            {
                sb.Append(" AND " + MetadataProjectEntity.FieldCreateTime + " <= " + dbHelper.ToDbTime(endTime.ToDateTime().Date.AddDays(1).AddMilliseconds(-1)));
            }
            if (!searchKey.IsNullOrEmpty())
            {
                searchKey = StringUtil.GetLikeSearchKey(dbHelper.SqlSafe(searchKey));
                sb.Append(" AND (" + MetadataProjectEntity.FieldProjectName + " LIKE N'%" + searchKey + "%' OR " + MetadataProjectEntity.FieldProjectDescription + " LIKE N'%" + searchKey + "%')");
            }
            sb.Replace(" 1 = 1 AND ", " ");
            return GetDataTableByPage(out recordCount, pageNo, pageSize, sortExpression, sortDirection, CurrentTableName, sb.Return());
        }
        #endregion

        #region SetDeleted删除（自己公司的数据）

        /// <summary>
        /// 删除（自己公司的数据）
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int SetDeleted(string id, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            var entity = GetEntity(id);
            if (entity != null)
            {
                if (entity.Deleted == 1)
                {
                    errorMessage = @"数据已被删除，无需再次删除";
                }
                else if (entity.UserCompanyId == 0)
                {
                    errorMessage = "系统数据无权操作";
                }
                //检查是否为自己公司的数据
                else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                {
                    var deleted = base.SetDeleted(id, true, true);
                    if (deleted > 0)
                    {
                        ClearDataTableCache();
                    }
                    return deleted;
                }
                else
                {
                    errorMessage = "非本公司数据无权操作";
                }
            }
            return result;
        }

        /// <summary>
        /// 批量删除（自己公司的数据）
        /// </summary>
        /// <param name="ids">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int SetDeleted(string[] ids, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            foreach (var id in ids)
            {
                var entity = GetEntity(id);
                if (entity != null)
                {
                    if (entity.Deleted == 1)
                    {
                        errorMessage = @"数据已被删除，无需再次删除";
                    }
                    else if (entity.UserCompanyId == 0)
                    {
                        errorMessage = @"系统数据无权操作";
                    }
                    //检查是否为自己公司的数据
                    else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                    {
                        result += base.SetDeleted(id, true, true);
                    }
                    else
                    {
                        errorMessage = @"非本公司数据无权操作";
                    }
                }
            }
            if (result > 0)
            {
                ClearDataTableCache();
            }
            return result;
        }
        #endregion

        #region UndoSetDeleted撤销删除（自己公司的数据）

        /// <summary>
        /// 撤销删除（自己公司的数据）
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int UndoSetDeleted(string id, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            var entity = GetEntity(id);
            if (entity != null)
            {
                if (entity.Deleted == 0)
                {
                    errorMessage = @"数据未被删除，无需撤销";
                }
                else if (entity.UserCompanyId == 0)
                {
                    errorMessage = @"系统数据无权操作";
                }
                //检查是否为自己公司的数据
                else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                {
                    var resultValue = base.UndoSetDeleted(id, true, true);
                    if (resultValue > 0)
                    {
                        ClearDataTableCache();
                    }
                    return resultValue;
                }
                else
                {
                    errorMessage = @"非本公司数据无权操作";
                }
            }
            return result;
        }

        /// <summary>
        /// 批量撤销删除（自己公司的数据）
        /// </summary>
        /// <param name="ids">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int UndoSetDeleted(string[] ids, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            foreach (var id in ids)
            {
                var entity = GetEntity(id);
                if (entity != null)
                {
                    if (entity.Deleted == 0)
                    {
                        errorMessage = @"数据未被删除，无需撤销";
                    }
                    else if (entity.UserCompanyId == 0)
                    {
                        errorMessage = @"系统数据无权操作";
                    }
                    //检查是否为自己公司的数据
                    else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                    {
                        result += base.UndoSetDeleted(id, true, true);
                    }
                    else
                    {
                        errorMessage = @"非本公司数据无权操作";
                    }
                }
            }
            if (result > 0)
            {
                ClearDataTableCache();
            }
            return result;
        }
        #endregion


        #region SetEnabled启用（自己公司的数据）

        /// <summary>
        /// 启用（自己公司的数据）
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int SetEnabled(string id, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            var entity = GetEntity(id);
            if (entity != null)
            {
                if (entity.Enabled == 1)
                {
                    errorMessage = @"数据已启用，无需再次启用";
                }
                else if (entity.UserCompanyId == 0)
                {
                    errorMessage = "系统数据无权操作";
                }
                //检查是否为自己公司的数据
                else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                {
                    var enabled = base.SetEnabled(id, recordUser: true);
                    if (enabled > 0)
                    {
                        ClearDataTableCache();
                    }
                    return enabled;
                }
                else
                {
                    errorMessage = "非本公司数据无权操作";
                }
            }
            return result;
        }

        /// <summary>
        /// 批量启用（自己公司的数据）
        /// </summary>
        /// <param name="ids">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int SetEnabled(string[] ids, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            foreach (var id in ids)
            {
                var entity = GetEntity(id);
                if (entity != null)
                {
                    if (entity.Enabled == 1)
                    {
                        errorMessage = @"数据已启用，无需再次启用";
                    }
                    else if (entity.UserCompanyId == 0)
                    {
                        errorMessage = @"系统数据无权操作";
                    }
                    //检查是否为自己公司的数据
                    else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                    {
                        result += base.SetEnabled(id, recordUser: true);
                    }
                    else
                    {
                        errorMessage = @"非本公司数据无权操作";
                    }
                }
            }
            if (result > 0)
            {
                ClearDataTableCache();
            }
            return result;
        }
        #endregion

        #region SetDisabled禁用（自己公司的数据）

        /// <summary>
        /// 禁用（自己公司的数据）
        /// </summary>
        /// <param name="id">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int SetDisabled(string id, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            var entity = GetEntity(id);
            if (entity != null)
            {
                if (entity.Enabled == 0)
                {
                    errorMessage = @"数据已禁用，无需再次禁用";
                }
                else if (entity.UserCompanyId == 0)
                {
                    errorMessage = @"系统数据无权操作";
                }
                //检查是否为自己公司的数据
                else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                {
                    var disabled = base.SetDisabled(id, recordUser: true);
                    if (disabled > 0)
                    {
                        ClearDataTableCache();
                    }
                    return disabled;
                }
                else
                {
                    errorMessage = @"非本公司数据无权操作";
                }
            }
            return result;
        }

        /// <summary>
        /// 批量禁用（自己公司的数据）
        /// </summary>
        /// <param name="ids">编号</param>
        /// <param name="errorMessage">报错信息</param>
        /// <returns></returns>
        public int SetDisabled(string[] ids, out string errorMessage)
        {
            var result = 0;
            errorMessage = string.Empty;
            foreach (var id in ids)
            {
                var entity = GetEntity(id);
                if (entity != null)
                {
                    if (entity.Enabled == 0)
                    {
                        errorMessage = @"数据已禁用，无需再次禁用";
                    }
                    else if (entity.UserCompanyId == 0)
                    {
                        errorMessage = @"系统数据无权操作";
                    }
                    //检查是否为自己公司的数据
                    else if (UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled || entity.UserCompanyId.ToString().Equals(UserInfo.CompanyId))
                    {
                        result += base.SetDisabled(id, recordUser: true);
                    }
                    else
                    {
                        errorMessage = @"非本公司数据无权操作";
                    }
                }
            }
            if (result > 0)
            {
                ClearDataTableCache();
            }
            return result;
        }
        #endregion

        #region 下拉菜单

        /// <summary>
        /// 下拉缓存版本键：写操作切换版本号，让所有用户、所有公司（含公共数据）的旧缓存键整体失效
        /// </summary>
        private string GetDataTableCacheVersionKey()
        {
            return "DtVersion." + CurrentTableName;
        }

        /// <summary>
        /// 获取下拉菜单缓存 key 前缀（包含当前表名、版本号、租户公司Id与当前用户公司Id，避免跨租户串数据）
        /// </summary>
        private string GetDataTableCacheKeyPrefix()
        {
            var companyId = BaseSystemInfo.CustomerCompanyId.IsNullOrEmpty() ? UserInfo.CompanyId : BaseSystemInfo.CustomerCompanyId;
            var version = CacheUtil.Get<string>(GetDataTableCacheVersionKey(), false);
            if (version.IsNullOrEmpty())
            {
                // 首次访问或版本键已过期：生成新版本号（并发下各自生成其一，最终一致，最坏多查一次库）
                version = DateTime.UtcNow.Ticks.ToString();
                CacheUtil.Set<string>(GetDataTableCacheVersionKey(), version, TimeSpan.FromDays(30), false);
            }
            return "Dt." + CurrentTableName + "." + version + "." + companyId + "." + UserInfo.CompanyId + ".";
        }

        /// <summary>
        /// 清除下拉缓存（写操作成功后调用，切换版本号使旧键整体失效，无需枚举缓存键，且不会漏掉其它用户/公司/公共数据的缓存）
        /// </summary>
        public void ClearDataTableCache()
        {
            CacheUtil.Set<string>(GetDataTableCacheVersionKey(), DateTime.UtcNow.Ticks.ToString(), TimeSpan.FromDays(30), false);
        }

        /// <summary>
        /// 下拉菜单
        /// </summary>
        /// <param name="myCompanyOnly">仅本公司</param>
        /// <returns>数据表</returns>
        public DataTable GetDataTable(bool myCompanyOnly = true)
        {
            var sb = PoolUtil.StringBuilder.Get();
            if (myCompanyOnly)
            {
                sb.Append("(" + MetadataProjectEntity.FieldUserCompanyId + " = 0 OR " + MetadataProjectEntity.FieldUserCompanyId + " = " + UserInfo.CompanyId + ")");
            }
            //return GetDataTable(sb.Return(), null, new KeyValuePair<string, object>(MetadataProjectEntity.FieldEnabled, 1), new KeyValuePair<string, object>(MetadataProjectEntity.FieldDeleted, 0));
            var cacheKey = GetDataTableCacheKeyPrefix() + (myCompanyOnly ? "1" : "0");
            var cacheTime = TimeSpan.FromMilliseconds(86400000);
            return CacheUtil.Cache<DataTable>(cacheKey, () => GetDataTable(sb.Return(), null, new KeyValuePair<string, object>(MetadataProjectEntity.FieldEnabled, 1), new KeyValuePair<string, object>(MetadataProjectEntity.FieldDeleted, 0)), true, false, cacheTime);
        }

        #endregion
    }
}

