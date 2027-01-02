<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseRegistration" CodeBehind="BaseRegistration.aspx.cs" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>创建用户</title>
    <meta name="Coding" content="DotNet">
    <meta name="Author" content="Troy.Cui">
    <!-- zui -->
    <link href="../../../zui/css/zui.min.css" rel="stylesheet">
    <link href="../../../zui/global.css" rel="stylesheet">
    <link href="../../../js/jquery.autocomplete.css" rel="stylesheet">
    <link href="../../../js/cityPicker/cityPicker.css" rel="stylesheet" />
    <style>
        select {
            padding: 0px 0px;
            font-size: 11px;
            width: 70px;
            height: 24px;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <ol class="breadcrumb">
            <%--<li><i class="icon icon-home"></i>&nbsp;<a href="../../../">首页</a></li>
            <li><a href="../">权限管理首页</a></li>
            <li><a href="UserAdmin.aspx">用户管理</a></li>
            <li class="active">新增用户</li>--%>
        </ol>
        <form id="form1" class="form-horizontal form-condensed" method="post" runat="server">
            <div class="form-group">
                <label for="txtUserName" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right"><span class="red">*</span>用户名</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" placeholder="手机号码"></asp:TextBox>
                </div>
                <label for="txtRealName" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right"><span class="red">*</span>真实姓名</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtRealName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtNickName" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">昵称</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtNickName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <label for="txtCode" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">工号/编码</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtCode" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPassword" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right"><span class="red">*</span>密码</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <label for="txtConfirmPassword" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right"><span class="red">*</span>确认密码</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtBirthday" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">生日</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtBirthday" runat="server" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
                <label for="rdblGender" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">性别</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:RadioButtonList ID="rdblGender" runat="server" RepeatDirection="Horizontal">
                        <asp:ListItem Value="男" Selected="True">男</asp:ListItem>
                        <asp:ListItem Value="女">女</asp:ListItem>
                    </asp:RadioButtonList>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlCompanyId" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right"><span class="red">*</span>公司</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:DropDownList ID="ddlCompanyId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlCompanyId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
                <label for="ddlSubCompanyId" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">分公司</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:DropDownList ID="ddlSubCompanyId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlSubCompanyId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="ddlDepartmentId" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">部门</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:DropDownList ID="ddlDepartmentId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlDepartmentId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
                <label for="ddlSubDepartmentId" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">子部门</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:DropDownList ID="ddlSubDepartmentId" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlSubDepartmentId_OnSelectedIndexChanged"></asp:DropDownList>
                </div>
            </div>
            
            <div class="form-group">
                <label for="ddlWorkgroupId" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">工作组</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:DropDownList ID="ddlWorkgroupId" runat="server" CssClass="form-control"></asp:DropDownList>
                </div>
            </div>

            <div class="form-group">
                <label for="txtEmail" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">Email</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <label for="txtQQ" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">QQ</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtQQ" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label for="txtTelephone" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">电话</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtTelephone" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <label for="txtExtension" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">分机</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtExtension" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label for="txtMobile" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">手机号</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <label for="txtShortNumber" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">短号</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtShortNumber" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label for="txtWeChat" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">微信号</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtWeChat" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <label for="txtEmergencyContact" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">紧急联系人</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtEmergencyContact" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label for="txtDistrict" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">区域</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <div id="city-picker-select" class="city-picker-select"></div>
                    <input id="hfProvince" type="hidden" runat="server" /><input id="hfCity" type="hidden" runat="server" /><input id="hfDistrict" type="hidden" runat="server" />
                </div>
                <label for="txtHomeAddress" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">家庭地址</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <asp:TextBox ID="txtHomeAddress" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label for="txtAllowStartTime" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">允许登录日期</span></label>
                <div class="col-xs-6 col-sm-4 col-md-5 col-lg-5">
                    <div class="input-group">
                        <asp:TextBox ID="txtAllowStartTime" runat="server" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                        <span class="input-group-addon fix-border fix-padding"></span>
                        <asp:TextBox ID="txtAllowEndTime" runat="server" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label for="txtDescription" class="col-xs-6 col-sm-2 col-md-1 col-lg-1"><span class="pull-right">备注</span></label>
                <div class="col-xs-10 col-sm-10 col-md-11 col-lg-11">
                    <asp:TextBox ID="txtDescription" runat="server" MaxLength="800" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 col-sm-2 col-md-1 col-lg-1"></label>
                <div class="col-xs-10 col-sm-10 col-md-10 col-lg-10">
                    <asp:LinkButton ID="btnConfirm" runat="server" CssClass="btn btn-primary" OnClientClick="return Validate();" OnClick="btnRegister_Click">立即提交</asp:LinkButton>
                </div>
            </div>
            <asp:HiddenField ID="hfLayerIndex" runat="server" />
            <asp:HiddenField ID="hfLayerType" runat="server" />
            <asp:HiddenField ID="hfReturnUrl" runat="server" Value="UserAdmin.aspx" />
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
        //select.setCityVal(province, city, district);

        function Validate() {

            if (IsEmpty($("#txtUserName").val())) {
                layer.msg('用户名,不能为空。', { icon: 0, anim: 6 });
                $("#txtUserName").focus();
                return false;
            }
            //if (!IsMobile($("#txtUserName").val())) {
            //    layer.msg('用户名,请使用手机号码。', { icon: 0, anim: 6 });
            //    $("#txtUserName").focus();
            //    return false;
            //}
            if (IsEmpty($("#txtRealName").val())) {
                layer.msg('真实姓名,不能为空。', { icon: 0, anim: 6 });
                $("#txtRealName").focus();
                return false;
            }
            if (IsEmpty($("#txtPassword").val())) {
                layer.msg('登录密码,不能为空。', { icon: 0, anim: 6 });
                $("#txtPassword").focus();
                return false;
            }
            if ($("#txtPassword").val().length < 6) {
                layer.msg('密码长度必须大于6位！', { icon: 0, anim: 6 });
                $("#txtPassword").focus();
                return false;
            }

            // 场景一：密码中必须包含大小写 字母、数字、特称字符，至少6个字符，最多30个字符；
            //var pwdRegex = new RegExp('(?=.*[0-9])(?=.*[A-Z])(?=.*[a-z])(?=.*[^a-zA-Z0-9]).{6,30}');
            // 场景二：密码中必须包含字母（不强制大小写）、数字、特称字符，至少6个字符，最多30个字符；
            //var pwdRegex = new RegExp('(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[^a-zA-Z0-9]).{6,30}');
            // 场景三：密码中必须包含字母（不强制大小写）、数字，至少6个字符，最多30个字符；
            //var pwdRegex = new RegExp('(?=.*[0-9])(?=.*[a-zA-Z]).{6,30}');
            //if (!pwdRegex.test($("#txtNewPassword").val())) {
            //    layer.msg('密码必须是包含字母和数字，6-30位长度。', { icon: 0, anim: 6 });
            //    return false;
            //}
            if (IsEmpty($("#txtConfirmPassword").val())) {
                layer.msg('请再次输入登录密码。', { icon: 0, anim: 6 });
                $("#txtConfirmPassword").focus();
                return false;
            }
            if ($("#txtPassword").value != $("#txtConfirmPassword").value) {
                layer.msg('两次输入的密码不一致。', { icon: 0, anim: 6 });
                $("#txtConfirmPassword").focus();
                return false;
            }

            if (IsEmpty($("#ddlCompanyId").val())) {
                layer.msg('公司,不能为空。', { icon: 0, anim: 6 });
                $("#ddlCompanyId").focus();
                return false;
            }
            //if (IsEmpty($("#ddlSubCompanyId").val())) {
            //    layer.msg('分公司,不能为空。', { icon: 0, anim: 6 });
            //    $("#ddlSubCompanyId").focus();
            //    return false;
            //}
            return true;
        }
    </script>
</body>
</html>
