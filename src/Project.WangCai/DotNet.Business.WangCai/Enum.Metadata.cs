using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DotNet.Util;

namespace DotNet.Business
{
    #region 元数据输入类型MetadataInputType
    /// <summary>
    /// 元数据输入类型
    /// </summary>
    public enum MetadataInputType
    {
        /// <summary>
        /// 普通输入框
        /// </summary>
        [EnumDescription("普通输入框")]
        Input = 0,
        /// <summary>
        /// 下拉输入框
        /// </summary>
        [EnumDescription("下拉输入框")]
        Open = 10,
        /// <summary>
        /// 复选框
        /// </summary>
        [EnumDescription("复选框")]
        CheckBox = 20,
        /// <summary>
        /// 单选框
        /// </summary>
        [EnumDescription("单选框")]
        Submited = 30,
        /// <summary>
        /// 小数输入
        /// </summary>
        [EnumDescription("小数输入")]
        InputNumber = 40,
        /// <summary>
        /// 整数输入
        /// </summary>
        [EnumDescription("整数输入")]
        InputInt = 50,
        /// <summary>
        /// 整数输入
        /// </summary>
        [EnumDescription("金额输入")]
        InputDecimal = 60,
        /// <summary>
        /// 日期时间输入
        /// </summary>
        [EnumDescription("日期时间输入")]
        InputDateTime = 70,
        /// <summary>
        /// 日期输入
        /// </summary>
        [EnumDescription("日期输入")]
        InputDate = 80,
        /// <summary>
        /// 整数输入
        /// </summary>
        [EnumDescription("长文本输入")]
        InputLong = 90,
        /// <summary>
        /// 整数输入
        /// </summary>
        [EnumDescription("富文本输入")]
        InputHtml = 100
    }

    #endregion

    #region 元数据域类型MetadataDomainType
    /// <summary>
    /// 元数据域类型
    /// </summary>
    public enum MetadataDomainType
    {
        /// <summary>
        /// 字符串
        /// </summary>
        [EnumDescription("字符串")]
        String = 0,
        /// <summary>
        /// 短字符串
        /// </summary>
        [EnumDescription("短字符串")]
        ShortString = 1,
        /// <summary>
        /// 长字符串
        /// </summary>
        [EnumDescription("长字符串")]
        LongString = 2,
        /// <summary>
        /// 描述文本
        /// </summary>
        [EnumDescription("描述文本")]
        Description = 3,
        /// <summary>
        /// 主键标识
        /// </summary>
        [EnumDescription("主键标识")]
        PrimaryKey = 10,
        /// <summary>
        /// 序列
        /// </summary>
        [EnumDescription("序列")]
        Sequence = 20,
        /// <summary>
        /// 编码
        /// </summary>
        [EnumDescription("编码")]
        Code = 21,
        /// <summary>
        /// 编号
        /// </summary>
        [EnumDescription("编号")]
        Id = 22,
        /// <summary>
        /// 整数输入
        /// </summary>
        [EnumDescription("整数")]
        Int = 30,
        /// <summary>
        /// 小数输入
        /// </summary>
        [EnumDescription("小数")]
        Number = 31,
        /// <summary>
        /// 整数输入
        /// </summary>
        [EnumDescription("金额")]
        Decimal = 32,
        /// <summary>
        /// 日期时间
        /// </summary>
        [EnumDescription("日期时间")]
        DateTime = 40,
        /// <summary>
        /// 日期
        /// </summary>
        [EnumDescription("日期")]
        Date = 41,
        /// <summary>
        /// 是否
        /// </summary>
        [EnumDescription("是否")]
        YesNo = 50,
        /// <summary>
        /// 真假
        /// </summary>
        [EnumDescription("真假")]
        TrueFalse = 51,
        /// <summary>
        /// 有无
        /// </summary>
        [EnumDescription("有无")]
        HaveNo = 52,
        /// <summary>
        /// 对错
        /// </summary>
        [EnumDescription("对错")]
        RightWrong = 53,
        /// <summary>
        /// 数据字典
        /// </summary>
        [EnumDescription("数据字典")]
        DataDictionary = 100
    }

    #endregion
}
