//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Web.UI;

using DotNet.Business;
using DotNet.Util;

/// <remarks>
/// UserStatistics
/// 用户统计
///
/// 修改记录
///
///     2009.11.24 版本：1.0  JiRiGaLa 创建。
///		
/// 版本：2.0
///
/// <author>
///		<name>Troy.Cui</name>
///		<date>2007.11.30</date>
/// </author> 
/// </remarks>
public partial class BaseUserStatistics : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            // 页面初次加载时的动作
            DoPageLoad();
        }
    }

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        try
        {

            GetUserCount();
        }
        catch (Exception ex)
        {
            LogException(ex);
            throw;
        }
        //是否读数据库出错了
        if (DatabaseError)
        {
            Msg.LayerAlert("数据库查询出错啦！", true);
        }
    }
    #endregion

    private void GetUserCount()
    {
        lblTongJiRiQi.Text = DateTime.Now.ToString(BaseSystemInfo.DateFormat);

        var userLogonManager = new BaseUserLogonManager(UserInfo);
        lblZaiXian.Text = userLogonManager.GetOnlineCount();

        lblJinTianDengLu.Text = userLogonManager.GetLogonCount(days:1).ToString();
        lblYiZhouNeiDengLu.Text = userLogonManager.GetLogonCount(days:7).ToString();
        lblYiGeYueNeiDengLu.Text = userLogonManager.GetLogonCount(days:30).ToString();
        lblBanNianNeiDengLu.Text = userLogonManager.GetLogonCount(days:180).ToString();
        lblYiNianNeiDengLu.Text = userLogonManager.GetLogonCount(days:365).ToString();

        var userManager = new BaseUserManager(UserInfo);
        lblZhuCeYongHuShu.Text = userManager.GetCount();
        lblJinTianZhuCe.Text = userManager.GetRegistrationCount(days:1).ToString();
        lblYiZhouNeiZhuCe.Text = userManager.GetRegistrationCount(days:7).ToString();
        lblYiGeYueNeiZhuCe.Text = userManager.GetRegistrationCount(days:30).ToString();
        lblBanNianNeiZhuCe.Text = userManager.GetRegistrationCount(days:180).ToString();
        lblYiNaiNeiZhuCe.Text = userManager.GetRegistrationCount(days:365).ToString();
    }
}