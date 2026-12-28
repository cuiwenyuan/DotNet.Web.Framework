//BaseUserOrganizationAjax操作
function BaseUserOrganizationAjax(action) {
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
            var postData = { "id": checkId, "userId": $("#hfUserId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUserOrganization.ashx?action=" + action, true, false, true, true);
        }
    });
}

$(function () {
    $("#btnAdd").click(function () { add(); });   //新增
    $("#btnDelete").click(function () { BaseUserOrganizationAjax('Delete'); });   //删除
    $("#btnUndoDelete").click(function () { BaseUserOrganizationAjax('UndoDelete'); });   //撤销删除
    $("#btnEnable").click(function () { BaseUserOrganizationAjax('Enable'); });   //启用
    $("#btnDisable").click(function () { BaseUserOrganizationAjax('Disable'); });   //禁用
    $("#btnAudit").click(function () { BaseUserOrganizationAjax('Audit'); });   //审核
    $("#btnUndoAudit").click(function () { BaseUserOrganizationAjax('UndoAudit'); });   //撤销审核
    $("#btnCancel").click(function () { BaseUserOrganizationAjax('Cancel'); });   //取消
    $("#btnUndoCancel").click(function () { BaseUserOrganizationAjax('UndoCancel'); });   //撤销取消
});

function cancel(obj, id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
        if (id.length === 0) {
            parent.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": id };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUserOrganization.ashx?action=Cancel", false, false, true, true, false, null, function () {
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
            postAjaxUrl(index, postData, "../tools/BaseUserOrganization.ashx?action=Delete", false, false, true, true, false, null, function () {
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
    var dialogUrl = "../BaseUserOrganization/BaseUserOrganizationEdit.aspx?UserId=" + $("#hfUserId").val() + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseUserOrganizationAdd',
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
            $("#btnSearch").click();
            //刷新页面
            //if (window.name.indexOf("tab-iframe") >= 0) {
            //    parent.window.frames[window.name].location.reload();
            //} else {
            //    if (parent.window.frames["fraContent"] === undefined) {
            //        parent.window.location.reload();
            //    } else {
            //        parent.window.frames["fraContent"].location.reload();
            //    }
            //}
        }
    });
}

function edit(id) {
    var dialogUrl = "../BaseUserOrganization/BaseUserOrganizationEdit.aspx?UserId=" + $("#hfUserId").val() + "&Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseUserOrganizationEdit',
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
            $("#btnSearch").click();
            //刷新页面
            //if (window.name.indexOf("tab-iframe") >= 0) {
            //    parent.window.frames[window.name].location.reload();
            //} else {
            //    if (parent.window.frames["fraContent"] === undefined) {
            //        parent.window.location.reload();
            //    } else {
            //        parent.window.frames["fraContent"].location.reload();
            //    }
            //}
        }
    });
}

function show(id) {
    var dialogUrl = "../BaseUserOrganization/BaseUserOrganizationShow.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseUserOrganizationShow',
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
