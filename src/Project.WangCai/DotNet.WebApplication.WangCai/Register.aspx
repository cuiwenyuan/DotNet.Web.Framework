<%@ Page Language="C#" AutoEventWireup="true" Inherits="Register" CodeBehind="Register.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<%@ Import Namespace="DotNet.Business" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>新用户注册 - <%= BaseSystemInfo.SoftFullName %></title>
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
            margin: 3% auto 0 auto;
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
    <link href="js/cityPicker/cityPicker.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 col-md-6">
                    <img src="Images/splash-register.png" />
                </div>
                <div class="form-horizontal col-lg-6 col-md-6">
                    <div class="panel">
                        <div class="panel-heading">
                            <span class="text-center">免费试用申请</span>
                        </div>
                        <div class="panel-body">

                            <div class="form-group">
                                <label for="txtRealName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>申请人</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="text" class="form-control" name="txtRealName" id="txtRealName" maxlength="10" value="" placeholder="真实姓名" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtMobile" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>手机号</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="text" class="form-control" name="txtMobile" id="txtMobile" maxlength="11" placeholder="11位中国手机号" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtPassword" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>登录密码</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="password" class="form-control" name="txtPassword" id="txtPassword" maxlength="32" placeholder="6-32位数字、字母及特殊字符，区分大小写" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtConfirmPassword" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>确认密码</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="password" class="form-control" name="txtConfirmPassword" id="txtConfirmPassword" maxlength="32" placeholder="请再次输入密码" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtCompanyName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>公司名称</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="text" class="form-control" name="txtCompanyName" id="txtCompanyName" maxlength="50" value="" placeholder="请填写营业执照上的公司全称" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="city-picker-select" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>所在区域</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <div id="city-picker-select" class="city-picker-select"></div>
                                    <input id="hfProvince" type="hidden" /><input id="hfCity" type="hidden" /><input id="hfDistrict" type="hidden" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtTitle" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>职务</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="text" class="form-control" name="txtTitle" id="txtTitle" maxlength="20" value="" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtEmail" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>电子邮箱</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="text" class="form-control" name="txtEmail" id="txtEmail" maxlength="50" value="" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtTelephone" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">电话</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="text" class="form-control" name="txtTelephone" id="txtTelephone" maxlength="20" value="" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtDescription" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">申请说明</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <textarea class="form-control" id="txtDescription" name="txtDescription" placeholder="贵司的现状、业务需求、亟需解决的问题等" rows="3"></textarea>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="txtVerifyCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>验证码</label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <div class="pull-left">
                                        <input type="text" class="form-control" name="txtVerifyCode" id="txtVerifyCode" maxlength="4" style="width: 60px" />
                                    </div>
                                    <div class="pull-right">
                                        <img width="60px" height="30px" src="ValidateHelper.aspx" alt="图片看不清？点击重新得到验证码" id="imgVerifyCode" style="cursor: hand;" /><a href="javascript:;" onclick="refreshVerifyCode()" class="text-gray">看不清？</a>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="chkAccept" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"></label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <input type="checkbox" name="chkAccept" id="chkAccept" />
                                    <em>我已经阅读并同意</em>《<a href="Agreement.aspx" target="_blank">服务条款</a>》和《<a href="Privacy.aspx" target="_blank">隐私条款</a>》
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="btnRegister" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"></label>
                                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                                    <a href="javascript:;" id="btnRegister" class="btn btn-primary">立即提交申请</a>
                                </div>
                            </div>
                        </div>
                        <div class="panel-footer">
                            <span class="text-gray">您的申请提交后，我们会在1个小时内处理您的申请，并发送邮件正式通知您。</span>
                        </div>

                    </div>
                </div>
            </div>
            <div class="enterfooter">
                <div class="col-xs-12 col-sm-12 col-lg-12 col-md-12 entercopyrights">
                    <ul>

                    </ul>
                </div>
                <div class="col-xs-12 col-sm-12 col-lg-12 col-md-12">
                    <p class="text-center">Copyright @ <% =DateTime.Now.Year.ToString() %> <a href="<%= BaseSystemInfo.CustomerCompanyWebsite%>" target="_blank"><%= BaseSystemInfo.CustomerCompanyName%></a>.</p>
                </div>
            </div>
            <asp:HiddenField ID="hfReturnUrl" Value="Default.aspx" runat="server" />
        </div>
        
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
    <script src="js/default.js"></script>
    <script src="js/common.js"></script>
    <script src="js/cityPicker/citydata.min.js"></script>
    <script src="js/cityPicker/cityPicker-2.0.3.js"></script>
    <script src="js/register.js"></script>
    <script>
        function refreshVerifyCode() {
            $("#imgVerifyCode").attr("src", "ValidateHelper.aspx?next=" + new Date());
        }
    </script>

</body>
</html>
