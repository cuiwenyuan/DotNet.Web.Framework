$(function () {
    //gvList后台控制，前台不需要了
    //$("#gvList tr:first").wrap("<thead></thead>");
    //$("#gvList thead").insertBefore("#gvList tbody");
    //居左
    $("#gvList thead th").addClass("text-left");
    //排序链接文字
    //$("#gvList thead th").addClass("gridview-header");
    //搜索enter事件
    $('#txtSearch').bind('keypress', function (event) {
        if (event.keyCode === "13" || event.keyCode === "32") {
            $('#btnSearch').click();
        }
    });
    //固定gvList表头
    $('#gvList').stickyTableHeaders({ cacheHeaderHeight: true });
    //固定ttModule表头
    $('#ttModule').stickyTableHeaders({ cacheHeaderHeight: true });
    //固定ttOrganization表头
    $('#ttOrganization').stickyTableHeaders({ cacheHeaderHeight: true });
});
