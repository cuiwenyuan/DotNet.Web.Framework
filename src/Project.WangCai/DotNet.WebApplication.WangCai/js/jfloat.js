var biaoqin = false;
//start 添加鼠标划过展开的功能
//lorgine 与2011-10-12日晚上完成
//Email:lorgine@yahoo.cn
//擅长c#,asp.net,js,jquery,css等

//显示浮动条
function SetTdV() {
    if (obj) {
        $(obj).removeClass("hidden").addClass("show");
        $.get(chost + "HdFloat.ashx?type=0&dd=" + new Date());
    }
}
//隐藏浮动条
function UnSetTdV(Expand) {
    //debugger;
    window.parent.frames["topFrame"].InitToggleTree(Expand);
}
function UnSetTdV1() {
    //debugger;
    UnSetTdV(180);
}
function HiddenDiv() {
    if (obj) {
        $(obj).removeClass("show").addClass("hidden");
        $.get(chost+"HdFloat.ashx?type=1&dd=" + new Date());
    }
}
var fdic = "<div id='divFixd' class=\"divFixd \" ></div>";
var obj;
function AddDiv() {
    if (!biaoqin) {
        //obj = $(fdic).mouseout(UnSetTdV);

        obj = $(fdic).hover(UnSetTdV1, function () { });
        obj.appendTo($("body"));
        biaoqin = true;
        SetVS();   
    }
}
function OnSetVS() {
    if (window.parent.frames["topFrame"].InitToggleTree) {
        AddDiv();
        $.ajaxSetup({ aysn: false });
        $.get(chost + "HdFloat.ashx?type=2&dd=" + new Date(), function (data) {
            //alert(data);
            if ($.trim(data) != "3") {
                if ($.trim(data) == "1") {
                    UnSetTdV(180);
                }
                else {
                    UnSetTdV(1);
                }
            }
            else {
                UnSetTdV(180);
            }
        });
        $.ajaxSetup({ aysn: true });
    }
    else
    window.setTimeout("OnSetVS()", 100);
}
function SetVS() {
    window.setTimeout("OnSetVS()", 100);    
}