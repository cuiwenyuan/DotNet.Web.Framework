<%@ Page Language="C#" AutoEventWireup="True" Inherits="ApplicationAssetShow" CodeBehind="ApplicationAssetShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>应用资产</title>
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
            <li class="active">应用资产</li>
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
                        <td id="ApplicationCode" class="text-right">应用编码</td>
                        <td>
                            <asp:Label ID="lblApplicationCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ApplicationName" class="text-right">应用</td>
                        <td>
                            <asp:Label ID="lblApplicationName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ApplicationGroup" class="text-right">应用分组</td>
                        <td>
                            <asp:Label ID="lblApplicationGroup" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ApplicationType" class="text-right">应用类型</td>
                        <td>
                            <asp:Label ID="lblApplicationType" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ApplicationUrl" class="text-right">应用网址</td>
                        <td>
                            <asp:Label ID="lblApplicationUrl" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ApplicationServer" class="text-right">应用服务器</td>
                        <td>
                            <asp:Label ID="lblApplicationServer" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DatabaseServer" class="text-right">数据库服务器</td>
                        <td>
                            <asp:Label ID="lblDatabaseServer" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="RedisServer" class="text-right">Redis服务器</td>
                        <td>
                            <asp:Label ID="lblRedisServer" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ApiServer" class="text-right">Api服务器</td>
                        <td>
                            <asp:Label ID="lblApiServer" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Location" class="text-right">地点</td>
                        <td>
                            <asp:Label ID="lblLocation" runat="server"></asp:Label>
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
                        <td id="SourceCode" class="text-right">源码</td>
                        <td>
                            <asp:Label ID="lblSourceCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Dependency" class="text-right">第三方依赖</td>
                        <td>
                            <asp:Label ID="lblDependency" runat="server"></asp:Label>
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
                        <td id="TestAccount" class="text-right">测试账号</td>
                        <td>
                            <asp:Label ID="lblTestAccount" runat="server"></asp:Label>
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

