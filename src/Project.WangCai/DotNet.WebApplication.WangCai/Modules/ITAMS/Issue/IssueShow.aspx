<%@ Page Language="C#" AutoEventWireup="True" Inherits="IssueShow" CodeBehind="IssueShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>IT故障</title>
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
            <li class="active">IT故障</li>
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
                        <td id="Subject" class="text-right">主题</td>
                        <td>
                            <asp:Label ID="lblSubject" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CategoryId" class="text-right">类型编号</td>
                        <td>
                            <asp:Label ID="lblCategoryId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Description" class="text-right">描述</td>
                        <td>
                            <asp:Label ID="lblDescription" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ReportBy" class="text-right">报告人</td>
                        <td>
                            <asp:Label ID="lblReportBy" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ReportTime" class="text-right">报告日期</td>
                        <td>
                            <asp:Label ID="lblReportTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="StartTime" class="text-right">故障开始时间</td>
                        <td>
                            <asp:Label ID="lblStartTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="EndTime" class="text-right">故障排除时间</td>
                        <td>
                            <asp:Label ID="lblEndTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Owner" class="text-right">负责人</td>
                        <td>
                            <asp:Label ID="lblOwner" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Solution" class="text-right">解决方案</td>
                        <td>
                            <asp:Label ID="lblSolution" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Attachment" class="text-right">附件</td>
                        <td>
                            <asp:HyperLink ID="lnkAttachment" runat="server"></asp:HyperLink>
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

