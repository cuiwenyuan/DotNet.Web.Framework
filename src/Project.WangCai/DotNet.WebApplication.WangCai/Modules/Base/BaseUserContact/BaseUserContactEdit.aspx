<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserContactEdit" CodeBehind="BaseUserContactEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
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

            <div class="form-group">
                <label for="txtUserId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>用户编号</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtUserId" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtShowEmail" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>显示邮箱</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtShowEmail" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="1"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtEmail" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">邮箱</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtEmail" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtEmailValidated" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>邮箱是否验证</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtEmailValidated" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtShowMobile" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">显示手机</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtShowMobile" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="1"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtMobile" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">手机</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtMobile" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtMobileValidated" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>手机是否验证</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtMobileValidated" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtMobileValidatedTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">手机验证时间</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtMobileValidatedTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtShortNumber" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">短号</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtShortNumber" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtTelephone" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">电话</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtTelephone" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtExtension" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">分机</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtExtension" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtQq" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">QQ</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtQq" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtWw" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">旺旺</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtWw" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtIm" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">即时通讯</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtIm" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtWeChat" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">微信</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtWeChat" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtWeChatValidated" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>微信是否验证</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtWeChatValidated" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtWeChatOpenId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">微信OpenId</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtWeChatOpenId" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCompanyId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>公司主键</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCompanyId" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCompanyEmail" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">公司邮箱</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCompanyEmail" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtEmergencyContact" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">紧急联系人</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtEmergencyContact" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtEmergencyMobile" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">紧急联系手机</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtEmergencyMobile" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtEmergencyTelephone" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">紧急联系电话</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtEmergencyTelephone" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>



            <div class="form-group">
                <label class="col-xs-2 col-sm-2 col-md-2 col-lg-2"></label>
                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                    <asp:Button ID="btnAdd" runat="server" CssClass="btn btn-primary" Text="添加" AccessKey="S"
                        TabIndex="1" OnClick="btnAdd_Click" OnClientClick="return Validate();" Visible="False" />
                    &nbsp;<asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-primary" Text="更新" AccessKey="U"
                        TabIndex="2" OnClick="btnUpdate_Click" OnClientClick="return Validate();" />
                    &nbsp;<asp:Button ID="btnReturn" runat="server" CssClass="btn" Visible="false" Text="返回" AccessKey="R"
                        TabIndex="3" OnClick="btnReturn_Click" />
                </div>
            </div>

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
    <script src="../../../js/webuploader/webuploader.min.js"></script>
    <script src="../../../js/uploader.js"></script>
    <script>
        $(function () {
            //Init upload
        });
    </script>

    <script src="../../../js/default.js"></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script>
        //是否重复提交表单
        var repeatClick = false;
        function Validate() {

            if (IsEmpty($("#txtShowEmail").val())) {
                layer.msg('显示邮箱,不能为空。', { icon: 0, anim: 6 });
                $("#txtShowEmail").focus();
                return false;
            }

            if (!isInt($("#txtShowEmail").val())) {
                layer.msg('显示邮箱,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtShowEmail").focus();
                return false;
            }

            if (IsEmpty($("#txtEmailValidated").val())) {
                layer.msg('邮箱是否验证,不能为空。', { icon: 0, anim: 6 });
                $("#txtEmailValidated").focus();
                return false;
            }

            if (!isInt($("#txtEmailValidated").val())) {
                layer.msg('邮箱是否验证,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtEmailValidated").focus();
                return false;
            }

            if (!isInt($("#txtShowMobile").val())) {
                layer.msg('显示手机,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtShowMobile").focus();
                return false;
            }

            if (IsEmpty($("#txtMobileValidated").val())) {
                layer.msg('手机是否验证,不能为空。', { icon: 0, anim: 6 });
                $("#txtMobileValidated").focus();
                return false;
            }

            if (!isInt($("#txtMobileValidated").val())) {
                layer.msg('手机是否验证,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtMobileValidated").focus();
                return false;
            }

            if (IsEmpty($("#txtWeChatValidated").val())) {
                layer.msg('微信是否验证,不能为空。', { icon: 0, anim: 6 });
                $("#txtWeChatValidated").focus();
                return false;
            }

            if (!isInt($("#txtWeChatValidated").val())) {
                layer.msg('微信是否验证,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtWeChatValidated").focus();
                return false;
            }

            if (repeatClick) {
                layer.msg('已提交，请稍后...', { icon: 16, shade: 0.01 });
                return false;
            }
            else {
                repeatClick = true;
            }
            return true;
        }
    </script>
</body>
</html>

