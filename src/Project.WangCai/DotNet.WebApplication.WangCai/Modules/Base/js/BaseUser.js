//BaseUserAjax操作
function BaseUserAjax(action) {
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
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=" + action, true, false, true, true);
        }
    });
}

$(function () {
    $("#btnAdd").click(function () { add(); });   //新增
    $("#btnDelete").click(function () { BaseUserAjax('Delete'); });   //删除
    $("#btnUndoDelete").click(function () { BaseUserAjax('UndoDelete'); });   //撤销删除
    $("#btnEnable").click(function () { BaseUserAjax('Enable'); });   //启用
    $("#btnDisable").click(function () { BaseUserAjax('Disable'); });   //禁用
    $("#btnAudit").click(function () { BaseUserAjax('Audit'); });   //审核
    $("#btnUndoAudit").click(function () { BaseUserAjax('UndoAudit'); });   //撤销审核
    $("#btnCancel").click(function () { BaseUserAjax('Cancel'); });   //取消
    $("#btnUndoCancel").click(function () { BaseUserAjax('UndoCancel'); });   //撤销取消
    $("#btnLock").click(function () { BaseUserAjax('Lock'); });   //锁定
    $("#btnUnlock").click(function () { BaseUserAjax('Unlock'); });   //解锁
    $("#btnForceOffline").click(function () { BaseUserAjax('ForceOffline'); });   //强制下线
    $("#btnSetConcurrentUser").click(function () { BaseUserAjax('SetConcurrentUser'); });   //设置并发用户
    $("#btnUndoSetConcurrentUser").click(function () { BaseUserAjax('UndoSetConcurrentUser'); });   //撤销设置并发用户
    $("#btnSetAdministrator").click(function () { BaseUserAjax('SetAdministrator'); });   //设置管理员
    $("#btnUndoSetAdministrator").click(function () { BaseUserAjax('UndoSetAdministrator'); });   //撤销管理员
    $("#btnNew").click(function () { newUser(); });   //新增用户
    $("#btnOpenAddRole").click(function () { openUserRoleAdd($("#hfId").val()); });   //打开添加角色弹窗
    $("#btnAddRole").click(function () { addRole(); });   //移除角色
    $("#btnRemoveRole").click(function () { removeRole(); });   //移除角色
    $("#btnOpenAddModule").click(function () { openUserModuleAdd($("#hfId").val(), $("#hfIsMenu").val()); });   //打开添加菜单模块弹窗
    $("#btnAddModule").click(function () { addModule(); });   //添加菜单模块
    $("#btnRemoveModule").click(function () { removeModule(); });   //移除菜单模块
    $("#btnCopyPermission").click(function () { copyPermission(); });   //复制权限
});
function cancel(obj, id) {
    parent.layer.confirm('您确定要继续吗？', function (index) {
        if (id.length === 0) {
            parent.layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": id };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=Cancel", false, false, true, true, false, null, function () {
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
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=Delete", false, false, true, true, false, null, function () {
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
    var dialogUrl = "../BaseUser/BaseUserEdit.aspx?ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseUserAdd',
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
    var dialogUrl = "../BaseUser/BaseUserEdit.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseUserEdit',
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
    var dialogUrl = "../BaseUser/BaseUserShow.aspx?Id=" + id + "&ReturnUrl=Layer";
    layer.open({
        type: 2,
        id: 'BaseUserShow',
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

//新增用户
function newUser() {

    var url = "../BaseUser/BaseRegistration.aspx";
    //弹窗
    var index = layer.open({
        id: 'userRegistration',
        type: 2,
        title: '新增用户',
        fix: true,
        anim: 2,
        shift: 0,
        shadeClose: false,
        maxmin: false,
        //area: ['770px', '480px'],
        //area: ['90%', '95%'],
        area: ['75%', '100%'],
        //offset: '5%',
        offset: 'r',
        //zIndex: 0, form-control is 2
        zIndex: 3,
        scrollbar: true,
        //content: [url, 'no'],//无滚动条
        content: url,
        end: function () {
            //刷新页面
            if (window.name.indexOf("tab-iframe") >= 0) {
                parent.window.frames[window.name].location.reload();
            } else {
                if (parent.window.frames["fraContent"] == undefined) {
                    parent.window.location.reload();
                }
                else {
                    parent.window.frames["fraContent"].location.reload();
                }
            }

        }
    });
}
//修改密码
function setPassword(id) {
    // 判断是否选择了用户
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUser/BaseSetPassword.aspx?Id=" + id;
        //弹窗
        var index = layer.open({
            id: 'setPassword',
            type: 2,
            title: '修改密码',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['25%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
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
//修改用户信息
function editUser(id) {
    // 判断是否选择了用户
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUser/BaseUserEdit.aspx?Id=" + id;
        //弹窗
        var index = layer.open({
            id: 'editUser',
            type: 2,
            title: '修改用户信息',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['75%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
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

//用户角色管理弹窗
function openUserRoleAdmin(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUser/BaseUserRoleAdmin.aspx?Id=" + id + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openUserRoleAdmin',
            type: 2,
            title: '用户角色',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['75%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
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
//用户角色管理弹窗
function openUserRoleAdd(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择角色！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUser/BaseUserRoleAdd.aspx?Id=" + id + "&SystemCode=" + $("#hfSystemCode").val();
        //弹窗
        var index = parent.layer.open({
            id: 'openUserRoleAdd',
            type: 2,
            title: '添加用户角色',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '90%'],
            area: ['75%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            //offset: [ //为了演示，随机坐标
            //Math.random() * ($(window).height() - 300)
            //, Math.random() * ($(window).width() - 390)
            //],
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
                //只刷新弹出层
                //window.location.reload();
                $("#btnSearch").click();
                //刷新页面
                //if (window.name.indexOf("tab-iframe") >= 0) {
                //    parent.window.frames[window.name].location.reload();
                //} else {
                //    if (parent.window.frames["fraContent"] == undefined) {
                //        parent.window.location.reload();
                //    }
                //    else {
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
            var postData = { "RoleId": checkId, "systemCode": $("#hfSystemCode").val(), "UserId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=AddRole", true, false, true, true, false);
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
            var postData = { "RoleId": checkId, "systemCode": $("#hfSystemCode").val(), "UserId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=RemoveRole", true, false, true, true, false);
        }
    });
}

//用户菜单模块管理弹窗
function openUserModuleAdmin(id, isMenu) {
    // 判断是否选择了菜单模块
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUser/BaseUserModuleAdmin.aspx?Id=" + id + "&IsMenu=" + isMenu + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openUserModuleAdmin',
            type: 2,
            title: '用户菜单模块/操作管理',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['75%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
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
//用户菜单模块管理弹窗
function openUserModuleAdd(id, isMenu) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUser/BaseUserModuleAdd.aspx?Id=" + id + "&IsMenu=" + isMenu + "&SystemCode=" + $("#hfSystemCode").val();
        //弹窗
        var index = parent.layer.open({
            id: 'openUserModuleAdd',
            type: 2,
            title: '添加用户菜单模块',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '90%'],
            area: ['75%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            //offset: [ //为了演示，随机坐标
            //Math.random() * ($(window).height() - 300)
            //, Math.random() * ($(window).width() - 390)
            //],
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
            var postData = { "ModuleId": checkId, "systemCode": $("#hfSystemCode").val(), "UserId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=AddModule", true, false, true, true, false);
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
            var postData = { "ModuleId": checkId, "systemCode": $("#hfSystemCode").val(), "UserId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=RemoveModule", true, false, true, true, false);
        }
    });
}

//用户菜单模块管理弹窗
function openUserOrganizationAdmin(userId) {
    // 判断是否选择了菜单模块
    if (userId === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUserOrganization/BaseUserOrganizationAdmin.aspx?UserId=" + userId + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openBaseUserOrganizationAdmin',
            type: 2,
            title: '用户组织兼任关系管理',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '95%'],
            area: ['75%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            scrollbar: true,
            //content: [url, 'no'],//无滚动条
            content: url,
            end: function () {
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
//复制用户权限弹窗
function openCopyPermission(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../BaseUser/BaseUserCopyPermission.aspx?Id=" + id + "&SystemCode=" + $("#ddlSystemCode").val();
        //弹窗
        var index = layer.open({
            id: 'openCopyPermission',
            type: 2,
            title: '复制用户权限',
            fix: true,
            anim: 2,
            shift: 0,
            shadeClose: false,
            maxmin: false,
            //area: ['770px', '480px'],
            //area: ['90%', '90%'],
            area: ['75%', '100%'],
            //offset: '5%',
            offset: 'r',
            //zIndex: 0, form-control is 2
            zIndex: 3,
            //offset: [ //为了演示，随机坐标
            //Math.random() * ($(window).height() - 300)
            //, Math.random() * ($(window).width() - 390)
            //],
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
function copyPermission(id) {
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
            var postData = { "targetUserId": checkId, "systemCode": $("#hfSystemCode").val(), "referenceUserId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUser.ashx?action=CopyPermission", true, false, true, true, false);
            //这里如何去只刷新弹出层？
        }
    });
}