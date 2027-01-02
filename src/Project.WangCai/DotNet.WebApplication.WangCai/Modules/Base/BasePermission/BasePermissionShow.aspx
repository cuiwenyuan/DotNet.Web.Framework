<%@ Page Language="C#" AutoEventWireup="True" Inherits="BasePermissionShow" CodeBehind="BasePermissionShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>权限</title>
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
            <li>权限管理首页</li>
            <li class="active">权限</li>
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
                        <td id="SystemCode" class="text-right">子系统编码</td>
                        <td>
                            <asp:Label ID="lblSystemCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ResourceCategory" class="text-right">资料类别</td>
                        <td>
                            <asp:Label ID="lblResourceCategory" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ResourceId" class="text-right">资源主键</td>
                        <td>
                            <asp:Label ID="lblResourceId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PermissionId" class="text-right">权限（菜单模块）主键</td>
                        <td>
                            <asp:Label ID="lblPermissionId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CompanyId" class="text-right">公司主键</td>
                        <td>
                            <asp:Label ID="lblCompanyId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CompanyName" class="text-right">公司名称</td>
                        <td>
                            <asp:Label ID="lblCompanyName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PermissionConstraint" class="text-right">权限条件限制</td>
                        <td>
                            <asp:Label ID="lblPermissionConstraint" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Description" class="text-right">描述</td>
                        <td>
                            <asp:Label ID="lblDescription" runat="server"></asp:Label>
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
    <script src="../../../js/common.js"></script>
</body>
</html>

