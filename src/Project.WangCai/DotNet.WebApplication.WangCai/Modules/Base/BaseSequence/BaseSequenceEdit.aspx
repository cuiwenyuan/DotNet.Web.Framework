<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseSequenceEdit" CodeBehind="BaseSequenceEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>序列</title>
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
            <li class="active">序列</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="txtName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>名称</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtName" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPrefix" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">前缀</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPrefix" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDelimiter" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">分隔符</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDelimiter" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtSequence" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>升序序列</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSequence" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="10000000"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtReduction" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>倒序序列</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtReduction" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="9999999"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtStep" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>步骤</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtStep" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="1"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlIsVisible" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>是否显示</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlIsVisible" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0">否</asp:ListItem>
                    </asp:DropDownList>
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
    <script src="../../../zui/lib/jquery/jquery-3.8.0.min.js"></script>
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

            if (IsEmpty($("#txtName").val())) {
                layer.msg('名称,不能为空。', { icon: 0, anim: 6 });
                $("#txtName").focus();
                return false;
            }

            if (IsEmpty($("#txtSequence").val())) {
                layer.msg('升序序列,不能为空。', { icon: 0, anim: 6 });
                $("#txtSequence").focus();
                return false;
            }

            if (!isInt($("#txtSequence").val())) {
                layer.msg('升序序列,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtSequence").focus();
                return false;
            }

            if (IsEmpty($("#txtReduction").val())) {
                layer.msg('倒序序列,不能为空。', { icon: 0, anim: 6 });
                $("#txtReduction").focus();
                return false;
            }

            if (!isInt($("#txtReduction").val())) {
                layer.msg('倒序序列,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtReduction").focus();
                return false;
            }

            if (IsEmpty($("#txtStep").val())) {
                layer.msg('步骤,不能为空。', { icon: 0, anim: 6 });
                $("#txtStep").focus();
                return false;
            }

            if (!isInt($("#txtStep").val())) {
                layer.msg('步骤,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtStep").focus();
                return false;
            }

            if (IsEmpty($("#ddlIsVisible").val())) {
                layer.msg('是否显示,不能为空。', { icon: 0, anim: 6 });
                $("#ddlIsVisible").focus();
                return false;
            }

            if (!isInt($("#ddlIsVisible").val())) {
                layer.msg('是否显示,未选择。', { icon: 0, anim: 6 });
                $("#ddlIsVisible").focus();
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

