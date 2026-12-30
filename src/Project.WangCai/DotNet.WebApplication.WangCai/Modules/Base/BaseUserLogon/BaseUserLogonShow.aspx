<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserLogonShow" CodeBehind="BaseUserLogonShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户登录信息</title>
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
            <li class="active">用户登录信息</li>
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
                        <td id="UserId" class="text-right">用户编号</td>
                        <td>
                            <asp:Label ID="lblUserId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="UserPassword" class="text-right">用户密码</td>
                        <td>
                            <asp:Label ID="lblUserPassword" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="OpenId" class="text-right">单点登录标识</td>
                        <td>
                            <asp:Label ID="lblOpenId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="AllowStartTime" class="text-right">允许登录时间开始</td>
                        <td>
                            <asp:Label ID="lblAllowStartTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="AllowEndTime" class="text-right">允许登录时间结束</td>
                        <td>
                            <asp:Label ID="lblAllowEndTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="LockStartTime" class="text-right">暂停用户开始日期</td>
                        <td>
                            <asp:Label ID="lblLockStartTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="LockEndTime" class="text-right">暂停用户结束日期</td>
                        <td>
                            <asp:Label ID="lblLockEndTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="FirstVisitTime" class="text-right">第一次访问时间</td>
                        <td>
                            <asp:Label ID="lblFirstVisitTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PreviousVisitTime" class="text-right">上一次访问时间</td>
                        <td>
                            <asp:Label ID="lblPreviousVisitTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="LastVisitTime" class="text-right">最后访问时间</td>
                        <td>
                            <asp:Label ID="lblLastVisitTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ChangePasswordTime" class="text-right">最后修改密码日期</td>
                        <td>
                            <asp:Label ID="lblChangePasswordTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="LogonCount" class="text-right">登录次数</td>
                        <td>
                            <asp:Label ID="lblLogonCount" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ConcurrentUser" class="text-right">是否并发用户</td>
                        <td>
                            <asp:Label ID="lblConcurrentUser" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ShowCount" class="text-right">展示次数</td>
                        <td>
                            <asp:Label ID="lblShowCount" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PasswordErrorCount" class="text-right">密码连续错误次数</td>
                        <td>
                            <asp:Label ID="lblPasswordErrorCount" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="UserOnline" class="text-right">在线状态</td>
                        <td>
                            <asp:Label ID="lblUserOnline" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CheckIpAddress" class="text-right">IP访问限制</td>
                        <td>
                            <asp:Label ID="lblCheckIpAddress" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="VerificationCode" class="text-right">验证码</td>
                        <td>
                            <asp:Label ID="lblVerificationCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IpAddress" class="text-right">登录IP地址</td>
                        <td>
                            <asp:Label ID="lblIpAddress" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="MacAddress" class="text-right">登录MAC地址</td>
                        <td>
                            <asp:Label ID="lblMacAddress" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Question" class="text-right">密码提示问题</td>
                        <td>
                            <asp:Label ID="lblQuestion" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="AnswerQuestion" class="text-right">密码提示答案</td>
                        <td>
                            <asp:Label ID="lblAnswerQuestion" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Salt" class="text-right">密码加盐</td>
                        <td>
                            <asp:Label ID="lblSalt" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="OpenIdTimeoutTime" class="text-right">OpenId过期时间</td>
                        <td>
                            <asp:Label ID="lblOpenIdTimeoutTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="SystemCode" class="text-right">子系统编码</td>
                        <td>
                            <asp:Label ID="lblSystemCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IpAddressName" class="text-right">IP地址所在位置名称</td>
                        <td>
                            <asp:Label ID="lblIpAddressName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PasswordStrength" class="text-right">密码强度</td>
                        <td>
                            <asp:Label ID="lblPasswordStrength" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ComputerName" class="text-right">电脑名</td>
                        <td>
                            <asp:Label ID="lblComputerName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="NeedModifyPassword" class="text-right">是否需要修改密码</td>
                        <td>
                            <asp:Label ID="lblNeedModifyPassword" runat="server"></asp:Label>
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

