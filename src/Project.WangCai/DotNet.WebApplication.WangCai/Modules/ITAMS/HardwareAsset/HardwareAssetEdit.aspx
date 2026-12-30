<%@ Page Language="C#" AutoEventWireup="True" Inherits="HardwareAssetEdit" CodeBehind="HardwareAssetEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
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
            <li><i class="icon icon-home"></i>&nbsp;首页</li>
            <li>旺财IT资产管理系统首页</li>
            <li class="active">硬件资产</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="txtAssetCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">资产编号</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAssetCode" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAssetName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>资产名称</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAssetName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCurrentCompany" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">使用公司</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCurrentCompany" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCurrentDepartment" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">使用部门</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCurrentDepartment" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCurrentLocation" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">存放地点</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCurrentLocation" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCurrentOwner" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">负责人</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCurrentOwner" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCurrentUserName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">当前使用人账号</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCurrentUserName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCurrentUser" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">当前使用人</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCurrentUser" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlTypeId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>类别编号</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlTypeId" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label for="txtBrand" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">品牌</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtBrand" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtModel" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">型号</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtModel" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtInternalCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">内部编码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtInternalCode" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtFixAssetCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">固定资产编码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtFixAssetCode" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPurchaseDate" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>采购日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPurchaseDate" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPurchasePrice" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">采购价格</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPurchasePrice" runat="server" MaxLength="18" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputDecimal(event,this)" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtFirstUser" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">初次使用者</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtFirstUser" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtServiceTag" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">服务编号</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtServiceTag" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtExpressServiceTag" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">快速服务代码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtExpressServiceTag" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtOs" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">操作系统</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtOs" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCpu" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">CPU</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCpu" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtHardDisk" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">硬盘</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtHardDisk" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtMemory" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">内存</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtMemory" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtMonitor" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">显示器</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtMonitor" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtConfiguration" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">配置</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtConfiguration" runat="server" TextMode="MultiLine" Rows="8" MaxLength="4000" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCurrentStatus" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>当前状态</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <%--<asp:TextBox ID="txtCurrentStatus" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>--%>
                    <asp:DropDownList ID="ddlCurrentStatus" runat="server" CssClass="form-control">
                        <asp:ListItem Value="使用中">使用中</asp:ListItem>
                        <asp:ListItem Value="闲置">闲置</asp:ListItem>
                        <asp:ListItem Value="停用">停用</asp:ListItem>
                        <asp:ListItem Value="报废">报废</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="txtSupplierCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">供应商编码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSupplierCode" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtSupplierName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">供应商名称</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSupplierName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtRemark" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">备注</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtRemark" runat="server" TextMode="MultiLine" Rows="8" MaxLength="4000" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlIsScraped" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>是否报废</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlIsScraped" runat="server" CssClass="form-control">
                        <asp:ListItem Value="1">是</asp:ListItem>
                        <asp:ListItem Value="0" Selected="True">否</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="txtScrapedDate" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">报废日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtScrapedDate" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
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
        //是否重复提交表单
        var repeatClick = false;
        function Validate() {

            if (IsEmpty($("#txtAssetName").val())) {
                layer.msg('资产名称,不能为空。', { icon: 0, anim: 6 });
                $("#txtAssetName").focus();
                return false;
            }

            if (IsEmpty($("#ddlTypeId").val())) {
                layer.msg('类别编号,不能为空。', { icon: 0, anim: 6 });
                $("#ddlTypeId").focus();
                return false;
            }

            if (!isInt($("#ddlTypeId").val())) {
                layer.msg('类别编号,不能为空。', { icon: 0, anim: 6 });
                $("#ddlTypeId").focus();
                return false;
            }

            if (IsEmpty($("#txtPurchaseDate").val())) {
                layer.msg('采购日期,不能为空。', { icon: 0, anim: 6 });
                $("#txtPurchaseDate").focus();
                return false;
            }

            if (!isDecimal($("#txtPurchasePrice").val())) {
                layer.msg('采购价格,格式不正确，应为数字。', { icon: 0, anim: 6 });
                $("#txtPurchasePrice").focus();
                return false;
            }

            //if (IsEmpty($("#txtCurrentStatus").val())) {
            //    layer.msg('当前状态,不能为空。', { icon: 0, anim: 6 });
            //    $("#txtCurrentStatus").focus();
            //    return false;
            //}

            if (IsEmpty($("#ddlCurrentStatus").val())) {
                layer.msg('当前状态,不能为空。', { icon: 0, anim: 6 });
                $("#ddlCurrentStatus").focus();
                return false;
            }

            if (IsEmpty($("#ddlIsScraped").val())) {
                layer.msg('是否报废,不能为空。', { icon: 0, anim: 6 });
                $("#ddlIsScraped").focus();
                return false;
            }

            if (!isInt($("#ddlIsScraped").val())) {
                layer.msg('是否报废,未选择。', { icon: 0, anim: 6 });
                $("#ddlIsScraped").focus();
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

