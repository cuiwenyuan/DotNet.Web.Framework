<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserInfo" CodeBehind="BaseUserInfo.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>我的信息</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../../zui/global.css" rel="stylesheet">
    <link href="../../../js/jquery.autocomplete.css" rel="stylesheet">
    <link href="../../../js/cityPicker/cityPicker.css" rel="stylesheet" />
</head>
<body>
    <div class="container-fluid">
        <ol class="breadcrumb">
            <li><i class="icon icon-home"></i><a href="../../../">首页</a></li>
            <%--<li><a href="../">权限管理首页</a></li>--%>
            <li><a href="BaseUserInfo.aspx">我的信息</a></li>
            <li class="active">修改信息</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">用户名</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control disabled" ReadOnly="true"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">真实姓名</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtRealName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">昵称</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtNickName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">工号/编码</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtCode" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1"><span class="red">*</span>公司</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:DropDownList ID="ddlCompanyId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlCompanyId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1"><span class="red">*</span>分公司</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:DropDownList ID="ddlSubCompanyId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlSubCompanyId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">部门</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:DropDownList ID="ddlDepartmentId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlDepartmentId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">子部门</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:DropDownList ID="ddlSubDepartmentId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlSubDepartmentId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">工作组</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:DropDownList ID="ddlWorkgroupId" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">生日</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtBirthday" runat="server" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">性别</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:RadioButtonList ID="rdblGender" runat="server" RepeatDirection="Horizontal">
                        <asp:ListItem Value="男" Selected="True">男</asp:ListItem>
                        <asp:ListItem Value="女">女</asp:ListItem>
                    </asp:RadioButtonList>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">电话</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtTelephone" runat="server" MaxLength="40" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">手机</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtMobile" runat="server" MaxLength="40" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">邮箱</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtEmail" runat="server" MaxLength="100" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">QQ</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtQQ" runat="server" CssClass="form-control" MaxLength="40"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">区域</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <div id="city-picker-select" class="city-picker-select"></div>
                    <input id="hfProvince" type="hidden" runat="server" /><input id="hfCity" type="hidden" runat="server" /><input id="hfDistrict" type="hidden" runat="server" />
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1">通讯地址</label>
                <div class="col-xs-10 col-sm-3 col-md-3 col-lg-3">
                    <asp:TextBox ID="txtHomeAddress" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 col-sm-1 col-md-1 col-lg-1"></label>
                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                    <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" OnClick="btnSubmit_Click" Text="立即保存修改" OnClientClick="return Validate();"></asp:Button>&nbsp;
                            <asp:Button ID="btnChangePassword" runat="server" CssClass="btn" OnClick="btnChangePassword_Click" Text="修改密码"></asp:Button>
                </div>
            </div>


        </form>
    </div>
    <!-- jQuery -->
    <script src="../../../zui/lib/jquery/jquery-3.8.0.min.js"></script>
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
            //初始化上传控件
            $(".upload-img").InitUploader({ btntext: "浏览...", multiple: false, water: false, thumbnail: true, filesize: "102400", sendurl: "../../../tools/uploader.ashx?action=itemcode", swf: "../../../js/webuploader/uploader.swf", filetypes: "jpg,jpeg,png,gif" });
        });
    </script>

    <script src="../../../js/default.js"></script>
    <script src="../../../js/My97DatePicker/WdatePicker.js"></script>
    <script src="../../../js/common.js"></script>
    <script src="../../../js/cityPicker/citydata.min.js"></script>
    <script src="../../../js/cityPicker/cityPicker-2.0.3.js"></script>
    <script>
        var select = $('.city-picker-select').cityPicker({
            dataJson: cityData,
            renderMode: false,
            autoSelected: false,
            level: 3,
            onChoiceEnd: function () {
                //console.log(this.values);
            }
        });

        //省份选择的回调
        $('#city-picker-select').on('choose-province.citypicker', function (event, tagert, values) {
            //console.log(values.name);
            if (values.id !== 0) {
                $('#hfProvince').val(values.name);
                $('#hfCity').val();
                $('#hfDistrict').val();
            }
        });

        //城市选择的回调
        $('#city-picker-select').on('choose-city.citypicker', function (event, tagert, values) {
            //console.log(values);
            if (values.id !== 0) {
                $('#hfCity').val(values.name);
                $('#hfDistrict').val();
            }
        });

        //区县选择的回调
        $('#city-picker-select').on('choose-district.citypicker', function (event, tagert, values) {
            //console.log(values);
            if (values.id !== 0) {
                $('#hfDistrict').val(values.name);
            }
        });

        //设置城市
        select.setCityVal('<%=Province%>,<%=City%>,<%=District%>');

        function Validate() {

            if (IsEmpty($("#txtUserName").val())) {
                layer.msg('用户名,不能为空。', { icon: 0, anim: 6 });
                $("#txtUserName").focus();
                return false;
            }
            if (IsEmpty($("#txtRealName").val())) {
                layer.msg('真实姓名,不能为空。', { icon: 0, anim: 6 });
                $("#txtRealName").focus();
                return false;
            }
            if (IsEmpty($("#ddlCompanyId").val())) {
                layer.msg('公司,不能为空。', { icon: 0, anim: 6 });
                $("#ddlCompanyId").focus();
                return false;
            }
            if (IsEmpty($("#ddlSubCompanyId").val())) {
                layer.msg('分公司,不能为空。', { icon: 0, anim: 6 });
                $("#ddlSubCompanyId").focus();
                return false;
            }
            return true;
        }
    </script>
</body>
</html>
