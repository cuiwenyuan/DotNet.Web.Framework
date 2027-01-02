using System;
using System.Collections;
using System.IO;
using System.Collections.Generic;
using System.Web.SessionState;
using System.Web;
using System.Text.RegularExpressions;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// 文件上传处理页
    /// </summary>
    public class Uploader : IHttpHandler, IRequiresSessionState
    {
        private string _webpath = "/";
        private string _filepath = "UploadFiles";
        //当前用户
        CurrentUserInfo _currentUserInfo = null;
        public void ProcessRequest(HttpContext context)
        {
            if (!WebUtil.UserIsLogon())
            {
                context.Response.Write(new AshxResult().Fail("尚未登录或已登录超时，请先登录！"));
                return;
            }
            //获取当前用户
            if (HttpContext.Current != null && HttpContext.Current.Session != null)
            {
                _currentUserInfo = (CurrentUserInfo)HttpContext.Current.Session["UserInfo"];
            }
            //取得处事类型
            var action = RequestUtil.GetQueryString("action").ToLower();
            //统一写操作防护：写操作强制 POST 并校验同源，减少 CSRF 上传风险（与其它 Tools ashx 一致）
            if (!AshxWriteGuard.Guard(context, action))
            {
                return;
            }
            switch (action)
            {
                case "editorfile": //编辑器文件
                    EditorFile(context);
                    break;
                case "managerfile": //管理文件
                    ManagerFile(context);
                    break;
                case "base64": //base64图片
                    Base64UploadFile(context);
                    break;
                default: //普通上传
                    UploadFile(context);
                    break;
            }

        }

        #region 上传文件处理===================================
        private void UploadFile(HttpContext context)
        {
            //Model.siteconfig siteConfig = new BLL.siteconfig().loadConfig();
            var delfile = RequestUtil.GetString("DelFilePath");
            var upfile = context.Request.Files["Filedata"];
            var iswater = false; //默认不打水印
            var isthumbnail = false; //默认不生成缩略图

            if (RequestUtil.GetQueryString("IsWater") == "1")
                iswater = true;
            if (RequestUtil.GetQueryString("IsThumbnail") == "1")
                isthumbnail = true;
            if (upfile == null)
            {
                context.Response.Write(new AshxResult().Fail("请选择要上传文件！"));
                return;
            }
            //子文件夹
            var subFolder = RequestUtil.GetString("SubFolder");
            if (!IsSafeSubFolder(subFolder))
            {
                context.Response.Write(new AshxResult().Fail("子目录名称不合法！"));
                context.Response.End();
                return;
            }
            var webUpload = new WebUpload();
            var msg = webUpload.FileSaveAs(upfile, subFolder, isthumbnail, iswater);
            //删除已存在的旧文件，旧文件不为空且应是上传文件，防止跨目录删除
            //if (!_delfile.IsNullOrEmpty() && _delfile.IndexOf("../") == -1
            //    && _delfile.StartsWith(_webpath + _filepath))
            //{
            //    Utils.DeleteUpFile(_delfile);
            //}
            //如上传成功，统一保存到上传日志表
            var dic = JsonUtil.DataRowFromJson(msg);
            AddUploadLog(dic);
            //返回成功信息
            context.Response.Write(msg);
            context.Response.End();
        }
        #endregion

        #region Base64文件处理===================================
        private void Base64UploadFile(HttpContext context)
        {
            //子目录
            var subFolder = RequestUtil.GetString("SubFolder");
            if (!IsSafeSubFolder(subFolder))
            {
                var invalidSubFolder = new Dictionary<string, object>
                {
                    { "status", 0 },
                    { "message", "子目录名称不合法！" },
                    { "msg", "子目录名称不合法！" }
                };
                context.Response.Write(JsonUtil.ObjectToJson(invalidSubFolder));
                context.Response.End();
                return;
            }
            //Base64
            var fileString = RequestUtil.GetString("FileString");
            //文件大小
            var size = RequestUtil.GetInt("size", 0);

            //传递fileName过来
            var itemCode = RequestUtil.GetString("ItemCode");
            if (itemCode.IsNullOrEmpty())
            {
                itemCode = "ItemCode";
                //context.Response.Write(new AshxResult().Fail("请先输入商品编码！"));
                //context.Response.End();
            }
            var jsonDict = new Dictionary<string, object>();
            if (fileString.IsNullOrEmpty())
            {
                //context.Response.Write(new AshxResult().Fail("未选择文件！"));
                jsonDict.Add("status", 0);
                jsonDict.Add("message", "未选择文件！");
                jsonDict.Add("msg", "未选择文件！");
                context.Response.Write(JsonUtil.ObjectToJson(jsonDict));
                context.Response.End();
                return;
            }
            else if (fileString.Length != size)
            {
                //context.Response.Write(new AshxResult().Fail("未选择文件！"));
                jsonDict.Add("status", 0);
                jsonDict.Add("message", "文件传输失败，请重试！");
                jsonDict.Add("msg", "文件传输失败，请重试！");
                context.Response.Write(JsonUtil.ObjectToJson(jsonDict));
                context.Response.End();
                return;
            }

            var isThumbnail = false; //默认不生成缩略图

            if (RequestUtil.GetQueryString("IsThumbnail") == "1")
            {
                isThumbnail = true;
            }

            var webUpload = new WebUpload();
            var uploadedFileName = string.Empty;
            var msg = string.Empty;

            // 仅在带 data:...;base64, 前缀时截取前缀之后的数据；没有前缀时按纯 Base64 处理，避免 IndexOf=-1 时截掉前 6 位
            var base64Index = fileString.IndexOf("base64,", StringComparison.OrdinalIgnoreCase);
            if (base64Index >= 0)
            {
                fileString = fileString.Substring(base64Index + 7);
            }
            msg = webUpload.Base64SaveAs(fileString, out uploadedFileName, subFolder, isThumbnail);

            ////删除已存在的旧文件，旧文件不为空且应是上传文件，防止跨目录删除
            //if (!_delfile.IsNullOrEmpty() && _delfile.IndexOf("../") == -1
            //    && _delfile.ToLower().StartsWith(_webpath.ToLower() + _filepath.ToLower()))
            //{
            //    Utils.DeleteUpFile(_delfile);
            //}
            //如上传成功，统一保存到上传日志表
            var dic = JsonUtil.DataRowFromJson(msg);
            AddUploadLog(dic);
            //返回成功信息
            context.Response.Write(msg);
            context.Response.End();
        }
        #endregion

        #region 编辑器上传处理===================================
        private void EditorFile(HttpContext context)
        {
            var iswater = false; //默认不打水印
            if (context.Request.QueryString["IsWater"] == "1")
                iswater = true;
            var imgFile = context.Request.Files["imgFile"];
            if (imgFile == null)
            {
                ShowError(context, "请选择要上传文件！");
                return;
            }
            //子文件夹
            var subFolder = RequestUtil.GetString("SubFolder");
            if (!IsSafeSubFolder(subFolder))
            {
                ShowError(context, "子目录名称不合法！");
                return;
            }
            var webUpload = new WebUpload();
            var remsg = webUpload.FileSaveAs(imgFile, subFolder, false, iswater);
            var dic = JsonUtil.DataRowFromJson(remsg);
            if (dic == null || !dic.ContainsKey("status"))
            {
                ShowError(context, "上传失败，请重试！");
                return;
            }
            var status = GetDicString(dic, "status");
            var msg = GetDicString(dic, "message");
            if (msg.IsNullOrEmpty())
            {
                msg = GetDicString(dic, "msg");
            }
            if (status != "1")
            {
                ShowError(context, msg.IsNullOrEmpty() ? "上传失败，请重试！" : msg);
                return;
            }
            //如上传成功，统一保存到上传日志表
            AddUploadLog(dic);
            var filePath = GetDicString(dic, "path"); //取得上传后的路径
            var hash = new Hashtable();
            hash["error"] = 0;
            hash["url"] = filePath;
            context.Response.AddHeader("Content-Type", "text/html; charset=UTF-8");
            context.Response.Write(JsonUtil.ObjectToJson(hash));
            context.Response.End();
        }
        //显示错误
        private void ShowError(HttpContext context, string message)
        {
            var hash = new Hashtable();
            hash["error"] = 1;
            hash["message"] = message;
            hash["msg"] = message;
            context.Response.AddHeader("Content-Type", "text/html; charset=UTF-8");
            context.Response.Write(JsonUtil.ObjectToJson(hash));
            context.Response.End();
        }
        #endregion

        #region 浏览文件处理=====================================
        private void ManagerFile(HttpContext context)
        {
            //Model.siteconfig siteConfig = new BLL.siteconfig().loadConfig();

            //根目录路径，相对路径
            var rootPath = _webpath + _filepath + "/"; //站点目录+上传目录
            //根目录URL，可以指定绝对路径，比如 http://www.yoursite.com/attached/
            var rootUrl = _webpath + _filepath + "/";

            //子文件夹
            var subFolder = RequestUtil.GetString("SubFolder");
            if (!IsSafeSubFolder(subFolder))
            {
                context.Response.Write("Access is not allowed.");
                context.Response.End();
                return;
            }
            if (!subFolder.IsNullOrEmpty())
            {
                rootPath = _webpath + _filepath + "/" + subFolder + "/";
                rootUrl = _webpath + _filepath + "/" + subFolder + "/";
            }
            //图片扩展名
            var fileTypes = "gif,jpg,jpeg,png,bmp";

            var currentPath = "";
            var currentUrl = "";
            var currentDirPath = "";
            var moveupDirPath = "";

            var dirPath = Utils.GetMapPath(rootPath);
            var dirName = context.Request.QueryString["dir"];



            //根据path参数，设置各路径和URL
            var path = context.Request.QueryString["path"];
            path = path.IsNullOrEmpty() ? "" : path;
            if (path == "")
            {
                currentPath = dirPath;
                currentUrl = rootUrl;
                currentDirPath = "";
                moveupDirPath = "";
            }
            else
            {
                currentPath = dirPath + path;
                currentUrl = rootUrl + path;
                currentDirPath = path;
                moveupDirPath = Regex.Replace(currentDirPath, @"(.*?)[^\/]+\/$", "$1");
            }

            //排序形式，name or size or type
            var order = context.Request.QueryString["order"];
            order = order.IsNullOrEmpty() ? "" : order.ToLower();

            //不允许使用..移动到上一级目录
            if (Regex.IsMatch(path, @"\.\.") || path.IndexOf('\\') >= 0)
            {
                context.Response.Write("Access is not allowed.");
                context.Response.End();
            }
            //最后一个字符不是/
            if (path != "" && !path.EndsWith("/"))
            {
                context.Response.Write("Parameter is not valid.");
                context.Response.End();
            }
            //安全修复：解析后的实际目录必须位于上传根目录内（防止通过 path/subFolder 逃逸）
            if (!IsUnderUploadRoot(currentPath))
            {
                context.Response.Write("Access is not allowed.");
                context.Response.End();
            }
            //目录不存在或不是目录
            if (!Directory.Exists(currentPath))
            {
                context.Response.Write("Directory does not exist.");
                context.Response.End();
            }

            //遍历目录取得文件信息
            var dirList = Directory.GetDirectories(currentPath);
            var fileList = Directory.GetFiles(currentPath);

            switch (order)
            {
                case "size":
                    Array.Sort(dirList, new NameSorter());
                    Array.Sort(fileList, new SizeSorter());
                    break;
                case "type":
                    Array.Sort(dirList, new NameSorter());
                    Array.Sort(fileList, new TypeSorter());
                    break;
                case "name":
                default:
                    Array.Sort(dirList, new NameSorter());
                    Array.Sort(fileList, new NameSorter());
                    break;
            }

            var result = new Hashtable();
            result["moveup_dir_path"] = moveupDirPath;
            result["current_dir_path"] = currentDirPath;
            result["current_url"] = currentUrl;
            result["total_count"] = dirList.Length + fileList.Length;
            var dirFileList = new List<Hashtable>();
            result["file_list"] = dirFileList;
            for (var i = 0; i < dirList.Length; i++)
            {
                var dir = new DirectoryInfo(dirList[i]);
                var hash = new Hashtable();
                hash["is_dir"] = true;
                // 惰性枚举并在找到第一个条目后停止，避免 GetFileSystemInfos() 为每个目录构造完整数组
                using (var entries = Directory.EnumerateFileSystemEntries(dirList[i]).GetEnumerator())
                {
                    hash["has_file"] = entries.MoveNext();
                }
                hash["filesize"] = 0;
                hash["is_photo"] = false;
                hash["filetype"] = "";
                hash["filename"] = dir.Name;
                hash["datetime"] = dir.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss");
                dirFileList.Add(hash);
            }
            var fileTypeArray = fileTypes.Split(',');
            for (var i = 0; i < fileList.Length; i++)
            {
                var file = new FileInfo(fileList[i]);
                var hash = new Hashtable();
                hash["is_dir"] = false;
                hash["has_file"] = false;
                hash["filesize"] = file.Length;
                // 无扩展名文件（Path.GetExtension 返回空串）不再抛 ArgumentOutOfRangeException
                var fileExtension = Path.GetExtension(file.Name).TrimStart('.').ToLowerInvariant();
                hash["is_photo"] = Array.IndexOf(fileTypeArray, fileExtension) >= 0;
                hash["filetype"] = fileExtension;
                hash["filename"] = file.Name;
                hash["datetime"] = file.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss");
                dirFileList.Add(hash);
            }
            context.Response.AddHeader("Content-Type", "application/json; charset=UTF-8");
            context.Response.Write(JsonUtil.ObjectToJson(result));
            context.Response.End();
        }

        #region 路径安全校验
        /// <summary>
        /// 校验子目录：仅允许字母/数字/中文/下划线/短横线，支持 '/' 分隔的多级目录，禁止 '.'、'..'、反斜杠与盘符
        /// </summary>
        private static bool IsSafeSubFolder(string subFolder)
        {
            if (string.IsNullOrEmpty(subFolder))
            {
                return true;
            }
            if (subFolder.IndexOf('\0') >= 0 || subFolder.Contains("\\") || subFolder.Contains(":") || subFolder.StartsWith("/"))
            {
                return false;
            }
            var segments = subFolder.Split('/');
            foreach (var segment in segments)
            {
                if (string.IsNullOrEmpty(segment) || segment == "." || segment == "..")
                {
                    return false;
                }
                foreach (var ch in segment)
                {
                    if (!(char.IsLetterOrDigit(ch) || ch == '_' || ch == '-'))
                    {
                        return false;
                    }
                }
            }
            return true;
        }

        /// <summary>
        /// 校验给定物理路径必须位于 ~/UploadFiles 上传根目录内
        /// </summary>
        private static bool IsUnderUploadRoot(string fullPath)
        {
            try
            {
                var root = HttpContext.Current.Server.MapPath("~/UploadFiles");
                if (root.IsNullOrEmpty())
                {
                    return false;
                }
                var rootFull = Path.GetFullPath(root).TrimEnd(Path.DirectorySeparatorChar) + Path.DirectorySeparatorChar;
                return Path.GetFullPath(fullPath).StartsWith(rootFull, StringComparison.OrdinalIgnoreCase);
            }
            catch
            {
                return false;
            }
        }
        #endregion

        #region 上传结果解析辅助
        /// <summary>
        /// 安全读取上传结果行中的列值：行或列缺失、值为 DBNull 时返回空字符串，避免 NullReferenceException
        /// </summary>
        private static string GetDicString(Dictionary<string, object> dic, string column)
        {
            if (dic == null || !dic.ContainsKey(column) || dic[column] == null)
            {
                return string.Empty;
            }
            return dic[column].ToString();
        }

        /// <summary>
        /// 上传成功（status=1）时写入上传日志；解析失败或字段缺失时安全跳过
        /// </summary>
        private void AddUploadLog(Dictionary<string, object> dic)
        {
            if (GetDicString(dic, "status").ToInt() != 1)
            {
                return;
            }
            try
            {
                var entity = new BaseUploadLogEntity
                {
                    FileName = GetDicString(dic, "name"),
                    FilePath = GetDicString(dic, "path"),
                    FileSize = GetDicString(dic, "size").ToInt(),
                    FileExtension = GetDicString(dic, "ext"),
                    SortCode = 1
                };
                new BaseUploadLogManager(_currentUserInfo).Add(entity);
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);
            }
        }
        #endregion

        #region Helper
        public class NameSorter : IComparer
        {
            public int Compare(object x, object y)
            {
                if (x == null && y == null)
                {
                    return 0;
                }
                if (x == null)
                {
                    return -1;
                }
                if (y == null)
                {
                    return 1;
                }
                var xInfo = new FileInfo(x.ToString());
                var yInfo = new FileInfo(y.ToString());

                return xInfo.FullName.CompareTo(yInfo.FullName);
            }
        }

        public class SizeSorter : IComparer
        {
            public int Compare(object x, object y)
            {
                if (x == null && y == null)
                {
                    return 0;
                }
                if (x == null)
                {
                    return -1;
                }
                if (y == null)
                {
                    return 1;
                }
                var xInfo = new FileInfo(x.ToString());
                var yInfo = new FileInfo(y.ToString());

                return xInfo.Length.CompareTo(yInfo.Length);
            }
        }

        public class TypeSorter : IComparer
        {
            public int Compare(object x, object y)
            {
                if (x == null && y == null)
                {
                    return 0;
                }
                if (x == null)
                {
                    return -1;
                }
                if (y == null)
                {
                    return 1;
                }
                var xInfo = new FileInfo(x.ToString());
                var yInfo = new FileInfo(y.ToString());

                return xInfo.Extension.CompareTo(yInfo.Extension);
            }
        }
        #endregion
        #endregion

        public bool IsReusable => false;
    }
}
