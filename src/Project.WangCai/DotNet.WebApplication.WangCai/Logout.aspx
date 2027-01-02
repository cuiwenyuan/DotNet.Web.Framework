<%@ Page Language="C#" AutoEventWireup="true" Inherits="Logout" CodeBehind="Logout.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><%= BaseSystemInfo.SoftFullName%> - 退出</title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <script>
        if (this.top.location !== this.self.location) {
            this.top.location = this.self.location;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="hfReturnUrl" Value="Login.aspx" runat="server" />
    </form>
    <!-- jQuery -->
    <script src="zui/lib/jquery/jquery-3.8.0.min.js"></script>
    <script src="zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="zui/lib/ieonly/html5shiv.js"></script>
    <script src="zui/lib/ieonly/respond.js"></script>
    <script src="zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
</body>
</html>
