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
                        // 优先使用服务端回写的跳转地址（已含 OpenId），并再次校验为本站相对地址
                        var targetUrl = (typeof data.data === 'string' && data.data !== '') ? data.data : returnUrl;
                        if (!targetUrl || !isLocalUrl(targetUrl)) {
                            if (refreshSucceed) {
                                location.reload(); //成功刷新页面
                            }
                            return;
                        }
                        location.replace(targetUrl);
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
// 判断是否为本站相对地址（拒绝绝对 URL、协议相对 URL、反斜杠路径及脚本协议）
function isLocalUrl(url) {
    if (!url || typeof url !== 'string') {
        return false;
    }
    url = url.replace(/^\s+|\s+$/g, '');
    if (url === '' || /[\u0000\r\n]/.test(url)) {
        return false;
    }
    if (url.indexOf('\\\\') === 0 || url.indexOf('//') === 0 || url.indexOf('/\\') === 0 || url.charAt(0) === '\\') {
        return false;
    }
    var colonIndex = url.indexOf(':');
    if (colonIndex >= 0) {
        var cutSlash = url.indexOf('/');
        var cutQuery = url.indexOf('?');
        var cutHash = url.indexOf('#');
        var cutIndex = -1;
        var cuts = [cutSlash, cutQuery, cutHash];
        for (var i = 0; i < cuts.length; i++) {
            if (cuts[i] >= 0 && (cutIndex < 0 || cuts[i] < cutIndex)) {
                cutIndex = cuts[i];
            }
        }
        if (cutIndex < 0 || colonIndex < cutIndex) {
            return false;
        }
    }
    return true;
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
        // 校验隐藏域中的跳转地址为本站相对地址，非法则回退默认页
        var returnUrl = $('#hfReturnUrl').val() || '';
        if (!isLocalUrl(returnUrl)) {
            returnUrl = 'Default.aspx';
        }
        // 提交 ReturnUrl 给服务端，由服务端统一追加 OpenId 并回写最终跳转地址
        var postData = { "UserName": $('#txtUserName').val(), "Password": $('#txtPassword').val(), "persistCookie": isPersistCookie, "ReturnUrl": returnUrl };
        //LoginAjaxPost
        LoginAjaxPost(postData, "./tools/Login.ashx?action=" + action, true, false, true, true, returnUrl);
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