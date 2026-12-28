//不能加 use strict
//'use strict';
function CreateTraceabilityLabel(traceabilityCode, jsonSystemSetting) {

    //console.log(jsonSystemSetting.TraceabilityLabelShowItem);
    //console.log(jsonSystemSetting.TraceabilityLabelShowGuarantee);
    //console.log(jsonSystemSetting.TraceabilityLabelShowWarranty);
    //console.log(jsonSystemSetting.TraceabilityLabelMessage);
    //console.log(jsonSystemSetting.TraceabilityLabelWebsite);
    //console.log(jsonSystemSetting.TraceabilityLabelTelephone);
    //console.log(jsonSystemSetting.TraceabilityLabelWeChatMP);
    // 新页
    LODOP.NEWPAGEA();

    //二维码QRCode
    LODOP.ADD_PRINT_BARCODE("6mm", "8.3mm", "25mm", "25mm", "QRCode", "http://spwmsdemo.wangcaisoft.cn/t.aspx?t=" + traceabilityCode);
    LODOP.SET_PRINT_STYLEA(0, "QRCodeVersion", 7);
    LODOP.SET_PRINT_STYLEA(0, "QRCodeErrorLevel", "M");
    LODOP.SET_PRINT_STYLEA(0, "DataCharset", "UTF-8");
    //提示语
    LODOP.ADD_PRINT_TEXT("32mm", "0mm", "40mm", "4mm", jsonSystemSetting.TraceabilityLabelMessage === "" ? "微信扫码官网正品验证" : jsonSystemSetting.TraceabilityLabelMessage);
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    if (jsonSystemSetting.TraceabilityLabelMessage.length > 25) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    }
    else if (jsonSystemSetting.TraceabilityLabelMessage.length >= 20 && jsonSystemSetting.TraceabilityLabelMessage.length < 25) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    }
    else if (jsonSystemSetting.TraceabilityLabelMessage.length >= 16 && jsonSystemSetting.TraceabilityLabelMessage.length < 20) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 9);
    } else {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 10);
    }
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    //网址
    LODOP.ADD_PRINT_TEXT("36mm", "0mm", "40mm", "3mm", jsonSystemSetting.TraceabilityLabelWebsite === "" ? "www.wangcaisoft.cn" : jsonSystemSetting.TraceabilityLabelWebsite);
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    if (jsonSystemSetting.TraceabilityLabelWebsite.length >= 30) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    }
    else if (jsonSystemSetting.TraceabilityLabelWebsite.length >= 20 && jsonSystemSetting.TraceabilityLabelWebsite.length < 30) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    } else {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    }
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
};

function PrintTraceabilityLabels(jsonItems, jsonSystemSetting) {
    var LODOP = getLodop();
    // 整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "40mm", "40mm", "批量打印追溯标签");
    // 设置输出位置以纸张边缘为基点。
    //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
    // 设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    // 设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(0, "40mm", "40mm", "");
    //alert(strItems);
    $.each(jsonItems, function (i, item) {
        // 生成标签页
        CreateTraceabilityLabel(item.TraceabilityCode, jsonSystemSetting);
    });
    //打印设计
    //LODOP.PRINT_DESIGN();
    //打印预览
    LODOP.PREVIEW();
    //打印
    //LODOP.PRINT();
    //LODOP.PRINTA();
    //if (!LODOP.PRINTA()) {
    //    alert("放弃打印！");
    //}
};

function BatchPrintTraceabilityLabel(id) {
    GetSystemSetting();
    top.layer.confirm('您确定要批量打印追溯标签吗？', function (index) {
        //var postData = { "id": 1 };
        var checkId = "";
        if (typeof (id) === "undefined") {
            var i = 0;
            //以chkSelected结尾
            $('input[name$="chkSelected"]:checked').each(function() {
                if (i > 0) {
                    checkId += "," + $(this).parent().find('input[name="hfCheckId"]').val();
                } else {
                    checkId += $(this).parent().find('input[name="hfCheckId"]').val();
                }
                i++;
                //console.log(checkId);
            });
        } else {
            checkId = id;
        }
        if (checkId.length === 0) {
            top.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        //else if (!GetSystemSetting()) {
        //    top.layer.msg('获取参数失败，请重试！', { icon: 0 });
        //}
        else {
            var systemSetting = window.localStorage.getItem("SystemSetting");
            var jsonSystemSetting = JSON.parse(systemSetting);
            var postData = { "id": checkId };
            var postUrl = "../tools/TraceabilityLabel.ashx?action=BatchPrintTraceabilityLabel";
            //发送AJAX请求
            var loadingindex;
            $.ajax({
                type: "post",
                url: postUrl,
                data: postData,
                dataType: "json",
                beforeSend: function () {
                    top.layer.close(index);
                    loadingindex = top.layer.load();
                },
                success: function (data, textStatus) {
                    if (data.status === 1) {
                        PrintTraceabilityLabels(data.data, jsonSystemSetting);
                    } else {
                        top.layer.open({
                            title: '错误信息',
                            content: data.message,
                            yes: function (index, layero) {
                                //do something
                                top.layer.close(index); //如果设定了yes回调，需进行手工关闭
                            }
                        });
                    }
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    top.layer.close(loadingindex);
                    //console.log(errorThrown);
                    //layer.msg('数据发送失败，错误信息：' + errorThrown, { icon: 2 });
                    top.layer.open({
                        title: '错误信息',
                        content: errorThrown,
                        yes: function (index, layero) {
                            //do something
                            top.layer.close(index); //如果设定了yes回调，需进行手工关闭
                        }
                    });
                },
                complete: function () {
                    top.layer.close(loadingindex);
                }
            });
        }
    });
};

function ReprintTraceabilityLabel(id) {
    GetSystemSetting();
    top.layer.confirm('您确定要重新打印追溯标签吗？', function (index) {

        if (id.length === 0) {
            top.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        //else if (!GetSystemSetting()) {
        //    top.layer.msg('获取参数失败，请重试！', { icon: 0 });
        //}
        else {
            var systemSetting = window.localStorage.getItem("SystemSetting");
            var jsonSystemSetting = JSON.parse(systemSetting);
            var postData = { "id": id };
            var postUrl = "../tools/TraceabilityLabel.ashx?action=ReprintTraceabilityLabel";
            //发送AJAX请求
            var loadingindex;
            $.ajax({
                type: "post",
                url: postUrl,
                data: postData,
                dataType: "json",
                beforeSend: function () {
                    top.layer.close(index);
                    loadingindex = top.layer.load();
                },
                success: function (data, textStatus) {
                    if (data.status === 1) {
                        PrintTraceabilityLabels(data.data, jsonSystemSetting);
                    } else {
                        top.layer.open({
                            title: '错误信息',
                            content: data.message,
                            yes: function (index, layero) {
                                //do something
                                top.layer.close(index); //如果设定了yes回调，需进行手工关闭
                            }
                        });
                    }
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    top.layer.close(loadingindex);
                    //console.log(errorThrown);
                    //layer.msg('数据发送失败，错误信息：' + errorThrown, { icon: 2 });
                    top.layer.open({
                        title: '错误信息',
                        content: errorThrown,
                        yes: function (index, layero) {
                            //do something
                            top.layer.close(index); //如果设定了yes回调，需进行手工关闭
                        }
                    });
                },
                complete: function () {
                    top.layer.close(loadingindex);
                }
            });
        }
    });
};

function GetSystemSetting() {
    var postData = { "id": "" };
    var postUrl = "../tools/SystemSetting.ashx?action=GetSystemSetting";
    //发送AJAX请求
    $.ajax({
        type: "post",
        url: postUrl,
        data: postData,
        dataType: "json",
        success: function(data, textStatus) {
            if (data.status === 1) {
                //return data.data;
                window.localStorage.setItem("SystemSetting", JSON.stringify(data.data));
                return true;
            }
            return false;
        },
        error: function () {
            return false;
        }
    });
};