<%@ Page Language="C#" AutoEventWireup="True" Inherits="IssueEdit" CodeBehind="IssueEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>IT故障</title>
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
            <li class="active">IT故障</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="txtSubject" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>主题</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSubject" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlCategoryId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>类型编号</label>
                <div class="col-xs-6 col-sm-4 col-md-3 col-lg-2">
                    <asp:DropDownList ID="ddlCategoryId" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label for="txtDescription" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">描述</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="8" MaxLength="4000" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtReportBy" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>报告人</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtReportBy" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtReportTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>报告日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtReportTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtStartTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>故障开始时间</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtStartTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtEndTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>故障排除时间</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtEndTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtOwner" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>负责人</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtOwner" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtSolution" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>解决方案</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSolution" runat="server" TextMode="MultiLine" Rows="8" MaxLength="4000" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="Attachment" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">附件</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAttachment" runat="server" EnableTheming="True" CssClass="form-control upload-path" Text=""></asp:TextBox>
                    <div class="upload-box upload-attachment"></div>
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
            $(".upload-attachment").InitUploader({ btntext: "浏览...", multiple: false, water: false, thumbnail: true, filesize: "102400", sendurl: "../../../tools/uploader.ashx", swf: "../../../js/webuploader/uploader.swf", filetypes: "jpg,jpeg,png,gif,doc,docx,xls,xlsx,ppt,pptx,zip,7z,mp3,mp4,pdf" });
        });
    </script>

    <script src="../../../js/default.js"></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script>
        //是否重复提交表单
        var repeatClick = false;
        function Validate() {

            if (IsEmpty($("#txtSubject").val())) {
                layer.msg('主题,不能为空。', { icon: 0, anim: 6 });
                $("#txtSubject").focus();
                return false;
            }

            if (IsEmpty($("#ddlCategoryId").val())) {
                layer.msg('类型编号,不能为空。', { icon: 0, anim: 6 });
                $("#ddlCategoryId").focus();
                return false;
            }

            if (!isInt($("#ddlCategoryId").val())) {
                layer.msg('类型编号,不能为空。', { icon: 0, anim: 6 });
                $("#ddlCategoryId").focus();
                return false;
            }

            if (IsEmpty($("#txtReportBy").val())) {
                layer.msg('报告人,不能为空。', { icon: 0, anim: 6 });
                $("#txtReportBy").focus();
                return false;
            }

            if (IsEmpty($("#txtReportTime").val())) {
                layer.msg('报告日期,不能为空。', { icon: 0, anim: 6 });
                $("#txtReportTime").focus();
                return false;
            }

            if (IsEmpty($("#txtStartTime").val())) {
                layer.msg('故障开始时间,不能为空。', { icon: 0, anim: 6 });
                $("#txtStartTime").focus();
                return false;
            }

            if (IsEmpty($("#txtEndTime").val())) {
                layer.msg('故障排除时间,不能为空。', { icon: 0, anim: 6 });
                $("#txtEndTime").focus();
                return false;
            }

            if (IsEmpty($("#txtOwner").val())) {
                layer.msg('负责人,不能为空。', { icon: 0, anim: 6 });
                $("#txtOwner").focus();
                return false;
            }

            if (IsEmpty($("#txtSolution").val())) {
                layer.msg('解决方案,不能为空。', { icon: 0, anim: 6 });
                $("#txtSolution").focus();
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

