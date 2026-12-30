<%@ Page Language="C#" AutoEventWireup="True" Inherits="HardwareAssetShow" CodeBehind="HardwareAssetShow.aspx.cs" %>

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

            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th class="col-xs-2 col-sm-2 col-md-2 col-lg-2 text-right">项目</th>
                        <th class="col-xs-10 col-sm-10 col-md-10 col-lg-10 text-left">内容</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td id="AssetCode" class="text-right">资产编号</td>
                        <td>
                            <asp:Label ID="lblAssetCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="AssetName" class="text-right">资产名称</td>
                        <td>
                            <asp:Label ID="lblAssetName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CurrentCompany" class="text-right">使用公司</td>
                        <td>
                            <asp:Label ID="lblCurrentCompany" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CurrentDepartment" class="text-right">使用部门</td>
                        <td>
                            <asp:Label ID="lblCurrentDepartment" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CurrentLocation" class="text-right">存放地点</td>
                        <td>
                            <asp:Label ID="lblCurrentLocation" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CurrentOwner" class="text-right">负责人</td>
                        <td>
                            <asp:Label ID="lblCurrentOwner" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CurrentUserName" class="text-right">当前使用人账号</td>
                        <td>
                            <asp:Label ID="lblCurrentUserName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CurrentUser" class="text-right">当前使用人</td>
                        <td>
                            <asp:Label ID="lblCurrentUser" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="TypeId" class="text-right">类别编号</td>
                        <td>
                            <asp:Label ID="lblTypeId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="TypeName" class="text-right">类别</td>
                        <td>
                            <asp:Label ID="lblTypeName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Brand" class="text-right">品牌</td>
                        <td>
                            <asp:Label ID="lblBrand" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Model" class="text-right">型号</td>
                        <td>
                            <asp:Label ID="lblModel" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="InternalCode" class="text-right">内部编码</td>
                        <td>
                            <asp:Label ID="lblInternalCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="FixAssetCode" class="text-right">固定资产编码</td>
                        <td>
                            <asp:Label ID="lblFixAssetCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PurchaseDate" class="text-right">采购日期</td>
                        <td>
                            <asp:Label ID="lblPurchaseDate" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PurchasePrice" class="text-right">采购价格</td>
                        <td>
                            <asp:Label ID="lblPurchasePrice" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="FirstUser" class="text-right">初次使用者</td>
                        <td>
                            <asp:Label ID="lblFirstUser" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ServiceTag" class="text-right">服务编号</td>
                        <td>
                            <asp:Label ID="lblServiceTag" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ExpressServiceTag" class="text-right">快速服务代码</td>
                        <td>
                            <asp:Label ID="lblExpressServiceTag" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Os" class="text-right">操作系统</td>
                        <td>
                            <asp:Label ID="lblOs" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Cpu" class="text-right">CPU</td>
                        <td>
                            <asp:Label ID="lblCpu" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="HardDisk" class="text-right">硬盘</td>
                        <td>
                            <asp:Label ID="lblHardDisk" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Memory" class="text-right">内存</td>
                        <td>
                            <asp:Label ID="lblMemory" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Monitor" class="text-right">显示器</td>
                        <td>
                            <asp:Label ID="lblMonitor" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Configuration" class="text-right">配置</td>
                        <td>
                            <asp:Label ID="lblConfiguration" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="CurrentStatus" class="text-right">当前状态</td>
                        <td>
                            <asp:Label ID="lblCurrentStatus" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="SupplierCode" class="text-right">供应商编码</td>
                        <td>
                            <asp:Label ID="lblSupplierCode" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="SupplierName" class="text-right">供应商名称</td>
                        <td>
                            <asp:Label ID="lblSupplierName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Remark" class="text-right">备注</td>
                        <td>
                            <asp:Label ID="lblRemark" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IsScraped" class="text-right">是否报废</td>
                        <td>
                            <asp:Label ID="lblIsScraped" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ScrapedDate" class="text-right">报废日期</td>
                        <td>
                            <asp:Label ID="lblScrapedDate" runat="server"></asp:Label>
                        </td>
                    </tr>


                </tbody>
                <%--<tfoot>
                    <tr>
                        <td></td>
                        <td></td>
                    </tr>
                </tfoot>--%>
            </table>
            <asp:Button ID="btnReturn" runat="server" CssClass="btn" Visible="false" Text="返回" AccessKey="R"
                TabIndex="3" OnClick="btnReturn_Click" />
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
    <script src="../../../js/common.js"></script>
</body>
</html>

