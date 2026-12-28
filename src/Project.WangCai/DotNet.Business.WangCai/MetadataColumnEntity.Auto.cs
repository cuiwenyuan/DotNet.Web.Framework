//-----------------------------------------------------------------------
// <copyright file="MetadataColumnEntity.Auto.cs" company="DotNet">
//     Copyright (c) 2026, All rights reserved.
// </copyright>
//-----------------------------------------------------------------------

using System;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations.Schema;

namespace DotNet.Business
{
    using Model;
    using Business;
    using Util;

    /// <summary>
    /// MetadataColumnEntity
    /// 元数据字段
    /// 
    /// 修改记录
    /// 
    /// 2025-07-23 版本：1.0 Troy.Cui 创建文件。
    /// 
    /// <author>
    ///     <name>Troy.Cui</name>
    ///     <date>2025-07-23</date>
    /// </author>
    /// </summary>
    [Table(CurrentTableName)]
    public partial class MetadataColumnEntity : BaseEntity
    {
        /// <summary>
        /// 表编号
        /// </summary>
        [FieldDescription("表编号")]
        [Description("表编号")]
        [Column(FieldTableId)]
        public int TableId { get; set; } = 0;

        /// <summary>
        /// 表名
        /// </summary>
        [FieldDescription("表名")]
        [Description("表名")]
        [Column(FieldTableName)]
        public string TableName { get; set; } = string.Empty;

        /// <summary>
        /// 字段/列名
        /// </summary>
        [FieldDescription("字段/列名")]
        [Description("字段/列名")]
        [Column(FieldColumnName)]
        public string ColumnName { get; set; } = string.Empty;

        /// <summary>
        /// 字段/列描述
        /// </summary>
        [FieldDescription("字段/列描述")]
        [Description("字段/列描述")]
        [Column(FieldColumnDescription)]
        public string ColumnDescription { get; set; } = string.Empty;

        /// <summary>
        /// 属性名
        /// </summary>
        [FieldDescription("属性名")]
        [Description("属性名")]
        [Column(FieldPropertyName)]
        public string PropertyName { get; set; } = string.Empty;

        /// <summary>
        /// 属性描述
        /// </summary>
        [FieldDescription("属性描述")]
        [Description("属性描述")]
        [Column(FieldPropertyDescription)]
        public string PropertyDescription { get; set; } = string.Empty;

        /// <summary>
        /// 标签文本
        /// </summary>
        [FieldDescription("标签文本")]
        [Description("标签文本")]
        [Column(FieldLabelName)]
        public string LabelName { get; set; } = string.Empty;

        /// <summary>
        /// 标签中文文本
        /// </summary>
        [FieldDescription("标签中文文本")]
        [Description("标签中文文本")]
        [Column(FieldLabelChineseName)]
        public string LabelChineseName { get; set; } = string.Empty;

        /// <summary>
        /// 数据域类型
        /// </summary>
        [FieldDescription("数据域类型")]
        [Description("数据域类型")]
        [Column(FieldDomainType)]
        public string DomainType { get; set; } = string.Empty;

        /// <summary>
        /// 数据类型
        /// </summary>
        [FieldDescription("数据类型")]
        [Description("数据类型")]
        [Column(FieldDataType)]
        public string DataType { get; set; } = string.Empty;

        /// <summary>
        /// 主键
        /// </summary>
        [FieldDescription("主键")]
        [Description("主键")]
        [Column(FieldIsPrimaryKey)]
        public int IsPrimaryKey { get; set; } = 0;

        /// <summary>
        /// 自增
        /// </summary>
        [FieldDescription("自增")]
        [Description("自增")]
        [Column(FieldIsIdentity)]
        public int IsIdentity { get; set; } = 0;

        /// <summary>
        /// 允许为空
        /// </summary>
        [FieldDescription("允许为空")]
        [Description("允许为空")]
        [Column(FieldAllowNull)]
        public int AllowNull { get; set; } = 1;

        /// <summary>
        /// 长度
        /// </summary>
        [FieldDescription("长度")]
        [Description("长度")]
        [Column(FieldLength)]
        public int? Length { get; set; } = null;

        /// <summary>
        /// 精度
        /// </summary>
        [FieldDescription("精度")]
        [Description("精度")]
        [Column(FieldPrecision)]
        public int? Precision { get; set; } = null;

        /// <summary>
        /// 刻度
        /// </summary>
        [FieldDescription("刻度")]
        [Description("刻度")]
        [Column(FieldScale)]
        public int? Scale { get; set; } = null;

        /// <summary>
        /// 默认值
        /// </summary>
        [FieldDescription("默认值")]
        [Description("默认值")]
        [Column(FieldDefaultValue)]
        public string DefaultValue { get; set; } = string.Empty;

        /// <summary>
        /// 前端输入类型
        /// </summary>
        [FieldDescription("前端输入类型")]
        [Description("前端输入类型")]
        [Column(FieldInputType)]
        public string InputType { get; set; } = string.Empty;

        /// <summary>
        /// 索引
        /// </summary>
        [FieldDescription("索引")]
        [Description("索引")]
        [Column(FieldIsIndexed)]
        public int IsIndexed { get; set; } = 0;

        /// <summary>
        /// 索引类型
        /// </summary>
        [FieldDescription("索引类型")]
        [Description("索引类型")]
        [Column(FieldIndexType)]
        public string IndexType { get; set; } = string.Empty;

        /// <summary>
        /// 备注
        /// </summary>
        [FieldDescription("备注")]
        [Description("备注")]
        [Column(FieldDescription)]
        public string Description { get; set; } = string.Empty;

        /// <summary>
        /// 从数据行读取
        /// </summary>
        /// <param name="dr">数据行</param>
        protected override BaseEntity GetFrom(IDataRow dr)
        {
            GetFromExtend(dr);
            GetBase(dr);
            if (dr.ContainsColumn(FieldTableId))
            {
                TableId = BaseUtil.ConvertToInt(dr[FieldTableId]);
            }
            if (dr.ContainsColumn(FieldTableName))
            {
                TableName = BaseUtil.ConvertToString(dr[FieldTableName]);
            }
            if (dr.ContainsColumn(FieldColumnName))
            {
                ColumnName = BaseUtil.ConvertToString(dr[FieldColumnName]);
            }
            if (dr.ContainsColumn(FieldColumnDescription))
            {
                ColumnDescription = BaseUtil.ConvertToString(dr[FieldColumnDescription]);
            }
            if (dr.ContainsColumn(FieldPropertyName))
            {
                PropertyName = BaseUtil.ConvertToString(dr[FieldPropertyName]);
            }
            if (dr.ContainsColumn(FieldPropertyDescription))
            {
                PropertyDescription = BaseUtil.ConvertToString(dr[FieldPropertyDescription]);
            }
            if (dr.ContainsColumn(FieldLabelName))
            {
                LabelName = BaseUtil.ConvertToString(dr[FieldLabelName]);
            }
            if (dr.ContainsColumn(FieldLabelChineseName))
            {
                LabelChineseName = BaseUtil.ConvertToString(dr[FieldLabelChineseName]);
            }
            if (dr.ContainsColumn(FieldDomainType))
            {
                DomainType = BaseUtil.ConvertToString(dr[FieldDomainType]);
            }
            if (dr.ContainsColumn(FieldDataType))
            {
                DataType = BaseUtil.ConvertToString(dr[FieldDataType]);
            }
            if (dr.ContainsColumn(FieldIsPrimaryKey))
            {
                IsPrimaryKey = BaseUtil.ConvertToInt(dr[FieldIsPrimaryKey]);
            }
            if (dr.ContainsColumn(FieldIsIdentity))
            {
                IsIdentity = BaseUtil.ConvertToInt(dr[FieldIsIdentity]);
            }
            if (dr.ContainsColumn(FieldAllowNull))
            {
                AllowNull = BaseUtil.ConvertToInt(dr[FieldAllowNull]);
            }
            if (dr.ContainsColumn(FieldLength))
            {
                Length = BaseUtil.ConvertToNullableInt(dr[FieldLength]);
            }
            if (dr.ContainsColumn(FieldPrecision))
            {
                Precision = BaseUtil.ConvertToNullableInt(dr[FieldPrecision]);
            }
            if (dr.ContainsColumn(FieldScale))
            {
                Scale = BaseUtil.ConvertToNullableInt(dr[FieldScale]);
            }
            if (dr.ContainsColumn(FieldDefaultValue))
            {
                DefaultValue = BaseUtil.ConvertToString(dr[FieldDefaultValue]);
            }
            if (dr.ContainsColumn(FieldInputType))
            {
                InputType = BaseUtil.ConvertToString(dr[FieldInputType]);
            }
            if (dr.ContainsColumn(FieldIsIndexed))
            {
                IsIndexed = BaseUtil.ConvertToInt(dr[FieldIsIndexed]);
            }
            if (dr.ContainsColumn(FieldIndexType))
            {
                IndexType = BaseUtil.ConvertToString(dr[FieldIndexType]);
            }
            if (dr.ContainsColumn(FieldDescription))
            {
                Description = BaseUtil.ConvertToString(dr[FieldDescription]);
            }
            return this;
        }

        ///<summary>
        /// 元数据字段
        ///</summary>
        [FieldDescription("元数据字段")]
        public const string CurrentTableName = "WangCaiMa_MetadataColumn";

        ///<summary>
        /// 表名
        ///</summary>
        public const string CurrentTableDescription = "元数据字段";

        ///<summary>
        /// 表编号
        ///</summary>
        public const string FieldTableId = "TableId";

        ///<summary>
        /// 表名
        ///</summary>
        public const string FieldTableName = "TableName";

        ///<summary>
        /// 字段/列名
        ///</summary>
        public const string FieldColumnName = "ColumnName";

        ///<summary>
        /// 字段/列描述
        ///</summary>
        public const string FieldColumnDescription = "ColumnDescription";

        ///<summary>
        /// 属性名
        ///</summary>
        public const string FieldPropertyName = "PropertyName";

        ///<summary>
        /// 属性描述
        ///</summary>
        public const string FieldPropertyDescription = "PropertyDescription";

        ///<summary>
        /// 标签文本
        ///</summary>
        public const string FieldLabelName = "LabelName";

        ///<summary>
        /// 标签中文文本
        ///</summary>
        public const string FieldLabelChineseName = "LabelChineseName";

        ///<summary>
        /// 数据域类型
        ///</summary>
        public const string FieldDomainType = "DomainType";

        ///<summary>
        /// 数据类型
        ///</summary>
        public const string FieldDataType = "DataType";

        ///<summary>
        /// 主键
        ///</summary>
        public const string FieldIsPrimaryKey = "IsPrimaryKey";

        ///<summary>
        /// 自增
        ///</summary>
        public const string FieldIsIdentity = "IsIdentity";

        ///<summary>
        /// 允许为空
        ///</summary>
        public const string FieldAllowNull = "AllowNull";

        ///<summary>
        /// 长度
        ///</summary>
        public const string FieldLength = "Length";

        ///<summary>
        /// 精度
        ///</summary>
        public const string FieldPrecision = "Precision";

        ///<summary>
        /// 刻度
        ///</summary>
        public const string FieldScale = "Scale";

        ///<summary>
        /// 默认值
        ///</summary>
        public const string FieldDefaultValue = "DefaultValue";

        ///<summary>
        /// 前端输入类型
        ///</summary>
        public const string FieldInputType = "InputType";

        ///<summary>
        /// 索引
        ///</summary>
        public const string FieldIsIndexed = "IsIndexed";

        ///<summary>
        /// 索引类型
        ///</summary>
        public const string FieldIndexType = "IndexType";

        ///<summary>
        /// 备注
        ///</summary>
        public const string FieldDescription = "Description";
    }
}
