<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseRoleEdit" CodeBehind="BaseRoleEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>编辑角色</title>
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
            <li class="active">系统角色</li>
        </ol>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">
            <div class="form-group">
                <label for="ddlSystemCode" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>子系统</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:DropDownList ID="ddlSystemCode" runat="server" CssClass="form-control" Enabled="false">
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label for="ddlOrganizationId" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">组织机构</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:DropDownList ID="ddlOrganizationId" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCode" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>角色编码</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtCode" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtName" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>角色名称</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtName" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlCategoryCode" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>角色类型</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:DropDownList ID="ddlCategoryCode" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="chkAllowEdit" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>允许编辑</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkAllowEdit" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>

                <label for="chkAllowDelete" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>允许删除</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkAllowDelete" runat="server" Checked="false" />
                        </label>
                    </div>
                </div>

                <label for="chkIsVisible" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>是否显示</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkIsVisible" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDescription" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">描述</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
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

            if (IsEmpty($("#txtCode").val())) {
                layer.msg('角色编码,不能为空。', { icon: 0, anim: 6 });
                $("#txtCode").focus();
                return false;
            }
            if (IsEmpty($("#txtName").val())) {
                layer.msg('角色名称,不能为空。', { icon: 0, anim: 6 });
                $("#txtName").focus();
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

