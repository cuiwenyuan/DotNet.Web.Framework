<%@ Page Language="C#" AutoEventWireup="True" Inherits="Login" CodeBehind="Login.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<%@ Import Namespace="DotNet.Business" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>登录 - <%= BaseSystemInfo.SoftFullName %></title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">

    <style>
        body {
            /* 加载背景图 */
            background-image: url(images/bg4.jpg);
            /* 背景图垂直、水平均居中 */
            /*background-position: center center;*/
            background-position: center center;
            /* 背景图不平铺 */
            background-repeat: no-repeat;
            /* 当内容高度大于图片高度时，背景图像的位置相对于viewport固定 */
            background-attachment: fixed;
            /* 让背景图基于容器大小伸缩 */
            background-size: cover;
            /* 设置背景颜色，背景图加载过程中会显示背景色 */
            background-color: #ffffff;
        }

        .container {
            margin: 10% auto 0 auto;
        }

        #login {
            margin: 0 auto;
            width: 100%;
            max-width: 500px;
            min-height: 230px;
            background-color: #fff;
            border: 1px solid #dfdfdf;
            -moz-border-radius: 3px;
            -webkit-border-radius: 3px;
            border-radius: 3px;
            -moz-box-shadow: 0px 1px 15px rgba(0,0,0,0.15);
            -webkit-box-shadow: 0px 1px 15px rgba(0, 0, 0, 0.15);
            box-shadow: 0px 1px 15px rgba(0, 0, 0, 0.15);
        }

            #login .panel-head {
                min-height: 55px;
                background-color: #edf3fe;
                border-bottom: 1px solid #dfdfdf;
                position: relative;
            }

                #login .panel-head h4 {
                    margin: 0 0 0 20px;
                    padding: 0;
                    line-height: 55px;
                    font-size: 14px;
                }

        .enterfooter {
            margin: 35px auto;
            /*border-top: 1px solid #f5f5f5;*/
            text-align: center;
            padding: 10px 0 0;
        }

        .entercopyrights {
            margin: 0 auto;
            padding: 5px 8px 0;
        }

            .entercopyrights ul {
                float: left;
            }

            .entercopyrights li {
                display: inline;
                padding: 0 6px 0 5px;
                border-right: 1px solid #f5f5f5;
                color: #ccc;
                overflow: hidden;
            }

                .entercopyrights li a {
                    color: #ccc;
                    text-decoration: none;
                }

                    .entercopyrights li a:hover {
                        color: #ccc;
                        text-decoration: underline;
                    }

                .entercopyrights li:last-child {
                    border-right: none;
                }

            .entercopyrights p {
                display: inline;
                color: #ccc;
                text-align: center;
            }
    </style>
    <script>
        if (this.top.location !== this.self.location) {
            this.top.location = this.self.location;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div id="login">
                <div class='panel-head'>
                    <h4><%= BaseSystemInfo.SoftFullName%></h4>
                </div>
                <div class='panel-body'>
                    <div class='row'>
                        <div class='col-xs-12 col-md-4 col-sm-4 col-lg-4 text-center'>
                            <img src="Images/logo-login.png" id="logo" />
                        </div>
                        <div class='col-xs-12 col-md-8 col-sm-8 col-lg-8'>
                            <table class='table table-borderless'>
                                <tr>
                                    <td>
                                        <input type="text" class="form-control" placeholder="用户名" id="txtUserName" name="txtUserName" maxlength="50"
                                            value="" runat="server" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>

                                        <input type="password" class="form-control" placeholder="登录密码" id="txtPassword" name="txtPassword" maxlength="32"
                                            runat="server" />
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="btn-group">
                                            <a href="javascript:;" id="btnLogin" class="btn btn-primary">立即登录</a>
                                            <%--<a href="javascript:;" id="btnLDAPLogin" class="btn btn-primary" data-toggle="tooltip" data-placement="bottom" title="有电脑系统Windows账号的员工，请点击这里登录"><i class="icon icon-windows"></i>Windows域账号登录</a>--%>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="pull-left">
                                            <input type="checkbox" id="chkPersistCookie" name="chkPersistCookie" value="1" checked="" />
                                            记住登录  <a href="Forgot.aspx" id="ForgotPassword">忘记密码?</a>&nbsp;
                                                <% if (BaseSystemInfo.AllowUserRegister)
                                                   { 
                                                %>
                                                |&nbsp;<a href="Register.aspx">注册</a>
                                            <% 
                                                   }
                                            %>
                                        </div>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <div class="enterfooter">
                <div class="col-xs-12 col-sm-12 col-lg-12 col-md-12 entercopyrights">
                    <ul>
                    <%--<ul>
                        <li><a href="about.aspx" target="_blank">关于本系统</a></li>
                        <li><a href="help.aspx" target="_blank">帮助中心</a></li>
                        <li><a href="service.aspx" target="_blank">服务条款</a></li>
                    </ul>--%>
                    </ul>
                </div>
                <div class="col-xs-12 col-sm-12 col-lg-12 col-md-12">
                    <p class="text-center">Copyright @ <% =DateTime.Now.Year.ToString() %> <a href="<%= BaseSystemInfo.CustomerCompanyWebsite%>" target="_blank"><%= BaseSystemInfo.CustomerCompanyName%></a>.</p>
                </div>
        </div>
        </div>
        <asp:HiddenField ID="hfReturnUrl" Value="Default.aspx" runat="server" />
    </form>

    <!-- jQuery -->
    <script src="zui/lib/jquery/jquery-3.8.0.min.js"></script>
    <script src="zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="zui/lib/ieonly/html5shiv.js"></script>
    <script src="zui/lib/ieonly/respond.js"></script>
    <script src="zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
    <script src="js/layer/layer.js"></script>
    <script src="js/default.js"></script>
    <script src="js/common.js"></script>
    <script src="js/login.js?timestamp=new Date().getTime()"></script>
    <% if (RequestUtil.GetHost().Contains("demo"))
        {%>
    <script>
        $('#txtUserName').val('Demo');
        $('#txtPassword').val('Demo');
        $('#login').tooltip({
            html: true,
            placement: 'top',
            tipClass: 'tooltip-danger',
            title: '直接点击“立即登录”，即可体验',
            trigger: 'click hover focus manual'
        });
        $('#login').tooltip('toggle');
        //$('#btnLDAPLogin').tooltip('toggle');
    </script>
    <% } %>
</body>
</html>
