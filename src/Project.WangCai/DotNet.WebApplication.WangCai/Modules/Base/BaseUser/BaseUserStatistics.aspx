<%@ Import Namespace="DotNet.Util" %>
<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserStatistics" Codebehind="BaseUserStatistics.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户统计</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../../zui/global.css" rel="stylesheet">
    <link href="../../../js/jquery.autocomplete.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i><a href="../../../">首页</a></li>
            <li><a href="../">权限管理首页</a></li>
            <li class="active">用户统计</li>
        </ol>
        <form id="form1" method="post" runat="server">
                <table class="table table-auto table-bordered">
                    <tbody>
                    <tr>
                        <td>
                            用户登录情况统计
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>
                            统计日期：
                        </td>
                        <td>
                            <asp:Label ID="lblTongJiRiQi" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            在线用户：
                        </td>
                        <td>
                            <asp:Label ID="lblZaiXian" runat="server" Font-Bold="True" ForeColor="#ff0000"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            今天登录用户：
                        </td>
                        <td>
                            <asp:Label ID="lblJinTianDengLu" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            一周内登录用户：
                        </td>
                        <td>
                            <asp:Label ID="lblYiZhouNeiDengLu" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            一个月内登录用户：
                        </td>
                        <td>
                            <asp:Label ID="lblYiGeYueNeiDengLu" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            半年内登录用户：
                        </td>
                        <td>
                            <asp:Label ID="lblBanNianNeiDengLu" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            一年内登录用户：
                        </td>
                        <td>
                            <asp:Label ID="lblYiNianNeiDengLu" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            用户注册情况统计
                        </td>
                        <td></td>
                    </tr>
                    <tr>
                        <td>
                            注册用户数：
                        </td>
                        <td>
                            <asp:Label ID="lblZhuCeYongHuShu" runat="server" Font-Bold="True" ForeColor="#CC3300"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            今天注册户：
                        </td>
                        <td>
                            <asp:Label ID="lblJinTianZhuCe" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            一周内注册录户：
                        </td>
                        <td>
                            <asp:Label ID="lblYiZhouNeiZhuCe" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            一个月内注册用户：
                        </td>
                        <td>
                            <asp:Label ID="lblYiGeYueNeiZhuCe" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            半年内注册用户：
                        </td>
                        <td>
                            <asp:Label ID="lblBanNianNeiZhuCe" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            一年内注册用户：
                        </td>
                        <td>
                            <asp:Label ID="lblYiNaiNeiZhuCe" runat="server"></asp:Label>
                        </td>
                    </tr>
                        </tbody>
                </table>
    </form>
    </div>
    <!-- jQuery -->
    <script src="../../../zui/lib/jquery/jquery-3.8.0.min.js"></script>
    <script src="../../../zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="../../../zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="../../../zui/lib/ieonly/html5shiv.js"></script>
    <script src="../../../zui/lib/ieonly/respond.js"></script>
    <script src="../../../zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
    <script src="../../../js/layer/layer.js"></script>
    <script src="../../../js/jquery.stickytableheaders.min.js"></script>
    <script src="../../../zui/gridview.js"></script>
    <script src='../../../js/default.js'></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script src="../js/BaseUser.js"></script>
</body>
</html>
