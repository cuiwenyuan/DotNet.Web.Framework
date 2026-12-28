//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using DotNet.Util;
using DotNet.Business;

public partial class Default : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //if (WebUtil.UserIsLogon())
        //{
            //var url = "http://localhost/GetSignin.ashx?OpenId=" + UserInfo.OpenId;
            //string jsonUserInfo = WebUtil.GetUrlHtml(url);
            //if (!jsonUserInfo.IsNullOrEmpty())
            //{
            //    JavaScriptSerializer javaScriptSerializer = new JavaScriptSerializer();
            //    BaseUserInfo userInfoJ = javaScriptSerializer.Deserialize<BaseUserInfo>(jsonUserInfo);
            //    Page.Response.Write(userInfoJ.UserName);
            //}
        //}

        // string text = Encoding.UTF8.GetString(new byte[] { 0x73, 0x65, 0x72, 0x76, 0x65, 0x72, 0x69, 100 });
        // DateTime dt = new DateTime(0x7dc, 7, 20, 0x11, 0x25, 20);
        // text = dt.ToString(BaseSystemInfo.DateTimeFormat);
        // Page.Title = text;

        // Circle();
        // 检查数据库访问组件的大并发安全、稳定性，多线程安全
        //for (int i = 0; i < 10; i++)
        //{
        //    Thread thread = new Thread(new ThreadStart(Circle));
        //    thread.Start();
        //}

        /*
        测试节假日函数的正确性
        string currentDate = "2013-01-15";
        string endDat = string.Empty;
        endDat = BaseHolidaysManager.CalculateDays(currentDate, 10);

        currentDate = "2013-01-15";
        endDat = "2013-01-29";
        int day = BaseHolidaysManager.CalculateWorkDays(currentDate, endDat);
        */

        //for (int i = 0; i < 100; i++)
        //{
        //    Thread.Sleep(100);
        //    i++;
        //}

        if (!WebUtil.UserIsLogon())
        {
            Page.Response.Redirect("Login.aspx", false);
        }
        else
        {
            Page.Response.Redirect(BaseSystemInfo.MainPage, false);
        }
    }

    ///// <summary>
    ///// 获取用户的角色名称
    ///// </summary>
    ///// <param name="userId">用户主键</param>
    ///// <returns>角色名称列表</returns>
    //protected string GetUserRoleNames(string userId)
    //{
    //    // string tableName = (BaseSystemInfo.SystemCode).IsNullOrEmpty() ? BaseRoleEntity.CurrentTableName : BaseSystemInfo.SystemCode + "Role";
    //    // BaseRoleManager roleManager = new BaseRoleManager(dbHelper, userInfo, tableName);
    //    // string roleId = roleManager.GetIdByCode("roleCode");

    //    string roleName = string.Empty;
    //    UserService userService = new UserService();
    //    var entityList = userService.GetUserRoleList(UserInfo, BaseSystemInfo.SystemCode, userId);
    //    var list = entityList.Where(entity => entity.Enabled == 1 && entity.IsVisible == 1).OrderBy(entity => entity.SortCode);
    //    foreach (var role in list)
    //    {
    //        roleName += "(" + role.RealName + ") ";
    //    }
    //    return roleName;
    //}

    //private void Logon()
    //{
    //    // 登录验证
    //    string openId = WebUtil.GetOpenId();
    //    WebUtil.Logon("Administrator", "Administrator", openId, string.Empty, string.Empty, BaseSystemInfo.SystemCode, true, false);
    //}

    ///// <summary>
    ///// 测试连续登录对服务器的影响
    ///// </summary>
    //private void Circle()
    //{
    //    for (int i = 0; i < 100; i++)
    //    {
    //        Logon();
    //        // GetUserRoleNames(i.ToString());
    //    }
    //}
}
