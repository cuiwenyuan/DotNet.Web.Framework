//不能加 use strict
//'use strict';
// 竖的条码在最左边,2017年7月新版
function CreateItemLabelCertificateNo(serialNumber, certificateNo, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate) {
    // 新页
    LODOP.NEWPAGEA();

    // 左侧竖物品编码
    LODOP.ADD_PRINT_TEXT("26.71mm", "0.17mm", "21.3mm", "4mm", "" + itemCode + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    if (itemCode.length <= 9) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    }
    else if (itemCode.length > 9 && itemCode.length <= 13) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    }
    else {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    }
    //1左2中
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);

    // 左侧竖条码
    LODOP.ADD_PRINT_BARCODE("5.82mm", "4.05mm", "4.89mm", "27.04mm", "128Auto", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    LODOP.SET_PRINT_STYLEA(0, "ShowBarText", 0);
    LODOP.SET_PRINT_STYLEA(0, "Vorient", 1);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);
    ////左侧竖条码对应文字
    //LODOP.ADD_PRINT_TEXT("23.8mm", "9.26mm", "15.24mm", "4mm", "" + serialNumber + "");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    //LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    ////1左2中
    //LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    //LODOP.SET_PRINT_STYLEA(0, "Vorient", 3);
    //LODOP.SET_PRINT_STYLEA(0, "Angle", 90);
    //左侧竖条码下方文字
    LODOP.ADD_PRINT_TEXT("29.1mm", "9mm", "34.45mm", "4mm", "检验码：" + certificateNo + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    //1左2中
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 1);
    LODOP.SET_PRINT_STYLEA(0, "Vorient", 3);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);
    //左侧条码下方第2行网址
    LODOP.ADD_PRINT_TEXT("27.78mm", "11.27mm", "26.09mm", "4mm", "http://nggc.simt.com.cn");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 5);
    //1左2中
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 1);
    LODOP.SET_PRINT_STYLEA(0, "Vorient", 3);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);

    //左侧竖检验依据
    //LODOP.ADD_PRINT_TEXT("5.98mm", "17.99mm", "22.99mm", "4mm", "http://nggc.simt.com.cn");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    //LODOP.SET_PRINT_STYLEA(0, "FontSize", 4);
    ////LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    //LODOP.SET_PRINT_STYLEA(0, "Alignment", 1);
    //LODOP.SET_PRINT_STYLEA(0, "Vorient", 1);
    //LODOP.SET_PRINT_STYLEA(0, "Angle", 270);

    if (inventoryUnit === "克" || inventoryUnit === "g" || inventoryUnit === "G") {
        // 左侧竖净重
        //LODOP.ADD_PRINT_TEXT("2mm", "22mm", "23mm", "4mm", "净重：" + weight + "克");
        LODOP.ADD_PRINT_TEXT("2mm", "22.88mm", "23mm", "4mm", "总质量：" + weight + "g");
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        if (weight.length > 5) {
            LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
        } else {
            LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        }
        //LODOP.SET_PRINT_STYLEA(0, "Bold", 0);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 1);
        LODOP.SET_PRINT_STYLEA(0, "Angle", 270);
    }

    //左侧竖物品成色
    //LODOP.ADD_PRINT_TEXT("2mm", "25mm", "23mm", "4mm", "" + categoryName + "");
    LODOP.ADD_PRINT_TEXT("2mm", "26.5mm", "23mm", "4mm", "" + categoryName + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7.5);
    //LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 1);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 270);


    // 左侧竖品牌
    //LODOP.ADD_PRINT_TEXT("2mm", "28mm", "21mm", "4mm", "ROYAL COLOR");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    //LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    //LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    //LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    //LODOP.SET_PRINT_STYLEA(0, "Angle", 270);

    // 右侧入库日期
    LODOP.ADD_PRINT_TEXT("1.5mm", "36.4mm", "19mm", "4mm", "" + inboundDate + "");
    //    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 1);

    // 右侧条码
    LODOP.ADD_PRINT_BARCODE("5.5mm", "37mm", "27mm", "6mm", "128Auto", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    // 右侧物品编码
    LODOP.ADD_PRINT_TEXT("18mm", "33mm", "40mm", "4mm", itemCode + " @ " + locationCode);
    //    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    // 右侧物品名称
    if (manufacturerCode.length >= 6) {
        LODOP.ADD_PRINT_TEXT("22mm", "33mm", "40mm", "4mm", "" + itemName + "(" + businessPartnerCode + ")");
    } else {
        LODOP.ADD_PRINT_TEXT("22mm", "33mm", "40mm", "4mm", "" + itemName + "(" + businessPartnerCode + "/" + manufacturerCode + ")");
    }
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);

    if (inventoryUnit === "克" || inventoryUnit === "g" || inventoryUnit === "G") {
        // 右侧净重+成色
        LODOP.ADD_PRINT_TEXT("25mm", "33mm", "40mm", "4mm", "净重：" + weight + "克 " + categoryName);
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    }
    else {
        // 右侧成色
        LODOP.ADD_PRINT_TEXT("25mm", "33mm", "40mm", "4mm", categoryName);
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    }
    //QRCode
    //LODOP.ADD_PRINT_BARCODE(73, 74, 34, 61, "QRCode", "http://www.simt.com.cn/simtcx/simtcx/zs/gjs/gjs_result.jsp?strZsbh=" + certificateNo);
    //LODOP.SET_PRINT_STYLEA(0, "QRCodeErrorLevel", "M");
    LODOP.ADD_PRINT_BARCODE(76, 74, 34, 61, "QRCode", "http://i.royalcolor.cn/q.aspx?c=" + certificateNo);
    LODOP.SET_PRINT_STYLEA(0, "QRCodeErrorLevel", "L");
    LODOP.SET_PRINT_STYLEA(0, "DataCharset", "UTF-8");
};
// 竖的条码在最左边,2017年5月新版
function CreateItemLabel(serialNumber, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate) {
    // 新页
    LODOP.NEWPAGEA();

    // 左侧竖物品编码
    LODOP.ADD_PRINT_TEXT("23.71mm", "0.37mm", "21.3mm", "4mm", "" + itemCode + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    if (itemCode.length <= 9) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    }
    else if (itemCode.length > 9 && itemCode.length <= 13) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    }
    else {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    }
    //1左2中
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);

    // 左侧竖条码
    LODOP.ADD_PRINT_BARCODE("5.03mm", "4.55mm", "4.89mm", "21.03mm", "128Auto", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    LODOP.SET_PRINT_STYLEA(0, "ShowBarText", 0);
    LODOP.SET_PRINT_STYLEA(0, "Vorient", 1);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);
    //左侧竖条码对应文字
    LODOP.ADD_PRINT_TEXT("20.8mm", "9.26mm", "15.24mm", "4mm", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    //1左2中
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    LODOP.SET_PRINT_STYLEA(0, "Vorient", 3);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);

    //左侧竖检验依据
    LODOP.ADD_PRINT_TEXT("5.98mm", "17.99mm", "22.99mm", "4mm", "检验依据：GB11887 GB/T18043");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 4);
    //LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    LODOP.SET_PRINT_STYLEA(0, "Vorient", 1);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 270);

    if (inventoryUnit === "克" || inventoryUnit === "g" || inventoryUnit === "G") {
        // 左侧竖净重
        //LODOP.ADD_PRINT_TEXT("2mm", "22mm", "23mm", "4mm", "净重：" + weight + "克");
        LODOP.ADD_PRINT_TEXT("2mm", "22.5mm", "23mm", "4mm", "总质量：" + weight + "g");
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        if (weight.length > 5) {
            LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        } else {
            LODOP.SET_PRINT_STYLEA(0, "FontSize", 7.5);
        }
        //LODOP.SET_PRINT_STYLEA(0, "Bold", 0);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
        LODOP.SET_PRINT_STYLEA(0, "Angle", 270);
    }

    //左侧竖物品成色
    //LODOP.ADD_PRINT_TEXT("2mm", "25mm", "23mm", "4mm", "" + categoryName + "");
    LODOP.ADD_PRINT_TEXT("2mm", "26mm", "23mm", "4mm", "" + categoryName + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7.5);
    //LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 270);
    

    // 左侧竖品牌
    //LODOP.ADD_PRINT_TEXT("2mm", "28mm", "21mm", "4mm", "ROYAL COLOR");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    //LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    //LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    //LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    //LODOP.SET_PRINT_STYLEA(0, "Angle", 270);

    // 右侧入库日期
    LODOP.ADD_PRINT_TEXT("1.5mm", "31mm", "15mm", "4mm", "" + inboundDate + "");
    //    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);

    // 右侧条码
    LODOP.ADD_PRINT_BARCODE("4.5mm", "37mm", "27mm", "6mm", "128Auto", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    // 右侧物品编码
    LODOP.ADD_PRINT_TEXT("15mm", "33mm", "40mm", "4mm", itemCode + " @ " + locationCode);
    //    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    // 右侧物品名称
    if (manufacturerCode.length >= 6) {
        LODOP.ADD_PRINT_TEXT("19mm","33mm","40mm","4mm","" + itemName + "(" + businessPartnerCode + ")");
    } else {
        LODOP.ADD_PRINT_TEXT("19mm","33mm","40mm","4mm","" + itemName + "(" + businessPartnerCode + "/" + manufacturerCode + ")");
    }
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);

    if (inventoryUnit === "克" || inventoryUnit === "g" || inventoryUnit === "G") {
        // 右侧净重+成色
        LODOP.ADD_PRINT_TEXT("22mm", "33mm", "40mm", "4mm", "净重：" + weight + "克 " + categoryName);
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    }
    else {
        // 右侧成色
        LODOP.ADD_PRINT_TEXT("22mm", "33mm", "40mm", "4mm", categoryName);
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    }
};
// 竖的条码在最左边，银色的旧版
function CreateItemLabelSilver(serialNumber, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate) {
    // 新页
    LODOP.NEWPAGEA();
    // 左侧竖条码
    LODOP.ADD_PRINT_BARCODE("3mm", "2mm", "7mm", "20mm", "128Auto", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);
    // 左侧竖物品编码
    LODOP.ADD_PRINT_TEXT("23.5mm", "9mm", "19mm", "4mm", "" + itemCode + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    if (itemCode.length <= 9) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    }
    else if (itemCode.length > 9 && itemCode.length <= 13) {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    }
    else {
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 5);
    }
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    //1左2中
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 90);

    if (inventoryUnit === "克" || inventoryUnit === "g" || inventoryUnit === "G") {
        // 左侧竖净重
        //LODOP.ADD_PRINT_TEXT("2mm", "22mm", "23mm", "4mm", "净重：" + weight + "克");
        LODOP.ADD_PRINT_TEXT("2mm", "24mm", "23mm", "4mm", "净重：" + weight + "克");
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
        LODOP.SET_PRINT_STYLEA(0, "Angle", 270);
    }

    // 左侧竖物品成色
    //LODOP.ADD_PRINT_TEXT("2mm", "25mm", "23mm", "4mm", "" + categoryName + "");
    LODOP.ADD_PRINT_TEXT("2mm", "27mm", "23mm", "4mm", "" + categoryName + "");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    LODOP.SET_PRINT_STYLEA(0, "Angle", 270);

    // 左侧竖品牌
    //LODOP.ADD_PRINT_TEXT("2mm", "28mm", "21mm", "4mm", "ROYAL COLOR");
    //LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    //LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    //LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    //LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    //LODOP.SET_PRINT_STYLEA(0, "Angle", 270);

    // 右侧入库日期
    LODOP.ADD_PRINT_TEXT("1.5mm", "31mm", "15mm", "4mm", "" + inboundDate + "");
    //    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);

    // 右侧条码
    LODOP.ADD_PRINT_BARCODE("4.5mm", "37mm", "27mm", "6mm", "128Auto", "" + serialNumber + "");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 6);
    // 右侧物品编码
    LODOP.ADD_PRINT_TEXT("15mm", "33mm", "40mm", "4mm", itemCode + "库位" + locationCode);
    //    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "Arial");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 8);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    // 右侧物品名称
    LODOP.ADD_PRINT_TEXT("19mm", "33mm", "40mm", "4mm", "" + itemName + "(" + manufacturerCode + "/" + manufacturerCode + ")");
    LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
    LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
    LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
    LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);

    if (inventoryUnit === "克" || inventoryUnit === "g" || inventoryUnit === "G") {
        // 右侧净重+成色
        LODOP.ADD_PRINT_TEXT("22mm", "33mm", "40mm", "4mm", "净重：" + weight + "克 " + categoryName);
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    }
    else {
        // 右侧成色
        LODOP.ADD_PRINT_TEXT("22mm", "33mm", "40mm", "4mm", categoryName);
        LODOP.SET_PRINT_STYLEA(0, "FontName", "微软雅黑");
        LODOP.SET_PRINT_STYLEA(0, "FontSize", 7);
        LODOP.SET_PRINT_STYLEA(0, "Bold", 1);
        LODOP.SET_PRINT_STYLEA(0, "Alignment", 2);
    }
};

function PrintItemLabel(serialNumber, certificateNo, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate) {
    top.layer.open({
        content: '您要打印哪个版本的标签？',
        btn: ['新版', '新版无证书', '旧版(银色)'], //按钮
        yes: function (index, layero) {
            top.layer.close(index);
            var LODOP = getLodop();
            // 整体往上偏移1的话用-1mm,往右偏移3mm
            LODOP.PRINT_INITA("1mm", "1mm", "80mm", "35mm", "打印物品标签");
            // 设置输出位置以纸张边缘为基点。
            //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
            // 设置打印完毕是否自动关闭预览窗口
            LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
            // 设定纸张大小
            LODOP.SET_PRINT_PAGESIZE(0, "76mm", "31mm", "");
            // 生成标签页
            CreateItemLabelCertificateNo(serialNumber,
                certificateNo,
                itemCode,
                itemName,
                categoryName,
                businessPartnerCode,
                manufacturerCode,
                locationCode,
                weight,
                inventoryUnit,
                inboundDate);
            //LODOP.PRINT();
            //LODOP.PRINTA();
            //    if (!LODOP.PRINTA()) {
            //        alert("放弃打印！");
            //    }
            LODOP.PRINT_DESIGN();
            //LODOP.PREVIEW();
        },
        btn2: function (index, layero) {
            top.layer.close(index);
            var LODOP = getLodop();
            // 整体往上偏移1的话用-1mm,往右偏移3mm
            LODOP.PRINT_INITA("1mm", "1mm", "80mm", "29mm", "打印物品标签");
            // 设置输出位置以纸张边缘为基点。
            //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
            // 设置打印完毕是否自动关闭预览窗口
            LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
            // 设定纸张大小
            LODOP.SET_PRINT_PAGESIZE(0, "76mm", "25mm", "");
            // 生成标签页
            CreateItemLabel(serialNumber,
                itemCode,
                itemName,
                categoryName,
                businessPartnerCode,
                manufacturerCode,
                locationCode,
                weight,
                inventoryUnit,
                inboundDate);
            //LODOP.PRINT();
            //LODOP.PRINTA();
            //    if (!LODOP.PRINTA()) {
            //        alert("放弃打印！");
            //    }
            //LODOP.PRINT_DESIGN();
            LODOP.PREVIEW();
        },
        btn3: function (index, layero) {
            var LODOP = getLodop();
            // 整体往上偏移1的话用-1mm,往右偏移3mm
            LODOP.PRINT_INITA("1mm", "1mm", "80mm", "29mm", "打印物品标签");
            // 设置输出位置以纸张边缘为基点。
            //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
            // 设置打印完毕是否自动关闭预览窗口
            LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
            // 设定纸张大小
            LODOP.SET_PRINT_PAGESIZE(0, "76mm", "25mm", "");
            // 生成标签页
            CreateItemLabelSilver(serialNumber,
                itemCode,
                itemName,
                categoryName,
                businessPartnerCode,
                manufacturerCode,
                locationCode,
                weight,
                inventoryUnit,
                inboundDate);
            //LODOP.PRINT();
            //LODOP.PRINTA();
            //    if (!LODOP.PRINTA()) {
            //        alert("放弃打印！");
            //    }
            //LODOP.PRINT_DESIGN();
            LODOP.PREVIEW();
        }
    });
};

function PrintItemLabelsCertificateNo(strItems) {
    var LODOP = getLodop();
    // 整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("1mm", "1mm", "80mm", "35mm", "批量打印物品标签");
    // 设置输出位置以纸张边缘为基点。
    //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
    // 设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    // 设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(0, "76mm", "31mm", "");
    //alert(strItems);
    var i;
    var arrfields;
    var serialNumber, certificateNo, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate;
    // @分隔符
    var arrItems = strItems.split("@");
    for (i = 0; i <= arrItems.length - 1; i++) {
        // |分隔符
        arrfields = arrItems[i].split("|");
        serialNumber = arrfields[0];
        certificateNo = arrfields[1];
        itemCode = arrfields[2];
        itemName = arrfields[3];
        categoryName = arrfields[4];
        businessPartnerCode = arrfields[5];
        manufacturerCode = arrfields[6];
        locationCode = arrfields[7];
        weight = arrfields[8];
        inventoryUnit = arrfields[9];
        inboundDate = arrfields[10];
        // 生成标签页
        CreateItemLabelCertificateNo(serialNumber, certificateNo, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate);
    }
    // 打印
    LODOP.PREVIEW();

};

function PrintItemLabels(strItems) {
    var LODOP = getLodop();
    // 整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("1mm", "1mm", "80mm", "29mm", "批量打印物品标签");
    // 设置输出位置以纸张边缘为基点。
    //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
    // 设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    // 设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(0, "76mm", "25mm", "");
    //alert(strItems);
    var i;
    var arrfields;
    var serialNumber, certificateNo, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate;
    // @分隔符
    var arrItems = strItems.split("@");
    for (i = 0; i <= arrItems.length - 1; i++) {
        // |分隔符
        arrfields = arrItems[i].split("|");
        serialNumber = arrfields[0];
        certificateNo = arrfields[1];
        itemCode = arrfields[2];
        itemName = arrfields[3];
        categoryName = arrfields[4];
        businessPartnerCode = arrfields[5];
        manufacturerCode = arrfields[6];
        locationCode = arrfields[7];
        weight = arrfields[8];
        inventoryUnit = arrfields[9];
        inboundDate = arrfields[10];
        // 生成标签页
        CreateItemLabel(serialNumber, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate);
    }
    // 打印
    LODOP.PREVIEW();

};

function PrintItemLabelsSilver(strItems) {
    var LODOP = getLodop();
    // 整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("1mm", "1mm", "80mm", "29mm", "批量打印物品标签");
    // 设置输出位置以纸张边缘为基点。
    //LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", true);
    // 设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    // 设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(0, "76mm", "25mm", "");
    //alert(strItems);
    var i;
    var arrfields;
    var serialNumber, certificateNo, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate;
    // @分隔符
    var arrItems = strItems.split("@");
    for (i = 0; i <= arrItems.length - 1; i++) {
        // |分隔符
        arrfields = arrItems[i].split("|");
        serialNumber = arrfields[0];
        certificateNo = arrfields[1];
        itemCode = arrfields[2];
        itemName = arrfields[3];
        categoryName = arrfields[4];
        businessPartnerCode = arrfields[5];
        manufacturerCode = arrfields[6];
        locationCode = arrfields[7];
        weight = arrfields[8];
        inventoryUnit = arrfields[9];
        inboundDate = arrfields[10];
        // 生成标签页
        CreateItemLabelSilver(serialNumber, itemCode, itemName, categoryName, businessPartnerCode, manufacturerCode, locationCode, weight, inventoryUnit, inboundDate);
    }
    // 打印
    LODOP.PREVIEW();

};

function BatchPrintItemLabel() {
    top.layer.confirm('您确定要批量打印标签吗？', function (index) {
        //var postData = { "id": 1 };
        var checkId = "";
        var i = 0;
        //以chkSelected结尾
        $('input[name$="chkSelected"]:checked').each(function () {
            if (i > 0) {
                checkId += "," + $(this).parent().find('input[name="hfCheckId"]').val();
            }
            else {
                checkId += $(this).parent().find('input[name="hfCheckId"]').val();
            }
            i++;
            //console.log(checkedid);
        });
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
                    top.layer.close(loadingindex);
                    if (data.status === 1) {
                        top.layer.open({
                            content: '您要打印哪个版本的标签？',
                            btn: ['新版', '新版无证书', '旧版(银色)'], //按钮
                            yes: function (index, layero) {
                                top.layer.close(index);
                                PrintItemLabelsCertificateNo(data.data);
                            },
                            btn2: function (index, layero) {
                                top.layer.close(index);
                                PrintItemLabels(data.data);
                            },
                            btn3: function(index, layero) {
                                PrintItemLabelsSilver(data.data);
                            }
                        });
                    } else {
                        top.layer.open({
                            title: '错误信息',
                            content: data.msg,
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