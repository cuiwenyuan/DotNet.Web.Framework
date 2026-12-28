//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;

public partial class Error : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Application["error"] != null && Application["errorStack"] != null)
        {
            litErrorMsg.Text = Application["error"].ToString();
            litStackInfo.Text = Application["errorStack"].ToString();
        }
    }
}
