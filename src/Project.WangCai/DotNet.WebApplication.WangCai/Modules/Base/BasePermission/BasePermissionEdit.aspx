<%@ Page Language="C#" AutoEventWireup="True" Inherits="BasePermissionEdit" CodeBehind="BasePermissionEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>权限</title>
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
            <li class="active">权限</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="txtSystemCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>子系统编码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSystemCode" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text="Base"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtResourceCategory" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">资料类别</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtResourceCategory" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtResourceId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">资源主键</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtResourceId" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPermissionId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">权限（菜单模块）主键</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPermissionId" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCompanyId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>公司主键</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCompanyId" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCompanyName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">公司名称</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCompanyName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPermissionConstraint" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">权限条件限制</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPermissionConstraint" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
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

            if (IsEmpty($("#txtSystemCode").val())) {
                layer.msg('子系统编码,不能为空。', { icon: 0, anim: 6 });
                $("#txtSystemCode").focus();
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

