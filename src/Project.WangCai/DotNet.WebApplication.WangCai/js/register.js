//layer+jQuery Troy.Cui 2017-03-12
function RegisterAjaxPost(postData, postUrl, refreshSucceed, refreshFailed, msgSucceed, msgFailed, returnUrl) {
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
                    //layer.msg(data.message, { icon: 1 });
                    layer.msg(data.message, {
                        offset: 't',
                        icon: 1,
                        anim: 1
                    });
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
                    content: errorThrown,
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
//RegisterAjax
function RegisterAjax(action) {
    var accept = false;
    $("#chkAccept").each(function () {
        if (this.checked) {
            accept = true;
        }
    });

    if (!accept) {
        layer.msg('请先经阅读并同意《服务条款》和《隐私条款》 ！', { icon: 0 });
        $('#chkAccept').focus();
        return false;
    }
    else if ($('#txtRealName').val() === '') {
        layer.msg('请输入申请人！', { icon: 0 });
        $('#txtRealName').focus();
        return false;
    }
    else if ($('#txtMobile').val() === '') {
        layer.msg('请输入手机号！', { icon: 0 });
        $('#txtMobile').focus();
        return false;
    }
    else if (!IsMobile($("#txtMobile").val())) {
        layer.msg('请输入正确的手机号码！', { icon: 0 });
        $("#txtMobile").focus();
        return false;
    }
    else if ($('#txtPassword').val() === '') {
        layer.msg('请输入登录密码！', { icon: 0 });
        $('#txtPassword').focus();
        return false;
    }
    else if ($('#txtConfirmPassword').val() === '') {
        layer.msg('请再次输入登录密码！', { icon: 0 });
        $('#txtConfirmPassword').focus();
        return false;
    }
    else if ($('#txtCompanyName').val() === '') {
        layer.msg('请输入公司名称！', { icon: 0 });
        $('#txtCompanyName').focus();
        return false;
    }
    else if ($('#hfDistrict').val() === '') {
        layer.msg('请选择公司所在区域！', { icon: 0 });
        //$('#txtEmail').focus();
        return false;
    }
    else if ($('#txtTitle').val() === '') {
        layer.msg('请输入职务！', { icon: 0 });
        $('#txtTitle').focus();
        return false;
    }
    else if ($('#txtEmail').val() === '') {
        layer.msg('请输入邮箱！', { icon: 0 });
        $('#txtEmail').focus();
        return false;
    }
    else if ($('#txtVerifyCode').val() === '') {
        layer.msg('请输入验证码！', { icon: 0 });
        $('#txtVerifyCode').focus();
        return false;
    }
    else {
        var postData = { "RealName": $('#txtRealName').val(), "Mobile": $('#txtMobile').val(), "Password": $('#txtPassword').val(), "ConfirmPassword": $('#txtConfirmPassword').val(), "CompanyName": $('#txtCompanyName').val(), "Province": $('#hfProvince').val(), "City": $('#hfCity').val(), "District": $('#hfDistrict').val(), "Email": $('#txtEmail').val(), "Title": $('#txtTitle').val(), "Description": $('#txtDescription').val(), "VerifyCode": $('#txtVerifyCode').val() };
        //RegisterAjaxPost
        RegisterAjaxPost(postData, "./tools/Login.ashx?action=" + action, true, false, true, true, "" + $('#hfReturnUrl').val() + "");
    }
}

$(function () {
    $("#btnRegister").click(function () { RegisterAjax('Register'); });

    var select = $('.city-picker-select').cityPicker({
        dataJson: cityData,
        renderMode: false,
        autoSelected: false,
        level: 3,
        onChoiceEnd: function () {
            //console.log(this.values);
        }
    });

    //设置城市
    //select.setCityVal(province, city, district);

    //省份选择的回调
    $('#city-picker-select').on('choose-province.citypicker', function (event, tagert, values) {
        //console.log(values.name);
        if (values.id !== 0) {
            $('#hfProvince').val(values.name);
            $('#hfCity').val('');
            $('#hfDistrict').val('');
        }
    });

    //城市选择的回调
    $('#city-picker-select').on('choose-city.citypicker', function (event, tagert, values) {
        //console.log(values);
        if (values.id !== 0) {
            $('#hfCity').val(values.name);
            $('#hfDistrict').val('');
        }
    });

    //区县选择的回调
    $('#city-picker-select').on('choose-district.citypicker', function (event, tagert, values) {
        //console.log(values);
        if (values.id !== 0) {
            $('#hfDistrict').val(values.name);
        }
    });
});

