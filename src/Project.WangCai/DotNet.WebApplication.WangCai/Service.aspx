<%@ Page Language="C#" AutoEventWireup="true" Inherits="Service" CodeBehind="Service.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>服务 - <%= BaseSystemInfo.SoftFullName%></title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <link href="zui/global.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <form id="form1" runat="server">
            <table class="table table-borderless">
                <tr>
                    <td class="text-center">
                        <h2>Service</h2>
                    </td>
                </tr>
                <tr>
                    <td>This is service page.
                    </td>
                </tr>
                <tr>
                    <td class="text-center">
                        <a href="Default.aspx">Home</a>
                    </td>
                </tr>
            </table>

        </form>
    </div>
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
</body>
</html>