<%@ Import Namespace="DotNet.Util" %>

<%@ Page Language="C#" AutoEventWireup="True" Inherits="HardwareAssetAdmin" CodeBehind="HardwareAssetAdmin.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>硬件资产</title>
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
            <li><a href="../">旺财IT资产管理系统首页</a></li>
            <li class="active">硬件资产</li>
        </ol>
        <form id="form1" method="post" runat="server">
            <div class="form-horizontal">

                <div class="form-group">
                    <div class="col-xs-12 col-sm-3 col-md-3 col-lg-3">
                        <div class="input-group">
                            <span class='input-group-addon'>创建日期</span>
                            <asp:TextBox ID="txtStartTime" runat="server" placeholder="开始日期" MaxLength="10" CssClass="form-control Wdate" onFocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                            <span class="input-group-addon fix-border fix-padding">至</span>
                            <asp:TextBox ID="txtEndTime" runat="server" placeholder="结束日期" MaxLength="10" CssClass="form-control Wdate" onFocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-xs-12 col-sm-3 col-md-3 col-lg-3">
                        <div class="input-group">
                            <span class='input-group-addon'>资产类别</span>
                            <asp:DropDownList ID="ddlTypeId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlTypeId_OnSelectedIndexChanged">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-xs-12 col-sm-3 col-md-3 col-lg-3">
                        <div class="input-group">
                            <span class='input-group-addon'>使用公司</span>
                            <asp:TextBox ID="txtCurrentCompany" runat="server" EnableTheming="True" MaxLength="20" CssClass="form-control" placeholder="当前使用公司"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-xs-12 col-sm-3 col-md-3 col-lg-3">
                        <div class="input-group">
                            <span class='input-group-addon'>关键字</span>
                            <asp:TextBox ID="txtSearch" runat="server" EnableTheming="True" MaxLength="20"
                                TabIndex="1" CssClass="form-control" placeholder="请输入模糊查询关键字"></asp:TextBox>
                        </div>
                    </div>
                </div>
                <div class="form-group">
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
                            <input id="btnAdd" runat="server" type="button" value="新增" class="btn" />
                            <input id="btnDelete" runat="server" type="button" value="删除" class="btn" />
                            <input id="btnUndoDelete" runat="server" type="button" value="撤销删除" class="btn" />
                            <input id="btnEnable" runat="server" type="button" value="启用" class="btn" />
                            <input id="btnDisable" runat="server" type="button" value="禁用" class="btn" />
                            <input id="btnCancel" runat="server" type="button" value="取消" class="btn" />
                            <input id="btnUndoCancel" runat="server" type="button" value="撤销取消" class="btn" />
                            <input id="btnAudit" runat="server" type="button" value="审核" class="btn" />
                            <input id="btnUndoAudit" runat="server" type="button" value="撤销审核" class="btn" />
                        </div>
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
                    <asp:TemplateField HeaderText="详情">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Width="30px" />
                        <ItemTemplate>
                            <a href="javascript:;" onclick="show(<%#Eval("Id")%>)"><i class="icon icon-file-text-o"></i></a>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="编辑">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Width="30px" />
                        <ItemTemplate>
                            <a href="javascript:;" onclick="edit(<%#Eval("Id")%>)"><i class="icon icon-edit"></i></a>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="删除">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Width="30px" />
                        <ItemTemplate>
                            <a href="javascript:;" onclick="del(this,<%# Eval("Id") %>)"><i class="icon icon-trash"></i></a>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="变更及维修">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Width="80px" />
                        <ItemTemplate>
                            <div class="btn-group form-condensed">

                                <button type="button" class="btn dropdown-toggle" data-toggle="dropdown">
                                    操作 <span class="caret"></span>
                                </button>
                                <ul class="dropdown-menu" role="menu">
                                    <li class="text-left"><a href="javascript:;" onclick="showChangeLog(<%# Eval("Id") %>)"><i class="icon icon-book"></i>&nbsp;变更记录</a></li>
                                    <li class="divider"></li>
                                    <li class="text-left"><a href="javascript:;" onclick="showMaintenance(<%# Eval("Id") %>)"><i class="icon icon-history"></i>&nbsp;维修记录</a></li>
                                    <li class="text-left"><a href="javascript:;" onclick="addMaintenance(<%# Eval("Id") %>)"><i class="icon icon-plus"></i>&nbsp;增加维修记录</a></li>
                                </ul>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <%--<asp:TemplateField HeaderText="单号">
                        <ItemTemplate>
                            <asp:HyperLink ID="hlkId" runat="server" NavigateUrl='<%# "HardwareAssetShow.aspx?Id="+ Eval("Id") %>' Text='<%# Eval("Id") %>'></asp:HyperLink>
                        </ItemTemplate>
                    </asp:TemplateField>--%>

                    <asp:BoundField DataField="AssetCode" HeaderText="资产编码" HtmlEncode="False" SortExpression="AssetCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AssetName" HeaderText="资产名称" HtmlEncode="False" SortExpression="AssetName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CurrentCompany" HeaderText="使用公司" HtmlEncode="False" SortExpression="CurrentCompany">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CurrentDepartment" HeaderText="使用部门" HtmlEncode="False" SortExpression="CurrentDepartment">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CurrentLocation" HeaderText="存放地点" HtmlEncode="False" SortExpression="CurrentLocation">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CurrentOwner" HeaderText="负责人" HtmlEncode="False" SortExpression="CurrentOwner">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CurrentUserName" HeaderText="当前使用人账号" HtmlEncode="False" SortExpression="CurrentUserName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CurrentUser" HeaderText="当前使用人" HtmlEncode="False" SortExpression="CurrentUser">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <%--<asp:BoundField DataField="TypeId" HeaderText="类别编号" HtmlEncode="False" SortExpression="TypeId">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>--%>

                    <asp:BoundField DataField="TypeName" HeaderText="类别" HtmlEncode="False" SortExpression="TypeName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Brand" HeaderText="品牌" HtmlEncode="False" SortExpression="Brand">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Model" HeaderText="型号" HtmlEncode="False" SortExpression="Model">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="InternalCode" HeaderText="内部编码" HtmlEncode="False" SortExpression="InternalCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="FixAssetCode" HeaderText="固定资产编码" HtmlEncode="False" SortExpression="FixAssetCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="PurchaseDate" HeaderText="采购日期" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd}" SortExpression="PurchaseDate">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="PurchasePrice" HeaderText="采购价格" HtmlEncode="False" SortExpression="PurchasePrice">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="FirstUser" HeaderText="初次使用者" HtmlEncode="False" SortExpression="FirstUser">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ServiceTag" HeaderText="服务编号" HtmlEncode="False" SortExpression="ServiceTag">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ExpressServiceTag" HeaderText="快速服务代码" HtmlEncode="False" SortExpression="ExpressServiceTag">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="OS" HeaderText="操作系统" HtmlEncode="False" SortExpression="OS">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CPU" HeaderText="CPU" HtmlEncode="False" SortExpression="CPU">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="HardDisk" HeaderText="硬盘" HtmlEncode="False" SortExpression="HardDisk">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Memory" HeaderText="内存" HtmlEncode="False" SortExpression="Memory">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Monitor" HeaderText="显示器" HtmlEncode="False" SortExpression="Monitor">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Configuration" HeaderText="配置" HtmlEncode="False" SortExpression="Configuration">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="CurrentStatus" HeaderText="当前状态" HtmlEncode="False" SortExpression="CurrentStatus">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="SupplierCode" HeaderText="供应商编码" HtmlEncode="False" SortExpression="SupplierCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="SupplierName" HeaderText="供应商名称" HtmlEncode="False" SortExpression="SupplierName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Remark" HeaderText="备注" HtmlEncode="False" SortExpression="Remark">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:TemplateField HeaderText="是否报废" SortExpression="IsScraped">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.IsScraped").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="ScrapedDate" HeaderText="报废日期" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd}" SortExpression="ScrapedDate">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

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
    <script src="../js/HardwareAsset.js"></script>
</body>
</html>

