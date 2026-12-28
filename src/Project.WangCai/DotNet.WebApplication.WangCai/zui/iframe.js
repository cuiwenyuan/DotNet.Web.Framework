(function (root) {
    var height = 0,
        back = 0;
    function heightCompare() {
        try {
            height = document.documentElement.scrollHeight || document.body.scrollHeight;
            if (height !== back) {
                window.frameElement.style.height = height + 'px';
                back = height;
            }
            setTimeout(arguments.callee, 1000);
        } catch (e) { }
    }
    heightCompare();
}(window));