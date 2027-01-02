<%@ Page Language="C#" AutoEventWireup="True" Inherits="ServerAssetShow" CodeBehind="ServerAssetShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>服务器资产</title>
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
            <li class="active">服务器资产</li>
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
                        <td id="ServerCode" class="text-right">服务器编码</td>
                        <td>
                            <asp:Label ID="lblServerCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ServerName" class="text-right">服务器名称</td>
                        <td>
                            <asp:Label ID="lblServerName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ServerIp" class="text-right">服务器IP</td>
                        <td>
                            <asp:Label ID="lblServerIp" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ServerGroup" class="text-right">服务器分组</td>
                        <td>
                            <asp:Label ID="lblServerGroup" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ServerType" class="text-right">服务器类型</td>
                        <td>
                            <asp:Label ID="lblServerType" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Location" class="text-right">地点</td>
                        <td>
                            <asp:Label ID="lblLocation" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="OS" class="text-right">OS</td>
                        <td>
                            <asp:Label ID="lblOs" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CPU" class="text-right">CPU</td>
                        <td>
                            <asp:Label ID="lblCpu" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="HardDisk" class="text-right">硬盘</td>
                        <td>
                            <asp:Label ID="lblHardDisk" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Memory" class="text-right">内存</td>
                        <td>
                            <asp:Label ID="lblMemory" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Configuration" class="text-right">配置</td>
                        <td>
                            <asp:Label ID="lblConfiguration" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Application" class="text-right">应用</td>
                        <td>
                            <asp:Label ID="lblApplication" runat="server"></asp:Label>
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

