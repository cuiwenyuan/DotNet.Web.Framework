//241mm宽度的中间区域为215mm
function PrintAdjustOrder() {
    var LODOP = getLodop();
    //初始化
    //整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "215mm", "", "旺财软件_云进销存_打印调整单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(3, "215mm", "140mm", "CreateCustomPage");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印调整单.立即打印");
    LODOP.PREVIEW();

};
function PrintTransferOrder() {
    var LODOP = getLodop();
    //初始化
    //整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "215mm", "", "旺财软件_云进销存_打印调拨单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(3, "215mm", "140mm", "CreateCustomPage");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印调拨单.立即打印");
    LODOP.PREVIEW();

};


function PrintInboundOrder() {
    var LODOP = getLodop();
    //初始化
    //整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "215mm", "", "旺财软件_云进销存_打印入库单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(3, "215mm", "140mm", "CreateCustomPage");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印入库单.立即打印");
    LODOP.PREVIEW();

};

function PrintReturnInboundOrder() {
    var LODOP = getLodop();
    //初始化
    //整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "215mm", "", "旺财软件_云进销存_打印采退单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(3, "215mm", "140mm", "CreateCustomPage");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印采退单.立即打印");
    LODOP.PREVIEW();

};

function PrintOutboundOrder() {
    var LODOP = getLodop();
    //初始化
    //整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "215mm", "", "旺财软件_云进销存_打印出库单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(3, "215mm", "140mm", "CreateCustomPage");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印出库单.立即打印");
    LODOP.PREVIEW();

};
//打印销售单
function PrintOutboundOrderSales() {
    var LODOP = getLodop();
    //初始化
    //整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "215mm", "", "旺财软件_云进销存_打印销售单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE("0", "218mm", "140mm", "PrintOutboundOrderSales");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    strStyleCss += "<link href='../../../Style/print/printlodop.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //LODOP.ADD_PRINT_HTM("8mm", "9mm", "208mm", "130mm", "URL:" + document.URL);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印出库销售单.立即打印");
    LODOP.PREVIEW();
};

//打印销售单
function PrintSalesOrder() {
    var LODOP = getLodop();
    //初始化
    //整体往上偏移1的话用-1mm,往右偏移3mm
    LODOP.PRINT_INITA("0mm", "0mm", "215mm", "", "旺财软件_云进销存_打印销售单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(3, "215mm", "140mm", "CreateCustomPage");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    strStyleCss += "<link href='../../../Style/print/printlodop.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印销售单.立即打印");
    LODOP.PREVIEW();
};

//打印采购单
function PrintPurchaseOrder() {
    var LODOP = getLodop();
    //初始化
    LODOP.PRINT_INIT("打印采购单");
    //设置输出位置以纸张边缘为基点。
    LODOP.SET_PRINT_MODE("POS_BASEON_PAPER", false);
    //设置打印完毕是否自动关闭预览窗口
    LODOP.SET_PRINT_MODE("AUTO_CLOSE_PREWINDOW", true);
    //设定纸张大小
    LODOP.SET_PRINT_PAGESIZE(3, "215mm", "140mm", "CreateCustomPage");
    //获取样式和内容
    var strStyleCss = "<link href='../../../Style/print/print.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    strStyleCss += "<link href='../../../Style/print/printlodop.css?" + Math.random() + "' type='text/css' rel='stylesheet' />";
    var strFormHtml = strStyleCss + "<body>" + document.getElementById("reportDiv").innerHTML + "</body>";
    //添加内容
    LODOP.ADD_PRINT_HTM("5mm", "12mm", "RightMargin: 12mm", "BottomMargin:5mm", strFormHtml);
    //矢量快照方式
    //LODOP.ADD_PRINT_HTML("8mm", "9mm", "208mm", "130mm", strFormHtml);
    //打印URL方式
    //var url = document.URL;
    //console.log(url);
    //LODOP.ADD_PRINT_URL("10mm", "9mm", "208mm", "130mm", url);
    //打印预览
    LODOP.SET_PREVIEW_WINDOW(0, 0, 0, 800, 600, "打印采购单.立即打印");
    LODOP.PREVIEW();
};