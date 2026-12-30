<%@ Page Language="C#" AutoEventWireup="True" Inherits="MetadataColumnShow" CodeBehind="MetadataColumnShow.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>元数据字段</title>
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
            <li>旺财码首页</li>
            <li class="active">元数据字段</li>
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
                        <td id="TableId" class="text-right">表编号</td>
                        <td>
                            <asp:Label ID="lblTableId" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="TableName" class="text-right">表名</td>
                        <td>
                            <asp:Label ID="lblTableName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ColumnName" class="text-right">字段/列名</td>
                        <td>
                            <asp:Label ID="lblColumnName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="ColumnDescription" class="text-right">字段/列描述</td>
                        <td>
                            <asp:Label ID="lblColumnDescription" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PropertyName" class="text-right">属性名</td>
                        <td>
                            <asp:Label ID="lblPropertyName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="PropertyDescription" class="text-right">属性描述</td>
                        <td>
                            <asp:Label ID="lblPropertyDescription" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="LabelName" class="text-right">标签文本</td>
                        <td>
                            <asp:Label ID="lblLabelName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="LabelChineseName" class="text-right">标签中文文本</td>
                        <td>
                            <asp:Label ID="lblLabelChineseName" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DomainType" class="text-right">数据域类型</td>
                        <td>
                            <asp:Label ID="lblDomainType" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DataType" class="text-right">数据类型</td>
                        <td>
                            <asp:Label ID="lblDataType" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IsPrimaryKey" class="text-right">主键</td>
                        <td>
                            <asp:Label ID="lblIsPrimaryKey" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IsIdentity" class="text-right">自增</td>
                        <td>
                            <asp:Label ID="lblIsIdentity" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="AllowNull" class="text-right">允许为空</td>
                        <td>
                            <asp:Label ID="lblAllowNull" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Length" class="text-right">长度</td>
                        <td>
                            <asp:Label ID="lblLength" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Precision" class="text-right">精度</td>
                        <td>
                            <asp:Label ID="lblPrecision" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Scale" class="text-right">刻度</td>
                        <td>
                            <asp:Label ID="lblScale" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="DefaultValue" class="text-right">默认值</td>
                        <td>
                            <asp:Label ID="lblDefaultValue" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="InputType" class="text-right">前端输入类型</td>
                        <td>
                            <asp:Label ID="lblInputType" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IsIndexed" class="text-right">索引</td>
                        <td>
                            <asp:Label ID="lblIsIndexed" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="IndexType" class="text-right">索引类型</td>
                        <td>
                            <asp:Label ID="lblIndexType" runat="server"></asp:Label>
                        </td>
                    </tr>

                    <tr>
                        <td id="Description" class="text-right">备注</td>
                        <td>
                            <asp:Label ID="lblDescription" runat="server"></asp:Label>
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

