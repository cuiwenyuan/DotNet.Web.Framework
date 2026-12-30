<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserOrganizationShow" CodeBehind="BaseUserOrganizationShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户兼任</title>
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
            <li class="active">用户兼任</li>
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
                        <td id="UserId" class="text-right">用户账户主键</td>
                        <td>
                            <asp:Label ID="lblUserId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CompanyId" class="text-right">公司主键</td>
                        <td>
                            <asp:Label ID="lblCompanyId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="SubCompanyId" class="text-right">分支机构主键</td>
                        <td>
                            <asp:Label ID="lblSubCompanyId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DepartmentId" class="text-right">部门主键</td>
                        <td>
                            <asp:Label ID="lblDepartmentId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="SubDepartmentId" class="text-right">子部门主键</td>
                        <td>
                            <asp:Label ID="lblSubDepartmentId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="WorkgroupId" class="text-right">工作组主键</td>
                        <td>
                            <asp:Label ID="lblWorkgroupId" runat="server"></asp:Label>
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

