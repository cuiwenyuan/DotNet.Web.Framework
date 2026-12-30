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
        private const int LockCount = 64;
        private static readonly object[] StripedLocks = CreateStripedLocks();

        private static object[] CreateStripedLocks()
        {
            var locks = new object[LockCount];
            for (var i = 0; i < locks.Length; i++)
            {
                locks[i] = new object();
            }
            return locks;
        }

        private static object GetLockForKey(string key)
        {
            return StripedLocks[(key.GetHashCode() & 0x7FFFFFFF) % LockCount];
        }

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
            lock (GetLockForKey(cacheKey))
            {
                var current = CacheUtil.Get<int>(cacheKey, false);
                if (current >= maxCount)
                {
                    return false;
                }
                CacheUtil.Set<int>(cacheKey, current + 1, retryAfter, false);
                return true;
            }
        }

        /// <summary>
        /// 判断给定 key 在当前时间窗口内是否未超过最大次数；未超过则计数并返回 true
        /// </summary>
        public static bool IsAllowed(string key, int maxCount, TimeSpan window)
        {
            return IsAllowed(key, maxCount, window, out _);
        }

        /// <summary>
        /// 判断给定 key 在当前时间窗口内的失败次数是否已达上限（只读，不计数）
        /// </summary>
        public static bool IsBlocked(string key, int maxFailCount, TimeSpan window, out TimeSpan retryAfter)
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
            int failCount;
            var blockCacheKey = "RateLimitFail:" + key + ":" + bucket;
            lock (GetLockForKey(blockCacheKey))
            {
                failCount = CacheUtil.Get<int>(blockCacheKey, false);
            }
            if (failCount < maxFailCount)
            {
                return false;
            }
            retryAfter = TimeSpan.FromTicks(Math.Max(0, (bucket + 1) * windowTicks - now.Ticks));
            return true;
        }

        /// <summary>
        /// 记录一次失败，返回当前窗口内累计失败次数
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
            var cacheKey = "RateLimitFail:" + key + ":" + bucket;
            var retryAfter = TimeSpan.FromTicks(Math.Max(0, (bucket + 1) * windowTicks - now.Ticks));
            lock (GetLockForKey(cacheKey))
            {
                var failCount = CacheUtil.Get<int>(cacheKey, false) + 1;
                CacheUtil.Set<int>(cacheKey, failCount, retryAfter, false);
                return failCount;
            }
        }

        /// <summary>
        /// 清除当前窗口的失败计数（认证成功后调用）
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
            CacheUtil.Remove("RateLimitFail:" + key + ":" + bucket, false);
        }
    }
}
