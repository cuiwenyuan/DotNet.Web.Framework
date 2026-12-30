<%@ Import Namespace="DotNet.Util" %>

<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseModuleAdmin" CodeBehind="BaseModuleAdmin.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>菜单模块管理</title>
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
            <li><i class="icon icon-home"></i>&nbsp;<a href="../../../">首页</a></li>
            <li><a href="../">权限管理首页</a></li>
            <li class="active">菜单模块管理</li>
        </ol>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">子系统</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlSystemCode" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlSystemCode_OnSelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">类型</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlModuleCategory" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlModuleCategory_OnSelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">显示方式</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlShowType" runat="server" AutoPostBack="True" CssClass="form-control" OnSelectedIndexChanged="ddlShowType_OnSelectedIndexChanged">
                        <asp:ListItem Value="table">普通表格</asp:ListItem>
                        <asp:ListItem Value="treetable" Selected="True">树型表格</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">菜单模块</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlParentId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlParentId_OnSelectedIndexChanged">
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">菜单项</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlIsMenu" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlIsMenu_OnSelectedIndexChanged">
                        <asp:ListItem></asp:ListItem>
                        <asp:ListItem Value="1" Selected="True">是</asp:ListItem>
                        <asp:ListItem Value="0">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">显示禁用</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlShowDisabled" runat="server" AutoPostBack="True" CssClass="form-control" OnSelectedIndexChanged="ddlShowDisabled_OnSelectedIndexChanged">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">显示删除</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlShowDeleted" runat="server" AutoPostBack="True" CssClass="form-control" OnSelectedIndexChanged="ddlShowDeleted_OnSelectedIndexChanged">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">显示隐藏</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlShowInvisible" runat="server" AutoPostBack="True" CssClass="form-control" OnSelectedIndexChanged="ddlShowInvisible_OnSelectedIndexChanged">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">

                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">关键字</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:TextBox ID="txtSearch" runat="server" EnableTheming="True" MaxLength="50"
                        TabIndex="1" CssClass="form-control" placeholder="请输入模糊查询关键字"></asp:TextBox>
                </div>
                <div class="col-xs-9 col-sm-9 col-md-9 col-lg-9">
                    <div class="btn-group">
                        <asp:Button ID="btnSearch" runat="server" Text="查询" CssClass="btn btn-primary" TabIndex="2"
                            OnClick="btnSearch_Click" />
                        <asp:Button ID="btnExport" runat="server" Text="导出当前" CssClass="btn" TabIndex="3"
                            AccessKey="E" OnClick="btnExport_Click" />
                        <asp:Button ID="btnExportAll" runat="server" Text="导出全部" CssClass="btn" TabIndex="4"
                            OnClick="btnExportAll_Click" />
                        <asp:Button ID="btnCheckAll" runat="server" CssClass="btn" Text="全选" TabIndex="5"
                            OnClientClick="return ButtonCheckAll('gvList_CheckAll');" />
                        <asp:Button ID="btnCheckAllRepeater" runat="server" CssClass="btn" Text="全选" TabIndex="5"
                            OnClientClick="return ButtonCheckAll('rptList_CheckAll');" />
                        <input id="btnAdd" runat="server" type="button" value="新增" class="btn" visible="true" />

                        <input id="btnDelete" runat="server" type="button" value="删除" class="btn" visible="true" />
                        <input id="btnUndoDelete" runat="server" type="button" value="撤销删除" class="btn" visible="false" />
                        <input id="btnEnable" runat="server" type="button" value="启用" class="btn" visible="false" />
                        <input id="btnDisable" runat="server" type="button" value="禁用" class="btn" visible="false" />
                        <input id="btnCancel" runat="server" type="button" value="取消" class="btn" visible="false" />
                        <input id="btnUndoCancel" runat="server" type="button" value="撤销取消" class="btn" visible="false" />
                        <input id="btnAudit" runat="server" type="button" value="审核" class="btn" visible="false" />
                        <input id="btnUndoAudit" runat="server" type="button" value="撤销审核" class="btn" visible="false" />
                        <input id="btnNew" runat="server" type="button" value="新增菜单" class="btn btn-success" />
                        <input id="btnNewAction" runat="server" type="button" value="新增操作" class="btn btn-primary" />
                        <input id="btnBatch" runat="server" type="button" value="批量新增操作" class="btn" />
                    </div>
                </div>
            </div>

            <asp:Repeater ID="rptList" runat="server">
                <HeaderTemplate>
                    <table id="ttModule" class="table table-hover table-bordered">
                        <thead>
                            <tr>
                                <th>
                                    <asp:CheckBox ID="CheckAll" runat="server" onClick="CheckAll(id);" ToolTip="全选" /></th>
                                <th>名称</th>
                                <th>编码</th>
                                <th>类型</th>
                                <th>修改</th>
                                <th>排序号</th>
                                <th>排序</th>
                                <th>角色</th>
                                <th>用户</th>
                                <th>已锁</th>
                                <th>已删</th>
                                <th>菜单</th>
                                <th>公开</th>
                                <th>展开</th>
                                <%--<th>创建人</th>
                                    <th>创建时间</th>
                                    <th>修改人</th>
                                    <th>修改时间</th>--%>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr data-tt-id="<%#Eval("Id")%>" data-tt-parent-id="<%#string.IsNullOrEmpty(Eval("ParentId").ToString())?"0":Eval("ParentId")%>">
                        <td>
                            <asp:CheckBox ID="chkSelected" onClick="CheckItem('rptList_CheckAll');" runat="server" />
                            <input type="hidden" name="hfCheckId" value="<%#Eval("Id")%>" /></td>
                        <td><%#Eval("Name")%></td>
                        <td><%#Eval("Code")%></td>
                        <td><%#GetModuleCategory(Eval("CategoryCode").ToString())%></td>
                        <td><a href="javascript:;" onclick="editModule(<%# Eval("Id") %>)"><i class="icon icon-edit"></i></a></td>
                        <td><%#Eval("SortCode")%></td>
                        <td><a href="javascript:;" onclick="ModuleSort('settop',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="置顶"><i class="icon icon-double-angle-up"></i></a><a href="javascript:;" onclick="ModuleSort('setup',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="上移"><i class="icon icon-angle-up"></i></a><a href="javascript:;" onclick="ModuleSort('setdown',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="下移"><i class="icon icon-angle-down"></i></a><a href="javascript:;" onclick="ModuleSort('setbottom',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="置底"><i class="icon icon-double-angle-down"></i></a></td>
                        <td><a href="javascript:;" onclick="openModuleRoleAdmin(<%# Eval("Id") %>)"><i class="icon icon-group"></i></a></td>
                        <td><a href="javascript:;" onclick="openModuleUserAdmin(<%# Eval("Id") %>)"><i class="icon icon-user"></i></a></td>
                        <td><%#Eval("Enabled").ToString().Equals("1") ? "<i class=\"icon icon-check-empty text-muted\"></i>" : "<i class=\"icon icon-checked text-muted\"></i>"%></td>
                        <td><%#Eval("Deleted").ToString().Equals("0") ? "<i class=\"icon icon-check-empty text-muted\"></i>" : "<i class=\"icon icon-checked text-muted\"></i>"%></td>
                        <td><%#Eval("IsMenu").ToString().Equals("0") ? "<i class=\"icon icon-check-empty text-muted\"></i>" : "<i class=\"icon icon-checked text-muted\"></i>"%></td>
                        <td><%#Eval("IsPublic").ToString().Equals("0") ? "<i class=\"icon icon-check-empty text-muted\"></i>" : "<i class=\"icon icon-checked text-muted\"></i>"%></td>
                        <td><%#Eval("IsExpand").ToString().Equals("0") ? "<i class=\"icon icon-check-empty text-muted\"></i>" : "<i class=\"icon icon-checked text-muted\"></i>"%></td>
                        <%--<td><%#Eval("CreateBy")%></td>
                            <td><%#Eval("CreateTime")%></td>
                            <td><%#Eval("UpdateBy")%></td>
                            <td><%#Eval("UpdateTime")%></td>--%>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                    <%#rptList.Items.Count == 0 ? "<tr><td align=\"center\" colspan=\"13\">暂无记录</td></tr>" : ""%>
                        </tbody>
                        </table>
                </FooterTemplate>
            </asp:Repeater>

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

                    <asp:BoundField DataField="ImageUrl" HeaderText="图标位置" HtmlEncode="False" SortExpression="ImageUrl">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ImageIndex" HeaderText="图标编号" HtmlEncode="False" SortExpression="ImageIndex">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="SelectedImageIndex" HeaderText="选中状态图标编号" HtmlEncode="False" SortExpression="SelectedImageIndex">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="NavigateUrl" HeaderText="导航地址(Web网址)[BS]" HtmlEncode="False" SortExpression="NavigateUrl">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Target" HeaderText="目标窗体中打开[BS]" HtmlEncode="False" SortExpression="Target">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="FormName" HeaderText=" 窗体名[CS]" HtmlEncode="False" SortExpression="FormName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AssemblyName" HeaderText="动态连接库[CS]" HtmlEncode="False" SortExpression="AssemblyName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <%--<asp:BoundField DataField="PermissionScopeTables" HeaderText="需要数据权限过滤的表" HtmlEncode="False" SortExpression="PermissionScopeTables">
                            <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                            <ItemStyle Wrap="False" />
                        </asp:BoundField>--%>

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

                    <asp:TemplateField HeaderText="是否展开" SortExpression="IsExpand">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.IsExpand").ToString().Equals("1") ? "<i class=\"icon icon-checked text-muted\"></i>" : "<i class=\"icon icon-check-empty text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="IsScope" HeaderText="权限域" HtmlEncode="False" SortExpression="IsScope">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:TemplateField HeaderText="允许编辑" SortExpression="AllowEdit">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.AllowEdit").ToString().Equals("1") ? "<i class=\"icon icon-checked text-muted\"></i>" : "<i class=\"icon icon-check-empty text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="允许删除" SortExpression="AllowDelete">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.AllowDelete").ToString().Equals("1") ? "<i class=\"icon icon-checked text-muted\"></i>" : "<i class=\"icon icon-check-empty text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="是否显示" SortExpression="IsVisible">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.IsVisible").ToString().Equals("1") ? "<i class=\"icon icon-checked text-muted\"></i>" : "<i class=\"icon icon-check-empty text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="已禁" SortExpression="Enabled">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.Enabled").ToString().Equals("0") ? "<i class=\"icon icon-check-empty text-muted\"></i>" : "<i class=\"icon icon-checked text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="已删" SortExpression="Enabled">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.Deleted").ToString().Equals("0") ? "<i class=\"icon icon-check-empty text-muted\"></i>" : "<i class=\"icon icon-checked text-muted\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="修改">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="editModule(<%# Eval("Id") %>)"><i class="icon icon-edit"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <%--<asp:TemplateField HeaderText="排序">
                            <ItemTemplate>
                                <a href="javascript:;" onclick="ModuleSort('settop',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="置顶"><i class="icon icon-double-angle-up"></i></a><a href="javascript:;" onclick="ModuleSort('setup',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="上移"><i class="icon icon-angle-up"></i></a><a href="javascript:;" onclick="ModuleSort('setdown',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="下移"><i class="icon icon-angle-down"></i></a><a href="javascript:;" onclick="ModuleSort('setbottom',<%# Eval("Id") %>,<%# Eval("ParentId") %>)" title="置底"><i class="icon icon-double-angle-down"></i></a>
                            </ItemTemplate>
                            <HeaderStyle Font-Bold="False" />
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:TemplateField>--%>

                    <asp:TemplateField HeaderText="菜单模块角色">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="openModuleRoleAdmin(<%# Eval("Id") %>)"><i class="icon icon-group"></i></a>
                            <%--<a href="ModuleUserAdmin.aspx?Id=<%# Eval("Id") %>"><i class="icon icon-user"></i></a>--%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="菜单模块用户">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="openModuleUserAdmin(<%# Eval("Id") %>)"><i class="icon icon-user"></i></a>
                            <%--<a href="ModuleModuleAdmin.aspx?Id=<%# Eval("Id") %>"><i class="icon icon-th"></i></a>--%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="LastCall" HeaderText="最后呼叫时间" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd}" SortExpression="LastCall">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Description" HeaderText="描述" HtmlEncode="False" SortExpression="Description">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <%--<asp:BoundField DataField="WebBrowser" HeaderText="" HtmlEncode="False" SortExpression="WebBrowser">
                            <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                            <ItemStyle Wrap="False" />
                        </asp:BoundField>

                        <asp:BoundField DataField="AuthorizedDays" HeaderText="" HtmlEncode="False" SortExpression="AuthorizedDays">
                            <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                            <ItemStyle Wrap="False" />
                        </asp:BoundField>--%>
                    <asp:BoundField DataField="CreateBy" HeaderText="创建人" HtmlEncode="False" SortExpression="CreateBy">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CreateTime" HeaderText="创建时间" HtmlEncode="False" SortExpression="CreateTime" DataFormatString="{0:yyyy-MM-dd HH:mm:ss}">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="UpdateBy" HeaderText="修改人" HtmlEncode="False" SortExpression="UpdateBy">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="UpdateTime" HeaderText="修改时间" HtmlEncode="False" SortExpression="UpdateTime" DataFormatString="{0:yyyy-MM-dd HH:mm:ss}">
                        <HeaderStyle Width="120px" Font-Bold="False" />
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
    <script src="../js/BaseModule.js"></script>
    <link href="../../../js/treetable/css/jquery.treetable.css" rel="stylesheet" />
    <link href="../../../js/treetable/css/jquery.treetable.theme.default.css" rel="stylesheet" />
    <script src="../../../js/treetable/jquery.treetable.js"></script>
    <script>
        $("#ttModule").treetable({
            column: 1,
            expandable: true,
            stringCollapse: '折叠',
            stringExpand: '展开',
            //initialState: 'collapsed'
            initialState: 'expanded'
        });
    </script>
</body>
</html>

