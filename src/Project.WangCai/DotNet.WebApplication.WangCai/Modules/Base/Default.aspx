<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="DotNet.WebApplication.Modules.Base.Default" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>后台管理仪表盘</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../zui/global.css" rel="stylesheet">
    <link href="../../zui/dashboard.css" rel="stylesheet">
    <link href="../../js/jquery.autocomplete.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i>&nbsp;<a href="../../">首页</a></li>
            <li class="active">后台管理首页</li>
        </ol>
        <form id="form1" runat="server">

            <div class="row">
                <div class="col-lg-3 col-sm-3">
                    <div class="card">
                        <div class="content">
                            <div class="row">
                                <div class="col-xs-5">
                                    <div class="text-center">
                                        <i class="icon icon-user icon-5x text-primary"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>正常用户</p>
                                        <a href="BaseUser/BaseUserAdmin.aspx">
                                            <asp:Literal ID="litActiveUser" runat="server"></asp:Literal></a>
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
                                        <i class="icon icon-flag-checkered icon-5x text-special"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>在线用户</p>
                                        <a>
                                            <asp:Literal ID="litOnline" runat="server"></asp:Literal></a>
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
                                        <i class="icon icon-check-board icon-5x text-warning"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>用户登录</p>
                                        <a>
                                            <asp:Literal ID="litLogon" runat="server"></asp:Literal></a>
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
                                        <i class="icon icon-user icon-5x text-info"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>新用户</p>
                                        <a>
                                            <asp:Literal ID="litNewUser" runat="server"></asp:Literal></a>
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
                                        <p>系统异常</p>
                                        <a href="BaseException/BaseExceptionAdmin.aspx">
                                            <asp:Literal ID="litException" runat="server"></asp:Literal></a>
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
                                        <i class="icon icon-times icon-5x text-muted"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>失败消息</p>
                                        <a href="BaseMessageFailed/BaseMessageFailedAdmin.aspx">
                                            <asp:Literal ID="litMessageFailed" runat="server"></asp:Literal></a>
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
                                        <i class="icon icon-refresh icon-5x text-link"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>队列消息</p>
                                        <a href="BaseMessageQueue/BaseMessageQueueAdmin.aspx">
                                            <asp:Literal ID="litMessageQueue" runat="server"></asp:Literal></a>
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
                                        <i class="icon icon-check icon-5x text-success"></i>
                                    </div>
                                </div>
                                <div class="col-xs-7">
                                    <div class="numbers">
                                        <p>成功消息</p>
                                        <a href="BaseMessageSucceed/BaseMessageSucceedAdmin.aspx">
                                            <asp:Literal ID="litMessageSucceed" runat="server"></asp:Literal></a>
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

            </div>
            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                <div class="row">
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
                                <div id="cUserReport"></div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

        </form>
    </div>
    <!-- jQuery -->
    <script src="../../zui/lib/jquery/jquery-3.8.0.min.js"></script>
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
            $.getJSON('Tools/BaseUser.ashx?Action=DailyUserReport&Days=' + $('input:radio[name=days]:checked').val(),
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

                $.getJSON('Tools/BaseUser.ashx?Action=DailyUserReport&Days=' + $('input:radio[name=days]:checked').val(),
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
</body>
</html>
