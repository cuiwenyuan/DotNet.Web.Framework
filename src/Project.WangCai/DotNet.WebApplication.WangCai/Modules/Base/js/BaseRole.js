//BaseRoleAjax操作
function BaseRoleAjax(action) {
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
            postAjaxUrl(index, postData, "../tools/BaseRole.ashx?action=" + action, true, false, true, true);
        }
    });
}

$(function () {
    $("#btnAdd").click(function () { add(); });   //新增
    $("#btnDelete").click(function () { BaseRoleAjax('Delete'); });   //删除
    $("#btnUndoDelete").click(function () { BaseRoleAjax('UndoDelete'); });   //撤销删除
    $("#btnEnable").click(function () { BaseRoleAjax('Enable'); });   //启用
    $("#btnDisable").click(function () { BaseRoleAjax('Disable'); });   //禁用
    $("#btnAudit").click(function () { BaseRoleAjax('Audit'); });   //审核
    $("#btnUndoAudit").click(function () { BaseRoleAjax('UndoAudit'); });   //撤销审核
    $("#btnCancel").click(function () { BaseRoleAjax('Cancel'); });   //取消
    $("#btnUndoCancel").click(function () { BaseRoleAjax('UndoCancel'); });   //撤销取消
    $("#btnLock").click(function () { BaseRoleAjax('Lock'); });   //锁定
    $("#btnUnlock").click(function () { BaseRoleAjax('Unlock'); });   //解锁
    $("#btnNew").click(function () { newRole(); });   //新增角色
    $("#btnOpenAddUser").click(function () { openRoleUserAdd($("#hfId").val()); });   //打开添加用户弹窗
    $("#btnAddUser").click(function () { addUser(); });   //添加用户
    $("#btnRemoveUser").click(function () { removeUser(); });   //移除用户
    $("#btnOpenAddModule").click(function () { openRoleModuleAdd($("#hfId").val(), $("#hfIsMenu").val()); });   //打开添加菜单模块弹窗
    $("#btnAddModule").click(function () { addModule(); });   //添加菜单模块
    $("#btnRemoveModule").click(function () { removeModule(); });   //移除菜单模块
});


function cancel(obj, id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
        if (id.length === 0) {
            parent.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": id };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseRole.ashx?action=Cancel", false, false, true, true, false, null, function () {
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
            postAjaxUrl(index, postData, "../tools/BaseRole.ashx?action=Delete", false, false, true, true, false, null, function () {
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
    var dialogUrl = "../BaseRole/BaseRoleEdit.aspx?ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseRoleAdd',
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
    var dialogUrl = "../BaseRole/BaseRoleEdit.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseRoleEdit',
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
    var dialogUrl = "../BaseRole/BaseRoleShow.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseRoleShow',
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

//新增角色
function newRole() {

    var url = "../BaseRole/BaseRoleEdit.aspx?SystemCode=" + $("#ddlSystemCode").val();
    //弹窗
    var index = layer.open({
        id: 'newRole',
        type: 2,
        title: '新增角色',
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

//修改角色信息
function editRole(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择角色！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseRole/BaseRoleEdit.aspx?Id=" + id + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'editRole',
            type: 2,
            title: '修改角色',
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
//角色成员管理弹窗
function openRoleUserAdmin(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择角色！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseRole/BaseRoleUserAdmin.aspx?Id=" + id + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openRoleUserAdmin',
            type: 2,
            title: '角色成员',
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
//角色成员管理弹窗
function openRoleUserAdd(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择角色！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseRole/BaseRoleUserAdd.aspx?Id=" + id + "&SystemCode=" + $("#hfSystemCode").val();
        //弹窗
        var index = parent.layer.open({
            id: 'openRoleUserAdd',
            type: 2,
            title: '添加角色成员',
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
            var postData = { "UserId": checkId, "systemCode": $("#hfSystemCode").val(), "RoleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseRole.ashx?action=AddUser", true, false, true, true, false);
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
            var postData = { "UserId": checkId, "systemCode": $("#hfSystemCode").val(), "RoleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseRole.ashx?action=RemoveUser", true, false, true, true, false);
        }
    });
}

//角色菜单模块管理弹窗
function openRoleModuleAdmin(id, isMenu) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择角色！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseRole/BaseRoleModuleAdmin.aspx?Id=" + id + "&IsMenu=" + isMenu + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openRoleModuleAdmin',
            type: 2,
            title: '角色菜单模块',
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
//角色成员管理弹窗
function openRoleModuleAdd(id, isMenu) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择角色！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseRole/BaseRoleModuleAdd.aspx?Id=" + id + "&IsMenu=" + isMenu + "&SystemCode=" + $("#hfSystemCode").val();
        //弹窗
        var index = parent.layer.open({
            id: 'openRoleModuleAdd',
            type: 2,
            title: '添加角色菜单模块',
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
//添加菜单模块
function addModule(id) {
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
            var postData = { "ModuleId": checkId, "systemCode": $("#hfSystemCode").val(), "RoleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseRole.ashx?action=AddModule", true, false, true, true, false);
            //这里如何去只刷新弹出层？
        }
    });
}
//移除菜单模块
function removeModule(id) {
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
            var postData = { "ModuleId": checkId, "systemCode": $("#hfSystemCode").val(), "RoleId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseRole.ashx?action=RemoveModule", true, false, true, true, false);
        }
    });
}