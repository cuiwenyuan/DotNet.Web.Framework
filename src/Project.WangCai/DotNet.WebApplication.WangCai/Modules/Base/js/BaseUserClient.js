//新增用户
function userAdd() {

    var url = "../User/BaseUserAdd.aspx";
    //弹窗
    var index = layer.open({
        id: 'userAdd',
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
            //只刷新弹出层
            //$("#btnSearch").click();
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
function userPassword(id) {
    // 判断是否选择了用户
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../User/UserPassword.aspx?Id=" + id;
        //弹窗
        var index = layer.open({
            id: 'userPassword',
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
function userModify(id) {
    // 判断是否选择了用户
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../User/BaseUserModify.aspx?Id=" + id;
        //弹窗
        var index = layer.open({
            id: 'userModify',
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
function openUserRoleList(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择用户！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../User/BaseUserRoleList.aspx?Id=" + id;
        //弹窗
        var index = layer.open({
            id: 'openUserRoleList',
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
function openUserRoleAddDialog(id) {
    // 判断是否选择了角色
    if (id === '') {
        layer.alert("请先选择角色！", { icon: 2, title: '友情提示' });
        return false;
    }
    else {
        var url = "../User/BaseUserRoleAddDialog.aspx?Id=" + id;
        //弹窗
        var index = parent.layer.open({
            id: 'openUserRoleAddDialog',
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
                window.location.reload();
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
function userRoleAdd(id) {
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
            var postData = { "RoleId": checkId, "UserId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUserClient.ashx?action=AddRole", true, true, true, true);
            //这里如何去只刷新弹出层？
        }
    });
}
//移除角色
function userRoleRemove(id) {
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
            var postData = { "RoleId": checkId, "UserId": $("#hfId").val() };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUserClient.ashx?action=RemoveRole", true, false, true, true);
        }
    });
}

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
        if (checkId.length === 0) {
            layer.msg('您还未选择任何记录', { icon: 0 });
        }
        else {
            var postData = { "id": checkId };
            //发送AJAX请求
            postAjaxUrl(index, postData, "../tools/BaseUserClient.ashx?action=" + action, true, false, true, true);
        }
    });
}

$(function () {
    $("#btnDelete").click(function () { BaseUserAjax('Delete'); });   //删除
    $("#btnUndoDelete").click(function () { BaseUserAjax('UndoDelete'); });   //撤销删除
    $("#btnLock").click(function () { BaseUserAjax('Lock'); });   //锁定
    $("#btnUnlock").click(function () { BaseUserAjax('Unlock'); });   //解锁
    $("#btnAdd").click(function () { userAdd(); });   //新增用户
    $("#btnOpenAddRole").click(function () { openUserRoleAddDialog($("#hfId").val()); });   //打开添加角色弹窗
    $("#btnAddRole").click(function () { userRoleAdd(); });   //移除角色
    $("#btnRemoveRole").click(function () { userRoleRemove(); });   //移除角色
});
