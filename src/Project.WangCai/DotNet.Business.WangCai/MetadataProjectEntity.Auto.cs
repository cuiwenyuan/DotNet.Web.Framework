//-----------------------------------------------------------------------
// <copyright file="MetadataProjectEntity.Auto.cs" company="DotNet">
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
    /// MetadataProjectEntity
    /// 元数据项目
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
    public partial class MetadataProjectEntity : BaseEntity
    {
        /// <summary>
        /// 用户公司编号
        /// </summary>
        [FieldDescription("用户公司编号")]
        [Description("用户公司编号")]
        [Column(FieldUserCompanyId)]
        public int UserCompanyId { get; set; } = 0;

        /// <summary>
        /// 项目名
        /// </summary>
        [FieldDescription("项目名")]
        [Description("项目名")]
        [Column(FieldProjectName)]
        public string ProjectName { get; set; } = string.Empty;

        /// <summary>
        /// 项目描述
        /// </summary>
        [FieldDescription("项目描述")]
        [Description("项目描述")]
        [Column(FieldProjectDescription)]
        public string ProjectDescription { get; set; } = string.Empty;

        /// <summary>
        /// 备注
        /// </summary>
        [FieldDescription("备注")]
        [Description("备注")]
        [Column(FieldRemark)]
        public string Remark { get; set; } = string.Empty;

        /// <summary>
        /// 从数据行读取
        /// </summary>
        /// <param name="dr">数据行</param>
        protected override BaseEntity GetFrom(IDataRow dr)
        {
            GetFromExtend(dr);
            GetBase(dr);
            if (dr.ContainsColumn(FieldUserCompanyId))
            {
                UserCompanyId = BaseUtil.ConvertToInt(dr[FieldUserCompanyId]);
            }
            if (dr.ContainsColumn(FieldProjectName))
            {
                ProjectName = BaseUtil.ConvertToString(dr[FieldProjectName]);
            }
            if (dr.ContainsColumn(FieldProjectDescription))
            {
                ProjectDescription = BaseUtil.ConvertToString(dr[FieldProjectDescription]);
            }
            if (dr.ContainsColumn(FieldRemark))
            {
                Remark = BaseUtil.ConvertToString(dr[FieldRemark]);
            }
            return this;
        }

        ///<summary>
        /// 元数据项目
        ///</summary>
        [FieldDescription("元数据项目")]
        public const string CurrentTableName = "WangCaiMa_MetadataProject";

        ///<summary>
        /// 表名
        ///</summary>
        public const string CurrentTableDescription = "元数据项目";

        ///<summary>
        /// 用户公司编号
        ///</summary>
        public const string FieldUserCompanyId = "UserCompanyId";

        ///<summary>
        /// 项目名
        ///</summary>
        public const string FieldProjectName = "ProjectName";

        ///<summary>
        /// 项目描述
        ///</summary>
        public const string FieldProjectDescription = "ProjectDescription";

        ///<summary>
        /// 备注
        ///</summary>
        public const string FieldRemark = "Remark";
    }
}
