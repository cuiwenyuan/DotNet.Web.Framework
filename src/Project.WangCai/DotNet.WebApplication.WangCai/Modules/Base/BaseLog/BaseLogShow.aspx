<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseLogShow" CodeBehind="BaseLogShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>系统日志</title>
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
            <li class="active">系统日志</li>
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
                        <td id="CompanyId" class="text-right">公司主键</td>
                        <td>
                            <asp:Label ID="lblCompanyId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="UserId" class="text-right">用户主键</td>
                        <td>
                            <asp:Label ID="lblUserId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="UserName" class="text-right">用户名</td>
                        <td>
                            <asp:Label ID="lblUserName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="RealName" class="text-right">用户姓名</td>
                        <td>
                            <asp:Label ID="lblRealName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Service" class="text-right">服务</td>
                        <td>
                            <asp:Label ID="lblService" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="TaskId" class="text-right">任务</td>
                        <td>
                            <asp:Label ID="lblTaskId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Parameters" class="text-right">操作记录,添加,编辑,删除参数</td>
                        <td>
                            <asp:Label ID="lblParameters" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ClientIp" class="text-right">IP地址</td>
                        <td>
                            <asp:Label ID="lblClientIp" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ServerIp" class="text-right">IP地址</td>
                        <td>
                            <asp:Label ID="lblServerIp" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="UrlReferrer" class="text-right">上一网络地址</td>
                        <td>
                            <asp:Label ID="lblUrlReferrer" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="WebUrl" class="text-right">网络地址</td>
                        <td>
                            <asp:Label ID="lblWebUrl" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ElapsedTicks" class="text-right">耗时</td>
                        <td>
                            <asp:Label ID="lblElapsedTicks" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="StartTime" class="text-right">开始时间</td>
                        <td>
                            <asp:Label ID="lblStartTime" runat="server"></asp:Label>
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

