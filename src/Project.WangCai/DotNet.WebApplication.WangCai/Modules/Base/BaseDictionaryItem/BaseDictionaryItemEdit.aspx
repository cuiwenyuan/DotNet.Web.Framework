<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseDictionaryItemEdit" CodeBehind="BaseDictionaryItemEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>字典项</title>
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
            <li class="active">字典项</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="ddlParentId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>父节点主键</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlParentId" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label for="txtItemKey" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>键</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtItemKey" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtItemName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">名称</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtItemName" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtItemValue" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>值</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtItemValue" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLanguage" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>语言(i18n)</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:DropDownList ID="ddlLanguage" runat="server" CssClass="form-control">
                        <asp:ListItem Value="global" Selected="True">通用(global)</asp:ListItem>
                        <asp:ListItem Value="zh">中文(zh)</asp:ListItem>
                        <asp:ListItem Value="zh-TW">中文繁体(zh-TW)</asp:ListItem>
                        <asp:ListItem Value="en">英文(en)</asp:ListItem>
                        <asp:ListItem Value="de">德文(de)</asp:ListItem>
                        <asp:ListItem Value="fr">法文(fr)</asp:ListItem>
                        <asp:ListItem Value="es">西班牙文(es)</asp:ListItem>
                        <asp:ListItem Value="pt">葡萄牙文(pt)</asp:ListItem>
                        <asp:ListItem Value="ru">俄文(ru)</asp:ListItem>
                        <asp:ListItem Value="ja">日文(ja)</asp:ListItem>
                        <asp:ListItem Value="ko">韩文(ko)</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="txtSortCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>排序编号</label>
                <div class="col-xs-10 col-sm-3 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtSortCode" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" Text="" type="number" min="0" max="9999999999" step="1"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAllowEdit" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>允许编辑</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkAllowEdit" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAllowDelete" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>允许删除</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkAllowDelete" runat="server" Checked="true" />
                        </label>
                    </div>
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
            <asp:HiddenField ID="hfDictionaryId" runat="server" />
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

            //if (IsEmpty($("#ddlDictionaryId").val())) {
            //    layer.msg('字典编号,不能为空。', { icon: 0, anim: 6 });
            //    $("#ddlDictionaryId").focus();
            //    return false;
            //}

            //if (!isInt($("#ddlDictionaryId").val())) {
            //    layer.msg('字典编号,不能为空。', { icon: 0, anim: 6 });
            //    $("#ddlDictionaryId").focus();
            //    return false;
            //}

            //if (IsEmpty($("#ddlParentId").val())) {
            //    layer.msg('父节点主键,不能为空。', { icon: 0, anim: 6 });
            //    $("#ddlParentId").focus();
            //    return false;
            //}

            //if (!isInt($("#ddlParentId").val())) {
            //    layer.msg('父节点主键,不能为空。', { icon: 0, anim: 6 });
            //    $("#ddlParentId").focus();
            //    return false;
            //}

            if (IsEmpty($("#txtItemKey").val())) {
                layer.msg('键,不能为空。', { icon: 0, anim: 6 });
                $("#txtItemKey").focus();
                return false;
            }

            if (IsEmpty($("#txtItemValue").val())) {
                layer.msg('值,不能为空。', { icon: 0, anim: 6 });
                $("#txtItemValue").focus();
                return false;
            }

            if (IsEmpty($("#ddlLanguage").val())) {
                layer.msg('语言(i18n),不能为空。', { icon: 0, anim: 6 });
                $("#ddlLanguage").focus();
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

