//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using DotNet.Util;

public partial class ValidateHelper : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        DrawingVerifyCodeImage();
    }

    #region VerifyCode
    public static string SessionNameVerifyCode => "VerifyCode";

    /// <summary>
    /// 画安全码图片
    /// </summary>
    public static void DrawingVerifyCodeImage()
    {
        var verifyCodeImage = new VerifyCodeImage();
        //取随机码
        var code = verifyCodeImage.CreateVerifyCode().ToUpper();
        //输出图片
        verifyCodeImage.CreateImageOnPage(code, 3, HttpContext.Current);
        //使用Session取验证码的值              
        HttpContext.Current.Session[SessionNameVerifyCode] = code;                        
    }

    /// <summary>
    /// 验证安全码
    /// </summary>
    /// <param name="code">输入的安全码</param>
    /// <returns>成功与否</returns>
    public static bool ValidateVerifyCode(string code)
    {
        if (HttpContext.Current.Session[SessionNameVerifyCode] != null)
        {
            var verifyCode = HttpContext.Current.Session[SessionNameVerifyCode].ToString().Trim();
            if (!verifyCode.IsNullOrEmpty() && verifyCode.Equals(code, StringComparison.OrdinalIgnoreCase))
            {
                //一次性验证码，校验通过后立即从 Session 移除，防止被重放
                HttpContext.Current.Session.Remove(SessionNameVerifyCode);
                return true;
            }
        }
        return false;
    }
    #endregion
}
