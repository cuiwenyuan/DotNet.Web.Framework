<%@ Page Language="C#" AutoEventWireup="true" Inherits="Oa" Codebehind="OA.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>OA - <%= BaseSystemInfo.SoftFullName%></title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <link href="zui/global.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i><a href="OA.aspx">首页</a></li>
        </ol>
        <form id="form1" runat="server">


        </form>
    </div>
</body>
</html>
