<%@ Import Namespace="DotNet.Util" %>
<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserModuleAdmin" CodeBehind="BaseUserModuleAdmin.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户菜单模块管理</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../../zui/global.css" rel="stylesheet">
    <link href="../../../js/jquery.autocomplete.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <%--<ol class="breadcrumb">
            <li><i class="icon icon-home"></i>&nbsp;<a href="../../../">首页</a></li>
            <li><a href="../">权限管理首页</a></li>
            <li class="active">菜单模块成员管理</li>
        </ol>--%>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">

            <table class="table table-condensed">
                <tbody>
                    <tr>
                        <td class="col-xs-2 col-sm-1 col-md-1 col-lg-1">用户名：</td>
                        <td>
                            <asp:Label ID="lblUserName" runat="server" Text=""></asp:Label>
                        </td>

                        <td class="col-xs-2 col-sm-1 col-md-1 col-lg-1">姓名：</td>
                        <td>
                            <asp:Label ID="lblRealName" runat="server" Text=""></asp:Label>
                        </td>

                        <td class="col-xs-2 col-sm-1 col-md-1 col-lg-1">备注：</td>
                        <td>
                            <asp:Label ID="lblDescription" runat="server" Text=""></asp:Label>
                        </td>
                    </tr>
                </tbody>
            </table>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">父节点</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlParentId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlParentId_OnSelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">类型</label>
                <div class="col-xs-2 col-sm-1 col-md-1 col-lg-1">
                    <asp:DropDownList ID="ddlModuleCategory" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlModuleCategory_OnSelectedIndexChanged">
                        <asp:ListItem></asp:ListItem>
                        <asp:ListItem>System</asp:ListItem>
                        <asp:ListItem>Application</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">显示禁用</label>
                <div class="col-xs-2 col-sm-1 col-md-1 col-lg-1">
                    <asp:DropDownList ID="ddlShowDisabled" runat="server" AutoPostBack="true" CssClass="form-control" OnSelectedIndexChanged="ddlShowDisabled_OnSelectedIndexChanged">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">显示删除</label>
                <div class="col-xs-2 col-sm-1 col-md-1 col-lg-1">
                    <asp:DropDownList ID="ddlShowDeleted" runat="server" AutoPostBack="true" CssClass="form-control" OnSelectedIndexChanged="ddlShowDeleted_OnSelectedIndexChanged">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">显示隐藏</label>
                <div class="col-xs-2 col-sm-1 col-md-1 col-lg-1">
                    <asp:DropDownList ID="ddlShowInvisible" runat="server" AutoPostBack="true" CssClass="form-control" OnSelectedIndexChanged="ddlShowInvisible_OnSelectedIndexChanged">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
                
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">关键字</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtSearch" runat="server" EnableTheming="True" MaxLength="50"
                        TabIndex="1" CssClass="form-control" placeholder="请输入模糊查询关键字"></asp:TextBox>
                </div>
                <div class="col-xs-10 col-sm-6 col-md-6 col-lg-6">
                    <div class="btn-group">
                        <asp:Button ID="btnSearch" runat="server" Text="查询" CssClass="btn btn-primary" TabIndex="2"
                            OnClick="btnSearch_Click" />
                        <asp:Button ID="btnExport" runat="server" Text="导出当前" CssClass="btn" TabIndex="3"
                            AccessKey="E" OnClick="btnExport_Click" />
                        <asp:Button ID="btnExportAll" runat="server" Text="导出全部" CssClass="btn" TabIndex="4"
                            OnClick="btnExportAll_Click" />
                        <asp:Button ID="btnCheckAll" runat="server" CssClass="btn" Text="全选" TabIndex="5"
                            OnClientClick="return ButtonCheckAll('gvList_CheckAll');" />
                        <input id="btnAdd" runat="server" type="button" value="新增" class="btn" visible="true" />
                        <input id="btnDelete" runat="server" type="button" value="删除" class="btn" visible="true" />
                        <input id="btnUndoDelete" runat="server" type="button" value="撤销删除" class="btn" visible="false" />
                        <input id="btnCancel" runat="server" type="button" value="取消" class="btn" visible="false" />
                        <input id="btnUndoCancel" runat="server" type="button" value="撤销取消" class="btn" visible="false" />
                        <input id="btnAudit" runat="server" type="button" value="审核" class="btn" visible="false" />
                        <input id="btnUndoAudit" runat="server" type="button" value="撤销审核" class="btn" visible="false" />
                        <input id="btnRemoveModule" runat="server" type="button" value="移除" class="btn btn-danger" />
                        <input id="btnOpenAddModule" runat="server" type="button" value="添加" class="btn btn-success" />
                    </div>
                </div>
            </div>

            <asp:GridView ID="gvList" runat="server" AllowPaging="True" AutoGenerateColumns="False"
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
                    <asp:BoundField DataField="Code" HeaderText="编码" HtmlEncode="False" SortExpression="Code">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Name" HeaderText="名称" HtmlEncode="False" SortExpression="Name">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <%--<asp:BoundField DataField="CategoryCode" HeaderText="菜单分类" HtmlEncode="False" SortExpression="CategoryCode">
                            <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                            <ItemStyle Wrap="False" />
                        </asp:BoundField>--%>
                    <asp:TemplateField HeaderText="类型">
                        <ItemTemplate>
                            <asp:Literal ID="lblCategoryCode" runat="server" Text='<%# GetModuleCategory(DataBinder.Eval(Container, "DataItem.CategoryCode").ToString())%>' />
                        </ItemTemplate>
                        <ItemStyle />
                    </asp:TemplateField>

                    <asp:BoundField DataField="Description" HeaderText="描述" HtmlEncode="False" SortExpression="Description">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>
                    <asp:TemplateField HeaderText="是否菜单项" SortExpression="IsMenu">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.IsMenu").ToString().Equals("1") ? "<i class=\"icon icon-checked text-muted\"></i>" : "<i class=\"icon icon-check-empty text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="是否公开" SortExpression="IsPublic">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.IsPublic").ToString().Equals("1") ? "<i class=\"icon icon-checked text-muted\"></i>" : "<i class=\"icon icon-check-empty text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="CreateBy" HeaderText="创建人" HtmlEncode="False" SortExpression="CreateBy">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CreateTime" HeaderText="创建时间" HtmlEncode="False" SortExpression="CreateTime" DataFormatString="{0:yyyy-MM-dd HH:mm:ss}">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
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
            <asp:HiddenField ID="hfReturnUrl" runat="server" />
            <asp:HiddenField ID="hfId" runat="server" />
            <asp:HiddenField ID="hfIsMenu" runat="server" />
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
    <script src="../../../js/jquery.stickytableheaders.min.js"></script>
    <script src="../../../zui/gridview.js"></script>
    <script src='../../../js/default.js'></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script src="../js/BaseUser.js"></script>
</body>
</html>
