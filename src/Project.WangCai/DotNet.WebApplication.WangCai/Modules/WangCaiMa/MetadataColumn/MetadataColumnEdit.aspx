<%@ Page Language="C#" AutoEventWireup="True" Inherits="MetadataColumnEdit" CodeBehind="MetadataColumnEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>元数据字段</title>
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
            <li>旺财码首页</li>
            <li class="active">元数据字段</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="litTableName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>表名</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:Literal ID="litTableName" runat="server"></asp:Literal> - <asp:Literal ID="litTableDescription" runat="server"></asp:Literal>
                </div>
            </div>
            <div class="form-group">
                <label for="txtColumnName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>字段/列名</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtColumnName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtColumnDescription" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">字段/列描述</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtColumnDescription" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPropertyName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">属性名</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPropertyName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPropertyDescription" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">属性描述</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPropertyDescription" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLabelName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">标签文本</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtLabelName" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLabelChineseName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">标签中文文本</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtLabelChineseName" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDomainType" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">数据域类型</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDomainType" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDataType" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">数据类型</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDataType" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlIsPrimaryKey" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>主键</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlIsPrimaryKey" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlIsIdentity" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>自增</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlIsIdentity" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAllowNull" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>允许为空</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAllowNull" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="1"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLength" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">长度</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtLength" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPrecision" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">精度</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPrecision" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtScale" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">刻度</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtScale" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDefaultValue" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">默认值</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDefaultValue" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtInputType" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">前端输入类型</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtInputType" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlIsIndexed" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>索引</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlIsIndexed" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="txtIndexType" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">索引类型</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtIndexType" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtDescription" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">备注</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="8" MaxLength="4000" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>


            <%--<div class="form-group">
                <label for="txtSortCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>排序编号</label>
                <div class="col-xs-10 col-sm-3 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtSortCode" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" Text="" type="number" min="0" max="9999999999" step="1"></asp:TextBox>
                </div>
            </div>--%>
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
            <asp:HiddenField ID="hfTableId" runat="server" />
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

            if (IsEmpty($("#txtColumnName").val())) {
                layer.msg('字段/列名,不能为空。', { icon: 0, anim: 6 });
                $("#txtColumnName").focus();
                return false;
            }

            if (IsEmpty($("#txtColumnDescription").val())) {
                layer.msg('字段/列描述,不能为空。', { icon: 0, anim: 6 });
                $("#txtColumnDescription").focus();
                return false;
            }

            if (IsEmpty($("#txtDomainType").val())) {
                layer.msg('数据域类型,不能为空。', { icon: 0, anim: 6 });
                $("#txtDomainType").focus();
                return false;
            }

            if (IsEmpty($("#txtDataType").val())) {
                layer.msg('数据类型,不能为空。', { icon: 0, anim: 6 });
                $("#txtDataType").focus();
                return false;
            }

            if (IsEmpty($("#ddlIsPrimaryKey").val())) {
                layer.msg('主键,不能为空。', { icon: 0, anim: 6 });
                $("#ddlIsPrimaryKey").focus();
                return false;
            }

            if (!isInt($("#ddlIsPrimaryKey").val())) {
                layer.msg('主键,未选择。', { icon: 0, anim: 6 });
                $("#ddlIsPrimaryKey").focus();
                return false;
            }

            if (IsEmpty($("#ddlIsIdentity").val())) {
                layer.msg('自增,不能为空。', { icon: 0, anim: 6 });
                $("#ddlIsIdentity").focus();
                return false;
            }

            if (!isInt($("#ddlIsIdentity").val())) {
                layer.msg('自增,未选择。', { icon: 0, anim: 6 });
                $("#ddlIsIdentity").focus();
                return false;
            }

            if (IsEmpty($("#txtAllowNull").val())) {
                layer.msg('允许为空,不能为空。', { icon: 0, anim: 6 });
                $("#txtAllowNull").focus();
                return false;
            }

            if (!isInt($("#txtAllowNull").val())) {
                layer.msg('允许为空,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtAllowNull").focus();
                return false;
            }

            if (!isInt($("#txtLength").val())) {
                layer.msg('长度,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtLength").focus();
                return false;
            }

            if (!isInt($("#txtPrecision").val())) {
                layer.msg('精度,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtPrecision").focus();
                return false;
            }

            if (!isInt($("#txtScale").val())) {
                layer.msg('刻度,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtScale").focus();
                return false;
            }

            if (IsEmpty($("#ddlIsIndexed").val())) {
                layer.msg('索引,不能为空。', { icon: 0, anim: 6 });
                $("#ddlIsIndexed").focus();
                return false;
            }

            if (!isInt($("#ddlIsIndexed").val())) {
                layer.msg('索引,未选择。', { icon: 0, anim: 6 });
                $("#ddlIsIndexed").focus();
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

