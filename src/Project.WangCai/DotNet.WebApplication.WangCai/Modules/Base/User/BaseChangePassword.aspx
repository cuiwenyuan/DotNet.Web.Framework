<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseChangePassword" CodeBehind="BaseChangePassword.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>修改密码</title>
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
            <li><i class="icon icon-home"></i><a href="../../../">首页</a></li>
            <li><a href="BaseUserInfo.aspx">我的信息</a></li>
            <li class="active">修改密码</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">用户名</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <p class="form-inline">
                        <asp:Label ID="lblUserName" runat="server"></asp:Label></p>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">姓名</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <p class="form-inline">
                        <asp:Label ID="lblRealName" runat="server"></asp:Label></p>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">当前密码</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">

                    <asp:TextBox ID="txtOldPassword" runat="server" MaxLength="50" TextMode="Password"
                        CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">新密码</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">

                    <asp:TextBox ID="txtNewPassword" runat="server" MaxLength="50" TextMode="Password"
                        CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">确认密码</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">

                    <asp:TextBox ID="txtConfirmPassword" runat="server" MaxLength="50" TextMode="Password"
                        CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1"></label>
                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                    <asp:Button ID="btnConfirm" runat="server" CssClass="btn btn-primary" Text="立即保存修改" OnClick="btnConfirm_Click" OnClientClick="return Validate();"></asp:Button>
                    <asp:Button ID="btnUserInfo" runat="server" CssClass="btn" Text="我的信息" OnClick="btnUserInfo_Click"></asp:Button>
                </div>
            </div>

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
    <script src="../../../js/webuploader/webuploader.min.js"></script>
    <script src="../../../js/uploader.js"></script>
    <script>
        $(function () {
            //初始化上传控件
            $(".upload-img").InitUploader({ btntext: "浏览...", multiple: false, water: false, thumbnail: true, filesize: "102400", sendurl: "../../../tools/uploader.ashx?action=itemcode", swf: "../../../js/webuploader/uploader.swf", filetypes: "jpg,jpeg,png,gif" });
        });
    </script>

    <script src="../../../js/default.js"></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script>
        function Validate() {

            if (IsEmpty($("#txtOldPassword").val())) {
                layer.msg('当前密码,不能为空。', { icon: 0, anim: 6 });
                $("#txtOldPassword").focus();
                return false;
            }
            if (IsEmpty($("#txtNewPassword").val())) {
                layer.msg('新密码,不能为空。', { icon: 0, anim: 6 });
                $("#txtNewPassword").focus();
                return false;
            }
            if ($("#txtNewPassword").val().length < 6) {
                layer.msg('密码长度必须大于6位！', { icon: 0, anim: 6 });
                $("#txtNewPassword").focus();
                return false;
            }

            // 场景一：密码中必须包含大小写 字母、数字、特称字符，至少6个字符，最多30个字符；
            //var pwdRegex = new RegExp('(?=.*[0-9])(?=.*[A-Z])(?=.*[a-z])(?=.*[^a-zA-Z0-9]).{6,30}');
            // 场景二：密码中必须包含字母（不强制大小写）、数字、特称字符，至少6个字符，最多30个字符；
            //var pwdRegex = new RegExp('(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[^a-zA-Z0-9]).{6,30}');
            // 场景三：密码中必须包含字母（不强制大小写）、数字，至少6个字符，最多30个字符；
            //var pwdRegex = new RegExp('(?=.*[0-9])(?=.*[a-zA-Z]).{6,30}');
            //if (!pwdRegex.test($("#txtNewPassword").val())) {
            //    layer.msg('密码必须是包含字母和数字，6-30位长度。', { icon: 0, anim: 6 });
            //    return false;
            //}
            if (IsEmpty($("#txtConfirmPassword").val())) {
                layer.msg('确认密码,不能为空。', { icon: 0, anim: 6 });
                $("#txtConfirmPassword").focus();
                return false;
            }
            if ($("#txtNewPassword").value !== $("#txtConfirmPassword").value) {
                layer.msg('两次输入的新密码不一致。', { icon: 0, anim: 6 });
                $("#txtConfirmPassword").focus();
                return false;
            }
            return true;
        }
    </script>
</body>
</html>
