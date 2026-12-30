using System.Text.RegularExpressions;

namespace DotNet.WebApi
{
    /// <summary>
    /// 日志敏感字段脱敏工具：统一遮蔽密码、密钥、令牌、验证码等键名对应的值，不依赖单个接口手工标注特性
    /// </summary>
    public static class SensitiveLogMasker
    {
        private const string SensitiveKeys = @"password|oldpassword|newpassword|confirmpassword|oldpasswordconfirm|secret|appsecret|appkey|client_secret|apikey|api_key|token|accesstoken|refreshtoken|jwttoken|captcha|verifycode|smscode|credential|privatekey";

        private static readonly Regex JsonFieldRegex = new Regex(
            "(\"(?:(" + SensitiveKeys + "))\"\\s*:\\s*)\"[^\"]*\"",
            RegexOptions.IgnoreCase | RegexOptions.Compiled);

        private static readonly Regex QueryOrFormRegex = new Regex(
            "((?:[?&;\\s,]|^)((?:(" + SensitiveKeys + "))\\s*=\\s*))([^&;\\s,}]*)",
            RegexOptions.IgnoreCase | RegexOptions.Compiled);

        /// <summary>
        /// 对 JSON 文本、URL Query、表单串或普通键值对文本中的敏感字段值统一替换为 ***
        /// </summary>
        public static string Mask(string text)
        {
            if (string.IsNullOrEmpty(text))
            {
                return text;
            }
            var result = JsonFieldRegex.Replace(text, m => m.Groups[1].Value + "\"***\"");
            result = QueryOrFormRegex.Replace(result, m => m.Groups[1].Value + "***");
            return result;
        }
    }
}
