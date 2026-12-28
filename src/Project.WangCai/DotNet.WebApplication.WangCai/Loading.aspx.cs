//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using DotNet.Util;

public partial class Loading : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected string GetRedirectUrl()
    {
        if (!Request.QueryString["RedirectUrl"].IsNullOrEmpty())
        {
            return Convert.ToString(Request.QueryString["RedirectUrl"]);
        }
        return string.Empty;
    }
}
