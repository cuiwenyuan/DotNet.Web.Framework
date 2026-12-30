<%@ Page Language="C#" AutoEventWireup="True" Inherits="MetadataTableShowCode" CodeBehind="MetadataTableShowCode.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>元数据表</title>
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
            <li><i class="icon icon-home"></i>&nbsp;首页</li>
            <li>旺财码首页</li>
            <li class="active">元数据表</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th class="col-xs-2 col-sm-2 col-md-2 col-lg-2 text-right">项目</th>
                        <th class="col-xs-10 col-sm-10 col-md-10 col-lg-10 text-left">内容</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td id="ProjectId" class="text-right">项目编号</td>
                        <td>
                            <asp:Label ID="lblProjectId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="GroupName" class="text-right">分组名称</td>
                        <td>
                            <asp:Label ID="lblGroupName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="TableName" class="text-right">表名</td>
                        <td>
                            <asp:Label ID="lblTableName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="TableDescription" class="text-right">表描述</td>
                        <td>
                            <asp:Label ID="lblTableDescription" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="TableChineseDescription" class="text-right">表中文描述</td>
                        <td>
                            <asp:Label ID="lblTableChineseDescription" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Description" class="text-right">备注</td>
                        <td>
                            <asp:Label ID="lblDescription" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="SelectSql" class="text-right">查询SQL代码</td>
                        <td>
                            <asp:Label ID="lblSelectSql" runat="server"></asp:Label>
                        </td>
                    </tr>
                </tbody>
                <%--<tfoot>
                    <tr>
                        <td></td>
                        <td></td>
                    </tr>
                </tfoot>--%>
            </table>
            <asp:Button ID="btnReturn" runat="server" CssClass="btn" Visible="false" Text="返回" AccessKey="R"
                TabIndex="3" OnClick="btnReturn_Click" />
            <asp:HiddenField ID="hfReturnUrl" runat="server" />
            <asp:HiddenField ID="hfId" runat="server" />
        </form>
    </div>
    <!-- jQuery -->
    <script src="../../../zui/lib/jquery/jquery-3.7.1.min.js"></script>
    <script src="../../../zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="../../../zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="../../../zui/lib/ieonly/html5shiv.js"></script>
    <script src="../../../zui/lib/ieonly/respond.js"></script>
    <script src="../../../zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
    <script src="../../../js/layer/layer.js"></script>
    <script src="../../../js/common.js"></script>
</body>
</html>

