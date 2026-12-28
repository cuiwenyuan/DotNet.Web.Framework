//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.IO;
using System.Text;
using System.Web;

using DotNet.Business;
using DotNet.Model;
using DotNet.Util;

/// <summary>
/// Download
/// 下载文件
///
/// 修改记录
///
///		2012-02-16 版本：1.0 JiRiGaLa 文件下载功能。
///
/// 版本：1.0
///
/// <author>
///		<name>Troy.Cui</name>
///		<date>2012-02-16</date>
/// </author>
/// </summary>
public partial class Download : BasePage
{
    /// <summary>
    /// 文件路径
    /// </summary>
    private string _filePath = string.Empty;

    /// <summary>
    /// 文件类型，默认excel
    /// </summary>
    private string _fileType = "application/ms-excel";

    #region private void GetParameter() 获取参数
    /// <summary>
    /// 获取参数
    /// </summary>
    private void GetParameter()
    {
        if (Page.Request["FilePath"] != null)
        {
            _filePath = Page.Request["FilePath"];
        }

        if (Page.Request["FileType"] != null)
        {
            _fileType = Page.Request["FileType"];
        }
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            // 页面初次加载时的动作
            DoPageLoad();
        }
    }

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        // 获取参数
        GetParameter();
        // 从服务器下载文件
        if (!_filePath.IsNullOrEmpty())
        {
            DownloadFile(_filePath, _fileType);
        }
    }
    #endregion

    /// <summary>
    /// 下载文件
    /// </summary>
    /// <param name="filePath"></param>
    /// <param name="fileType"></param>
    private void DownloadFile(string filePath, string fileType = "application/ms-excel")
    {
        Page.EnableViewState = false;
        Response.Clear();
        // 关闭响应缓冲，配合 TransmitFile 由 IIS 直接流式传输，避免将整个文件读入进程内存
        Response.Buffer = false;
        Response.Charset = "utf-8";
        string fileName = Path.GetFileName(filePath);
        if (Request.UserAgent != null && Request.UserAgent.ToLower().IndexOf("msie", StringComparison.OrdinalIgnoreCase) > -1)
        {
            //当客户端使用IE时，对其进行编码；We should encode the filename when our visitors use IE
            //使用 ToHexString 代替传统的 UrlEncode()；We use "ToHexString" replaced "context.Server.UrlEncode(fileName)"
            fileName = ToHexString(fileName);
        }
        if (Request.UserAgent != null && Request.UserAgent.ToLower().IndexOf("firefox", StringComparison.OrdinalIgnoreCase) > -1)
        {
            //为了向客户端输出空格，需要在当客户端使用 Firefox 时特殊处理
            //we should do some special work whem our visitor has a firefox browser
            Response.AppendHeader("Content-Disposition", "attachment;filename=\"" + fileName + "\"");
        }
        else
        {
            Response.AppendHeader("Content-Disposition", "attachment;filename=" + fileName);// 把 attachment 改为 online 则在线打开)
        }
        Response.ContentEncoding = Encoding.GetEncoding("utf-8");
        Response.ContentType = fileType;
        // 由 IIS 流式传输文件，不再通过 Response.WriteFile 将整个文件加载到内存
        Response.TransmitFile(filePath);
        Response.Flush();
        Response.End();
    }

    #region 编码
    /// <summary>
    /// Encodes non-US-ASCII characters in a string.
    /// </summary>
    /// <param name="s"></param>
    /// <returns></returns>
    public static string ToHexString(string s)
    {
        char[] chars = s.ToCharArray();
        var sb = PoolUtil.StringBuilder.Get();
        for (int index = 0; index < chars.Length; index++)
        {
            bool needToEncode = NeedToEncode(chars[index]);
            if (needToEncode)
            {
                string encodedString = ToHexString(chars[index]);
                sb.Append(encodedString);
            }
            else
            {
                sb.Append(chars[index]);
            }
        }
        return sb.Return();
    }

    /// <summary>
    /// Determines if the character needs to be encoded.
    /// </summary>
    /// <param name="chr"></param>
    /// <returns></returns>
    private static bool NeedToEncode(char chr)
    {
        string reservedChars = "$-_.+!*'(),@=&";
        if (chr > 127)
        {
            return true;
        }
        if (char.IsLetterOrDigit(chr) || reservedChars.IndexOf(chr) >= 0)
        {
            return false;
        }
        return true;
    }

    /// <summary>
    /// Encodes a non-US-ASCII character.
    /// </summary>
    /// <param name="chr"></param>
    /// <returns></returns>
    private static string ToHexString(char chr)
    {
        UTF8Encoding utf8 = new UTF8Encoding();
        byte[] encodedBytes = utf8.GetBytes(chr.ToString());
        var sb = PoolUtil.StringBuilder.Get();
        for (int index = 0; index < encodedBytes.Length; index++)
        {
            sb.AppendFormat("%{0}", Convert.ToString(encodedBytes[index], 16));
        }
        return sb.Return();
    }
    #endregion
}
