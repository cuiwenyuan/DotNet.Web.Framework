<%@ Page Language="C#" AutoEventWireup="True" Inherits="DatabaseAssetShow" CodeBehind="DatabaseAssetShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>数据库资产</title>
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
            <li>旺财IT资产管理系统首页</li>
            <li class="active">数据库资产</li>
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
                        <td id="DatabaseCode" class="text-right">数据库编码</td>
                        <td>
                            <asp:Label ID="lblDatabaseCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DatabaseName" class="text-right">数据库名称</td>
                        <td>
                            <asp:Label ID="lblDatabaseName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DatabaseServer" class="text-right">数据库服务器</td>
                        <td>
                            <asp:Label ID="lblDatabaseServer" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DatabaseGroup" class="text-right">数据库分组</td>
                        <td>
                            <asp:Label ID="lblDatabaseGroup" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DatabaseType" class="text-right">数据库类型</td>
                        <td>
                            <asp:Label ID="lblDatabaseType" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DatabaseVersion" class="text-right">数据库版本</td>
                        <td>
                            <asp:Label ID="lblDatabaseVersion" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DatabaseSize" class="text-right">数据库大小</td>
                        <td>
                            <asp:Label ID="lblDatabaseSize" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="BackupStrategy" class="text-right">备份策略</td>
                        <td>
                            <asp:Label ID="lblBackupStrategy" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IsProduction" class="text-right">是否正式库</td>
                        <td>
                            <asp:Label ID="lblIsProduction" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Owner" class="text-right">负责人</td>
                        <td>
                            <asp:Label ID="lblOwner" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Status" class="text-right">状态</td>
                        <td>
                            <asp:Label ID="lblStatus" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ActivationDate" class="text-right">启用日期</td>
                        <td>
                            <asp:Label ID="lblActivationDate" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ExpirationDate" class="text-right">到期日期</td>
                        <td>
                            <asp:Label ID="lblExpirationDate" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="AdministratorAccount" class="text-right">管理员账户</td>
                        <td>
                            <asp:Label ID="lblAdministratorAccount" runat="server"></asp:Label>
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

