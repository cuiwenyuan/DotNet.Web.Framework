//layer+jQuery Troy.Cui 2017-03-12
function LoginAjaxPost(postData, postUrl, refreshSucceed, refreshFailed, msgSucceed, msgFailed, returnUrl) {
    var loadingindex;
    $.ajax({
        type: "post",
        url: postUrl,
        data: postData,
        dataType: "json",
        beforeSend: function () {
            loadingindex = layer.load();
        },
        success: function (data, textStatus) {
            layer.close(loadingindex);
            if (data.status === 1) {
                if (msgSucceed) {
                    layer.msg(data.message, { icon: 1 });
                    //layer.msg(data.message, {
                    //    offset: 't',
                    //    icon: 1,
                    //    anim: 1
                    //});
                    setTimeout(function () {
                        if (refreshSucceed && (returnUrl === '' || returnUrl == null)) {
                            location.reload(); //成功刷新页面
                        }
                        else {
                            location.replace(returnUrl);
                        }
                    }, 3000);
                }
            } else {
                if (msgFailed) {
                    if (refreshFailed) {
                        layer.msg('出错啦：' + data.message, { icon: 2 });
                        setTimeout(function () {
                            location.reload(); //失败刷新页面
                        }, 3000);
                    }
                    else
                    {
                        layer.open({
                            title: '错误信息',
                            content: data.message,
                            yes: function (index, layero) {
                                //do something
                                layer.close(index); //如果设定了yes回调，需进行手工关闭
                                layer.close(loadingindex);
                            }
                        });
                    }
                }
            }
        },
        error: function (XMLHttpRequest, textStatus, errorThrown) {
            layer.close(loadingindex);
            //console.log(errorThrown);
            if (msgFailed) {
                //layer.msg('Data sent failure, error: ' + errorThrown, { icon: 2 });
                layer.open({
                    title: '错误信息',
                    content: '检测到当前网络中断，请检查网络确保系统正常使用。' + errorThrown,
                    yes: function (index, layero) {
                        //do something
                        layer.close(index); //如果设定了yes回调，需进行手工关闭
                        layer.close(loadingindex);
                    }
                });
            }
        },
        complete: function () {
            layer.close(loadingindex);
        }
    });
}
//LoginAjax
function LoginAjax(action) {
    if ($('#txtUserName').val() === '') {
        layer.msg('请输入用户名！', { icon: 0 });
        return false;
    }
    else if ($('#txtPassword').val() === '') {
        layer.msg('请输入登录密码！', { icon: 0 });
        return false;
    }
    else {
        var isPersistCookie = false;
        $("#chkPersistCookie").each(function () {
            if (this.checked) {
                isPersistCookie = true;
            }
        });
        var postData = { "UserName": $('#txtUserName').val(), "Password": $('#txtPassword').val(), "persistCookie": isPersistCookie };
        //LoginAjaxPost
        LoginAjaxPost(postData, "./tools/Login.ashx?action=" + action, true, false, true, true, "" + $('#hfReturnUrl').val() + "");
    }
}
//ResetPasswordAjax
function ResetPasswordAjax(action) {
    if ($('#txtEmail').val() === '') {
        layer.msg('请输入您的邮箱地址！', { icon: 0 });
        return false;
    }
    else {
        var postData = { "Email": $('#txtEmail').val(), "VerifyCode": $('#txtVerifyCode').val() };
        //LoginAjaxPost
        LoginAjaxPost(postData, "./tools/Login.ashx?action=" + action, true, false, true, true, "");
    }
}
$(function () {
    $("#btnLogin").click(function () { LoginAjax('UserLogin'); });
    $("#btnLDAPLogin").click(function () { LoginAjax('LDAPUserLogin'); });
    $("#btnResetPassword").click(function () { ResetPasswordAjax('ResetPassword'); });

    //Enter提交功能
    $('input[name="txtPassword"]').keydown(function (e) {

        if (e.keyCode === 13) {
            // Enter pressed
            $('#btnLogin').click();
        }
        else if (e.ctrlKey && e.keyCode === 13) {
            // Ctrl+Enter pressed
            $('#btnLogin').click();
        }
    });
});

function getQueryString(name) {
    var reg = new RegExp("(^|&)" + name + "=([^&]*)(&|$)", "i");
    var r = window.location.search.substr(1).match(reg);
    if (r != null) return unescape(r[2]); return null;
}

function askForPrice() {
    layer.open({
        type: 2,
        title: '索取报价',
        shadeClose: true,
        shade: 0.8,
        area: ['380px', '450px'],
        content: 'Price.aspx'
    });
}