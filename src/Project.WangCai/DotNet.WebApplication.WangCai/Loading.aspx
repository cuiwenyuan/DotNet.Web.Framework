<%@ Page Language="C#" AutoEventWireup="true" Inherits="Loading" CodeBehind="Loading.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><%= BaseSystemInfo.SoftFullName%> - Loading</title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <script>
        if (this.top.location !== this.self.location) {
            this.top.location = this.self.location;
        }
    </script>
</head>
<body onload="redirectUrl()">
    <table width="100%" height="380" border="0" cellpadding="4" cellspacing="0">
        <tr>
            <td align="center" valign="middle">
                <%
                    var tip = "转入中，请稍候... ";	
                %>
                <%=tip%><img src="Images/loading.gif" width="58px" height="58px" align="absmiddle" />
            </td>
        </tr>
    </table>

    <script>
        function redirectUrl(oToHide) {
            location.href = "<%=GetRedirectUrl()%>";
        }
    </script>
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
