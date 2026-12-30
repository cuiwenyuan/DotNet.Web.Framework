using System;
using DotNet.Business;
using DotNet.Util;

/// <summary>
/// 列表页个人参数（每页显示条数等）读取缓存：同一用户 + 参数编码的结果缓存 10 分钟，
/// 避免列表页每次翻页/查询都执行一次参数表查询
/// </summary>
public static class WebParameterCache
{
    private static readonly TimeSpan CacheDuration = TimeSpan.FromMinutes(10);

    /// <summary>
    /// 获取当前用户某编码的参数值（等价于 BaseParameterManager.GetParameter("User", userInfo.Id, parameterCode)，带缓存）
    /// </summary>
    public static string GetParameter(DotNet.Util.BaseUserInfo userInfo, string parameterCode)
    {
        if (userInfo == null)
        {
            return string.Empty;
        }
        var userId = userInfo.Id;
        var cacheKey = "PageParameter:" + userId + ":" + parameterCode;
        var value = CacheUtil.Get<string>(cacheKey, false);
        if (string.IsNullOrEmpty(value))
        {
            var manager = new BaseParameterManager(userInfo);
            value = manager.GetParameter("User", userId, parameterCode) ?? string.Empty;
            // 只缓存非空值：未配置参数时行为与改造前一致（每次查库返回空串）
            if (!string.IsNullOrEmpty(value))
            {
                CacheUtil.Set<string>(cacheKey, value, CacheDuration, false);
            }
        }
        return value;
    }
}
