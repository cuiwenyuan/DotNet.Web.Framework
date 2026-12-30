<%@ Import Namespace="DotNet.Util" %>

<%@ Page Language="C#" AutoEventWireup="True" Inherits="ApplicationAssetAdmin" CodeBehind="ApplicationAssetAdmin.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>应用资产</title>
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
            <li class="active">应用资产</li>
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
                            <span class='input-group-addon'>关键字</span>
                            <asp:TextBox ID="txtSearch" runat="server" EnableTheming="True" MaxLength="20"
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
                    <%--<asp:TemplateField HeaderText="单号">
                        <ItemTemplate>
                            <asp:HyperLink ID="hlkId" runat="server" NavigateUrl='<%# "ApplicationAssetShow.aspx?Id="+ Eval("Id") %>' Text='<%# Eval("Id") %>'></asp:HyperLink>
                        </ItemTemplate>
                    </asp:TemplateField>--%>

                    <asp:BoundField DataField="ApplicationCode" HeaderText="应用编码" HtmlEncode="False" SortExpression="ApplicationCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ApplicationName" HeaderText="应用" HtmlEncode="False" SortExpression="ApplicationName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ApplicationGroup" HeaderText="应用分组" HtmlEncode="False" SortExpression="ApplicationGroup">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ApplicationType" HeaderText="应用类型" HtmlEncode="False" SortExpression="ApplicationType">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ApplicationUrl" HeaderText="应用网址" HtmlEncode="False" SortExpression="ApplicationUrl">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ApplicationServer" HeaderText="应用服务器" HtmlEncode="False" SortExpression="ApplicationServer">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="DatabaseServer" HeaderText="数据库服务器" HtmlEncode="False" SortExpression="DatabaseServer">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="RedisServer" HeaderText="Redis服务器" HtmlEncode="False" SortExpression="RedisServer">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ApiServer" HeaderText="Api服务器" HtmlEncode="False" SortExpression="ApiServer">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Location" HeaderText="地点" HtmlEncode="False" SortExpression="Location">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Owner" HeaderText="负责人" HtmlEncode="False" SortExpression="Owner">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Status" HeaderText="状态" HtmlEncode="False" SortExpression="Status">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="SourceCode" HeaderText="源码" HtmlEncode="False" SortExpression="SourceCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Dependency" HeaderText="第三方依赖" HtmlEncode="False" SortExpression="Dependency">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ActivationDate" HeaderText="启用日期" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd}" SortExpression="ActivationDate">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ExpirationDate" HeaderText="到期日期" HtmlEncode="False" DataFormatString="{0:yyyy-MM-dd}" SortExpression="ExpirationDate">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AdministratorAccount" HeaderText="管理员账户" HtmlEncode="False" SortExpression="AdministratorAccount">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="TestAccount" HeaderText="测试账号" HtmlEncode="False" SortExpression="TestAccount">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Description" HeaderText="描述" HtmlEncode="False" SortExpression="Description">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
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
    <script src="../js/ApplicationAsset.js"></script>
</body>
</html>

