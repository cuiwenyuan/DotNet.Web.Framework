<%@ Page Language="C#" AutoEventWireup="True" Inherits="BaseUserLogonEdit" CodeBehind="BaseUserLogonEdit.aspx.cs" %>

<%@ Import Namespace="DotNet.Util" %>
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
            <li><i class="icon icon-home"></i>&nbsp;首页</li>
            <li>权限管理首页</li>
            <li class="active">用户登录信息</li>
        </ol>
        <form id="form1" class="form-horizontal" method="post" runat="server">

            <div class="form-group">
                <label for="txtUserId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>用户编号</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtUserId" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtUserPassword" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">用户密码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtUserPassword" runat="server" MaxLength="100" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtOpenId" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>单点登录标识</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtOpenId" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text="newid()"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAllowStartTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">允许登录时间开始</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAllowStartTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAllowEndTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">允许登录时间结束</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAllowEndTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLockStartTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">暂停用户开始日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtLockStartTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLockEndTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">暂停用户结束日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtLockEndTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtFirstVisitTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">第一次访问时间</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtFirstVisitTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPreviousVisitTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">上一次访问时间</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPreviousVisitTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLastVisitTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">最后访问时间</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtLastVisitTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtChangePasswordTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">最后修改密码日期</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtChangePasswordTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtLogonCount" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>登录次数</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtLogonCount" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtConcurrentUser" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>是否并发用户</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtConcurrentUser" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtShowCount" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>展示次数</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtShowCount" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPasswordErrorCount" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>密码连续错误次数</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPasswordErrorCount" runat="server" MaxLength="10" EnableTheming="True" CssClass="form-control" onkeypress="return CheckInputInt(event,this)" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtUserOnline" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>在线状态</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtUserOnline" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtCheckIpAddress" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>IP访问限制</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtCheckIpAddress" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtVerificationCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">验证码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtVerificationCode" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtIpAddress" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">登录IP地址</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtIpAddress" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtMacAddress" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">登录MAC地址</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtMacAddress" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtQuestion" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">密码提示问题</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtQuestion" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtAnswerQuestion" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">密码提示答案</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtAnswerQuestion" runat="server" MaxLength="200" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtSalt" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">密码加盐</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSalt" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtOpenIdTimeoutTime" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">OpenId过期时间</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtOpenIdTimeoutTime" runat="server" MaxLength="10" Width="180px" CssClass="form-control Wdate" onfocus="WdatePicker({dateFmt:'yyyy-MM-dd',isShowClear:true,readOnly:true})"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtSystemCode" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">子系统编码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtSystemCode" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtIpAddressName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">IP地址所在位置名称</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtIpAddressName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtPasswordStrength" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">密码强度</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtPasswordStrength" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtComputerName" class="col-xs-2 col-sm-2 col-md-2 col-lg-2">电脑名</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtComputerName" runat="server" MaxLength="50" EnableTheming="True" CssClass="form-control" Text=""></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <label for="txtNeedModifyPassword" class="col-xs-2 col-sm-2 col-md-2 col-lg-2"><span class="red">*</span>是否需要修改密码</label>
                <div class="col-xs-10 col-sm-6 col-md-5 col-lg-4">
                    <asp:TextBox ID="txtNeedModifyPassword" runat="server" MaxLength="3" EnableTheming="True" CssClass="form-control" Text="0"></asp:TextBox>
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

            if (IsEmpty($("#txtOpenId").val())) {
                layer.msg('单点登录标识,不能为空。', { icon: 0, anim: 6 });
                $("#txtOpenId").focus();
                return false;
            }

            if (IsEmpty($("#txtLogonCount").val())) {
                layer.msg('登录次数,不能为空。', { icon: 0, anim: 6 });
                $("#txtLogonCount").focus();
                return false;
            }

            if (!isInt($("#txtLogonCount").val())) {
                layer.msg('登录次数,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtLogonCount").focus();
                return false;
            }

            if (IsEmpty($("#txtConcurrentUser").val())) {
                layer.msg('是否并发用户,不能为空。', { icon: 0, anim: 6 });
                $("#txtConcurrentUser").focus();
                return false;
            }

            if (!isInt($("#txtConcurrentUser").val())) {
                layer.msg('是否并发用户,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtConcurrentUser").focus();
                return false;
            }

            if (IsEmpty($("#txtShowCount").val())) {
                layer.msg('展示次数,不能为空。', { icon: 0, anim: 6 });
                $("#txtShowCount").focus();
                return false;
            }

            if (!isInt($("#txtShowCount").val())) {
                layer.msg('展示次数,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtShowCount").focus();
                return false;
            }

            if (IsEmpty($("#txtPasswordErrorCount").val())) {
                layer.msg('密码连续错误次数,不能为空。', { icon: 0, anim: 6 });
                $("#txtPasswordErrorCount").focus();
                return false;
            }

            if (!isInt($("#txtPasswordErrorCount").val())) {
                layer.msg('密码连续错误次数,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtPasswordErrorCount").focus();
                return false;
            }

            if (IsEmpty($("#txtUserOnline").val())) {
                layer.msg('在线状态,不能为空。', { icon: 0, anim: 6 });
                $("#txtUserOnline").focus();
                return false;
            }

            if (!isInt($("#txtUserOnline").val())) {
                layer.msg('在线状态,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtUserOnline").focus();
                return false;
            }

            if (IsEmpty($("#txtCheckIpAddress").val())) {
                layer.msg('IP访问限制,不能为空。', { icon: 0, anim: 6 });
                $("#txtCheckIpAddress").focus();
                return false;
            }

            if (!isInt($("#txtCheckIpAddress").val())) {
                layer.msg('IP访问限制,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtCheckIpAddress").focus();
                return false;
            }

            if (!isInt($("#txtPasswordStrength").val())) {
                layer.msg('密码强度,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtPasswordStrength").focus();
                return false;
            }

            if (IsEmpty($("#txtNeedModifyPassword").val())) {
                layer.msg('是否需要修改密码,不能为空。', { icon: 0, anim: 6 });
                $("#txtNeedModifyPassword").focus();
                return false;
            }

            if (!isInt($("#txtNeedModifyPassword").val())) {
                layer.msg('是否需要修改密码,格式不正确，应为整数。', { icon: 0, anim: 6 });
                $("#txtNeedModifyPassword").focus();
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

