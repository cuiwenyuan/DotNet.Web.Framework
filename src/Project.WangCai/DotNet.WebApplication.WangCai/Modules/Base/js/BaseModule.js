//BaseModuleAjax操作
function BaseModuleAjax(action) {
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
            //var postData = { "id": checkId };
            var postData = { "id": checkId, "systemCode": $("#ddlSystemCode").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseModule.ashx?action=" + action, true, false, true, true);
        }
    });
}

$(function () {
    $("#btnAdd").click(function () { add(); });   //新增
    $("#btnDelete").click(function () { BaseModuleAjax('Delete'); });   //删除
    $("#btnUndoDelete").click(function () { BaseModuleAjax('UndoDelete'); });   //撤销删除
    $("#btnEnable").click(function () { BaseModuleAjax('Enable'); });   //启用
    $("#btnDisable").click(function () { BaseModuleAjax('Disable'); });   //禁用
    $("#btnAudit").click(function () { BaseModuleAjax('Audit'); });   //审核
    $("#btnUndoAudit").click(function () { BaseModuleAjax('UndoAudit'); });   //撤销审核
    $("#btnCancel").click(function () { BaseModuleAjax('Cancel'); });   //取消
    $("#btnUndoCancel").click(function () { BaseModuleAjax('UndoCancel'); });   //撤销取消
    $("#btnLock").click(function () { BaseModuleAjax('Lock'); });   //锁定
    $("#btnUnlock").click(function () { BaseModuleAjax('Unlock'); });   //解锁
    $("#btnNew").click(function () { newModule(1); });   //新增模块菜单
    $("#btnNewAction").click(function () { newModule(0); });   //新增操作
    $("#btnBatch").click(function () { batchModule(); });   //批量新增操作
    $("#btnOpenAddUser").click(function () { openModuleUserAdd($("#hfId").val()); });   //打开添加用户弹窗
    $("#btnAddUser").click(function () { addUser(); });   //添加用户
    $("#btnRemoveUser").click(function () { removeUser(); });   //移除用户
    $("#btnOpenAddRole").click(function () { openModuleRoleAdd($("#hfId").val()); });   //打开添加角色弹窗
    $("#btnAddRole").click(function () { addRole(); });   //移除角色
    $("#btnRemoveRole").click(function () { removeRole(); });   //移除角色
});

function cancel(obj, id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
        if (id.length === 0) {
            parent.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": id };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseModule.ashx?action=Cancel", false, false, true, true, false, null, function () {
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
            postAjaxUrl(index, postData, "../tools/BaseModule.ashx?action=Delete", false, false, true, true, false, null, function () {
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
    var dialogUrl = "../BaseModule/BaseModuleEdit.aspx?ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseModuleAdd',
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
    var dialogUrl = "../BaseModule/BaseModuleEdit.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseModuleEdit',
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
    var dialogUrl = "../BaseModule/BaseModuleShow.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseModuleShow',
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

//批量新增操作
function batchModule() {

    var url = "../BaseModule/BaseModuleBatchEdit.aspx?SystemCode=" + $("#ddlSystemCode").val() + "&ParentId=" + $("#ddlParentId").val();
    //弹窗
    var index = layer.open({
        id: 'batchModule',
        type: 2,
        title: '批量新增操作',
        fix: true,
        anim: 2,
        shift: 0,
        shadeClose: false,
        maxmin: false,
        //area: ['770px', '480px'],
        //area: ['90%', '95%'],
        area: ['60%', '100%'],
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

//新增模块菜单
function newModule(isMenu) {

    var url = "../BaseModule/BaseModuleEdit.aspx?SystemCode=" + $("#ddlSystemCode").val() + "&ParentId=" + $("#ddlParentId").val() + "&IsMenu=" + isMenu;
    //弹窗
    var index = layer.open({
        id: 'newModule',
        type: 2,
        title: '新增模块菜单/操作',
        fix: true,
        anim: 2,
        shift: 0,
        shadeClose: false,
        maxmin: false,
        //area: ['770px', '480px'],
        //area: ['90%', '95%'],
        area: ['60%', '100%'],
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

//修改模块菜单信息
function editModule(id) {
    // 判断是否选择了模块菜单
    if (id === '') {
        layer.alert("请先选择模块菜单！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseModule/BaseModuleEdit.aspx?Id=" + id + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'editModule',
            type: 2,
            title: '修改模块菜单',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['60%', '100%'],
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
//模块菜单用户管理弹窗
function openModuleUserAdmin(id) {
    // 判断是否选择了模块菜单
    if (id === '') {
        layer.alert("请先选择模块菜单！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseModule/BaseModuleUserAdmin.aspx?Id=" + id + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openModuleUserAdmin',
            type: 2,
            title: '模块菜单用户',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['60%', '100%'],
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
//模块菜单用户管理弹窗
function openModuleUserAdd(id) {
    // 判断是否选择了模块菜单
    if (id === '') {
        layer.alert("请先选择模块菜单！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseModule/BaseModuleUserAdd.aspx?Id=" + id + "&SystemCode=" + $("#hfSystemCode").val();
        //弹窗
        var index = parent.layer.open({
            id: 'openModuleUserAdd',
            type: 2,
            title: '添加模块菜单用户',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '90%'],
            //offset: [ //为了演示，随机坐标
            //Math.random() * ($(window).height() - 300)
            //, Math.random() * ($(window).width() - 390)
            //],
            area: ['60%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
                //只刷新弹出层
                $("#btnSearch").click();
                //刷新页面
                //if (window.name.indexOf("tab-iframe") >= 0) {
                //    parent.window.frames[window.name].location.reload();
                //} else {
                //    if (parent.window.frames["fraContent"] == undefined) {
                //        parent.window.location.reload();
                //    } else {
                //        parent.window.frames["fraContent"].location.reload();
                //    }
                //}
            }
        });
    }
}
//添加用户
function addUser(id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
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
        if (checkId.length === 0) {
            layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            //var postData = { "id": checkId };
            var postData = { "UserId": checkId, "systemCode": $("#hfSystemCode").val(), "ModuleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseModule.ashx?action=AddUser", true, false, true, true, false);
            //这里如何去只刷新弹出层？
        }
    });
}
//移除用户
function removeUser(id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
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
        if (checkId.length === 0) {
            layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            //var postData = { "id": checkId };
            var postData = { "UserId": checkId, "systemCode": $("#hfSystemCode").val(), "ModuleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseModule.ashx?action=RemoveUser", true, false, true, true, false);
        }
    });
}

//模块菜单角色管理弹窗
function openModuleRoleAdmin(id) {
    // 判断是否选择了模块菜单
    if (id === '') {
        layer.alert("请先选择模块菜单！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseModule/BaseModuleRoleAdmin.aspx?Id=" + id + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openModuleRoleAdmin',
            type: 2,
            title: '模块菜单角色',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['60%', '100%'],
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
//模块菜单成员管理弹窗
function openModuleRoleAdd(id) {
    // 判断是否选择了模块菜单
    if (id === '') {
        layer.alert("请先选择模块菜单！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseModule/BaseModuleRoleAdd.aspx?Id=" + id + "&SystemCode=" + $("#hfSystemCode").val();
        //弹窗
        var index = parent.layer.open({
            id: 'openModuleRoleAdd',
            type: 2,
            title: '添加模块菜单角色',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '90%'],
            //offset: [ //为了演示，随机坐标
            //Math.random() * ($(window).height() - 300)
            //, Math.random() * ($(window).width() - 390)
            //],
            area: ['60%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
                //只刷新弹出层
                $("#btnSearch").click();
                //刷新页面
                //if (window.name.indexOf("tab-iframe") >= 0) {
                //    parent.window.frames[window.name].location.reload();
                //} else {
                //    if (parent.window.frames["fraContent"] == undefined) {
                //        parent.window.location.reload();
                //    } else {
                //        parent.window.frames["fraContent"].location.reload();
                //    }
                //}
            }
        });
    }
}

//添加角色
function addRole(id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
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
        if (checkId.length === 0) {
            layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            //var postData = { "id": checkId };
            var postData = { "RoleId": checkId, "systemCode": $("#hfSystemCode").val(), "ModuleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseModule.ashx?action=AddRole", true, false, true, true, false);
            //这里如何去只刷新弹出层？
        }
    });
}
//移除角色
function removeRole(id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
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
        if (checkId.length === 0) {
            layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            //var postData = { "id": checkId };
            var postData = { "RoleId": checkId, "systemCode": $("#hfSystemCode").val(), "ModuleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseModule.ashx?action=RemoveRole", true, false, true, true, false);
        }
    });
}

//ModuleSort操作
function ModuleSort(action, id, parentId) {

    // 判断是否选择了组织机构
    if (id === '') {
        layer.alert("请先选择菜单模块！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var postData = { "id": id, "parentId": parentId, "systemCode": $("#ddlSystemCode").val() };
        //发送AJAX请求
        postAjaxUrl(0, postData, "../tools/BaseModule.ashx?action=" + action, true, false, true, true);
    }
}
