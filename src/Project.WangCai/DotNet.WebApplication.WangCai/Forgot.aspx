<%@ Page Language="C#" AutoEventWireup="true" Inherits="Forgot" CodeBehind="Forgot.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>忘记密码 - <%= BaseSystemInfo.SoftFullName%></title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <link href="zui/global.css" rel="stylesheet">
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

        .entercenter {
            height: 90%;
            padding: 100px 0 0;
        }
    </style>
</head>
<body>
    <form id="form1" method="post" runat="server">
        <div class="container-fluid">
            <div class="entercenter">
                <div class="row">
                    <div class="col-md-4 col-sm-3 col-xs-1"></div>
                    <div class="col-md-4 col-sm-6 col-xs-10">
                        <div class='panel panel-pure'>
                            <div class='panel-heading'><strong>忘记密码</strong></div>
                            <div class='panel-body form-horizontal'>
                                <div class="form-group">
                                    <label for="txtEmail" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>电子邮件：</label>
                                    <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                        <input type="text" name="txtEmail" class="form-control" placeholder="Email地址" maxlength="50" value="" id="txtEmail" runat="server" />
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="txtVerifyCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>验证码：</label>
                                    <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                        <div class="pull-left">
                                            <input type="text" class="form-control" name="txtVerifyCode" id="txtVerifyCode" maxlength="4" style="width: 60px" />
                                        </div>
                                        <div class="pull-right">
                                            <img width="60px" height="30px" src="ValidateHelper.aspx" alt="图片看不清？点击重新得到验证码" id="imgVerifyCode" style="cursor: hand;" /><a
                                                href="javascript:refreshVerifyCode();" class="text-gray">看不清？</a>
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="txtVerifyCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"></label>
                                    <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                        <a href="javascript:;" id="btnResetPassword" class="btn btn-primary">立即重置密码</a>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="txtVerifyCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"></label>
                                    <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                        返回 <a href="Login.aspx">登录</a>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
        <asp:HiddenField ID="hfReturnUrl" Value="Default.aspx" runat="server" />
    </form>

    <!-- jQuery -->
    <script src="zui/lib/jquery/jquery-3.7.1.min.js"></script>
    <script src="zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="zui/lib/ieonly/html5shiv.js"></script>
    <script src="zui/lib/ieonly/respond.js"></script>
    <script src="zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
    <script src="js/layer/layer.js"></script>
    <script src="js/login.js?timestamp=new Date().getTime()"></script>
    <script>
        function refreshVerifyCode() {
            $("#imgVerifyCode").attr("src", "ValidateHelper.aspx?next=" + new Date());
        }
    </script>
</body>
</html>
