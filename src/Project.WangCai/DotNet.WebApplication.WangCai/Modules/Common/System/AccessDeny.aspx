<%@ Page Language="C#" AutoEventWireup="True" Inherits="AccessDeny" CodeBehind="AccessDeny.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>访问被拒绝</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../../zui/global.css" rel="stylesheet">
    <link href="../../../js/jquery.autocomplete.css" rel="stylesheet">
</head>
<body>
    <form id="form1" method="post" runat="server">
        <div class="col-xs-1 col-sm-2 col-md-2 col-lg-3">
        </div>
        <div class="col-xs-10 col-sm-8 col-md-8 col-lg-6">

            <h2><i class="icon icon-warning-sign icon-2x text-danger"></i>访问被拒绝</h2>
            可能原因如下，请与主管联系，如仍有疑问请联系管理员。<br />
            1、您已退出登录, 请重新登录。<br />
            2、您未被授权访问该页面。<br />
            <br />
            <asp:Button ID="btnBack" Visible="false" runat="server" Text="返回首页(B)" CssClass="Button" AccessKey="B"
                TabIndex="2" OnClick="btnBack_Click" />
        </div>
        <asp:HiddenField ID="hfReturnUrl" runat="server" />
    </form>
</body>
</html>
