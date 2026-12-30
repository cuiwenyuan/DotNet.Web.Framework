<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserContactShow" CodeBehind="BaseUserContactShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户联系方式</title>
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
            <li class="active">用户联系方式</li>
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
                        <td id="ShowEmail" class="text-right">显示邮箱</td>
                        <td>
                            <asp:Label ID="lblShowEmail" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Email" class="text-right">邮箱</td>
                        <td>
                            <asp:Label ID="lblEmail" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="EmailValidated" class="text-right">邮箱是否验证</td>
                        <td>
                            <asp:Label ID="lblEmailValidated" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ShowMobile" class="text-right">显示手机</td>
                        <td>
                            <asp:Label ID="lblShowMobile" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Mobile" class="text-right">手机</td>
                        <td>
                            <asp:Label ID="lblMobile" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="MobileValidated" class="text-right">手机是否验证</td>
                        <td>
                            <asp:Label ID="lblMobileValidated" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="MobileValidatedTime" class="text-right">手机验证时间</td>
                        <td>
                            <asp:Label ID="lblMobileValidatedTime" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ShortNumber" class="text-right">短号</td>
                        <td>
                            <asp:Label ID="lblShortNumber" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Telephone" class="text-right">电话</td>
                        <td>
                            <asp:Label ID="lblTelephone" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Extension" class="text-right">分机</td>
                        <td>
                            <asp:Label ID="lblExtension" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Qq" class="text-right">QQ</td>
                        <td>
                            <asp:Label ID="lblQq" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Ww" class="text-right">旺旺</td>
                        <td>
                            <asp:Label ID="lblWw" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Im" class="text-right">即时通讯</td>
                        <td>
                            <asp:Label ID="lblIm" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="WeChat" class="text-right">微信</td>
                        <td>
                            <asp:Label ID="lblWeChat" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="WeChatValidated" class="text-right">微信是否验证</td>
                        <td>
                            <asp:Label ID="lblWeChatValidated" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="WeChatOpenId" class="text-right">微信OpenId</td>
                        <td>
                            <asp:Label ID="lblWeChatOpenId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CompanyId" class="text-right">公司主键</td>
                        <td>
                            <asp:Label ID="lblCompanyId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CompanyEmail" class="text-right">公司邮箱</td>
                        <td>
                            <asp:Label ID="lblCompanyEmail" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="EmergencyContact" class="text-right">紧急联系人</td>
                        <td>
                            <asp:Label ID="lblEmergencyContact" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="EmergencyMobile" class="text-right">紧急联系手机</td>
                        <td>
                            <asp:Label ID="lblEmergencyMobile" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="EmergencyTelephone" class="text-right">紧急联系电话</td>
                        <td>
                            <asp:Label ID="lblEmergencyTelephone" runat="server"></asp:Label>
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

