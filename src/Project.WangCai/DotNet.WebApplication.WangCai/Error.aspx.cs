//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Web;

public partial class Error : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // 异常信息由 Global.asax 写入当前请求 Context.Items 并通过 Server.Transfer 同请求传入，天然按请求隔离；
        // Literal Mode="Encode" 输出前 HTML 编码，堆栈明细仅本机请求可见
        var items = HttpContext.Current.Items;
        if (items["error"] != null)
        {
            litErrorMsg.Text = items["error"].ToString();
        }
        if (items["errorStack"] != null && Request.IsLocal)
        {
            litStackInfo.Text = items["errorStack"].ToString();
        }
        if (string.IsNullOrEmpty(litStackInfo.Text))
        {
            litStackInfo.Visible = false;
        }
    }
}
