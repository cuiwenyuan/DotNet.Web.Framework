<%@ Import Namespace="DotNet.Util" %>

<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserLogonAdmin" CodeBehind="BaseUserLogonAdmin.aspx.cs" %>

<%@ Register Src="../../Common/ControlsNavigator/ControlsNavigator.ascx" TagName="Navigator"
    TagPrefix="ControlsNavigator" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>用户登录信息</title>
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
            <li class="active">用户登录信息</li>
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
                            <input id="btnEnable" runat="server" type="button" value="启用" class="btn" visible="false" />
                            <input id="btnDisable" runat="server" type="button" value="禁用" class="btn" visible="false" />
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
                    <%--<asp:TemplateField HeaderText="删除">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Width="30px" />
                        <ItemTemplate>
                            <a href="javascript:;" onclick="del(this,<%# Eval("Id") %>)"><i class="icon icon-trash"></i></a>
                        </ItemTemplate>
                    </asp:TemplateField>--%>
                    <%--<asp:TemplateField HeaderText="单号">
                        <ItemTemplate>
                            <asp:HyperLink ID="hlkId" runat="server" NavigateUrl='<%# "BaseUserLogonShow.aspx?Id="+ Eval("Id") %>' Text='<%# Eval("Id") %>'></asp:HyperLink>
                        </ItemTemplate>
                    </asp:TemplateField>--%>

                    <asp:TemplateField HeaderText="用户主键" SortExpression="UserId">
                        <HeaderStyle Font-Bold="False" />
                        <ItemStyle HorizontalAlign="Center" Width="60px" />
                        <ItemTemplate>
                            <a href="javascript:;" onclick="showUser(<%#Eval("UserId")%>)"><%#Eval("UserId")%></a>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="UserPassword" HeaderText="用户密码" HtmlEncode="False" SortExpression="UserPassword">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="OpenId" HeaderText="单点登录标识" HtmlEncode="False" SortExpression="OpenId">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AllowStartTime" HeaderText="允许登录时间开始" HtmlEncode="False" SortExpression="AllowStartTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AllowEndTime" HeaderText="允许登录时间结束" HtmlEncode="False" SortExpression="AllowEndTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="LockStartTime" HeaderText="暂停用户开始日期" HtmlEncode="False" SortExpression="LockStartTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="LockEndTime" HeaderText="暂停用户结束日期" HtmlEncode="False" SortExpression="LockEndTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="FirstVisitTime" HeaderText="第一次访问时间" HtmlEncode="False" SortExpression="FirstVisitTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="PreviousVisitTime" HeaderText="上一次访问时间" HtmlEncode="False" SortExpression="PreviousVisitTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="LastVisitTime" HeaderText="最后访问时间" HtmlEncode="False" SortExpression="LastVisitTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ChangePasswordTime" HeaderText="最后修改密码日期" HtmlEncode="False" SortExpression="ChangePasswordTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="LogonCount" HeaderText="登录次数" HtmlEncode="False" SortExpression="LogonCount">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:TemplateField HeaderText="允许同时有多用户登录" SortExpression="ConcurrentUser">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.ConcurrentUser").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="展示次数" SortExpression="ShowCount">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.ShowCount").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="PasswordErrorCount" HeaderText="密码连续错误次数" HtmlEncode="False" SortExpression="PasswordErrorCount">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:TemplateField HeaderText="在线状态" SortExpression="UserOnline">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.UserOnline").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="IP访问限制" SortExpression="CheckIpAddress">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.CheckIpAddress").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:TemplateField>

                    <asp:BoundField DataField="VerificationCode" HeaderText="验证码" HtmlEncode="False" SortExpression="VerificationCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="IpAddress" HeaderText="登录IP地址" HtmlEncode="False" SortExpression="IpAddress">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="MacAddress" HeaderText="登录MAC地址" HtmlEncode="False" SortExpression="MacAddress">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Question" HeaderText="密码提示问题" HtmlEncode="False" SortExpression="Question">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="AnswerQuestion" HeaderText="密码提示答案" HtmlEncode="False" SortExpression="AnswerQuestion">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Salt" HeaderText="密码加盐" HtmlEncode="False" SortExpression="Salt">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="OpenIdTimeoutTime" HeaderText="OpenId过期时间" HtmlEncode="False" SortExpression="OpenIdTimeoutTime">
                        <HeaderStyle Width="120px" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="SystemCode" HeaderText="子系统编码" HtmlEncode="False" SortExpression="SystemCode">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="IpAddressName" HeaderText="IP地址所在位置名称" HtmlEncode="False" SortExpression="IpAddressName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="PasswordStrength" HeaderText="密码强度" HtmlEncode="False" SortExpression="PasswordStrength">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:BoundField DataField="ComputerName" HeaderText="电脑名" HtmlEncode="False" SortExpression="ComputerName">
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
                    </asp:BoundField>

                    <asp:TemplateField HeaderText="是否需要修改密码" SortExpression="NeedModifyPassword">
                        <ItemTemplate>
                            <%# DataBinder.Eval(Container, "DataItem.NeedModifyPassword").ToString().Equals("1") ? " <i class=\"icon icon-check text-green\"></i>" : "<i class=\"icon icon-times text-gray\"></i>"%>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" Font-Bold="False" />
                        <ItemStyle Wrap="False" />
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
    <script src="../js/BaseUserLogon.js"></script>
</body>
</html>

