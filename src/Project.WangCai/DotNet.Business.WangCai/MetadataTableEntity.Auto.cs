//-----------------------------------------------------------------------
// <copyright file="MetadataTableEntity.Auto.cs" company="DotNet">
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
    /// MetadataTableEntity
    /// 元数据表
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
    public partial class MetadataTableEntity : BaseEntity
    {
        /// <summary>
        /// 项目编号
        /// </summary>
        [FieldDescription("项目编号")]
        [Description("项目编号")]
        [Column(FieldProjectId)]
        public int ProjectId { get; set; } = 0;

        /// <summary>
        /// 分组名称
        /// </summary>
        [FieldDescription("分组名称")]
        [Description("分组名称")]
        [Column(FieldGroupName)]
        public string GroupName { get; set; } = string.Empty;

        /// <summary>
        /// 表名
        /// </summary>
        [FieldDescription("表名")]
        [Description("表名")]
        [Column(FieldTableName)]
        public string TableName { get; set; } = string.Empty;

        /// <summary>
        /// 表描述
        /// </summary>
        [FieldDescription("表描述")]
        [Description("表描述")]
        [Column(FieldTableDescription)]
        public string TableDescription { get; set; } = string.Empty;

        /// <summary>
        /// 表中文描述
        /// </summary>
        [FieldDescription("表中文描述")]
        [Description("表中文描述")]
        [Column(FieldTableChineseDescription)]
        public string TableChineseDescription { get; set; } = string.Empty;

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
            if (dr.ContainsColumn(FieldProjectId))
            {
                ProjectId = BaseUtil.ConvertToInt(dr[FieldProjectId]);
            }
            if (dr.ContainsColumn(FieldGroupName))
            {
                GroupName = BaseUtil.ConvertToString(dr[FieldGroupName]);
            }
            if (dr.ContainsColumn(FieldTableName))
            {
                TableName = BaseUtil.ConvertToString(dr[FieldTableName]);
            }
            if (dr.ContainsColumn(FieldTableDescription))
            {
                TableDescription = BaseUtil.ConvertToString(dr[FieldTableDescription]);
            }
            if (dr.ContainsColumn(FieldTableChineseDescription))
            {
                TableChineseDescription = BaseUtil.ConvertToString(dr[FieldTableChineseDescription]);
            }
            if (dr.ContainsColumn(FieldDescription))
            {
                Description = BaseUtil.ConvertToString(dr[FieldDescription]);
            }
            return this;
        }

        ///<summary>
        /// 元数据表
        ///</summary>
        [FieldDescription("元数据表")]
        public const string CurrentTableName = "WangCaiMa_MetadataTable";

        ///<summary>
        /// 表名
        ///</summary>
        public const string CurrentTableDescription = "元数据表";

        ///<summary>
        /// 项目编号
        ///</summary>
        public const string FieldProjectId = "ProjectId";

        ///<summary>
        /// 分组名称
        ///</summary>
        public const string FieldGroupName = "GroupName";

        ///<summary>
        /// 表名
        ///</summary>
        public const string FieldTableName = "TableName";

        ///<summary>
        /// 表描述
        ///</summary>
        public const string FieldTableDescription = "TableDescription";

        ///<summary>
        /// 表中文描述
        ///</summary>
        public const string FieldTableChineseDescription = "TableChineseDescription";

        ///<summary>
        /// 备注
        ///</summary>
        public const string FieldDescription = "Description";
    }
}
