$(function () {
    //每1分钟访问一次
    setInterval(function () {
        $.ajax({
            type: "post",
            url: "./tools/User.ashx?action=refresh",
            dataType: "json",
            success: function (data) {
                if (data.status === 0) {
                    var msg = data.message || '';
                    var errorMessage = '';
                    if (msg.indexOf('repeatlogin') >= 0) {
                        errorMessage = '<b>被迫下线</b><br>您的账号已于其它电脑设备登录，当前登录被迫强制退出。';
                    }
                    else if (msg.indexOf('forcelogout') >= 0) {
                        errorMessage = '<b>断网提示</b><br>您之前网络连接中断时间超过3分钟，请重新登录。';
                    }
                    // 仅对明确的“重复登录/强制下线”原因弹窗；会话过期等其它返回由后续操作自然跳转登录页，避免误报“被迫下线”
                    if (!errorMessage) {
                        return;
                    }
                    layer.closeAll('dialog');
                    layer.open({
                        type: 1, //页面层
                        title: false, //不显示标题栏
                        closeBtn: false,
                        area: '300px;',
                        shade: 0.8,
                        id: 'refresh-login-error', //设定一个id，防止重复弹出
                        resize: false,
                        btn: ['确认'],
                        btnAlign: 'c',
                        moveType: 1, //拖拽模式，0或者1
                        content:
                            '<div style="padding: 30px; line-height: 22px; background-color: #145ccd; color: #fff; font-weight: 300;">' + errorMessage + '</div>',
                        success: function(layero) {
                            var btn = layero.find('.layui-layer-btn');
                            btn.find('.layui-layer-btn0').attr({
                                href: 'Logouting.aspx',
                                target: '_self'
                            });
                        }
                    });
                }
            },
            error: function () {
                layer.open({
                    title: '提示信息',
                    id: 'refresh-connection-error',
                    content: '检测到当前网络中断，请检查网络确保系统正常使用。',
                    yes: function (index) {
                        //do something
                        layer.close(index); //如果设定了yes回调，需进行手工关闭
                    }
                });
            }
        });
    }, 1000 * 60 * 1);
});