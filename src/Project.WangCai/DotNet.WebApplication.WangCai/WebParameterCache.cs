using System;
using DotNet.Business;
using DotNet.Util;

/// <summary>
/// 列表页个人参数（每页显示条数等）读写封装：读缓存 10 分钟（空值占位短缓存 30 秒防穿透），写入后同步失效并回填缓存。
/// </summary>
public static class WebParameterCache
{
    private const string CacheKeyPrefix = "PageParameter:";
    private const string EmptyPlaceholder = "\u0000";
    private static readonly TimeSpan CacheDuration = TimeSpan.FromMinutes(10);
    private static readonly TimeSpan EmptyCacheDuration = TimeSpan.FromSeconds(30);

    private static string GetCacheKey(string userId, string parameterCode)
    {
        return CacheKeyPrefix + userId + ":" + parameterCode;
    }

    /// <summary>
    /// 获取当前用户某编码的参数值（带缓存，未配置过的参数值以短时效占位缓存减少翻页回源）
    /// </summary>
    public static string GetParameter(DotNet.Util.BaseUserInfo userInfo, string parameterCode)
    {
        if (userInfo == null || parameterCode.IsNullOrEmpty())
        {
            return string.Empty;
        }
        var cacheKey = GetCacheKey(userInfo.Id, parameterCode);
        var cached = CacheUtil.Get<string>(cacheKey, false);
        if (cached != null)
        {
            return cached == EmptyPlaceholder ? string.Empty : cached;
        }
        var manager = new BaseParameterManager(userInfo);
        var value = manager.GetParameter("User", userInfo.Id, parameterCode) ?? string.Empty;
        CacheUtil.Set<string>(cacheKey, value.Length == 0 ? EmptyPlaceholder : value, value.Length == 0 ? EmptyCacheDuration : CacheDuration, false);
        return value;
    }

    /// <summary>
    /// 统一写入当前用户参数，写库成功后立即清除旧缓存并回填最新值，避免下一次读取命中旧缓存
    /// </summary>
    public static bool SetParameter(DotNet.Util.BaseUserInfo userInfo, string parameterCode, string value)
    {
        if (userInfo == null || parameterCode.IsNullOrEmpty())
        {
            return false;
        }
        var manager = new BaseParameterManager(userInfo);
        var result = manager.SetParameter("User", userInfo.Id, parameterCode, value ?? string.Empty);
        var cacheKey = GetCacheKey(userInfo.Id, parameterCode);
        CacheUtil.Remove(cacheKey, false);
        if (result > 0)
        {
            var val = value ?? string.Empty;
            CacheUtil.Set<string>(cacheKey, val.Length == 0 ? EmptyPlaceholder : val, val.Length == 0 ? EmptyCacheDuration : CacheDuration, false);
            return true;
        }
        return false;
    }
}
