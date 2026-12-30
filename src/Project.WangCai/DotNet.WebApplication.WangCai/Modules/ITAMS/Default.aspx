<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="DotNet.WebApplication.Modules.ITAMS.Default" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>旺财IT资产管理系统仪表盘</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../zui/global.css" rel="stylesheet">
    <link href="../../zui/dashboard.css" rel="stylesheet">
    <link href="../../js/jquery.autocomplete.css" rel="stylesheet">
    <script src="../../js/echarts.js"></script>
</head>
<body>
    <div class="container-fluid">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i>&nbsp;首页</li>
            <li class="active">旺财IT资产管理系统仪表盘</li>
        </ol>
        <form id="form1" runat="server">

            <div class="row">
                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-laptop icon-5x text-primary"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>硬件</p>
                                        <a href="HardwareAsset/HardwareAssetAdmin.aspx">
                                            <asp:Literal ID="litHardwareAsset" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-time"></i>实时数据
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-cube icon-5x text-special"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>应用系统</p>
                                        <a href="ApplicationAsset/ApplicationAssetAdmin.aspx">
                                            <asp:Literal ID="litApplicationAsset" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-time"></i>实时数据
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-ie icon-5x text-green"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>域名</p>
                                        <a href="DomainAsset/DomainAssetAdmin.aspx">
                                            <asp:Literal ID="litDomainAsset" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-time"></i>实时数据
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-server icon-5x text-info"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>服务器</p>
                                        <a href="ServerAsset/ServerAssetAdmin.aspx">
                                            <asp:Literal ID="litServerAsset" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-time"></i>实时数据
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-warning-sign icon-5x text-danger"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>故障</p>
                                        <a href="Issue/IssueAdmin.aspx">
                                            <asp:Literal ID="litNewIssue" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-calendar"></i>最近7天
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-cogs icon-5x text-brown"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>硬件维修</p>
                                        <a href="HardwareAssetMaintenance/HardwareAssetMaintenanceAdmin.aspx">
                                            <asp:Literal ID="litHardwareAssetMaintenance" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-calendar"></i>最近30天
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-cog icon-5x text-gray"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>硬件变更</p>
                                        <a href="HardwareAssetChangeLog/HardwareAssetChangeLogAdmin.aspx">
                                            <asp:Literal ID="litHardwareAssetChangeLog" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-calendar"></i>最近30天
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-database icon-5x text-defalt"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>数据库</p>
                                        <a href="DatabaseAsset/DatabaseAssetAdmin.aspx">
                                            <asp:Literal ID="litDatabaseAsset" runat="server"></asp:Literal></a>
                                    </div>
                                </div>
                            </div>
                            <div class="footer">
                                <hr>
                                <div class="stats">
                                    <i class="icon icon-time"></i>实时数据
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                <div class="row">

                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产按类别统计</h4>
                                <p class="category">Hardware Asset by Type</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetByType" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产按品牌统计</h4>
                                <p class="category">Hardware Asset by Brand</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetByBrand" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产按供应商统计</h4>
                                <p class="category">Hardware Asset by Supplier</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetBySupplier" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产按状态统计</h4>
                                <p class="category">Hardware Asset by Status</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetByStatus" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产按操作系统统计</h4>
                                <p class="category">Hardware Asset by OS</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetByOS" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产按采购年份统计</h4>
                                <p class="category">Hardware Asset by Purchase Year</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetByPurchaseYear" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产按采购年份统计</h4>
                                <p class="category">Hardware Asset by Purchase Year</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetByPurchaseYearLine" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">硬件资产(采购年份)统计</h4>
                                <p class="category">Hardware Asset by PurchaseYear</p>
                            </div>
                            <div class="content">
                                <div id="hardwareAssetByPurchaseYearBar" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">数据库统计</h4>
                                <p class="category">Database Asset by Type</p>
                            </div>
                            <div class="content">
                                <div id="databaseAssetByDatabaseType" style="width: 600px; height: 400px;"></div>
                            </div>
                        </div>
                    </div>



                    <div class="col-md-12">
                        <div class="btn-group pull-right" data-toggle="buttons">
                            <label class="btn btn-xs active">
                                <input type="radio" name="days" id="days1" value="30" checked>
                                最近30天
                            </label>
                            <label class="btn btn-xs">
                                <input type="radio" name="days" id="days2" value="90">
                                最近90天
                            </label>
                            <label class="btn btn-xs">
                                <input type="radio" name="days" id="days3" value="180">
                                最近180天
                            </label>
                            <label class="btn btn-xs">
                                <input type="radio" name="days" id="days4" value="365">
                                最近1年
                            </label>
                            <label class="btn btn-xs">
                                <input type="radio" name="days" id="days5" value="3650">
                                全部
                            </label>
                        </div>
                        <br>
                        <br>
                    </div>

                    <div class="col-md-12">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">每日用户统计</h4>
                                <p class="category">Daily User Report</p>
                            </div>
                            <div class="content">
                                <div id="dailyUserLine" style="width: 100%; height: 400px;"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-12">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">每日问题统计</h4>
                                <p class="category">Daily Issue Report</p>
                            </div>
                            <div class="content">
                                <div id="cUserReport"></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-12">
                        <div class="card">
                            <div class="header">
                                <h4 class="title">历史流量统计</h4>
                                <p class="category">Bandwidth Report</p>
                            </div>
                            <div class="content">
                                <div id="bandwidthLine" style="width: 100%; height: 400px;"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </form>
    </div>
    <!-- jQuery -->
    <script src="../../zui/lib/jquery/jquery-3.7.1.min.js"></script>
    <script src="../../zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="../../zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="../../zui/lib/ieonly/html5shiv.js"></script>
    <script src="../../zui/lib/ieonly/respond.js"></script>
    <script src="../../zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
    <script src="../../js/layer/layer.js"></script>
    <script src="../../js/default.js"></script>
    <script src="../../js/common.js"></script>
    <script type="text/javascript">
        $(function () {
            var hardwareAssetByPurchaseYearBarChart = echarts.init(document.getElementById('hardwareAssetByPurchaseYearBar'));
            hardwareAssetByPurchaseYearBarChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=PurchaseYear&Days=3650').done(function (data) {
                hardwareAssetByPurchaseYearBarChart.hideLoading();
                var names = [];
                var values = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    names.push(item.Name);
                    values.push(item.Value);
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按采购年份\n(' + totalValue + ')'
                    },
                    tooltip: {},
                    legend: {},
                    xAxis: {
                        data: names
                    },
                    yAxis: {},
                    series: [
                        {
                            name: '数量',
                            type: 'bar',
                            data: values
                        }
                    ]
                }
                hardwareAssetByPurchaseYearBarChart.setOption(option);
            });

            var hardwareAssetByPurchaseYearLineChart = echarts.init(document.getElementById('hardwareAssetByPurchaseYearLine'));
            hardwareAssetByPurchaseYearLineChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=PurchaseYear&Days=3650').done(function (data) {
                hardwareAssetByPurchaseYearLineChart.hideLoading();
                var names = [];
                var values = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    names.push(item.Name);
                    values.push(item.Value);
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按采购年份\n(' + totalValue + ')'
                    },
                    tooltip: {},
                    legend: {},
                    xAxis: {
                        data: names
                    },
                    yAxis: {},
                    series: [
                        {
                            name: '数量',
                            type: 'line',
                            areaStyle: {},
                            data: values
                        }
                    ]
                }
                hardwareAssetByPurchaseYearLineChart.setOption(option);
            });

            //hardwareAssetByType
            var hardwareAssetByTypePieChart = echarts.init(document.getElementById('hardwareAssetByType'));
            hardwareAssetByTypePieChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=Type&Days=3650').done(function (data) {
                hardwareAssetByTypePieChart.hideLoading();
                var seriesData = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    seriesData.push({
                        name: item.Name,
                        value: item.Value
                    });
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按类别\n(' + totalValue + ')',
                        left: 'center',
                        top: 'center'
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: "{b} : {c} ({d}%)"
                    },
                    series: [
                        {
                            type: 'pie',
                            data: seriesData,
                            label: {
                                formatter: '{b}:{c}: ({d}%)',
                                fontWeight: 'normal',
                                fontSize: 11
                            },
                            radius: ['40%', '70%']
                        }
                    ]
                };
                hardwareAssetByTypePieChart.setOption(option);
            });

            //hardwareAssetByBrand
            var hardwareAssetByBrandPieChart = echarts.init(document.getElementById('hardwareAssetByBrand'));
            hardwareAssetByBrandPieChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=Brand&Days=3650').done(function (data) {
                hardwareAssetByBrandPieChart.hideLoading();
                var seriesData = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    seriesData.push({
                        name: item.Name,
                        value: item.Value
                    });
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按品牌\n(' + totalValue + ')',
                        left: 'center',
                        top: 'center'
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: "{b} : {c} ({d}%)"
                    },
                    series: [
                        {
                            type: 'pie',
                            data: seriesData,
                            label: {
                                formatter: '{b}:{c}: ({d}%)',
                                fontWeight: 'normal',
                                fontSize: 11
                            },
                            radius: ['40%', '70%']
                        }
                    ]
                };
                hardwareAssetByBrandPieChart.setOption(option);
            });

            //hardwareAssetBySupplier
            var hardwareAssetBySupplierPieChart = echarts.init(document.getElementById('hardwareAssetBySupplier'));
            hardwareAssetBySupplierPieChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=Supplier&Days=3650').done(function (data) {
                hardwareAssetBySupplierPieChart.hideLoading();
                var seriesData = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    seriesData.push({
                        name: item.Name,
                        value: item.Value
                    });
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按供应商\n(' + totalValue + ')',
                        left: 'center',
                        top: 'center'
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: "{b} : {c} ({d}%)"
                    },
                    series: [
                        {
                            type: 'pie',
                            data: seriesData,
                            label: {
                                formatter: '{b}:{c}: ({d}%)',
                                fontWeight: 'normal',
                                fontSize: 11
                            },
                            radius: ['40%', '70%']
                        }
                    ]
                };
                hardwareAssetBySupplierPieChart.setOption(option);
            });

            //hardwareAssetByStatus
            var hardwareAssetByStatusPieChart = echarts.init(document.getElementById('hardwareAssetByStatus'));
            hardwareAssetByStatusPieChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=CurrentStatus&Days=3650').done(function (data) {
                hardwareAssetByStatusPieChart.hideLoading();
                var seriesData = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    seriesData.push({
                        name: item.Name,
                        value: item.Value
                    });
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按状态\n(' + totalValue + ')',
                        left: 'center',
                        top: 'center'
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: "{b} : {c} ({d}%)"
                    },
                    series: [
                        {
                            type: 'pie',
                            data: seriesData,
                            label: {
                                formatter: '{b}:{c}: ({d}%)',
                                fontWeight: 'normal',
                                fontSize: 11
                            },
                            radius: ['40%', '70%']
                        }
                    ]
                };
                hardwareAssetByStatusPieChart.setOption(option);
            });

            //hardwareAssetByOS
            var hardwareAssetByOSPieChart = echarts.init(document.getElementById('hardwareAssetByOS'));
            hardwareAssetByOSPieChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=OS&Days=3650').done(function (data) {
                hardwareAssetByOSPieChart.hideLoading();
                var seriesData = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    seriesData.push({
                        name: item.Name,
                        value: item.Value
                    });
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按操作系统\n(' + totalValue + ')',
                        left: 'center',
                        top: 'center'
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: "{b} : {c} ({d}%)"
                    },
                    series: [
                        {
                            type: 'pie',
                            data: seriesData,
                            label: {
                                formatter: '{b}:{c}: ({d}%)',
                                fontWeight: 'normal',
                                fontSize: 11
                            },
                            radius: ['40%', '70%']
                        }
                    ]
                };
                hardwareAssetByOSPieChart.setOption(option);
            });

            //hardwareAssetByPurchaseYear
            var hardwareAssetByPurchaseYearPieChart = echarts.init(document.getElementById('hardwareAssetByPurchaseYear'));
            hardwareAssetByPurchaseYearPieChart.showLoading();
            $.getJSON('Tools/HardwareAsset.ashx?Action=SummaryReport&Group=PurchaseYear&Days=3650').done(function (data) {
                hardwareAssetByPurchaseYearPieChart.hideLoading();
                var seriesData = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    seriesData.push({
                        name: item.Name,
                        value: item.Value
                    });
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按采购年份\n(' + totalValue + ')',
                        left: 'center',
                        top: 'center'
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: "{b} : {c} ({d}%)"
                    },
                    series: [
                        {
                            type: 'pie',
                            data: seriesData,
                            label: {
                                formatter: '{b}:{c}: ({d}%)',
                                fontWeight: 'normal',
                                fontSize: 11
                            },
                            radius: ['40%', '70%']
                        }
                    ]
                };

                // 使用刚指定的配置项和数据显示图表。
                hardwareAssetByPurchaseYearPieChart.setOption(option);
            });

            //databaseAssetByDatabaseType
            var databaseAssetByDatabaseTypePieChart = echarts.init(document.getElementById('databaseAssetByDatabaseType'));
            databaseAssetByDatabaseTypePieChart.showLoading();
            $.getJSON('Tools/DatabaseAsset.ashx?Action=SummaryReport&Group=DatabaseType&Days=3650').done(function (data) {
                databaseAssetByDatabaseTypePieChart.hideLoading();
                var seriesData = [];
                var totalValue = 0;
                data.data.forEach(function (item) {
                    seriesData.push({
                        name: item.Name,
                        value: item.Value
                    });
                    totalValue += item.Value;
                });
                var option = {
                    title: {
                        text: '按类型\n(' + totalValue + ')',
                        left: 'center',
                        top: 'center'
                    },
                    tooltip: {
                        trigger: 'item',
                        formatter: "{b} : {c} ({d}%)"
                    },
                    series: [
                        {
                            type: 'pie',
                            data: seriesData,
                            label: {
                                formatter: '{b}:{c}: ({d}%)',
                                fontWeight: 'normal',
                                fontSize: 11
                            },
                            radius: ['40%', '70%']
                        }
                    ]
                };

                // 使用刚指定的配置项和数据显示图表。
                databaseAssetByDatabaseTypePieChart.setOption(option);
            });

            var dailyUserLineChart = echarts.init(document.getElementById('dailyUserLine'));
            dailyUserLineChart.showLoading();
            $.getJSON('../Base/Tools/BaseUser.ashx?Action=DailyUserReport&Days=' + $('input:radio[name=days]:checked').val()).done(function (data) {
                dailyUserLineChart.hideLoading();
                var option = {
                    title: {
                        text: ''
                    },
                    tooltip: {
                        trigger: 'axis',
                        axisPointer: {
                            type: 'cross',
                            label: {
                                backgroundColor: '#6a7985'
                            }
                        }
                    },
                    dataset: {
                        dimensions: [{
                            name: 'TransactionDate',
                            displayName: '日期'
                        }, {
                            name: 'TotalNewUserCount',
                            displayName: '新注册用户'
                        }, {
                            name: 'TotalUserLoginCount',
                            displayName: '登录用户'
                        }, {
                            name: 'TotalCompanyCount',
                            displayName: '新注册公司'
                        }],
                        source: data.data
                    },
                    legend: {},
                    xAxis: {
                        type: 'category'
                    },
                    yAxis: {},
                    series: [
                        {
                            type: 'line',
                            color: "#BBBBBB",
                            areaStyle: {
                                color: "#BBBBBB"
                            }
                        }, {
                            type: 'line',
                            color: "#FFA500",
                            areaStyle: {
                                color: "#FFA500"
                            }
                        }, {
                            type: 'line',
                            color: "#66CD00",
                            areaStyle: {
                                color: "#66CD00"
                            }
                        }
                    ]
                }
                dailyUserLineChart.setOption(option);
            });

            $('input:radio[name=days]').change(function () {
                dailyUserLineChart.showLoading();
                $.getJSON('../Base/Tools/BaseUser.ashx?Action=DailyUserReport&Days=' + $('input:radio[name=days]:checked').val()).done(function (data) {
                    dailyUserLineChart.hideLoading();
                    var option = {
                        dataset: {
                            dimensions: ['TransactionDate', 'TotalNewUserCount', 'TotalUserLoginCount', 'TotalCompanyCount'],
                            source: data.data
                        }
                    }
                    dailyUserLineChart.setOption(option);
                });
            });
            window.onresize = function () {
                dailyUserLineChart.resize();
            };
        });
    </script>
    <script src="../../js/g2.3.5.1/g2.min.js"></script>
    <script src="../../js/g2.3.5.1/data-set.min.js"></script>
    <script>
        $(function () {
            var chartUserReport = new G2.Chart({
                container: 'cUserReport',
                forceFit: true,
                height: 300,
                padding: [20, 40, 80, 40]
            });
            $.getJSON('../Base/Tools/BaseUser.ashx?Action=DailyUserReport&Days=' + $('input:radio[name=days]:checked').val(),
                function (data) {

                    var dv = new DataSet.View().source(data.data);
                    dv.transform({
                        type: 'fold',
                        fields: ['TotalNewUserCount', 'TotalUserLoginCount', 'TotalCompanyCount'],
                        key: 'type',
                        value: 'value'
                    });
                    //chartUserReport.source(dv);
                    chartUserReport.source(dv);
                    chartUserReport.tooltip({
                        crosshairs: true
                    });
                    chartUserReport.scale('value',
                        {
                            alias: '数量',
                            formatter: function formatter(val) {
                                return '' + val;
                            }
                        });
                    chartUserReport.scale('type',
                        {
                            alias: '类型',
                            formatter: function formatter(val) {
                                if (val === 'TotalNewUserCount') {
                                    return '新注册用户';
                                } else if (val === 'TotalUserLoginCount') {
                                    return '登录用户';
                                } else if (val === 'TotalCompanyCount') {
                                    return '新注册公司';
                                } else {
                                    return val;

                                }

                            }
                        });

                    //chartUserReport.point().position('TransactionDate*value').color('type');
                    chartUserReport.area().position('TransactionDate*value').color('type', ['silver', 'orange', '#66CD00']).shape('smooth');
                    chartUserReport.line().position('TransactionDate*value').color('type', ['silver', 'orange', '#66CD00']).size(2).shape('smooth');
                    chartUserReport.render();
                });

            $('input:radio[name=days]').change(function () {

                $.getJSON('../Base/Tools/BaseUser.ashx?Action=DailyUserReport&Days=' + $('input:radio[name=days]:checked').val(),
                    function (data) {
                        var dv = new DataSet.View().source(data.data);
                        dv.transform({
                            type: 'fold',
                            fields: ['TotalNewUserCount', 'TotalUserLoginCount', 'TotalCompanyCount'],
                            key: 'type',
                            value: 'value'
                        });
                        chartUserReport.changeData(dv);
                    });
            });
        });
    </script>
    <script>
        $(function () {
            var chartDom = document.getElementById('bandwidthLine');
            var myChart = echarts.init(chartDom);
            var option;

            var base = +new Date(2000, 01, 01);
            var oneDay = 24 * 3600 * 1000;
            var date = [];
            var data = [Math.random() * 150];
            var now = new Date(base);
            function addData(shift) {
                now = [now.getFullYear(), now.getMonth() + 1, now.getDate()].join('/');
                date.push(now);
                data.push((Math.random() - 0.4) * 10 + data[data.length - 1]);
                if (shift) {
                    date.shift();
                    data.shift();
                }
                now = new Date(+new Date(now) + oneDay);
            }
            for (var i = 1; i < 100; i++) {
                addData();
            }
            option = {
                xAxis: {
                    type: 'category',
                    boundaryGap: false,
                    data: date
                },
                yAxis: {
                    boundaryGap: [0, '50%'],
                    type: 'value'
                },
                series: [
                    {
                        name: '成交',
                        type: 'line',
                        smooth: true,
                        symbol: 'none',
                        stack: 'a',
                        areaStyle: {
                            
                        },
                        data: data
                    }
                ]
            };
            setInterval(function () {
                addData(true);
                myChart.setOption({
                    xAxis: {
                        data: date
                    },
                    series: [
                        {
                            name: '成交',
                            data: data
                        }
                    ]
                });
            }, 500);

            option && myChart.setOption(option);

            window.onresize = function () {
                myChart.resize();
            };
        });
    </script>
</body>
</html>
