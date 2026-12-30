using System;
using DotNet.Util;

namespace DotNet.WebApi
{
    /// <summary>
    /// 基于进程内缓存（isRedis=false）的固定窗口计数限流器
    /// 多节点部署时应改为共享 Redis 并统一 isRedis 开关
    /// </summary>
    public static class RateLimiter
    {
        /// <summary>
        /// 判断给定 key 在当前时间窗口内是否未超过最大次数；未超过则计数并返回 true
        /// </summary>
        /// <param name="key">限流维度（如 action:ip / action:account）</param>
        /// <param name="maxCount">窗口内允许的最大次数</param>
        /// <param name="window">时间窗口</param>
        /// <param name="retryAfter">距离窗口重置的剩余时间</param>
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
            var bucketEndTicks = (bucket + 1) * windowTicks;
            retryAfter = TimeSpan.FromTicks(Math.Max(0, bucketEndTicks - now.Ticks));
            var cacheKey = "RateLimit:" + key + ":" + bucket;
            var current = CacheUtil.Get<int>(cacheKey, false);
            if (current >= maxCount)
            {
                return false;
            }
            CacheUtil.Set<int>(cacheKey, current + 1, retryAfter, false);
            return true;
        }

        /// <summary>
        /// 判断给定 key 在当前时间窗口内是否未超过最大次数；未超过则计数并返回 true
        /// </summary>
        public static bool IsAllowed(string key, int maxCount, TimeSpan window)
        {
            return IsAllowed(key, maxCount, window, out _);
        }
    }
}
