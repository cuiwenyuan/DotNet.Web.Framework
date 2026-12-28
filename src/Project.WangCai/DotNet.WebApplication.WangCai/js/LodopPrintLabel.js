//不能加 use strict
//'use strict';
function CreateItemLabel(serialNumber, lotNumber, itemCode, itemName, businessPartnerCode, manufacturerCode, quantity, weight, inventoryUnit, weightUnit, inboundDate) {
    // 新页
    LODOP.NEWPAGEA();

    //批次号
    LODOP.ADD_PRINT_TEXT("2mm", "0mm", "40mm", "4mm", "" + lotNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    //LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);

    // 右侧条码
    LODOP.ADD_PRINT_BARCODE("6mm", "5.3mm", "30mm", "12mm", "128Auto", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    // 右侧物品编码
    LODOP.ADD_PRINT_TEXT("20mm", "0mm", "40mm", "4mm", itemCode);
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 10);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    // 右侧物品名称
    if (itemName.length >= 6) {
        LODOP.ADD_PRINT_TEXT("25mm", "0mm", "40mm", "4mm", "" + itemName);
    } else {
        LODOP.ADD_PRINT_TEXT("25mm", "0mm", "40mm", "4mm", "" + itemName);
    }
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
};

function PrintItemLabels(jsonItems) {
    var LODOP = getLodop();
    // 整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "40mm", "30mm", "旺财软件_云进销存_批量打印物品标签");
    // 设置输出位置以纸张边缘为基点。
    //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
    // 设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    // 设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(0, "40mm", "30mm", "");
    //alert(strItems);
    $.each(jsonItems, function (i, item) {
        // 生成标签页
        CreateItemLabel(item.SerialNumber, item.LotNumber, item.ItemCode, item.ItemName, item.BusinessPartnerCode, item.ManufacturerCode, item.Quantity, item.Weight, item.InventoryUnit, item.WeightUnit, item.InboundDate);
    });
    // 打印
    LODOP.PREVIEW();

};

function BatchPrintItemLabel(id) {
    top.layer.confirm('您确定要批量打印标签吗？', function (index) {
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
        else {
            var postData = { "id": checkId };
            var postUrl = "../tools/ItemLabel.ashx?action=BatchPrintItemLabel";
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
                        PrintItemLabels(data.data);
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

function ReprintItemLabel(id) {
    top.layer.confirm('您确定要重新打印标签吗？', function (index) {

        if (id.length === 0) {
            top.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": id };
            var postUrl = "../tools/ItemLabel.ashx?action=ReprintItemLabel";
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
                        PrintItemLabels(data.data);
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