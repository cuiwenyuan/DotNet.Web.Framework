using System;
using DotNet.Util;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// 登录/注册失败次数限制与尝试频率限制（基于进程内缓存 CacheUtil，isRedis=false）
    /// 多节点部署时应改为共享 Redis 并统一 isRedis 开关
    /// </summary>
    public static class LoginGuard
    {
        private const string FailPrefix = "LoginGuard:Fail:";
        private const string RatePrefix = "LoginGuard:Rate:";

        /// <summary>
        /// 固定窗口频率限制：窗口内未超过 maxCount 则计数并返回 true
        /// </summary>
        public static bool IsAllowed(string key, int maxCount, TimeSpan window, out TimeSpan retryAfter)
        {
            retryAfter = TimeSpan.Zero;
            if (maxCount <= 0 || string.IsNullOrEmpty(key))
            {
                return false;
            }
            if (window <= TimeSpan.Zero)
            {
                window = TimeSpan.FromMinutes(1);
            }
            var now = DateTime.UtcNow;
            var windowTicks = window.Ticks;
            var bucket = now.Ticks / windowTicks;
            retryAfter = TimeSpan.FromTicks(Math.Max(0, (bucket + 1) * windowTicks - now.Ticks));
            var cacheKey = RatePrefix + key + ":" + bucket;
            var current = CacheUtil.Get<int>(cacheKey, false);
            if (current >= maxCount)
            {
                return false;
            }
            CacheUtil.Set<int>(cacheKey, current + 1, retryAfter, false);
            return true;
        }

        /// <summary>
        /// 是否已在当前窗口内失败达到上限（达到后拒绝登录一段时间）
        /// </summary>
        public static bool IsLocked(string key, int maxFailCount, TimeSpan window, out TimeSpan retryAfter)
        {
            retryAfter = TimeSpan.Zero;
            if (maxFailCount <= 0 || string.IsNullOrEmpty(key))
            {
                return false;
            }
            if (window <= TimeSpan.Zero)
            {
                window = TimeSpan.FromMinutes(15);
            }
            var now = DateTime.UtcNow;
            var windowTicks = window.Ticks;
            var bucket = now.Ticks / windowTicks;
            var failCount = CacheUtil.Get<int>(FailPrefix + key + ":" + bucket, false);
            if (failCount < maxFailCount)
            {
                return false;
            }
            retryAfter = TimeSpan.FromTicks(Math.Max(0, (bucket + 1) * windowTicks - now.Ticks));
            return true;
        }

        /// <summary>
        /// 记录一次失败（与 IsLocked 使用相同的窗口计算方式）
        /// </summary>
        public static int RecordFailure(string key, TimeSpan window)
        {
            if (string.IsNullOrEmpty(key))
            {
                return 0;
            }
            if (window <= TimeSpan.Zero)
            {
                window = TimeSpan.FromMinutes(15);
            }
            var now = DateTime.UtcNow;
            var windowTicks = window.Ticks;
            var bucket = now.Ticks / windowTicks;
            var cacheKey = FailPrefix + key + ":" + bucket;
            var failCount = CacheUtil.Get<int>(cacheKey, false) + 1;
            var retryAfter = TimeSpan.FromTicks(Math.Max(0, (bucket + 1) * windowTicks - now.Ticks));
            CacheUtil.Set<int>(cacheKey, failCount, retryAfter, false);
            return failCount;
        }

        /// <summary>
        /// 清除当前窗口的失败计数（登录成功后调用）
        /// </summary>
        public static void ClearFailure(string key, TimeSpan window)
        {
            if (string.IsNullOrEmpty(key))
            {
                return;
            }
            if (window <= TimeSpan.Zero)
            {
                window = TimeSpan.FromMinutes(15);
            }
            var now = DateTime.UtcNow;
            var bucket = now.Ticks / window.Ticks;
            CacheUtil.Remove(FailPrefix + key + ":" + bucket, false);
        }

        /// <summary>
        /// 把剩余等待时间转换为友好提示用的分钟数（至少 1 分钟）
        /// </summary>
        public static int ToWaitMinutes(TimeSpan retryAfter)
        {
            var minutes = (int)Math.Ceiling(retryAfter.TotalMinutes);
            return minutes < 1 ? 1 : minutes;
        }
    }
}
