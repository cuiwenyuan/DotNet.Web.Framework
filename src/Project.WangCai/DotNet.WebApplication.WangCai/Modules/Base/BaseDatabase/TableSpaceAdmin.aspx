<%@ Import Namespace="DotNet.Util" %>

<%@ Page Language="C#" AutoEventWireup="True" Inherits="TableSpaceAdmin" CodeBehind="TableSpaceAdmin.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>表空间</title>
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
            <li class="active">表空间</li>
        </ol>
        <form id="form1" method="post" runat="server">
            <div class="form-horizontal form-condensed">

                <div class="form-group">
                    <div class="col-xs-10 col-sm-2 col-md-2 col-lg-2">
                        <div class="input-group">
                            <span class='input-group-addon'>子系统</span>
                            <asp:DropDownList ID="ddlSystemCode" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlSystemCode_OnSelectedIndexChanged">
                                <asp:ListItem Value="UserCenter">UserCenter</asp:ListItem>
                                <asp:ListItem Value="Business">Business</asp:ListItem>
                                <asp:ListItem Value="Message">Message</asp:ListItem>
                                <asp:ListItem Value="WorkFlow">WorkFlow</asp:ListItem>
                                <asp:ListItem Value="WebApp">WebApp</asp:ListItem>
                                <asp:ListItem Value="BPM">BPM</asp:ListItem>
                                <asp:ListItem Value="ERP">ERP</asp:ListItem>
                                <asp:ListItem Value="WMS">WMS</asp:ListItem>
                                <asp:ListItem Value="MES">MES</asp:ListItem>
                                <asp:ListItem Value="HRM">HRM</asp:ListItem>
                                <asp:ListItem Value="CRM">CRM</asp:ListItem>
                                <asp:ListItem Value="OA">OA</asp:ListItem>
                                <asp:ListItem Value="Label">Label</asp:ListItem>
                                <asp:ListItem Value="WebSite">WebSite</asp:ListItem>
                                <asp:ListItem Value="CMS">CMS</asp:ListItem>
                                <asp:ListItem Value="FlowPortal">FlowPortal</asp:ListItem>
                                <asp:ListItem Value="DealerPortal">DealerPortal</asp:ListItem>
                                <asp:ListItem Value="CustomerPortal">CustomerPortal</asp:ListItem>
                                <asp:ListItem Value="SupplierPortal">SupplierPortal</asp:ListItem>
                                <asp:ListItem Value="Report">Report</asp:ListItem>
                                <asp:ListItem Value="SCM">SCM</asp:ListItem>
                                <asp:ListItem Value="IMS">IMS</asp:ListItem>
                                <asp:ListItem Value="OMS">OMS</asp:ListItem>
                                <asp:ListItem Value="Member">Member</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-xs-12 col-sm-3 col-md-3 col-lg-3">
                        <div class="input-group">
                            <span class='input-group-addon'>关键字</span>
                            <asp:TextBox ID="txtSearch" runat="server" EnableTheming="True" MaxLength="50"
                                TabIndex="1" CssClass="form-control" placeholder="请输入模糊查询关键字"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-xs-12 col-sm-6 col-md-6 col-lg-6">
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
                        </div>
                    </div>
                </div>

            </div>
            <asp:GridView ID="gvList" runat="server" AllowPaging="True" AutoGenerateColumns="False"
                CssClass="table table-striped table-hover table-bordered table-condensed table-gridview" AllowSorting="True"
                DataKeyNames="Id" OnRowDataBound="gvList_ItemDataBound" OnSorting="gvList_Sorting" OnPreRender="gvList_PreRender" ShowFooter="True">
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

                    <asp:BoundField DataField="TableName" HeaderText="表名" HtmlEncode="False" SortExpression="TableName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="TableDescription" HeaderText="表描述" HtmlEncode="False" SortExpression="TableDescription">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="TotalRows" HeaderText="总记录" HtmlEncode="False" SortExpression="TotalRows">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="UsedSpace" HeaderText="占用空间（M）" HtmlEncode="False" SortExpression="UsedSpace">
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
</body>
</html>

