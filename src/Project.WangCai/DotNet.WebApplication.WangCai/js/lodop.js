function CheckLodopIsInstall() {
    try {
        var LODOP = getLodop();
        if (LODOP.VERSION) {
            if (LODOP.CVERSION)
                layer.alert("当前有打印控件可用！\n C-Lodop版本:" + LODOP.CVERSION + "(内含Lodop" + LODOP.VERSION + ")");
            else
                layer.alert("恭喜您：本机已成功安装了打印控件控件！\n 版本号:" + LODOP.VERSION);

        };
    } catch (err) {
        console.log(err);
    }
};