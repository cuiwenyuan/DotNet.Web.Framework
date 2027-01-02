<%@ Page Language="C#" AutoEventWireup="true" Inherits="Logouting" CodeBehind="Logouting.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>退出 - <%= BaseSystemInfo.SoftFullName%></title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <style>

        body {
            padding-top: 0;
        }

        .page-content {
            padding: 0;
        }

        .text-bold {
            font-weight: bold;
        }

        .container {
            margin: 10% auto 0 auto;
        }

        #logout {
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

            #logout .panel-head {
                min-height: 55px;
                background-color: #edf3fe;
                border-bottom: 1px solid #dfdfdf;
                position: relative;
            }

                #logout .panel-head h4 {
                    margin: 0 0 0 20px;
                    padding: 0;
                    line-height: 55px;
                    font-size: 14px;
                }

        .enterfooter {
            margin: 35px auto;
            border-top: 1px solid #f5f5f5;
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

                .entercopyrights li.last {
                    border: none;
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
        <div class='container'>
            <div id='logout'>
                <div class='panel-head'>
                    <h4><%= BaseSystemInfo.SoftFullName%></h4>
                </div>
                <div class="panel-body">
                        <div class='row'>
                            <div class='col-xs-12 col-md-4 col-sm-4 col-lg-4 text-center'>
                                <img src="Images/logo-login.png" />
                            </div>
                            <div class='col-xs-12 col-md-8 col-sm-8 col-lg-8'>
                                <table class='table table-borderless'>
                                    <tr>
                                        <td>
                                            您已退出本次登录。
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <asp:Button runat="server" ID="btnConfirm" Text="确定" OnClick="btnConfirm_Click" CssClass="btn" />
                                            <asp:HiddenField ID="hfReturnUrl" Value="Login.aspx" runat="server" />
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                </div>
            </div>
            <div class="enterfooter">
                <div class="entercopyrights">
                    <%--<ul>
                                
                                <li><a href="about.aspx" target="_blank">关于本系统</a></li>
                                <li><a href="help.aspx" target="_blank">帮助中心</a></li>
                                <li><a href="service.aspx" target="_blank">服务条款</a></li>
                            </ul>--%>
                    <p>Copyright @ <% =DateTime.Now.Year.ToString() %> <a href="<%= BaseSystemInfo.CompanyWebsite%>" target="_blank"><%= BaseSystemInfo.CompanyName%></a>. All Rights Reserved</p>
                </div>
            </div>
        </div>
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
</body>
</html>
