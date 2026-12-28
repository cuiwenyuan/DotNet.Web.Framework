//BaseOrganizationAjax操作
function BaseOrganizationAjax(action) {
    layer.confirm('您确定要继续吗？', function (index) {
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
            //console.log(checkId);
        });
        //获取本页的hfId
        if (checkId.length === 0 && $("#hfId").length > 0) {
            checkId = $("#hfId").val();
        }
        //获取本页的hfOrderId
        if (checkId.length === 0 && $("#hfOrderId").length > 0) {
            checkId = $("#hfOrderId").val();
        }
        if (checkId.length === 0) {
            layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": checkId };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseOrganization.ashx?action=" + action, true, false, true, true);
        }
    });
}

$(function () {
    $("#btnAdd").click(function () { add(); });   //新增
    $("#btnDelete").click(function () { BaseOrganizationAjax('Delete'); });   //删除
    $("#btnUndoDelete").click(function () { BaseOrganizationAjax('UndoDelete'); });   //撤销删除
    $("#btnEnable").click(function () { BaseOrganizationAjax('Enable'); });   //启用
    $("#btnDisable").click(function () { BaseOrganizationAjax('Disable'); });   //禁用
    $("#btnAudit").click(function () { BaseOrganizationAjax('Audit'); });   //审核
    $("#btnUndoAudit").click(function () { BaseOrganizationAjax('UndoAudit'); });   //撤销审核
    $("#btnCancel").click(function () { BaseOrganizationAjax('Cancel'); });   //取消
    $("#btnUndoCancel").click(function () { BaseOrganizationAjax('UndoCancel'); });   //撤销取消
    $("#btnLock").click(function () { BaseOrganizationAjax('Lock'); });   //锁定
    $("#btnUnlock").click(function () { BaseOrganizationAjax('Unlock'); });   //解锁
    $("#btnNew").click(function () { newOrganization(); });   //新增组织机构
});

function cancel(obj, id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
        if (id.length === 0) {
            parent.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": id };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseOrganization.ashx?action=Cancel", false, false, true, true, false, null, function () {
                //客户端删除
                $(obj).parents("tr").fadeTo("slow", 0.01, function () {//fade
                    $(this).slideUp("slow", function () {//slide up
                        $(this).remove();//then remove from the DOM
                    });
                });
                //$(obj).parents("tr").remove();
            });
        }
    });
}

function del(obj, id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
        if (id.length === 0) {
            parent.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": id };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseOrganization.ashx?action=Delete", false, false, true, true, false, null, function () {
                //客户端删除
                $(obj).parents("tr").fadeTo("slow", 0.01, function () {//fade
                    $(this).slideUp("slow", function () {//slide up
                        $(this).remove();//then remove from the DOM
                    });
                });
                //$(obj).parents("tr").remove();
            });
        }
    });
}

function add() {
    var dialogUrl = "../BaseOrganization/BaseOrganizationEdit.aspx?ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseOrganizationAdd',
        title: '新增',
        fixed: true,
        anim: 2,
        shade: 0.3,
        shadeClose: false,
        maxmin: false,
        //area: ['750px', '360px'],
        area: ['75%', '100%'],
        //offset: '5%',
        offset: 'r',
        //zIndex: 0, form-control is 2
        zIndex: 3,
        content: [dialogUrl],
        end: function () {
            //只刷新弹出层
            //$("#btnSearch").click();
            //刷新页面
            if (window.name.indexOf("tab-iframe") >= 0) {
                parent.window.frames[window.name].location.reload();
            } else {
                if (parent.window.frames["fraContent"] === undefined) {
                    parent.window.location.reload();
                } else {
                    parent.window.frames["fraContent"].location.reload();
                }
            }
        }
    });
}

function edit(id) {
    var dialogUrl = "../BaseOrganization/BaseOrganizationEdit.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseOrganizationEdit',
        title: '编辑',
        fixed: true,
        anim: 2,
        shade: 0.3,
        shadeClose: false,
        maxmin: false,
        //area: ['750px', '360px'],
        area: ['75%', '100%'],
        //offset: '5%',
        offset: 'r',
        //zIndex: 0, form-control is 2
        zIndex: 3,
        content: [dialogUrl],
        end: function () {
            //只刷新弹出层
            //$("#btnSearch").click();
            //刷新页面
            if (window.name.indexOf("tab-iframe") >= 0) {
                parent.window.frames[window.name].location.reload();
            } else {
                if (parent.window.frames["fraContent"] === undefined) {
                    parent.window.location.reload();
                } else {
                    parent.window.frames["fraContent"].location.reload();
                }
            }
        }
    });
}

function show(id) {
    var dialogUrl = "../BaseOrganization/BaseOrganizationShow.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseOrganizationShow',
        title: '详情',
        fixed: true,
        anim: 2,
        shade: 0.3,
        shadeClose: true,
        maxmin: false,
        //area: ['750px', '360px'],
        area: ['75%', '100%'],
        //offset: '5%',
        offset: 'r',
        //zIndex: 0, form-control is 2
        zIndex: 3,
        content: [dialogUrl],
        end: function () {

        }
    });
}

//新增组织机构
function newOrganization() {

    var url = "../BaseOrganization/BaseOrganizationEdit.aspx?ParentId=" + $("#ddlParentId").val();
    //弹窗
    var index = layer.open({
        id: 'newOrganization',
        type: 2,
        title: '新增组织机构',
        fix: true,
        anim: 2,
        shift: 0,
        shadeClose: false,
        maxmin: false,
        //area: ['770px', '480px'],
        //area: ['90%', '95%'],
        area: ['35%', '100%'],
        //offset: '5%',
        offset: 'r',
        //zIndex: 0, form-control is 2
        zIndex: 3,
        scrollbar: true,
        //content: [url, 'no'],//无滚动条
        content: url,
        end: function () {
            //只刷新弹出层
            //$("#btnSearch").click();
            //刷新页面
            if (window.name.indexOf("tab-iframe") >= 0) {
                parent.window.frames[window.name].location.reload();
            } else {
                if (parent.window.frames["fraContent"] == undefined) {
                    parent.window.location.reload();
                } else {
                    parent.window.frames["fraContent"].location.reload();
                }
            }
        }
    });
}
//修改组织机构
function editOrganization(id) {
    // 判断是否选择了组织机构
    if (id === '') {
        layer.alert("请先选择组织机构！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseOrganization/BaseOrganizationEdit.aspx?Id=" + id;
        //弹窗
        var index = layer.open({
            id: 'editOrganization',
            type: 2,
            title: '修改组织机构',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['35%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
                //只刷新弹出层
                //$("#btnSearch").click();
                //刷新页面
                if (window.name.indexOf("tab-iframe") >= 0) {
                    parent.window.frames[window.name].location.reload();
                } else {
                    if (parent.window.frames["fraContent"] == undefined) {
                        parent.window.location.reload();
                    } else {
                        parent.window.frames["fraContent"].location.reload();
                    }
                }
            }
        });
    }
}

//OrganizationSort操作
function OrganizationSort(action, id, parentId) {

    // 判断是否选择了组织机构
    if (id === '') {
        layer.alert("请先选择组织机构！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var postData = { "id": id, "parentId": parentId };
        //发送AJAX请求
        postAjaxUrl(0, postData, "../tools/BaseOrganization.ashx?action=" + action, true, false, true, true);
    }
}