<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseModuleEdit" CodeBehind="BaseModuleEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>编辑菜单模块</title>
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
            <%--<li><i class="icon icon-home"></i><a href="../../../">首页</a></li>
            <li><a href="../">权限管理首页</a></li>
            <li class="active">菜单模块管理</li>--%>
        </ol>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">
            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>子系统</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:DropDownList ID="ddlSystemCode" runat="server" CssClass="form-control" Enabled="false">
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">父级菜单模块</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:DropDownList ID="ddlParentId" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>菜单模块编码</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtCode" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right"><span class="red">*</span>菜单模块名称</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtName" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">Web网址</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtNavigateUrl" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text="Modules/WMS/***/***Default.aspx"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">图标地址</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtImageUrl" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">目标窗体</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtTarget" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text="fraContent"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">窗体名</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtFormName" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">动态链接库</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtAssemblyName" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">菜单模块类型</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:DropDownList ID="ddlCategoryCode" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">是否菜单</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkIsMenu" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">是否公开</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkIsPublic" runat="server" Checked="false" />
                        </label>
                    </div>
                </div>
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">是否展开</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkIsExpand" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">允许编辑</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkAllowEdit" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>

                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">允许删除</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkAllowDelete" runat="server" Checked="false" />
                        </label>
                    </div>
                </div>

                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">是否显示</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <div class="checkbox">
                        <label>
                            <asp:CheckBox ID="chkIsVisible" runat="server" Checked="true" />
                        </label>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="pull-right">描述</span></label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label for="txtSortCode" class="col-xs-4 col-sm-3 col-md-3 col-lg-3"><span class="red">*</span>排序编号</label>
                <div class="col-xs-8 col-sm-9 col-md-9 col-lg-9">
                    <asp:TextBox ID="txtSortCode" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" Text="" type="number" min="0" max="9999999999" step="1"></asp:TextBox>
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
            //Init upload
        });
    </script>

    <script src="../../../js/default.js"></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script>

        function Validate() {

            if (IsEmpty($("#txtCode").val())) {
                layer.msg('菜单模块编码,不能为空。', { icon: 0, anim: 6 });
                $("#txtCode").focus();
                return false;
            }
            if (IsEmpty($("#txtName").val())) {
                layer.msg('菜单模块名称,不能为空。', { icon: 0, anim: 6 });
                $("#txtName").focus();
                return false;
            }


            return true;
        }
    </script>
</body>
</html>

