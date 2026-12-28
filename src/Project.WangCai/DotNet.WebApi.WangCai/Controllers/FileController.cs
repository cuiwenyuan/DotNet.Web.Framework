using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Threading.Tasks;
using System.Web;
using System.Web.Http;
using DotNet.Business;
using DotNet.Util;
using Newtonsoft.Json.Linq;
using Swashbuckle.Swagger.Annotations;

namespace DotNet.WebApi.Controllers
{
    /// <summary>
    /// 文件上传API
    /// </summary>
    public class FileController : ApiController
    {
        #region 通用视频上传（客户端发起一个 POST 请求，其中 content-type 为 multipart/form-data）

        /// <summary>
        /// 通用视频上传（客户端发起一个 POST 请求，其中 content-type 为 multipart/form-data，支持uniapp单视频上传）
        /// </summary>
        /// <param name="subFolder">子目录</param>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<PhotoInfo>))]
        public HttpResponseMessage UploadVideo(string subFolder = "Video")
        {
            var baseResult = new BaseResult();
            var fileInfo = new PhotoInfo();

            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //Get Parameter

            if (!Request.Content.IsMimeMultipartContent())
            {
                isValid = false;
                baseResult.StatusCode = "非法调用";
                baseResult.StatusMessage = "请提供正确的ContentType";
            }

            var files = HttpContext.Current.Request.Files;
            // 如果集合的数量大于0
            if (files.Count > 0)
            {
                foreach (string str in files)
                {
                    // 用key获取单个文件对象HttpPostedFile
                    HttpPostedFile fileSave = files[str];

                    if (fileSave != null) LogUtil.WriteLog("文件名：" + fileSave.FileName);
                }
            }

            var file = ApiContext.Current.Request.Files["name"];

            if (file == null && files.Count > 0)
            {
                file = files[0];
            }

            if (file == null)
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：视频";
                baseResult.StatusMessage = "请提供要上传的视频";
            }
            if (subFolder.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：subFolder";
                baseResult.StatusMessage = "请提供子目录";
            }
            else if (!IsSafeSubFolder(subFolder))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：subFolder";
                baseResult.StatusMessage = "子目录名称不合法";
            }

            if (file == null)
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：file";
                baseResult.StatusMessage = "请选择要上传的视频";
            }

            if (isValid)
            {
                var msg = string.Empty;


                var fileExt = Utils.GetFileExt(file.FileName); //文件扩展名，不含“.”
                var fileSize = file.ContentLength; //获得文件大小，以字节为单位
                var fileName = file.FileName.Substring(file.FileName.LastIndexOf(@"\", StringComparison.Ordinal) + 1); //取得原文件名
                var newFileName = Utils.GetRamCode() + "." + fileExt; //随机生成新的文件名
                var upLoadPath = GetUpLoadPath(subFolder); //上传目录相对路径
                var fullUpLoadPath = Utils.GetMapPath(upLoadPath); //上传目录的物理路径
                var newFilePath = upLoadPath + newFileName; //上传后的路径

                //检查文件扩展名是否合法
                if (!CheckFileExt(fileExt))
                {
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "不允许上传" + fileExt + "类型的文件！";
                }
                //检查文件大小是否合法
                else if (!CheckFileSize(fileExt, fileSize))
                {
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "文件超过限制的大小！！";
                }
                else
                {
                    try
                    {
                        //检查上传的物理路径是否存在，不存在则创建
                        if (!Directory.Exists(fullUpLoadPath))
                        {
                            Directory.CreateDirectory(fullUpLoadPath);
                        }

                        //保存文件
                        file.SaveAs(fullUpLoadPath + newFileName);

                        var host = "http://" + ApiContext.Current.Request.Url.Authority;

                        fileInfo.FileName = fileName;
                        fileInfo.FilePath = newFilePath;
                        fileInfo.FileSize = fileSize;
                        fileInfo.FileExtension = fileExt;

                        baseResult.RecordCount = 1;
                        baseResult.Status = true;
                        baseResult.StatusCode = Status.Ok.ToString();
                        baseResult.StatusMessage = Status.Ok.ToDescription();
                    }
                    catch (Exception ex)
                    {
                        LogUtil.WriteException(ex);

                        baseResult.Status = false;
                        baseResult.StatusCode = Status.Error.ToString();
                        baseResult.StatusMessage = Status.Error.ToDescription();
                    }
                }
            }

            var jsonResult = new JsonResult<PhotoInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = fileInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }

        #region 私有方法

        private string _webpath = "/";
        private string _filepath = "UploadFiles";
        private int _filesave = 1;
        private string _fileextension = "doc,docx,xls,xlsx,ppt,pptx,txt,csv,pdf,gif,jpg,jpeg,png,bmp,rar,7z,zip,wma,mp4";
        private string _videoextension = "flv,mp4,avi,mov";
        private int _attachsize = 51200; //默认附件上限 50MB（单位 KB）
        private int _videosize = 102400; //默认视频上限 100MB（单位 KB）
        private int _imgsize = 10240; //默认图片上限 10MB（单位 KB）
        /// <summary>
        /// 校验子目录：仅允许字母/数字/中文/下划线/短横线，并支持用 '/' 分隔的多级目录；禁止 '.'、'..'、反斜杠与盘符
        /// </summary>
        /// <param name="subFolder">子目录名称</param>
        private static bool IsSafeSubFolder(string subFolder)
        {
            if (string.IsNullOrWhiteSpace(subFolder))
            {
                return false;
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
        /// 校验待删除/访问的相对文件路径必须位于 UploadFiles 上传根目录内，且不含路径穿越字符
        /// </summary>
        /// <param name="filePath">相对路径（如 /UploadFiles/Photo/xxx.jpg）</param>
        private static bool IsSafeUploadFilePath(string filePath)
        {
            if (string.IsNullOrWhiteSpace(filePath))
            {
                return false;
            }
            if (filePath.IndexOf('\0') >= 0 || filePath.Contains("..") || filePath.Contains("\\"))
            {
                return false;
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
            if (!relativePath.StartsWith("/UploadFiles/", StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }
            try
            {
                var root = HttpContext.Current.Server.MapPath("~/UploadFiles");
                if (string.IsNullOrEmpty(root))
                {
                    return false;
                }
                var rootFull = Path.GetFullPath(root).TrimEnd(Path.DirectorySeparatorChar) + Path.DirectorySeparatorChar;
                var full = Path.GetFullPath(HttpContext.Current.Server.MapPath("~" + relativePath));
                return full.StartsWith(rootFull, StringComparison.OrdinalIgnoreCase);
            }
            catch
            {
                return false;
            }
        }

        /// <summary>
        /// 返回上传目录相对路径
        /// </summary>
        /// <param name="subFolder">子目录名称</param>
        private string GetUpLoadPath(string subFolder = null)
        {
            var path = _webpath + _filepath + "/"; //站点目录+上传目录
            if (!subFolder.IsNullOrEmpty())
            {
                path += subFolder + "/";
            }
            switch (_filesave)
            {
                case 1: //按年月日每天一个文件夹
                    path += DateTime.Now.ToString("yyyyMMdd");
                    break;
                default: //按年月/日存入不同的文件夹
                    path += DateTime.Now.ToString("yyyyMM") + "/" + DateTime.Now.ToString("dd");
                    break;
            }
            return path + "/";
        }

        /// <summary>
        /// 是否为图片文件
        /// </summary>
        /// <param name="fileExt">文件扩展名，不含“.”</param>
        private bool IsImage(string fileExt)
        {
            var al = new ArrayList();
            al.Add("bmp");
            al.Add("jpeg");
            al.Add("jpg");
            al.Add("gif");
            al.Add("png");
            if (al.Contains(fileExt.ToLower()))
            {
                return true;
            }
            return false;
        }

        /// <summary>
        /// 是否为图片文件
        /// </summary>
        /// <param name="fileExt">文件扩展名，不含“.”</param>
        private bool IsVideo(string fileExt)
        {
            var al = new ArrayList();
            al.Add("flv");
            al.Add("mp4");
            al.Add("avi");
            al.Add("mov");
            if (al.Contains(fileExt.ToLower()))
            {
                return true;
            }
            return false;
        }

        /// <summary>
        /// 检查是否为合法的上传文件
        /// </summary>
        private bool CheckFileExt(string fileExt)
        {
            //if (fileExt.IsNullOrEmpty())
            //{
            //    return true;
            //}
            //检查危险文件
            string[] excExt = { "asp", "aspx", "ashx", "asa", "asmx", "asax", "php", "jsp", "htm", "html" };
            for (var i = 0; i < excExt.Length; i++)
            {
                if (excExt[i].ToLower() == fileExt.ToLower())
                {
                    return false;
                }
            }

            //检查合法文件
            var allowExt = (_fileextension + "," + _videoextension).Split(',');
            for (var i = 0; i < allowExt.Length; i++)
            {
                if (allowExt[i].ToLower() == fileExt.ToLower())
                {
                    return true;
                }
            }
            return false;
        }

        /// <summary>
        /// 检查 Base64 图片解码后是否超过图片大小上限
        /// </summary>
        /// <param name="base64String">包含 data:image/...;base64, 前缀的 Base64 字符串</param>
        private bool IsBase64ImageTooLarge(string base64String)
        {
            if (_imgsize <= 0)
            {
                return false;
            }
            var prefixIndex = base64String.IndexOf("base64,", StringComparison.OrdinalIgnoreCase);
            if (prefixIndex < 0)
            {
                return false;
            }
            var payloadLength = base64String.Length - (prefixIndex + "base64,".Length);
            if (payloadLength <= 0)
            {
                return false;
            }
            //Base64 解码后字节数约为 payloadLength * 3 / 4
            var decodedBytes = (long)payloadLength * 3 / 4;
            return decodedBytes > (long)_imgsize * 1024;
        }

        /// <summary>
        /// 检查文件大小是否合法
        /// </summary>
        /// <param name="fileExt">文件扩展名，不含“.”</param>
        /// <param name="fileSize">文件大小(B)</param>
        private bool CheckFileSize(string fileExt, int fileSize)
        {
            //将视频扩展名转换成ArrayList
            var lsVideoExt = new ArrayList(_videoextension.ToLower().Split(','));
            //判断是否为图片文件
            if (IsImage(fileExt))
            {
                if (_imgsize > 0 && fileSize > _imgsize * 1024)
                {
                    return false;
                }
            }
            else if (lsVideoExt.Contains(fileExt.ToLower()))
            {
                if (_videosize > 0 && fileSize > _videosize * 1024)
                {
                    return false;
                }
            }
            else
            {
                if (_attachsize > 0 && fileSize > _attachsize * 1024)
                {
                    return false;
                }
            }
            return true;
        }
        #endregion

        #endregion

        #region 通用图片上传（客户端发起一个 POST 请求，其中 content-type 为 multipart/form-data）

        /// <summary>
        /// 通用图片上传（客户端发起一个 POST 请求，其中 content-type 为 multipart/form-data，支持uniapp单图上传）
        /// </summary>
        /// <param name="subFolder">子目录</param>
        /// <param name="isWatermark">默认不打水印</param>
        /// <param name="isThumbnail">默认不生成缩略图</param>
        /// <returns></returns>
        /// <remarks>图片文件的前缀和尺寸：original_原始尺寸, icon_图标96x96, thumbnail_缩略图180x180, small_小图200x200, middle_中图350x350, large_大图700x700</remarks>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<PhotoInfo>))]
        public HttpResponseMessage UploadPhoto(string subFolder = "Photo", bool isWatermark = false, bool isThumbnail = true)
        {
            var baseResult = new BaseResult();
            var fileInfo = new PhotoInfo();

            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //Get Parameter

            if (!Request.Content.IsMimeMultipartContent())
            {
                isValid = false;
                baseResult.StatusCode = "非法调用";
                baseResult.StatusMessage = "请提供正确的ContentType";
            }

            var files = HttpContext.Current.Request.Files;

            //if (files.Count > 0)          //如果集合的数量大于0
            //{
            //    foreach (string str in files)
            //    {
            //        HttpPostedFile fileSave = files[str];  //用key获取单个文件对象HttpPostedFile

            //        if (fileSave != null) LogUtil.WriteLog("文件名：" + fileSave.FileName);
            //    }
            //}

            var file = ApiContext.Current.Request.Files["name"];

            if (file == null && files.Count > 0)
            {
                file = files[0];
            }

            if (file == null)
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：file";
                baseResult.StatusMessage = "请提供要上传的文件";
            }
            if (subFolder.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：subFolder";
                baseResult.StatusMessage = "请提供子目录";
            }
            else if (!IsSafeSubFolder(subFolder))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：subFolder";
                baseResult.StatusMessage = "子目录名称不合法";
            }

            if (file == null)
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：file";
                baseResult.StatusMessage = "请选择要上传的文件";
            }

            if (isValid)
            {
                var webUpload = new WebUpload();
                var msg = string.Empty;

                msg = webUpload.FileSaveAs(file, subFolder, isThumbnail, isWatermark);
                var dic = JsonUtil.DataRowFromJson(msg);
                if (dic != null)
                {
                    var status = dic["status"].ToInt();
                    if (status == 1)
                    {
                        var host = "http://" + ApiContext.Current.Request.Url.Authority;

                        fileInfo.FileName = dic["name"].ToString();
                        fileInfo.FilePath = dic["path"].ToString();
                        fileInfo.FileSize = int.Parse(dic["size"].ToString());
                        fileInfo.FileExtension = dic["ext"].ToString();

                        baseResult.RecordCount = 1;
                        baseResult.Status = true;
                        baseResult.StatusCode = Status.Ok.ToString();
                        baseResult.StatusMessage = Status.Ok.ToDescription();
                    }
                    else
                    {
                        baseResult.Status = false;
                        baseResult.StatusCode = Status.Error.ToString();
                        baseResult.StatusMessage = Status.Error.ToDescription();
                    }
                }
            }

            var jsonResult = new JsonResult<PhotoInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = fileInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }

        #endregion

        #region 删除

        /// <summary>
        /// 删除
        /// </summary>
        /// <param name="filePath">文件路径</param>
        /// <returns></returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<PhotoInfo>))]
        public HttpResponseMessage Delete(string filePath)
        {
            var baseResult = new BaseResult();
            var fileInfo = new PhotoInfo();

            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //Get Parameter

            if (filePath.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：filePath";
                baseResult.StatusMessage = "请提供文件路径";
            }
            else if (!IsSafeUploadFilePath(filePath))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：filePath";
                baseResult.StatusMessage = "文件路径不合法";
            }

            if (isValid)
            {
                var msg = string.Empty;


                var fileExt = Utils.GetFileExt(filePath); //文件扩展名，不含“.”

                //检查文件扩展名是否合法
                if (!CheckFileExt(fileExt))
                {
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "不允许删除" + fileExt + "类型的文件！";
                }
                //检查是否是图片
                else if (!IsImage(fileExt))
                {
                    baseResult.Status = false;
                    baseResult.StatusCode = Status.Error.ToString();
                    baseResult.StatusMessage = "只允许删除图片文件！";
                }
                else
                {
                    try
                    {
                        Utils.DeleteUpFile(filePath);

                        baseResult.RecordCount = 1;
                        baseResult.Status = true;
                        baseResult.StatusCode = Status.Ok.ToString();
                        baseResult.StatusMessage = Status.Ok.ToDescription();
                    }
                    catch (Exception ex)
                    {
                        LogUtil.WriteException(ex);

                        baseResult.Status = false;
                        baseResult.StatusCode = Status.Error.ToString();
                        baseResult.StatusMessage = Status.Error.ToDescription();
                    }
                }
            }

            var jsonResult = new JsonResult<PhotoInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = fileInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }

        #endregion

        #region Base64上传照片

        /// <summary>
        /// Base64上传照片
        /// </summary>
        /// <param name="subFolder">子目录</param>
        /// <param name="base64Object">图片Base64字符串、长度、文件名：{base64String:"",base64Length:"",fileName:""}</param>
        /// <param name="isWatermark">默认不打水印</param>
        /// <param name="isThumbnail">默认不生成缩略图</param>
        /// <remarks>利用HTML5的特性，进行Base64图片上传</remarks>
        /// <returns>文件信息</returns>
        [HttpPost]
        [SwaggerResponse(HttpStatusCode.OK, Type = typeof(JsonResult<PhotoInfo>))]
        public HttpResponseMessage Base64UploadPhoto([FromBody] JObject base64Object, string subFolder = "Photo", bool isWatermark = false, bool isThumbnail = false)
        {
            var baseResult = new BaseResult();
            var fileInfo = new PhotoInfo();

            var isValid = true;

            var userInfo = ApiContext.GetUserInfo();
            if (userInfo.Id.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = Status.UserNotLogin.ToString();
                baseResult.StatusMessage = Status.UserNotLogin.ToDescription();
            }
            //Get Parameter
            if (subFolder.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：subFolder";
                baseResult.StatusMessage = "请提供子目录";
            }
            else if (!IsSafeSubFolder(subFolder))
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：subFolder";
                baseResult.StatusMessage = "子目录名称不合法";
            }

            var base64String = string.Empty;
            var base64Length = 0;
            var fileName = string.Empty;
            if (isValid && base64Object == null)
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：base64";
                baseResult.StatusMessage = "请选择要上传的图片";
            }
            if (isValid)
            {
                base64String = base64Object["base64String"] != null ? base64Object["base64String"].ToObject<string>() : string.Empty;
                base64Length = base64Object["base64Length"] != null ? base64Object["base64Length"].ToObject<int>() : 0;
                fileName = base64Object["fileName"] != null ? base64Object["fileName"].ToObject<string>() : string.Empty;
            }

            if (isValid && base64String.IsNullOrEmpty())
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：base64";
                baseResult.StatusMessage = "请选择要上传的图片";
            }
            else if (isValid && base64Length > 0 && base64String.Length != base64Length)
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：base64";
                baseResult.StatusMessage = "文件传输失败，请重试！";
            }
            else if (isValid && base64String.IndexOf("base64,", StringComparison.OrdinalIgnoreCase) < 0)
            {
                isValid = false;
                baseResult.StatusCode = "非法参数：base64";
                baseResult.StatusMessage = "图片Base64格式不正确！";
            }
            else if (isValid && IsBase64ImageTooLarge(base64String))
            {
                isValid = false;
                baseResult.StatusCode = Status.Error.ToString();
                baseResult.StatusMessage = "文件超过限制的大小！！";
            }

            if (isValid)
            {
                var webUpload = new WebUpload();
                var uploadedFileName = string.Empty;
                var msg = string.Empty;

                base64String = base64String.Substring(base64String.IndexOf("base64,", StringComparison.OrdinalIgnoreCase) + 7);
                msg = webUpload.Base64SaveAs(base64String, out uploadedFileName, subFolder, isThumbnail);
                var dic = JsonUtil.DataRowFromJson(msg);
                if (dic != null)
                {
                    var status = dic["status"].ToInt();
                    if (status == 1)
                    {
                        var host = "http://" + ApiContext.Current.Request.Url.Authority;

                        fileInfo.FileName = dic["name"].ToString();
                        fileInfo.FilePath = dic["path"].ToString();
                        fileInfo.FileSize = int.Parse(dic["size"].ToString());
                        fileInfo.FileExtension = dic["ext"].ToString();

                        baseResult.RecordCount = 1;
                        baseResult.Status = true;
                        baseResult.StatusCode = Status.Ok.ToString();
                        baseResult.StatusMessage = Status.Ok.ToDescription();
                    }
                    else
                    {
                        baseResult.Status = false;
                        baseResult.StatusCode = Status.Error.ToString();
                        baseResult.StatusMessage = Status.Error.ToDescription();
                    }
                }
            }

            var jsonResult = new JsonResult<PhotoInfo>
            {
                Result = baseResult.Result,
                RecordCount = baseResult.RecordCount,
                Status = baseResult.Status,
                StatusCode = baseResult.StatusCode,
                StatusMessage = baseResult.StatusMessage,
                Data = fileInfo
            };

            return Request.CreateResponse(HttpStatusCode.OK, jsonResult);
        }
        #endregion

        #region 文件信息
        /// <summary>
        /// 文件信息
        /// </summary>
        public class PhotoInfo
        {
            /// <summary>
            /// 文件名
            /// </summary>
            public string FileName { get; set; }
            /// <summary>
            /// 文件路径
            /// </summary>
            public string FilePath { get; set; }
            /// <summary>
            /// 文件大小（k）
            /// </summary>
            public int FileSize { get; set; }
            /// <summary>
            /// 文件扩展名
            /// </summary>
            public string FileExtension { get; set; }
        }
        #endregion
    }
}

