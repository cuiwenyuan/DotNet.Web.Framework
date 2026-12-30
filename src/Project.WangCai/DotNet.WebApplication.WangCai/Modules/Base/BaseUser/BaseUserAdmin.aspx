<%@ Import Namespace="DotNet.Util" %>

<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserAdmin" CodeBehind="BaseUserAdmin.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户管理</title>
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
            <li class="active">用户管理</li>
        </ol>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">子系统</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlSystemCode" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlSystemCode_OnSelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">角色</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlRole_OnSelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">组织机构</label>
                <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlOrganizationId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlOrganizationId_OnSelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">只看禁用</label>
                <div class="col-xs-2 col-sm-2 col-md-2 col-lg-2">
                    <asp:DropDownList ID="ddlDisabledOnly" runat="server" AutoPostBack="True" CssClass="form-control" OnSelectedIndexChanged="ddlDisabledOnly_OnSelectedIndexChanged">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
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
                        <input id="btnAdd" runat="server" type="button" value="新增" class="btn" visible="true" />
                        <input id="btnDelete" runat="server" type="button" value="删除" class="btn" visible="true" />
                        <input id="btnUndoDelete" runat="server" type="button" value="撤销删除" class="btn" visible="false" />
                        <input id="btnCancel" runat="server" type="button" value="取消" class="btn" visible="false" />
                        <input id="btnUndoCancel" runat="server" type="button" value="撤销取消" class="btn" visible="false" />
                        <input id="btnAudit" runat="server" type="button" value="审核" class="btn" visible="false" />
                        <input id="btnUndoAudit" runat="server" type="button" value="撤销审核" class="btn" visible="false" />
                        <input id="btnDisable" runat="server" type="button" value="禁用" class="btn" visible="false" />
                        <input id="btnEnable" runat="server" type="button" value="启用" class="btn" visible="false" />
                        <input id="btnUnlock" runat="server" type="button" value="解锁" class="btn" />
                        <input id="btnSetAdministrator" runat="server" type="button" value="设管理员" class="btn" />
                        <input id="btnUndoSetAdministrator" runat="server" type="button" value="撤销管理员" class="btn" />
                        <input id="btnNew" runat="server" type="button" value="新增用户" class="btn btn-success" />
                        <input id="btnForceOffline" runat="server" type="button" value="强制下线" class="btn btn-danger" />
                        <input id="btnSetConcurrentUser" runat="server" type="button" value="设置并发" class="btn btn-danger" />
                        <input id="btnUndoSetConcurrentUser" runat="server" type="button" value="撤销并发" class="btn btn-danger" />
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
                    <asp:BoundField DataField="UserName" HeaderText="用户名" HtmlEncode="False" SortExpression="UserName">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle CssClass="leftBlank" Wrap="False" />
                    </asp:BoundField>
                    <asp:BoundField DataField="RealName" HeaderText="姓名" HtmlEncode="False" SortExpression="RealName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Code" HeaderText="编码" HtmlEncode="False" SortExpression="Code">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle CssClass="leftBlank" Wrap="False" />
                    </asp:BoundField>
                    <asp:BoundField DataField="NickName" HeaderText="呢称" HtmlEncode="False" SortExpression="NickName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>
                    <asp:BoundField DataField="CompanyName" HeaderText="公司名称" HtmlEncode="False" SortExpression="CompanyName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>
                    <asp:BoundField DataField="SubCompanyName" HeaderText="子公司" HtmlEncode="False" SortExpression="SubCompanyName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>
                    <asp:BoundField DataField="DepartmentName" HeaderText="部门名称" HtmlEncode="False" SortExpression="DepartmentName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>
                    <asp:BoundField DataField="LogonCount" HeaderText="登录" HtmlEncode="False" SortExpression="LogonCount">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>
                    <asp:TemplateField HeaderText="并发" SortExpression="ConcurrentUser">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.ConcurrentUser").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="在线" SortExpression="UserOnline">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.UserOnline").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="禁用" SortExpression="Enabled">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.Enabled").ToString().Equals("0") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="已删" SortExpression="Deleted">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.Deleted").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="显示" SortExpression="IsVisible">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.IsVisible").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="管理员" SortExpression="IsAdministrator">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.IsAdministrator").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="密码">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="setPassword(<%# Eval("Id") %>)"><i class="icon icon-key"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="修改">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="editUser(<%# Eval("Id") %>)"><i class="icon icon-edit"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="用户角色">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="openUserRoleAdmin(<%# Eval("Id") %>)"><i class="icon icon-group"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="菜单">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="openUserModuleAdmin(<%# Eval("Id") %>, 1)"><i class="icon icon-th-large"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="操作">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="openUserModuleAdmin(<%# Eval("Id") %>, 0)"><i class="icon icon-th"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="兼任">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="openUserOrganizationAdmin(<%# Eval("Id") %>)"><i class="icon icon-user"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="LockStartTime" HeaderText="锁定开始时间" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd HH:mm:ss}" SortExpression="LockStartTime">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="LockEndTime" HeaderText="锁定结束时间" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd HH:mm:ss}" SortExpression="LockEndTime">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AllowStartTime" HeaderText="允许登录开始" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd HH:mm:ss}" SortExpression="AllowStartTime">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AllowEndTime" HeaderText="允许登录结束" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd HH:mm:ss}" SortExpression="AllowEndTime">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Wrap="False" />
                    </asp:BoundField>

                    <asp:TemplateField HeaderText="复制权限">
                        <ItemTemplate>
                            <a href="javascript:;" onclick="openCopyPermission(<%# Eval("Id") %>, 0)"><i class="icon icon-copy"></i></a>
                        </ItemTemplate>
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>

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
    <script src="../js/BaseUser.js"></script>
</body>
</html>
