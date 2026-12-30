<%@ Page Language="C#" AutoEventWireup="True" Inherits="DomainAssetEdit" CodeBehind="DomainAssetEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>域名资产</title>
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
            <li class="active">域名资产</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="txtDomainName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>域名</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDomainName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDomainGroup" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">域名分组</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDomainGroup" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtRegistrant" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>注册主体</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtRegistrant" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtRegistrar" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>注册商</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtRegistrar" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtRegistrarUrl" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>注册商网址</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtRegistrarUrl" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDNSServiceProvider" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>DNS服务提供商</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDNSServiceProvider" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtRegistrationDate" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>注册日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtRegistrationDate" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtExpirationDate" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>到期日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtExpirationDate" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtContactEmail" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>联系人邮箱</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtContactEmail" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAdministratorAccount" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">管理员账户</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAdministratorAccount" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDescription" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">描述</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="8" MaxLength="4000" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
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

            if (IsEmpty($("#txtDomainName").val())) {
                layer.msg('域名,不能为空。', { icon: 0, anim: 6 });
                $("#txtDomainName").focus();
                return false;
            }

            if (IsEmpty($("#txtRegistrant").val())) {
                layer.msg('注册主体,不能为空。', { icon: 0, anim: 6 });
                $("#txtRegistrant").focus();
                return false;
            }

            if (IsEmpty($("#txtRegistrar").val())) {
                layer.msg('注册商,不能为空。', { icon: 0, anim: 6 });
                $("#txtRegistrar").focus();
                return false;
            }

            if (IsEmpty($("#txtRegistrarUrl").val())) {
                layer.msg('注册商网址,不能为空。', { icon: 0, anim: 6 });
                $("#txtRegistrarUrl").focus();
                return false;
            }

            if (IsEmpty($("#txtDNSServiceProvider").val())) {
                layer.msg('DNS服务提供商,不能为空。', { icon: 0, anim: 6 });
                $("#txtDNSServiceProvider").focus();
                return false;
            }

            if (IsEmpty($("#txtRegistrationDate").val())) {
                layer.msg('注册日期,不能为空。', { icon: 0, anim: 6 });
                $("#txtRegistrationDate").focus();
                return false;
            }

            if (IsEmpty($("#txtExpirationDate").val())) {
                layer.msg('到期日期,不能为空。', { icon: 0, anim: 6 });
                $("#txtExpirationDate").focus();
                return false;
            }

            if (IsEmpty($("#txtContactEmail").val())) {
                layer.msg('联系人邮箱,不能为空。', { icon: 0, anim: 6 });
                $("#txtContactEmail").focus();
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

