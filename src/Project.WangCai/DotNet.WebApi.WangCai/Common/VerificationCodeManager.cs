using System;
using System.Collections.Generic;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;
using DotNet.Util;
using Newtonsoft.Json;

namespace DotNet.WebApi
{
    /// <summary>
    /// 验证码管理：生成、发送、缓存、一次性校验与频率限制
    /// 使用进程内缓存（CacheUtil isRedis=false），多节点部署时应改为共享 Redis 并统一 isRedis 开关。
    /// </summary>
    public static class VerificationCodeManager
    {
        /// <summary>修改邮箱场景</summary>
        public const string SceneChangeEmail = "change-email";

        /// <summary>修改手机场景</summary>
        public const string SceneChangeMobile = "change-mobile";

        /// <summary>忘记密码/重置密码场景</summary>
        public const string SceneResetPassword = "reset-password";

        /// <summary>小程序注册绑定手机号场景</summary>
        public const string SceneRegisterMobile = "register-mobile";

        private const int CodeLength = 6;
        private const int MaxVerifyAttempts = 5;
        private static readonly TimeSpan CodeExpiration = TimeSpan.FromMinutes(5);
        private static readonly TimeSpan SendInterval = TimeSpan.FromSeconds(60);

        /// <summary>
        /// 判断是否允许向目标发送验证码（发送频率限制）
        /// </summary>
        public static bool CanSend(string scene, string target)
        {
            return string.IsNullOrEmpty(CacheUtil.Get<string>(GetSendLockKey(scene, target), false));
        }

        /// <summary>
        /// 生成 6 位数字验证码（使用加密随机数）
        /// </summary>
        public static string GenerateCode()
        {
            var bytes = new byte[4];
            using (var rng = RandomNumberGenerator.Create())
            {
                rng.GetBytes(bytes);
            }
            var value = BitConverter.ToUInt32(bytes, 0) % 1000000;
            return value.ToString("D" + CodeLength);
        }

        /// <summary>
        /// 保存验证码并设置发送频率锁
        /// </summary>
        public static void SaveCode(string scene, string target, string code)
        {
            CacheUtil.Set<string>(GetCodeCacheKey(scene, target), code, CodeExpiration, false);
            CacheUtil.Remove(GetAttemptsKey(scene, target), false);
            CacheUtil.Set<string>(GetSendLockKey(scene, target), "1", SendInterval, false);
        }

        /// <summary>
        /// 校验并消费验证码（一次性），连续失败超过上限后自动失效
        /// </summary>
        public static bool Verify(string scene, string target, string code)
        {
            if (string.IsNullOrWhiteSpace(code))
            {
                return false;
            }
            var codeKey = GetCodeCacheKey(scene, target);
            var attemptsKey = GetAttemptsKey(scene, target);
            var attempts = CacheUtil.Get<int>(attemptsKey, false);
            if (attempts >= MaxVerifyAttempts)
            {
                CacheUtil.Remove(codeKey, false);
                CacheUtil.Remove(attemptsKey, false);
                return false;
            }
            var expected = CacheUtil.Get<string>(codeKey, false);
            if (string.IsNullOrEmpty(expected))
            {
                return false;
            }
            if (!FixedTimeEquals(expected, code.Trim()))
            {
                CacheUtil.Set<int>(attemptsKey, attempts + 1, CodeExpiration, false);
                return false;
            }
            CacheUtil.Remove(codeKey, false);
            CacheUtil.Remove(attemptsKey, false);
            return true;
        }

        /// <summary>
        /// 通过邮件发送验证码
        /// </summary>
        public static bool TrySendEmail(string scene, string email, out string error)
        {
            error = string.Empty;
            if (!CanSend(scene, email))
            {
                error = "发送过于频繁，请稍后再试";
                return false;
            }
            if (BaseSystemInfo.MailServer.IsNullOrEmpty() || BaseSystemInfo.MailUserName.IsNullOrEmpty() || BaseSystemInfo.MailPassword.IsNullOrEmpty())
            {
                error = "未设置邮箱发送服务";
                return false;
            }
            var code = GenerateCode();
            try
            {
                var subject = BaseSystemInfo.SoftFullName + "邮箱验证码";
                var body = "您的邮箱验证码为：" + code + "，有效期 5 分钟，请勿泄露给他人。";
                if (!MailUtil.Send(email, subject, body, "", "utf-8", false))
                {
                    error = "验证码发送失败";
                    return false;
                }
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);
                error = "验证码发送失败";
                return false;
            }
            SaveCode(scene, email, code);
            return true;
        }

        /// <summary>
        /// 通过短信发送验证码
        /// </summary>
        public static bool TrySendMobile(string scene, string mobile, out string error)
        {
            error = string.Empty;
            if (!CanSend(scene, mobile))
            {
                error = "发送过于频繁，请稍后再试";
                return false;
            }
            if (!DataUtil.ToBoolean(ConfigurationUtil.AppSettings("SmsEnabled", false), false))
            {
                error = "未开启短信服务";
                return false;
            }
            var accessKeyId = ConfigurationUtil.AppSettings("SmsAccessKeyId", false);
            var accessKeySecret = ConfigurationUtil.AppSettings("SmsAccessKeySecret", false);
            var signName = ConfigurationUtil.AppSettings("SmsSignName", false);
            var templateCode = ConfigurationUtil.AppSettings("SmsTemplateCode", false);
            var serviceUrl = ConfigurationUtil.AppSettings("SmsServiceUrl", false);
            if (accessKeyId.IsNullOrEmpty() || accessKeySecret.IsNullOrEmpty() || signName.IsNullOrEmpty() || templateCode.IsNullOrEmpty() || serviceUrl.IsNullOrEmpty())
            {
                error = "短信服务未配置";
                return false;
            }
            var code = GenerateCode();
            try
            {
                string message;
                var json = JsonConvert.SerializeObject(new Dictionary<string, object> { { "code", code } });
                var param = new Dictionary<string, object> { { "code", code } };
                var success = SmsUtil.Send(out message, mobile, json, templateCode, serviceUrl, accessKeyId, accessKeySecret, signName, param);
                if (!success)
                {
                    LogUtil.WriteLog("短信验证码发送失败：" + message, "Exception");
                    error = "验证码发送失败";
                    return false;
                }
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);
                error = "验证码发送失败";
                return false;
            }
            SaveCode(scene, mobile, code);
            return true;
        }

        private static string GetCodeCacheKey(string scene, string target)
        {
            return "VerificationCode:" + scene + ":" + Normalize(target);
        }

        private static string GetSendLockKey(string scene, string target)
        {
            return "VerificationCode:SendLock:" + scene + ":" + Normalize(target);
        }

        private static string GetAttemptsKey(string scene, string target)
        {
            return "VerificationCode:Attempts:" + scene + ":" + Normalize(target);
        }

        private static string Normalize(string target)
        {
            return (target ?? string.Empty).Trim().ToLowerInvariant();
        }

        private static bool FixedTimeEquals(string expected, string actual)
        {
            var expectedBytes = Encoding.UTF8.GetBytes(expected ?? string.Empty);
            var actualBytes = Encoding.UTF8.GetBytes(actual ?? string.Empty);
            if (expectedBytes.Length != actualBytes.Length)
            {
                return false;
            }
            var diff = 0;
            for (var i = 0; i < expectedBytes.Length; i++)
            {
                diff |= expectedBytes[i] ^ actualBytes[i];
            }
            return diff == 0;
        }
    }
}
