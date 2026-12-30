<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseOrganizationEdit" CodeBehind="BaseOrganizationEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>组织机构</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../../zui/global.css" rel="stylesheet">
    <link href="../../../js/jquery.autocomplete.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i>&nbsp;首页</li>
            <li>权限管理首页</li>
            <li class="active">组织机构</li>
        </ol>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">
            <div class="form-group">
                <label class="col-xs-4 col-sm-2 col-md-2 col-lg-2"><span class="pull-right">父级组织结构</span></label>
                <div class="col-xs-8 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlParentId" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-2 col-md-2 col-lg-2"><span class="pull-right">组织机构编码</span></label>
                <div class="col-xs-8 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCode" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-2 col-md-2 col-lg-2"><span class="pull-right"><span class="red">*</span>组织机构名称</span></label>
                <div class="col-xs-8 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtName" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-2 col-md-2 col-lg-2"><span class="pull-right"><span class="red">*</span>组织机构类型</span></label>
                <div class="col-xs-8 col-sm-6 col-md-5 col-lg-4">
                    <asp:DropDownList ID="ddlCategoryCode" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-2 col-md-2 col-lg-2"><span class="pull-right">描述</span></label>
                <div class="col-xs-8 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-2 col-md-2 col-lg-2"></label>
                <div class="col-xs-8 col-sm-6 col-md-5 col-lg-4">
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
            <asp:HiddenField ID="hfSystemCode" runat="server" />
            <asp:HiddenField ID="hfParentId" runat="server" />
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

            //if (IsEmpty($("#txtCode").val())) {
            //   layer.msg('组织机构编码,不能为空。', { icon: 0, anim: 6 });
            //    $("#txtCode").focus();
            //    return false;
            //}
            if (IsEmpty($("#txtName").val())) {
                layer.msg('组织机构名称,不能为空。', { icon: 0, anim: 6 });
                $("#txtName").focus();
                return false;
            }


            return true;
        }
    </script>
</body>
</html>

