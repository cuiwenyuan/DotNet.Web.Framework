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
    using System.Web.UI.WebControls;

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
        #region 高级查询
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
        public DataTable GetDataTableByPage(string companyId, string departmentId, string userId, string startTime, string endTime, string searchKey, out int recordCount, int pageNo = 1, int pageSize = 20, string sortExpression = MetadataColumnEntity.FieldCreateTime, string sortDirection = "DESC", bool showDisabled = true, bool showDeleted = true, string tableId = null)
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
                //sb.Append(" AND " + MetadataColumnEntity.FieldCompanyId + " = " + companyId);
            }
            // 只有管理员才能看到所有的
            //if (!(UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled))
            //{
            //sb.Append(" AND (" + MetadataColumnEntity.FieldUserCompanyId + " = 0 OR " + MetadataColumnEntity.FieldUserCompanyId + " = " + UserInfo.CompanyId + ")");
            //}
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
            if (ValidateUtil.IsInt(tableId))
            {
                sb.Append(" AND " + MetadataColumnEntity.FieldTableId + " = " + tableId);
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

        #region 生成SELECT的SQL

        public string GenerateSelectSql(string tableId)
        {
            var entity = new MetadataTableManager(UserInfo).GetEntity(tableId);
            if (entity == null)
            {
                return string.Empty;
            }
            var sql = PoolUtil.StringBuilder.Get();
            var columns = GetDataTableByPage(string.Empty, string.Empty, UserInfo.Id, string.Empty, string.Empty, string.Empty, out var recordCount, 1, 9999, showDeleted: false, showDisabled: false, tableId: tableId).ToList<MetadataColumnEntity>();
            sql.AppendLine("SELECT ");
            var isFirst = true;
            foreach (var column in columns)
            {
                if (isFirst)
                {
                    isFirst = false;
                }
                else
                {
                    sql.AppendLine(",");
                }
                if (column.PropertyName.IsNullOrEmpty())
                {
                    sql.Append(" " + column.ColumnName);
                }
                else
                {
                    sql.Append(" " + column.ColumnName + " AS " + column.ColumnName + "");
                }
            }
            sql.AppendLine(" FROM " + entity.TableName);
            sql.AppendLine(" WHERE ");
            isFirst = true;
            foreach (var column in columns)
            {
                if (isFirst)
                {
                    isFirst = false;
                }
                else
                {
                    sql.AppendLine(" AND");
                }
                sql.Append(" " + column.ColumnName + " = '" + column.PropertyName + "'");
            }
            return sql.Return();
        }
        #endregion

        #region 生成Entity实体类

        public string GenerateEntity(string tableId)
        {
            var entity = new MetadataTableManager(UserInfo).GetEntity(tableId);
            if (entity == null)
            {
                return string.Empty;
            }
            var sql = PoolUtil.StringBuilder.Get();
            var columns = GetDataTableByPage(string.Empty, string.Empty, UserInfo.Id, string.Empty, string.Empty, string.Empty, out var recordCount, 1, 9999, showDeleted: false, showDisabled: false, tableId: tableId).ToList<MetadataColumnEntity>();
            sql.AppendLine("SELECT ");
            var isFirst = true;
            foreach (var column in columns)
            {
                if (isFirst)
                {
                    isFirst = false;
                }
                else
                {
                    sql.AppendLine(",");
                }
                if (column.PropertyName.IsNullOrEmpty())
                {
                    sql.Append(" " + column.ColumnName);
                }
                else
                {
                    sql.Append(" " + column.ColumnName + " AS " + column.ColumnName + "");
                }
            }
            sql.AppendLine(" FROM " + entity.TableName);
            sql.AppendLine(" WHERE ");
            isFirst = true;
            foreach (var column in columns)
            {
                if (isFirst)
                {
                    isFirst = false;
                }
                else
                {
                    sql.AppendLine(" AND");
                }
                sql.Append(" " + column.ColumnName + " = '" + column.PropertyName + "'");
            }
            return sql.Return();
        }
        #endregion
    }
}

