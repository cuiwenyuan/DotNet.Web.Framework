<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Main.aspx.cs" Inherits="DotNet.WebApplication.Main" %>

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
    <link href="zui/global.css" rel="stylesheet">
    <link href="skin/default/style.css" rel="stylesheet" />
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
            <div class="nav-left"><img src="skin/default/splash.png" alt="<%= BaseSystemInfo.SoftFullName%>" /></div>
            <div id="main-nav" class="main-nav"></div>
            <div class="nav-right">
                <div class="info">
                    <i></i>
                    <span><%=UserInfo.UserName %><br /><%=UserInfo.RealName %></span>
                </div>
                <div class="option">
                    <i></i>
                    <div class="drop-wrap">
                        <div class="arrow"></div>
                        <ul class="item">
                            <li>
                                <a href="OA.aspx" target="fraContent">返回首页</a>
                            </li>
                            <li>
                                <a href="/Modules/Base/User/BaseUserInfo.aspx" onclick="linkMenuTree(false, '');" target="fraContent">我的信息</a>
                            </li>
                            <li>
                                <a href="/Modules/Base/User/BaseChangePassword.aspx" onclick="linkMenuTree(false, '');" target="fraContent">修改密码</a>
                            </li>
                            <li>
                                <a href="javascript:;" onclick="clearServerCache();" ><span class="icon icon-trash"></span> 清空缓存</a>
                            </li>
                            <li>
                                <a href="Logouting.aspx">注销退出</a>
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
            <iframe id="fraContent" name="fraContent" src="OA.aspx"></iframe>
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
    <script src="skin/default/layout.js?timestamp=new Date().getTime()"></script>
    <script src="js/ClearServerCache.js"></script>
    <% if (BaseSystemInfo.CheckOnline)
        {
    %>
    <script src="js/refresh.js?timestamp=new Date().getTime()"></script>
    <%
        }
    %>
</body>
</html>
