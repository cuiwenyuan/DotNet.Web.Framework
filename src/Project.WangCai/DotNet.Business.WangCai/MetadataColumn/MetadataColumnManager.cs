//-----------------------------------------------------------------------
// <copyright file="MetadataColumnManager.cs" company="DotNet">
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
    /// MetadataColumnManager
    /// 元数据字段管理层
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
    public partial class MetadataColumnManager : BaseManager
    {
        #region public override DataTable GetDataTableByPage(string companyId, string departmentId, string userId, string startTime, string endTime, string searchKey, out int recordCount, int pageNo = 1, int pageSize = 20, string sortExpression = MetadataColumnEntity.FieldCreateTime, string sortDirection = "DESC", bool showDisabled = false, bool showDeleted = false)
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
        public override DataTable GetDataTableByPage(string companyId, string departmentId, string userId, string startTime, string endTime, string searchKey, out int recordCount, int pageNo = 1, int pageSize = 20, string sortExpression = MetadataColumnEntity.FieldCreateTime, string sortDirection = "DESC", bool showDisabled = true, bool showDeleted = true)
        {
            var sb = PoolUtil.StringBuilder.Get().Append(" 1 = 1");
            //是否显示无效记录
            if (!showDisabled)
            {
                sb.Append(" AND " + MetadataColumnEntity.FieldEnabled + " = 1");
            }
            //是否显示已删除记录
            if (!showDeleted)
            {
                sb.Append(" AND " + MetadataColumnEntity.FieldDeleted + " = 0");
            }

            if (ValidateUtil.IsInt(companyId))
            {
                sb.Append(" AND " + MetadataColumnEntity.FieldTableId + " IN (SELECT " + BaseEntity.FieldId + " FROM " + MetadataTableEntity.CurrentTableName + " WHERE " + MetadataTableEntity.FieldProjectId + " IN (SELECT " + BaseEntity.FieldId + " FROM " + MetadataProjectEntity.CurrentTableName + " WHERE " + MetadataProjectEntity.FieldUserCompanyId + " = " + companyId.ToInt() + "))");
            }
            // 非超级管理员只能看到公共或本公司的项目下挂的记录
            if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            {
                sb.Append(" AND " + GetCompanyScopeSql());
            }
            if (ValidateUtil.IsInt(departmentId))
            {
                //sb.Append(" AND " + MetadataColumnEntity.FieldDepartmentId + " = " + departmentId);
            }
            if (ValidateUtil.IsInt(userId))
            {
                //sb.Append(" AND " + MetadataColumnEntity.FieldUserId + " = " + userId);
            }
            //创建时间
            if (ValidateUtil.IsDateTime(startTime))
            {
                sb.Append(" AND " + MetadataColumnEntity.FieldCreateTime + " >= " + dbHelper.ToDbTime(startTime));
            }
            if (ValidateUtil.IsDateTime(endTime))
            {
                sb.Append(" AND " + MetadataColumnEntity.FieldCreateTime + " <= " + dbHelper.ToDbTime(endTime.ToDateTime().Date.AddDays(1).AddMilliseconds(-1)));
            }
            if (!searchKey.IsNullOrEmpty())
            {
                searchKey = StringUtil.GetLikeSearchKey(dbHelper.SqlSafe(searchKey));
                sb.Append(" AND (" + MetadataColumnEntity.FieldColumnName + " LIKE N'%" + searchKey + "%' OR " + MetadataColumnEntity.FieldColumnDescription + " LIKE N'%" + searchKey + "%')");
            }
            sb.Replace(" 1 = 1 AND ", " ");
            return GetDataTableByPage(out recordCount, pageNo, pageSize, sortExpression, sortDirection, CurrentTableName, sb.Return());
        }
        #endregion

        #region 下拉菜单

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
                sb.Append("(" + GetCompanyScopeSql() + ")");
            }
            var cacheKey = GetDataTableCacheKeyPrefix() + (myCompanyOnly ? "1" : "0");
            var cacheTime = TimeSpan.FromMilliseconds(86400000);
            return CacheUtil.Cache<DataTable>(cacheKey, () => GetDataTable(sb.Return(), null, new KeyValuePair<string, object>(MetadataColumnEntity.FieldEnabled, 1), new KeyValuePair<string, object>(MetadataColumnEntity.FieldDeleted, 0)), true, false, cacheTime);
        }

        /// <summary>
        /// 通过所属项目关联的公司字段过滤（子表本身无 CompanyId 列）
        /// </summary>
        private string GetCompanyScopeSql()
        {
            return MetadataColumnEntity.FieldTableId + " IN (SELECT " + BaseEntity.FieldId + " FROM " + MetadataTableEntity.CurrentTableName + " WHERE " + MetadataTableEntity.FieldProjectId + " IN (SELECT " + BaseEntity.FieldId + " FROM " + MetadataProjectEntity.CurrentTableName + " WHERE (" + MetadataProjectEntity.FieldUserCompanyId + " = 0 OR " + MetadataProjectEntity.FieldUserCompanyId + " = " + UserInfo.CompanyId.ToInt() + ") AND " + MetadataProjectEntity.FieldDeleted + " = 0))";
        }

        /// <summary>
        /// 下拉缓存版本键：写操作切换版本号，让所有用户、所有公司（含公共数据）的旧缓存键整体失效
        /// </summary>
        private string GetDataTableCacheVersionKey()
        {
            return "DtVersion." + CurrentTableName;
        }

        /// <summary>
        /// 下拉缓存 key 前缀，包含当前表名、版本号、租户公司Id与当前用户公司Id，避免跨公司缓存串数据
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

        #region 写操作后清理下拉缓存
        public new string AddEntity(MetadataColumnEntity entity)
        {
            var result = base.AddEntity(entity);
            if (!result.IsNullOrEmpty() && result != "0") ClearDataTableCache();
            return result;
        }

        public new int UpdateEntity(MetadataColumnEntity entity)
        {
            var result = base.UpdateEntity(entity);
            if (result > 0) ClearDataTableCache();
            return result;
        }

        public new int SetDeleted(string[] ids, bool flag1, bool flag2)
        {
            var result = base.SetDeleted(ids, flag1, flag2);
            if (result > 0) ClearDataTableCache();
            return result;
        }

        public new int UndoSetDeleted(string[] ids, bool flag1, bool flag2)
        {
            var result = base.UndoSetDeleted(ids, flag1, flag2);
            if (result > 0) ClearDataTableCache();
            return result;
        }

        public new int SetEnabled(string[] ids, bool flag1, bool flag2)
        {
            var result = base.SetEnabled(ids, flag1, flag2);
            if (result > 0) ClearDataTableCache();
            return result;
        }

        public new int SetDisabled(string[] ids, bool flag1)
        {
            var result = base.SetDisabled(ids, flag1);
            if (result > 0) ClearDataTableCache();
            return result;
        }
        #endregion

        #endregion
    }
}

