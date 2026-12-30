// 兼容垫片：部分页面只引用 common.js 未引用 default.js，缺少以下扩展会导致输入负号时抛 TypeError
if (typeof String.prototype.startWith !== 'function') {
    String.prototype.startWith = function (str) {
        return this.indexOf(str) === 0;
    };
}
if (typeof window.getPosition !== 'function') {
    window.getPosition = function (obj) {
        if (obj && typeof obj.selectionStart === 'number') {
            return obj.selectionStart;
        }
        return 0;
    };
}

// HTML 转义：layer 以 innerHTML 渲染 content，服务端返回的 message 可能包含用户输入或原始异常文本
function escapeHtml(value) {
    if (value === null || typeof value === 'undefined') {
        return '';
    }
    return String(value)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#39;');
}

//执行回传函数
function ExePostBack(objId, objmsg) {
    if ($(".checkall input:checked").length < 1) {
        parent.dialog({
            title: '提示',
            content: '对不起，请选中您要操作的记录！',
            okValue: '确定',
            ok: function () { }
        }).showModal();
        return false;
    }
    var msg = "删除记录后不可恢复，您确定吗？";
    if (arguments.length === 2) {
        msg = objmsg;
    }
    parent.dialog({
        title: '提示',
        content: msg,
        okValue: '确定',
        ok: function () {
            __doPostBack(objId, '');
        },
        cancelValue: '取消',
        cancel: function () { }
    }).showModal();

    return false;
}
//检查是否有选中再决定回传
function CheckPostBack(objId, objmsg) {
    var msg = "对不起，请选中您要操作的记录！";
    if (arguments.length === 2) {
        msg = objmsg;
    }
    if ($(".checkall input:checked").length < 1) {
        parent.dialog({
            title: '提示',
            content: msg,
            okValue: '确定',
            ok: function () { }
        }).showModal();
        return false;
    }
    __doPostBack(objId, '');
    return false;
}
//执行回传无复选框确认函数
function ExeNoCheckPostBack(objId, objmsg) {
    var msg = "删除记录后不可恢复，您确定吗？";
    if (arguments.length === 2) {
        msg = objmsg;
    }
    parent.dialog({
        title: '提示',
        content: msg,
        okValue: '确定',
        ok: function () {
            __doPostBack(objId, '');
        },
        cancelValue: '取消',
        cancel: function () { }
    }).showModal();

    return false;
}
//输入
function CheckInputDecimal(e, obj) {

    var isIE = false;
    if ((navigator.userAgent.indexOf("MSIE") > 0) && (parseInt(navigator.appVersion) >= 4)) isIE = true;
    var key;
    iKeyCode = window.event ? e.keyCode : e.which;
    //8表示退格；13表示回车；37表示百分号；39表示单引号；45表示负号；46表示小数点
    if (!(((iKeyCode >= 48) && (iKeyCode <= 57)) || (iKeyCode === 13) || (iKeyCode === 45) || (iKeyCode === 46) || (iKeyCode === 8))) {
        if (isIE) {
            e.returnValue = false;
        }
        else {
            e.preventDefault();
        }
    }
    if ((iKeyCode === 45) && (obj.value.startWith("-") || (getPosition(obj) > 0))) {
        if (isIE) {
            e.returnValue = false;
        }
        else {
            e.preventDefault();
        }
    }
}

//输入的只能是整数

function CheckInputInt(e, obj) {
    var isIE = false;
    if ((navigator.userAgent.indexOf("MSIE") > 0) && (parseInt(navigator.appVersion) >= 4)) isIE = true;
    var key;
    iKeyCode = window.event ? e.keyCode : e.which;
    //8表示退格；13表示回车；37表示百分号；39表示单引号；45表示负号；46表示小数点
    if (!(((iKeyCode >= 48) && (iKeyCode <= 57)) || (iKeyCode === 13) || (iKeyCode === 45) || (iKeyCode === 8))) {
        if (isIE) {
            e.returnValue = false;
        }
        else {
            e.preventDefault();
        }
    }
    if ((iKeyCode === 45) && (obj.value.startWith("-") || (getPosition(obj) > 0))) {
        if (isIE) {
            e.returnValue = false;
        }
        else {
            e.preventDefault();
        }
    }
}

//输入的只能是浮点数
function CheckInputFloat(e, obj) {
    var isIE = false;
    if ((navigator.userAgent.indexOf("MSIE") > 0) && (parseInt(navigator.appVersion) >= 4)) isIE = true;
    var key;
    iKeyCode = window.event ? e.keyCode : e.which;
    //8表示退格；13表示回车；37表示百分号；39表示单引号；45表示负号；46表示小数点
    if (!(((iKeyCode >= 48) && (iKeyCode <= 57)) || (iKeyCode === 13) || (iKeyCode === 45) || (iKeyCode === 46) || (iKeyCode === 8))) {
        if (isIE) {
            e.returnValue = false;
        }
        else {
            e.preventDefault();
        }
    }
    if ((iKeyCode === 45) && (obj.value.startWith("-") || (getPosition(obj) > 0))) {
        if (isIE) {
            e.returnValue = false;
        }
        else {
            e.preventDefault();
        }
    }
}

function jsonDateFormat(jsonDate) {//json日期格式转换为正常格式
    try {//出自http://www.cnblogs.com/ahjesus 尊重作者辛苦劳动成果,转载请注明出处,谢谢!
        var date = new Date(parseInt(jsonDate.replace("/Date(", "").replace(")/", ""), 10));
        var month = date.getMonth() + 1 < 10 ? "0" + (date.getMonth() + 1) : date.getMonth() + 1;
        var day = date.getDate() < 10 ? "0" + date.getDate() : date.getDate();
        var hours = date.getHours();
        var minutes = date.getMinutes();
        var seconds = date.getSeconds();
        var milliseconds = date.getMilliseconds();
        return date.getFullYear() + "-" + month + "-" + day + " " + hours + ":" + minutes + ":" + seconds + "." + milliseconds;
    } catch (ex) {//出自http://www.cnblogs.com/ahjesus 尊重作者辛苦劳动成果,转载请注明出处,谢谢!
        return "";
    }
}

//发送Ajax请求 封装layer+jQuery Troy.Cui 2016-06-28
function postAjaxUrl(index, postData, postUrl, refreshSucceed, refreshFailed, msgSucceed, msgFailed, closeParentIndex, parentIndex, callbackSucceed, timeoutSucceed) {
    var args = arguments;
    if (!args[10]) {
        timeoutSucceed = 3000;
    }
    var loadingindex;
    $.ajax({
        type: "post",
        url: postUrl,
        data: postData,
        dataType: "json",
        beforeSend: function () {
            if (args[0]) {
                try {
                    parent.layer.close(index);
                    layer.close(index);
                } catch (e) {
                    console.log(e);
                }
            }
            try {
                loadingindex = parent.layer.load();
            } catch (e) {
                loadingindex = layer.load();
                console.log(e);
            }
        },
        success: function (data, textStatus) {
            try {
                parent.layer.close(loadingindex);
                layer.close(loadingindex);
            } catch (e) {
                console.log(e);
            }
            if (data.status === 1) {
                if (msgSucceed) {
                    //Make sure the callback is a function
                    if (typeof callbackSucceed === "function") {
                        // Call it, since we have confirmed it is callable
                        callbackSucceed();
                    }
                    try {
                        parent.layer.msg(data.message, { icon: 1 });
                    } catch (e) {
                        layer.msg(data.message, { icon: 1 });
                        console.log(e);
                    }
                    setTimeout(function () {
                        if (closeParentIndex) {
                            try {
                                //关闭父窗口
                                parent.layer.close(parentIndex);
                                layer.close(parentIndex);
                            } catch (e) {
                                console.log(e);
                            }
                        }
                        if (refreshSucceed) {
                            //location.reload(); //成功刷新页面
                            window.location.reload();
                            //刷新父窗体
                            //window.opener.location.href = window.opener.location.href;
                            //window.opener.location.reload();
                        }
                    }, timeoutSucceed);
                }
            } else {
                if (msgFailed) {
                    if (refreshFailed) {
                        try {
                            parent.layer.msg('错误提示：' + escapeHtml(data.message), { icon: 2 });
                        } catch (e) {
                            layer.msg('错误提示：' + escapeHtml(data.message), { icon: 2 });
                        }
                        setTimeout(function () {
                            //location.reload(); //失败刷新页面
                            window.location.reload();
                            //刷新父窗体
                            //window.opener.location.href = window.opener.location.href;
                            //window.opener.location.reload();
                        }, 3000);
                    }
                    else {
                        try {
                            parent.layer.open({
                                title: '错误信息',
                                content: escapeHtml(data.message),
                                icon: 2,
                                yes: function(index, layero) {
                                    //do something
                                    try {
                                        parent.layer.close(index); //如果设定了yes回调，需进行手工关闭
                                        layer.close(index); //如果设定了yes回调，需进行手工关闭
                                    } catch (e) {
                                        console.log(e);
                                    }
                                }
                            });
                        } catch (e) {
                            layer.open({
                                title: '错误信息',
                                content: escapeHtml(data.message),
                                icon: 2,
                                yes: function (index, layero) {
                                    //do something
                                    try {
                                        parent.layer.close(index); //如果设定了yes回调，需进行手工关闭
                                        layer.close(index); //如果设定了yes回调，需进行手工关闭
                                    } catch (e) {
                                        console.log(e);
                                    }
                                }
                            });
                        }
                    }
                }
            }
        },
        error: function (XMLHttpRequest, textStatus, errorThrown) {
            layer.close(loadingindex);
            //console.log(errorThrown);
            if (msgFailed) {
                try {
                    parent.layer.open({
                        title: '错误信息',
                        content: escapeHtml(errorThrown),
                        yes: function(index, layero) {
                            //do something
                            try {
                                parent.layer.close(index); //如果设定了yes回调，需进行手工关闭
                                layer.close(index); //如果设定了yes回调，需进行手工关闭
                            } catch (e) {
                                console.log(e);
                            }
                        }
                    });
                }
                catch (e){
                    layer.open({
                        title: '错误信息',
                        content: escapeHtml(errorThrown),
                        yes: function (index, layero) {
                            //do something
                            try {
                                parent.layer.close(index); //如果设定了yes回调，需进行手工关闭
                                layer.close(index); //如果设定了yes回调，需进行手工关闭
                            } catch (e) {
                                console.log(e);
                            }
                        }
                    });
                }
            }
        },
        complete: function () {
            try {
                parent.layer.close(loadingindex);
                layer.close(loadingindex);
                
            } catch (e) {
                console.log(e);
            }
        }
    });
}