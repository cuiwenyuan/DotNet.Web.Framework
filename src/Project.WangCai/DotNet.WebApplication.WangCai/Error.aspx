<%@ Page Language="C#" AutoEventWireup="true" Inherits="Error" CodeBehind="Error.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>错误页 - <%= BaseSystemInfo.SoftFullName%></title>
    <!-- zui -->
    <link href='<%= ResolveUrl("~/zui/css/zui.min.css") %>' rel="stylesheet">
    <link href='<%= ResolveUrl("~/zui/global.css") %>' rel="stylesheet">
</head>
<body>
    <div class="container">
        <form id="form1" runat="server">
            <table class="table table-borderless">
                <tr>
                    <td class="text-center">
                        <h2><i class="icon icon-exclamation-sign icon-2x text-danger"></i>您当前的操作，导致系统出错，请立即将此页截图发送给系统管理员。</h2>
                    </td>
                </tr>
                <tr>
                    <td>
                        <pre><asp:Literal ID="litErrorMsg" runat="server" Mode="Encode"></asp:Literal><br><asp:Literal ID="litStackInfo" runat="server" Mode="Encode"></asp:Literal>
                        </pre>
                    </td>
                </tr>
                <tr>
                    <td class="text-center">
                        <a href='<%= ResolveUrl("~/Default.aspx") %>'>返回首页</a>
                    </td>
                </tr>
            </table>

        </form>
    </div>
    <!-- jQuery -->
    <script src='<%= ResolveUrl("~/zui/lib/jquery/jquery-3.7.1.min.js") %>'></script>
    <script src='<%= ResolveUrl("~/zui/lib/jquery/jquery-migrate-3.6.0.min.js") %>'></script>
    <!-- ZUI -->
    <script src='<%= ResolveUrl("~/zui/js/zui.min.js") %>'></script>
    <!--[if lt IE 9]>
    <script src="zui/lib/ieonly/html5shiv.js"></script>
    <script src="zui/lib/ieonly/respond.js"></script>
    <script src="zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
</body>
</html>

