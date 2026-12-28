<%@ WebHandler Language="C#" Class="Refresh" %>

using System;
using System.Web;
using System.Collections;

using DotNet.Business;

public class Refresh : IHttpHandler
{

    public void ProcessRequest(HttpContext context)
    {
        RemoveAllCache();
    }

    void RemoveAllCache()
    {
        var cache = HttpRuntime.Cache;
        var cacheEnumerator = cache.GetEnumerator();
        var cacheArrayList = new ArrayList();

        while (cacheEnumerator.MoveNext())
        {
            cacheArrayList.Add(cacheEnumerator.Key);
        }

        foreach (string key in cacheArrayList)
        {
            cache.Remove(key);
        }

        // ShowCache();
    }

    // 显示所有缓存 
    void ShowCache()
    {
        var showCache = string.Empty;
        var cacheEnumerator = HttpRuntime.Cache.GetEnumerator();
        while (cacheEnumerator.MoveNext())
        {
            showCache += "缓存名<b>[" + cacheEnumerator.Key + "]</b><br />";
        }
        // this.Label1.Text = "当前网站总缓存数:" + HttpRuntime.Cache.Count + "<br />" + showCache;
    }

    public bool IsReusable => false;
}