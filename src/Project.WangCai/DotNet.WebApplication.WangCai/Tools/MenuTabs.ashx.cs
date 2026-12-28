using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.SessionState;
using System.Web;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;
using System.Data;
using System.Text;

namespace DotNet.WebApplication.Tools
{
    /// <summary>
    /// 菜单处理页
    /// </summary>
    public class MenuTabs : IHttpHandler, IRequiresSessionState
    {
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
            switch (action)
            {
                case "gettopmenulist": //获取顶部菜单
                    GetTopMenuList(context);
                    break;
                case "getmenulist": //获取菜单
                    GetMenuList(context);
                    break;
                case "gettab": //获取标签页
                    GetTab(context);
                    break;
                //default: //普通上传
                //    UploadFile(context);
                //    break;
            }

        }

        #region 获取顶级菜单
        private void GetTopMenuList(HttpContext context)
        {
            //获取当前子系统下的一级菜单
            var userModuleList = Business.WebUtil.GetUserPermissionList(_currentUserInfo, _currentUserInfo.Id, BaseSystemInfo.SystemCode);
            if (userModuleList != null)
            {
                var entityTop = userModuleList?.FirstOrDefault(entity => 
                    entity.IsMenu == 1 && entity.Deleted == 0 && entity.Enabled == 1 && 
                    entity.ParentId == 0 && entity.Code == BaseSystemInfo.RootMenuCode);
                if (entityTop != null)
                {
                    var entityList = userModuleList.Where(entity => entity.IsMenu == 1 && entity.Deleted == 0 && entity.Enabled == 1 && entity.ParentId == entityTop.Id).OrderBy(entity => entity.SortCode).ThenBy(entity => entity.Id);
                    if (entityList != null)
                    {
                        foreach (var entity in entityList)
                        {
                            context.Response.Write("<div class=\"list-group\">\n");
                            context.Response.Write("<h1 title=\"" + entity.Name + "\">");
                            if (!entity.ImageUrl.IsNullOrEmpty())
                            {
                                context.Response.Write("<img src=\"" + entity.ImageUrl + "\" />");
                            }
                            context.Response.Write("</h1>\n");
                            context.Response.Write("</div>\n");
                        }
                    }
                }
            }
        }
        #endregion

        #region 获取菜单
        private void GetMenuList(HttpContext context)
        {
            var userModuleList = Business.WebUtil.GetUserPermissionList(_currentUserInfo, _currentUserInfo.Id, BaseSystemInfo.SystemCode);
            if (userModuleList != null)
            {
                var entityTop = userModuleList?.FirstOrDefault(entity =>
                    entity.IsMenu == 1 && entity.Deleted == 0 && entity.Enabled == 1 &&
                    entity.ParentId == 0 && entity.Code == BaseSystemInfo.RootMenuCode);
                if (entityTop != null)
                {
                    GetSubMenu(context, userModuleList, entityTop.Id.ToString(), true);
                }
            }
        }
        private void GetSubMenu(HttpContext context, List<BaseModuleEntity> listModuleEntity, string parentId, bool isTop)
        {
            var entityList = listModuleEntity.Where(entity => entity.IsMenu == 1 && entity.Deleted == 0 && entity.Enabled == 1 && entity.ParentId.ToString().Equals(parentId)).OrderBy(entity => entity.SortCode).ThenBy(entity => entity.Id);
            //是否输出开始标签
            var writeStart = false;
            var i = 0;
            foreach (var entity in entityList)
            {
                i++;
                //如果是顶级导航
                if (isTop)
                {
                    context.Response.Write("<div class=\"list-group\">\n");
                    context.Response.Write("<h1 title=\"" + entity.Name + "\"");
                    if (!entity.NavigateUrl.IsNullOrEmpty())
                    {
                        context.Response.Write(" id=\"" + entity.Id + "\" navurl=\"" + entity.NavigateUrl + "\" target=\"" + entity.Target + "\">");
                    }
                    else
                    {
                        context.Response.Write(">");
                    }
                    if (!entity.ImageUrl.IsNullOrEmpty())
                    {
                        context.Response.Write("<img src=\"" + entity.ImageUrl + "\" />");
                    }
                    else
                    {
                        context.Response.Write("<img src=\"/skin/default/nav/default.png\"/>");
                    }
                    context.Response.Write("</h1>\n");
                    context.Response.Write("<div class=\"list-wrap\">\n");
                    if (!entity.NavigateUrl.IsNullOrEmpty())
                    {
                        //context.Response.Write("<a href=\"" + entity.NavigateUrl + "\" target=\"" + entity.Target + "\">");
                        context.Response.Write("<a navurl=\"" + entity.NavigateUrl + "\" onclick=\"openTab('" + entity.Id + "','" + entity.NavigateUrl + "','" + entity.Name + "')\" href =\"javascript:;\">");
                        context.Response.Write("<h2>" + entity.Name + "<i></i></h2></a>\n");
                    }
                    else
                    {
                        context.Response.Write("<h2>" + entity.Name + "<i></i></h2>\n");
                    }
                    //调用自身迭代
                    GetSubMenu(context, listModuleEntity, entity.Id.ToString(), false);
                    context.Response.Write("</div>\n");
                    context.Response.Write("</div>\n");
                }
                else //下级导航
                {
                    if (!writeStart)
                    {
                        writeStart = true;
                        context.Response.Write("<ul>\n");
                    }
                    context.Response.Write("<li>\n");
                    context.Response.Write("<a navid=\"" + entity.Id + "\"");
                    if (!entity.NavigateUrl.IsNullOrEmpty())
                    {
                        //context.Response.Write(" href=\"" + entity.NavigateUrl + "\"");
                        context.Response.Write(" navurl=\"" + entity.NavigateUrl + "\" onclick=\"openTab('" + entity.Id + "','" + entity.NavigateUrl + "','" + entity.Name + "')\" href =\"javascript:;\"");
                    }
                    if (!entity.ImageUrl.IsNullOrEmpty())
                    {
                        context.Response.Write(" menuicon=\"" + entity.ImageUrl + "\"");
                    }
                    //context.Response.Write(" target=\"" + entity.Target + "\">\n");
                    context.Response.Write(">\n");
                    context.Response.Write("<span>" + entity.Name + "</span>\n");
                    context.Response.Write("</a>\n");
                    //调用自身迭代
                    GetSubMenu(context, listModuleEntity, entity.Id.ToString(), false);
                    context.Response.Write("</li>\n");

                    if (i == entityList.ToList<BaseModuleEntity>().Count())
                    {
                        context.Response.Write("</ul>\n");
                    }
                }
            }
        }
        #endregion

        private void GetTab(HttpContext context)
        {
            var userModuleList = Business.WebUtil.GetUserPermissionList(_currentUserInfo, _currentUserInfo.Id, BaseSystemInfo.SystemCode);
            //if (userModuleList != null)
            //{
            //    var entityTop = userModuleList.FirstOrDefault(entity =>
            //        entity.IsMenu == 1 && entity.Deleted == 0 && entity.Enabled == 1 &&
            //        entity.ParentId == 0 && entity.Code == BaseSystemInfo.RootMenuCode);
            //}

            //if (entityTop != null)
            //{
            //    GetSubTab(context, userModuleList, entityTop.Id, true);
            //}
            var sb = PoolUtil.StringBuilder.Get();
            if (userModuleList != null)
            {
                var entityList = userModuleList.Where(entity => entity.IsMenu == 1 && entity.Deleted == 0 && entity.Enabled == 1).OrderBy(entity => entity.SortCode).ThenBy(entity => entity.Id);
                if (entityList != null)
                {
                    sb.Append("[");
                    var i = 1;
                    foreach (var entity in entityList)
                    {
                        if (!entity.NavigateUrl.IsNullOrEmpty())
                        {
                            sb.Append("{");
                            sb.Append("\"id\": " + entity.Id + ",");
                            sb.Append("\"url\": \"" + entity.NavigateUrl + "\",");
                            sb.Append("\"type\": \"iframe\",");
                            sb.Append("\"title\": \"" + entity.Name + "\"");
                            if (entityList.Count() != i)
                            {
                                sb.Append("},");
                            }
                            else
                            {
                                sb.Append("}");
                            }
                        }

                        i++;
                    }
                    sb.Append("]");
                }
            }

            context.Response.Write(new AshxResult().Success(sb.Return()));
            return;
        }

        public bool IsReusable => false;
    }
}
