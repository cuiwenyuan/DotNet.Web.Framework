//-----------------------------------------------------------------------
// <copyright file="MetadataColumnManager.cs" company="DotNet">
//     Copyright (c) 2026, All rights reserved.
// </copyright>
//-----------------------------------------------------------------------

using System;
using System.Data;
using System.Data.Common;
using System.Collections.Generic;
using System.Linq;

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
                sql.Append(" " + QuoteIdentifier(column.ColumnName));
                if (!column.PropertyName.IsNullOrEmpty())
                {
                    sql.Append(" AS " + QuoteIdentifier(column.PropertyName));
                }
            }
            sql.AppendLine(" FROM " + QuoteIdentifier(entity.TableName));
            // 主键条件：仅对主键列生成等值条件，避免原先把所有列 AND 等于属性名的错误 SQL
            var primaryKey = columns.FirstOrDefault(column => column.IsPrimaryKey == 1)
                             ?? columns.FirstOrDefault(column => column.ColumnName.Equals("Id", StringComparison.OrdinalIgnoreCase));
            if (primaryKey != null)
            {
                sql.AppendLine(" WHERE ");
                sql.Append(" " + QuoteIdentifier(primaryKey.ColumnName) + " = @Id");
            }
            return sql.Return();
        }

        /// <summary>
        /// SQL 标识符转义（用 [] 包裹并转义内部的 ]）
        /// </summary>
        private static string QuoteIdentifier(string identifier)
        {
            return "[" + (identifier ?? string.Empty).Replace("]", "]]") + "]";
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
            var columns = GetDataTableByPage(string.Empty, string.Empty, UserInfo.Id, string.Empty, string.Empty, string.Empty, out var recordCount, 1, 9999, showDeleted: false, showDisabled: false, tableId: tableId).ToList<MetadataColumnEntity>();
            var className = GetEntityClassName(entity.TableName);
            var code = PoolUtil.StringBuilder.Get();
            code.AppendLine("using System;");
            code.AppendLine();
            code.AppendLine("namespace DotNet.Model");
            code.AppendLine("{");
            code.AppendLine("    /// <summary>");
            code.AppendLine("    /// " + EscapeXmlComment(entity.TableDescription));
            if (!entity.TableChineseDescription.IsNullOrEmpty())
            {
                code.AppendLine("    /// " + EscapeXmlComment(entity.TableChineseDescription));
            }
            code.AppendLine("    /// </summary>");
            code.AppendLine("    public class " + className);
            code.AppendLine("    {");
            foreach (var column in columns)
            {
                var propertyName = column.PropertyName.IsNullOrEmpty() ? column.ColumnName : column.PropertyName;
                propertyName = ToCSharpIdentifier(propertyName);
                var description = column.ColumnDescription.IsNullOrEmpty() ? column.PropertyDescription : column.ColumnDescription;
                code.AppendLine("        /// <summary>");
                code.AppendLine("        /// " + EscapeXmlComment(description));
                code.AppendLine("        /// </summary>");
                code.AppendLine("        public " + GetCSharpType(column.DataType, column.AllowNull) + " " + propertyName + " { get; set; }");
            }
            code.AppendLine("    }");
            code.AppendLine("}");
            return code.Return();
        }

        private static string GetEntityClassName(string tableName)
        {
            var name = ToCSharpIdentifier(tableName);
            if (name.IsNullOrEmpty())
            {
                name = "Table";
            }
            return name + "Entity";
        }

        /// <summary>
        /// 将数据库标识符转换为合法的 C# 标识符
        /// </summary>
        private static string ToCSharpIdentifier(string name)
        {
            if (string.IsNullOrWhiteSpace(name))
            {
                return string.Empty;
            }
            var sb = PoolUtil.StringBuilder.Get();
            var value = name.Trim();
            for (var i = 0; i < value.Length; i++)
            {
                var ch = value[i];
                if (char.IsLetterOrDigit(ch) || ch == '_')
                {
                    sb.Append(i == 0 && char.IsDigit(ch) ? "_" + ch : ch.ToString());
                }
            }
            return sb.Return();
        }

        private static string EscapeXmlComment(string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return string.Empty;
            }
            return value.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;").Replace("\r", " ").Replace("\n", " ");
        }

        private static string GetCSharpType(string dataType, int allowNull)
        {
            var type = (dataType ?? string.Empty).ToLowerInvariant();
            string result;
            var isValueType = true;
            if (type.Contains("bigint"))
            {
                result = "long";
            }
            else if (type.Contains("int") || type.Contains("smallint") || type.Contains("tinyint"))
            {
                result = "int";
            }
            else if (type.Contains("decimal") || type.Contains("numeric") || type.Contains("money"))
            {
                result = "decimal";
            }
            else if (type.Contains("float") || type.Contains("real"))
            {
                result = "double";
            }
            else if (type.Contains("bit") || type.Contains("bool"))
            {
                result = "bool";
            }
            else if (type.Contains("date") || type.Contains("time"))
            {
                result = "DateTime";
            }
            else if (type.Contains("uniqueidentifier"))
            {
                result = "Guid";
            }
            else if (type.Contains("binary") || type.Contains("image") || type.Contains("rowversion"))
            {
                result = "byte[]";
                isValueType = false;
            }
            else
            {
                result = "string";
                isValueType = false;
            }
            if (allowNull == 1 && isValueType)
            {
                result += "?";
            }
            return result;
        }
        #endregion
    }
}

