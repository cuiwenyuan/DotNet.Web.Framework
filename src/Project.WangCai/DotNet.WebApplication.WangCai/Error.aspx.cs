//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;

public partial class Error : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // 异常信息来自 Application 全局变量且可能包含用户输入：输出前由 Literal 编码（Mode="Encode"），
        // 读取后立即清除，避免其它用户打开错误页看到上一位用户的异常信息
        if (Application["error"] != null)
        {
            litErrorMsg.Text = Application["error"].ToString();
            Application["error"] = null;
        }
        if (Application["errorStack"] != null)
        {
            // 堆栈只对本机请求展示，避免向普通用户泄露内部路径与实现细节
            if (Request.IsLocal)
            {
                litStackInfo.Text = Application["errorStack"].ToString();
            }
            Application["errorStack"] = null;
        }
        if (string.IsNullOrEmpty(litStackInfo.Text))
        {
            litStackInfo.Visible = false;
        }
    }
}
