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
            // 安全修复：仅允许下载 UploadFiles（上传附件）与 ExportFiles（各列表页导出的临时文件）目录下的文件，防止路径穿越读取任意文件
            var fullPath = ResolveAllowedFilePath(_filePath);
            if (fullPath.IsNullOrEmpty())
            {
                Response.StatusCode = 404;
                Response.End();
                return;
            }
            if (!IsAllowedFileType(_fileType))
            {
                _fileType = "application/octet-stream";
            }
            DownloadFile(fullPath, _fileType);
        }
    }
    #endregion

    #region 文件路径与类型安全校验
    /// <summary>
    /// 允许下载的目录白名单（相对应用根路径）
    /// </summary>
    private static readonly string[] AllowedRoots = { "~/UploadFiles", "~/ExportFiles" };

    /// <summary>
    /// 解析并校验下载路径：必须位于 ~/UploadFiles 或 ~/ExportFiles 下，禁止路径穿越与危险脚本/配置文件扩展名
    /// </summary>
    private string ResolveAllowedFilePath(string filePath)
    {
        if (string.IsNullOrWhiteSpace(filePath) || filePath.IndexOf('\0') >= 0 || filePath.Contains("..") || filePath.Contains("\\"))
        {
            return null;
        }
        var relativePath = filePath;
        if (relativePath.StartsWith("~", StringComparison.Ordinal))
        {
            relativePath = relativePath.Substring(1);
        }
        if (!relativePath.StartsWith("/", StringComparison.Ordinal))
        {
            relativePath = "/" + relativePath;
        }
        // 找到匹配的白名单根目录（如 /ExportFiles/... 或 /UploadFiles/...）
        string allowedRoot = null;
        foreach (var root in AllowedRoots)
        {
            var rootRelative = root.Substring(1).TrimEnd('/') + "/";
            if (relativePath.StartsWith(rootRelative, StringComparison.OrdinalIgnoreCase))
            {
                allowedRoot = root;
                break;
            }
        }
        if (allowedRoot == null)
        {
            return null;
        }
        try
        {
            var root = Server.MapPath(allowedRoot);
            if (root.IsNullOrEmpty())
            {
                return null;
            }
            var rootFull = Path.GetFullPath(root).TrimEnd(Path.DirectorySeparatorChar) + Path.DirectorySeparatorChar;
            var fullPath = Path.GetFullPath(Server.MapPath("~" + relativePath));
            if (!fullPath.StartsWith(rootFull, StringComparison.OrdinalIgnoreCase))
            {
                return null;
            }
            var ext = Path.GetExtension(fullPath).ToLowerInvariant();
            var blocked = new[] { ".config", ".aspx", ".ashx", ".asmx", ".asp", ".asa", ".asax", ".php", ".jsp", ".cs", ".dll", ".exe" };
            foreach (var item in blocked)
            {
                if (ext == item)
                {
                    return null;
                }
            }
            return File.Exists(fullPath) ? fullPath : null;
        }
        catch
        {
            return null;
        }
    }

    /// <summary>
    /// 仅允许常见安全 MIME 类型，其余统一降级为 application/octet-stream
    /// </summary>
    private static bool IsAllowedFileType(string fileType)
    {
        if (string.IsNullOrWhiteSpace(fileType))
        {
            return false;
        }
        var allowed = new[]
        {
            "application/ms-excel", "application/vnd.ms-excel", "application/octet-stream",
            "application/pdf", "application/zip", "text/plain", "text/csv",
            "image/jpeg", "image/png", "image/gif", "image/bmp"
        };
        foreach (var item in allowed)
        {
            if (string.Equals(item, fileType.Trim(), StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }
        }
        return false;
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
            // 十六进制必须补齐两位（%0a 而不是 %a），否则单数字节编码非法
            sb.AppendFormat("%{0}", Convert.ToString(encodedBytes[index], 16).PadLeft(2, '0'));
        }
        return sb.Return();
    }
    #endregion
}
