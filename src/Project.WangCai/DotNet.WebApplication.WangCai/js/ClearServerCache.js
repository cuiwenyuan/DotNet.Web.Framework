function clearServerCache() {
    $.ajax({
        type: "post",
        url: "./tools/User.ashx?action=ClearServerCache",
        dataType: "json",
        success: function(data) {
            if (data.status === 1) {
                layer.msg(data.message, { icon: 1 });
            }
        },
        error: function() {
            layer.open({
                title: '提示信息',
                id: 'clearcache-connection-error',
                content: '检测到当前网络中断，请检查网络确并重试。',
                yes: function(index) {
                    //do something
                    layer.close(index); //如果设定了yes回调，需进行手工关闭
                }
            });
        }
    });
}