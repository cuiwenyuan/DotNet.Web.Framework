<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseExceptionShow" CodeBehind="BaseExceptionShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>系统异常</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../../zui/global.css" rel="stylesheet">
    <link href="../../../js/jquery.autocomplete.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i>&nbsp;首页</li>
            <li>权限管理首页</li>
            <li class="active">系统异常</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">
            <div class="form-group">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12 pull-right">
                    <div class="btn-group">
                        <a title="点击返回系统异常列表" class="btn" href="ExceptionAdmin.aspx"><span>返回</span></a>
                        <asp:LinkButton ID="btnPrevious" runat="server" ToolTip="上一个异常" CssClass="btn"
                            OnClick="btnPrevious_Click"><span>上一个</span></asp:LinkButton>

                        <asp:LinkButton ID="btnNext" runat="server" ToolTip="下一个异常" CssClass="btn"
                            OnClick="btnNext_Click"><span>下一个</span></asp:LinkButton>


                    </div>
                </div>
            </div>

            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th class="col-xs-2 col-sm-2 col-md-2 col-lg-2 text-right">明细</th>
                        <th class="col-xs-10 col-sm-10 col-md-10 col-lg-10 text-left"></th>
                    </tr>
                </thead>
                <tbody>
                    <tr>

                    <tr>
                        <td id="CreateTime" class="text-right">发生时间
                        </td>
                        <td>
                            <asp:Label ID="lblCreateTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CreateBy" class="text-right">创建人
                        </td>
                        <td>
                            <asp:Label ID="lblCreateBy" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Category" class="text-right">类别
                        </td>
                        <td>
                            <asp:Label ID="lblCategory" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Priority" class="text-right">优先级
                        </td>
                        <td>
                            <asp:Label ID="lblPriority" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Severity" class="text-right">严重级别
                        </td>
                        <td>
                            <asp:Label ID="lblSeverity" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Title" class="text-right">标题</td>
                        <td>
                            <asp:Label ID="lblTitle" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Timestamp" class="text-right">时间戳</td>
                        <td>
                            <asp:Label ID="lblTimestamp" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="MachineName" class="text-right">机器名</td>
                        <td>
                            <asp:Label ID="lblMachineName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IpAddress" class="text-right">IP地址</td>
                        <td>
                            <asp:Label ID="lblIPAddress" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="AppDomainName" class="text-right">应用域</td>
                        <td>
                            <asp:Label ID="lblAppDomainName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ProcessId" class="text-right">进程编号</td>
                        <td>
                            <asp:Label ID="lblProcessId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ProcessName" class="text-right">进程名</td>
                        <td>
                            <asp:Label ID="lblProcessName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ThreadName" class="text-right">线程名</td>
                        <td>
                            <asp:Label ID="lblThreadName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Win32ThreadId" class="text-right">线程编号</td>
                        <td>
                            <asp:Label ID="lblWin32ThreadId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Message" class="text-right">消息</td>
                        <td>
                            <asp:Label ID="lblMessage" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="FormattedMessage" class="text-right">格式化消息</td>
                        <td>
                            <asp:Label ID="lblFormattedMessage" runat="server"></asp:Label>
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
            <asp:HiddenField ID="hfReturnUrl" runat="server" Value="BaseExceptionAdmin.aspx" />
            <asp:HiddenField ID="hfId" runat="server" />
            <asp:HiddenField ID="hfPreviousId" runat="server" />
            <asp:HiddenField ID="hfNextId" runat="server" />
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
