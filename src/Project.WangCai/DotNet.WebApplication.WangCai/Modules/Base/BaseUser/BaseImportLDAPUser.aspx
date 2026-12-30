<%@ Import Namespace="DotNet.Util" %>
<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseImportLadpUser" CodeBehind="BaseImportLDAPUser.aspx.cs" %>
<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>导入LDAP用户</title>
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
            <li><a href="../">权限管理首页</a></li>
            <li class="active">导入LDAP用户</li>
        </ol>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">

            <div class="form-group">
                <label for="txtLDAPPath" class="col-xs-2 col-sm-1 col-md-1 col-lg-1">LDAP路径</label>
                <div class="col-xs-10 col-sm-11 col-md-11 col-lg-11">
                    <asp:TextBox ID="txtLDAPPath" runat="server" EnableTheming="True" MaxLength="100" CssClass="form-control" placeholder="LDAP://OU=China,DC=CORP,DC=yourdomain,DC=com"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">LDAP域</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtLDAPDomain" runat="server" EnableTheming="True" MaxLength="20" CssClass="form-control" placeholder="domain"></asp:TextBox>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">用户名</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtLDAPUserName" runat="server" EnableTheming="True" MaxLength="20" CssClass="form-control" placeholder="username"></asp:TextBox>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">密码</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtLDAPPassword" runat="server" EnableTheming="True" MaxLength="20" CssClass="form-control" placeholder="password" TextMode="SingleLine"></asp:TextBox>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">关键字</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtSearch" runat="server" EnableTheming="True" MaxLength="50"
                        TabIndex="1" CssClass="form-control" placeholder="请输入模糊查询关键字"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <div class="col-xs-10 col-sm-offset-1 col-sm-10 col-md-offset-1 col-md-10 col-lg-offset-1 col-lg-11">
                    <div class="btn-group">
                        <asp:Button ID="btnSearch" runat="server" Text="查询" CssClass="btn btn-primary" TabIndex="2"
                            OnClick="btnSearch_Click" />
                        <asp:Button ID="btnExport" runat="server" Text="导出当前" CssClass="btn" TabIndex="3"
                            AccessKey="E" OnClick="btnExport_Click" />
                        <asp:Button ID="btnExportAll" runat="server" Text="导出全部" CssClass="btn" TabIndex="4"
                            OnClick="btnExportAll_Click" />
                        <asp:Button ID="btnCheckAll" runat="server" CssClass="btn" Text="全选" TabIndex="5"
                            OnClientClick="return ButtonCheckAll('gvList_CheckAll');" />
                        <asp:Button ID="btnAdd" runat="server" CssClass="btn btn-success" Text="立即导入"
                            TabIndex="6" OnClick="btnAdd_Click" />

                    </div>
                </div>
            </div>

            <asp:GridView ID="gvList" runat="server" AllowPaging="False" AutoGenerateColumns="False"
                CssClass="table table-striped table-hover table-bordered table-condensed table-gridview" AllowSorting="True"
                DataKeyNames="Id" OnRowDataBound="gvList_ItemDataBound" OnSorting="gvList_Sorting" OnPreRender="gvList_PreRender">
                <HeaderStyle Font-Bold="False" Wrap="False"></HeaderStyle>
                <AlternatingRowStyle />
                <PagerSettings Visible="False" />
                <Columns>
                    <asp:TemplateField HeaderText="No." InsertVisible="False">
                        <HeaderStyle Font-Bold="False" Wrap="false" />
                        <ItemStyle HorizontalAlign="Center" Width="30px" />
                        <ItemTemplate>
                            <asp:Label ID="lblNo" runat="server" Text='<%# gvList.PageIndex * gvList.PageSize + gvList.Rows.Count + 1%>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Width="25px" />
                        <HeaderTemplate>
                            <asp:CheckBox ID="CheckAll" runat="server" onClick="CheckAll(id);" ToolTip="全选" />
                        </HeaderTemplate>
                        <ItemTemplate>
                            <asp:CheckBox ID="chkSelected" onClick="CheckItem('gvList_CheckAll');" runat="server" />
                            <input type="hidden" name="hfCheckId" value="<%#Eval("Id")%>" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="UserName" HeaderText="用户名" HtmlEncode="False" SortExpression="UserName">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle CssClass="leftBlank" Wrap="False" />
                    </asp:BoundField>
                    <asp:BoundField DataField="RealName" HeaderText="姓名" HtmlEncode="False" SortExpression="RealName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>


                </Columns>
            </asp:GridView>

            <table>
                <tr>
                    <td>
                        <ControlsNavigator:Navigator ID="myNavigator" runat="server" PageChange="myNavigator_PageChange"
                            OnPageChange="myNavigator_PageChange"></ControlsNavigator:Navigator>
                    </td>
                </tr>
            </table>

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
    <script src="../../../js/jquery.stickytableheaders.min.js"></script>
    <script src="../../../zui/gridview.js"></script>
    <script src='../../../js/default.js'></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script src="../js/BaseUser.js"></script>
</body>
</html>
