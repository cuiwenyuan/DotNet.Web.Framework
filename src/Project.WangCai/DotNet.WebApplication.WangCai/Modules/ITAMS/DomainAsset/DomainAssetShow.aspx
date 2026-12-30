<%@ Page Language="C#" AutoEventWireup="True" Inherits="DomainAssetShow" CodeBehind="DomainAssetShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>域名资产</title>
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
            <li class="active">域名资产</li>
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
                        <td id="DomainName" class="text-right">域名</td>
                        <td>
                            <asp:Label ID="lblDomainName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DomainGroup" class="text-right">域名分组</td>
                        <td>
                            <asp:Label ID="lblDomainGroup" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Registrant" class="text-right">注册主体</td>
                        <td>
                            <asp:Label ID="lblRegistrant" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Registrar" class="text-right">注册商</td>
                        <td>
                            <asp:Label ID="lblRegistrar" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="RegistrarUrl" class="text-right">注册商网址</td>
                        <td>
                            <asp:Label ID="lblRegistrarUrl" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DNSServiceProvider" class="text-right">DNS服务提供商</td>
                        <td>
                            <asp:Label ID="lblDNSServiceProvider" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="RegistrationDate" class="text-right">注册日期</td>
                        <td>
                            <asp:Label ID="lblRegistrationDate" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ExpirationDate" class="text-right">到期日期</td>
                        <td>
                            <asp:Label ID="lblExpirationDate" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ContactEmail" class="text-right">联系人邮箱</td>
                        <td>
                            <asp:Label ID="lblContactEmail" runat="server"></asp:Label>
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

