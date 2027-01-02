<%@ Page Language="C#" AutoEventWireup="true" Inherits="Guide" CodeBehind="Guide.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>OA - <%= BaseSystemInfo.SoftFullName%></title>
    <!-- zui -->
    <link href="zui/css/zui.min.css" rel="stylesheet">
    <link href="zui/global.css" rel="stylesheet">
    <style>
        .title {
            text-align: center;
            padding: 60px 0 40px;
        }

            .title h2 {
                margin: 0;
                font-size: 32px;
                line-height: 1;
            }

            .title p {
                font-size: 16px;
                margin: 15px 0 0;
                color: #999;
                line-height: 1;
                text-transform: uppercase;
            }

        .solution {
            background: #f7f9fc;
            padding: 0 0 60px;
        }

        .main .top {
            padding: 40px 20px;
            color: #fff;
            text-align: center;
            background: linear-gradient(to bottom,#1183fb,#0c64eb);
        }

            .main .top h3 {
                font-size: 18px;
                margin: 0;
            }

        .bottom p {
            font-size: 14px;
            color: #808080;
            margin: 0;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i>&nbsp;<a href="Guide.aspx">向导</a></li>
        </ol>
        <form id="form1" runat="server">
            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
            <div class="solution">
                <div class="title">
                    <h2>元数据管理平台
                    </h2>
                    <p>
                        Metadata Management Platform
                    </p>
                </div>
                <div class="container">
                    <div class="row">
                        <div class="col-md-4">
                            <a class="main" href="#">
                                <div class="top bg1">
                                    <h1>
                                        <i class="icon icon-table icon-2x"></i> 数据建模
                                    </h1>
                                </div>
                            </a>
                        </div>
                        <div class="col-md-4">
                            <a class="main" href="#">
                                <div class="top bg2">
                                    <h1>
                                        <i class="icon icon-database icon-2x"></i> SQL生成
                                    </h1>
                                </div>
                            </a>
                        </div>
                        <div class="col-md-4">
                            <a class="main" href="#">
                                <div class="top bg3">
                                    <h1>
                                        <i class="icon icon-code icon-2x"></i> 源代码生成
                                    </h1>
                                </div>
                            </a>
                        </div>
                    </div>
                </div>

            </div>
                </div>
            <div class="col-xs-12 col-sm-6 col-md-6 col-lg-6">
                <div class="panel">
                    <div class="panel-heading">
                        <i class="icon icon-smile"></i>&nbsp;欢迎使用本系统，用旺财，财就旺！
                    </div>
                    <div class="panel-body">
                        用户名：<%=UserInfo.UserName %><br>
                        真实姓名：<%=UserInfo.RealName %><br>
                        昵称：<%=UserInfo.NickName %><br>
                        所属公司：<%=UserInfo.CompanyName %><br>
                        服务期限：<span class="text-danger"><%=AccountAllowAccess%></span><br>
                    </div>
                </div>
                <div class="panel">
                    <div class="panel-heading">
                        <i class="icon icon-info"></i>&nbsp;系统概览
                    </div>
                    <div class="panel-body">
                        软件名称：<%=BaseSystemInfo.SoftFullName %> , 系统版本号：<a href="http://www.wangcaisoft.cn" class="text-danger" target="_blank">
                            <%=CurrentVersion %>
                        </a>
                        <br>
                        服务器IP地址：<%=ServerIp %><br>
                        MAC地址：<%=ServerMacAddress %><br>
                        CPU序列号：<%=ServerCpuSerialNumber %><br>
                        授权注册码：<%=BaseSystemInfo.RegisterKey %><br>
                        数据库：<span class="text-danger"><%=DatabaseSize%></span> G<br>
                        程序：<span class="text-danger"><%=WebsiteSize%></span> G<br>
                    </div>
                </div>                

            </div>

            <div class="col-lg-6 col-md-6 col-sm-6 col-xs-12">
                <div class="panel">
                    <div class="panel-heading">
                        <i class="icon icon-pushpin"></i>&nbsp;版本介绍
                    </div>
                    <div class="panel-body">
                        <h2></h2>

                        <br />
                        <span class="text-danger">软件目前为Beta预览版，依然保持着每日更新，每周发布的节奏，敬请保持关注！</span>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-heading">
                        <i class="icon icon-yinyang"></i>&nbsp;创始人理念
                    </div>
                    <div class="panel-body">
                        商业的本质是共赢：让自己有用更强大的能力，为他人提供更好的产品和服务，交付价值助其成功，然后获得自己应得的部分。
                    </div>
                </div>
            </div>
        </form>
    </div>
    <!-- jQuery -->
    <script src="zui/lib/jquery/jquery-3.8.0.min.js"></script>
    <script src="zui/lib/jquery/jquery-migrate-3.6.0.min.js"></script>
    <!-- ZUI -->
    <script src="zui/js/zui.min.js"></script>
    <!--[if lt IE 9]>
    <script src="zui/lib/ieonly/html5shiv.js"></script>
    <script src="zui/lib/ieonly/respond.js"></script>
    <script src="zui/lib/ieonly/excanvas.js"></script>
    <![endif]-->
    <script src="js/layer/layer.js"></script>
    <script src="js/default.js"></script>
    <script src="js/My97DatePicker/WdatePicker.js"></script>
    <script src="js/common.js"></script>
</body>
</html>
