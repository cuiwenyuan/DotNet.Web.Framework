<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MainTabs.aspx.cs" Inherits="DotNet.WebApplication.MainTabs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="apple-mobile-web-app-capable" content="yes" />
    <title><%= BaseSystemInfo.SoftFullName%></title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <script>
        if (this.top.location !== this.self.location) {
            this.top.location = this.self.location;
        }
    </script>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <link href="zui/lib/tabs/zui.tabs.css" rel="stylesheet">
    <link href="zui/global.css" rel="stylesheet">
    <link href="skin/default/style.tabs.css?timestamp=<%= DateTime.Now.Ticks %>" rel="stylesheet" />
</head>
<body class="indexbody">
    <form id="form1" runat="server">
        <!--全局菜单-->
        <a class="btn-programs" onclick="togglePopMenu();"></a>
        <div id="pop-menu" class="pop-menu">
            <div class="pop-box">
                <h1 class="title"><i></i>快速导航</h1>
                <i class="close" onclick="togglePopMenu();">关闭</i>
                <div class="list-box"></div>
            </div>
            <i class="arrow">箭头</i>
        </div>
        <!--/全局菜单-->

        <div class="main-top">
            <a class="icon-menu"></a>
            <div class="nav-left">
                <img src="skin/default/splash.png" alt="<%= BaseSystemInfo.SoftFullName%>" /></div>
            <div id="main-nav" class="main-nav"></div>
            <div class="nav-right">
                <div class="info">
                    <i></i>
                    <span><%=UserInfo.UserName %><br />
                        <%=UserInfo.RealName %></span>
                </div>
                <div class="option">
                    <i></i>
                    <div class="drop-wrap">
                        <div class="arrow"></div>
                        <ul class="item">
                            <li>
                                <a href="javascript:;" onclick="openTab('BaseUserInfo','/Modules/Base/User/BaseUserInfo.aspx');" ><span class="icon icon-user"></span> 我的信息</a>
                            </li>
                            <li>
                                <a href="javascript:;" onclick="openTab('BaseChangePassword','/Modules/Base/User/BaseChangePassword.aspx');" ><span class="icon icon-lock"></span> 修改密码</a>
                            </li>
                            <li>
                                <a href="javascript:;" onclick="clearServerCache();" ><span class="icon icon-trash"></span> 清空缓存</a>
                            </li>
                            <li>
                                <a href="Logouting.aspx"><span class="icon icon-off"></span> 注销退出</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <div class="main-left">
            <h1 class="logo"></h1>
            <div id="sidebar-nav" class="sidebar-nav"></div>
        </div>

        <div class="main-container">
            <div id="myTabs" class="tabs">
                <nav class="tabs-navbar"></nav>
                <nav class="tabs-container"></nav>
            </div>
        </div>
        <asp:HiddenField ID="hfReturnUrl" Value="Default.aspx" runat="server" />
    </form>
    <!-- jQuery -->
    <script src="zui/lib/jquery/jquery-3.7.1.min.js"></script>
    <script src="zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="zui/lib/ieonly/html5shiv.js"></script>
    <script src="zui/lib/ieonly/respond.js"></script>
    <script src="zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
    <script src="js/layer/layer.js"></script>
    <script src="js/default.js"></script>
    <script src="js/My97DatePicker/WdatePicker.js"></script>
    <script src="js/common.js"></script>
    <script src="skin/default/jquery.nicescroll.js"></script>
    <script src="zui/lib/tabs/zui.tabs.2018.js?timestamp=<%= DateTime.Now.Ticks %>"></script>
    <script src="skin/default/layout.tabs.js?timestamp=<%= DateTime.Now.Ticks %>"></script>
    <script src="js/ClearServerCache.js"></script>
    <% if (BaseSystemInfo.CheckOnline)
        {
    %>
    <script src="js/refresh.js?timestamp=<%= DateTime.Now.Ticks %>"></script>
    <%
        }
    %>
</body>
</html>
