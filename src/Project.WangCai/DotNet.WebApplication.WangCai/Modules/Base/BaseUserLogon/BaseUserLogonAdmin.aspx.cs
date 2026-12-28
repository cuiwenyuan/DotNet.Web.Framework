//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Data;
using System.Collections.Generic;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DotNet.Model;
using DotNet.Business;
using DotNet.Util;
//using DotNet.Business;

/// <remarks>
/// BaseUserLogonAdmin
/// 用户登录信息管理
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseUserLogonAdmin : BasePage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        //WebUtil.CheckIsLogon(url);
        WebUtil.CheckIsLogon();
        //获得页面的权限
        GetPermissions();
        if (!Page.IsPostBack)
        {
            DoPageLoad();
        }
    }

    #region private void DoPageLoad() 页面初次加载时的动作
    /// <summary>
    /// 页面初次加载时的动作
    /// </summary>
    private void DoPageLoad()
    {
        //获取参数
        //GetParameter();
        //绑定业务下拉框数据
        SetDdl();
        try
        {
            //从数据库获取参数，每页显示几条
            GetDatabaseParameter();
            //获取列表
            DoSearch();
        }
        catch (Exception exception)
        {
            LogException(exception);
            throw;
        }
    }
    #endregion

    #region private void GetPermissions() 获得页面的权限
    /// <summary>
    /// 获得页面的权限
    /// </summary>
    private void GetPermissions()
    {
        //操作权限
        var module = "BaseUserLogon";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionList || PermissionView))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseUserLogonAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块主管
        if (!allowAccess && (IsUserInRole("BaseSupervisor") || IsUserInRole("BaseBaseUserLogonSupervisor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块审核员
        if (!allowAccess && (IsUserInRole("BaseAuditor") || IsUserInRole("BaseBaseUserLogonAuditor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseUserLogonOperator")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块访客，仅用于List页面
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseBaseUserLogonGuest")))
        {
            allowAccess = true;
        }
        //判断权限是否是含有本模块编码，仅用于List页面
        if (!allowAccess && IsUserHasRoleContains("BaseBaseUserLogon"))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseOperator") || IsUserInRole("BaseAuditor") || IsUserInRole("BaseSupervisor") || IsUserInRole("BaseAdmin")))
        {
            allowAccess = true;
        }
        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion

    #region private void SetDdl() 绑定业务表下拉框数据
    /// <summary>
    /// 绑定业务下拉框数据
    /// </summary>
    private void SetDdl()
    {
        //{DdlDetails}
    }
    #endregion

    #region private void Search() 查询
    /// <summary>
    /// 查询
    /// </summary>
    private void Search()
    {
        gvList.PageIndex = PageIndex;
        myNavigator.PageIndex = PageIndex;
        try
        {
            DoSearch();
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
        //是否显示提示信息
        if (WebUtil.ShowInformation && gvList.Rows.Count == 0)
        {
            Msg.LayerAlert("未找到符合条件的记录！", true);
        }
    }
    #endregion

    #region private void DoSearch() 获取列表
    /// <summary>
    /// 获取列表
    /// </summary>
    private void DoSearch()
    {
        var recordCount = 0;
        var dt = GetData(PageIndex + 1, myNavigator.PageSize, out recordCount);
        if (dt != null)
        {
            dt.DefaultView.Sort = SortExpression + " " + SortDirection;
        }
        else
        {
            DatabaseError = true;
        }
        //绑定分页控件
        myNavigator.RowCount = recordCount;
        myNavigator.BindData(gvList, dt);
        SetControl();
    }
    #endregion

    #region private DataTable GetData(int pageNo, int pageSize, out int recordCount) 获取数据
    /// <summary>
    /// 获取数据
    /// </summary>
    private DataTable GetData(int pageNo, int pageSize, out int recordCount)
    {
        var startTime = txtStartTime.Text;
        var endTime = txtEndTime.Text;
        var searchKey = txtSearch.Text.Trim();

        var manager = new BaseUserLogonManager(UserInfo);
        var dt = manager.GetDataTableByPage(string.Empty, string.Empty, UserInfo.Id, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize, sortExpression: SortExpression, sortDirection: SortDirection, showDisabled: false, showDeleted: false);

        /*
        foreach (DataRow dr in dt.Rows)
        {
            dr[BaseUtil.FieldAuditStatus] = BaseUtil.GetAuditStatus(dr[BaseUtil.FieldAuditStatus].ToString());
        }
        */

        //// 获取类型开始
        //var typeManager = new BaseUserLogonTypeManager(UserInfo);
        //var typeEntity = null;
        //dt.Columns.Add("TypeName", Type.GetType("System.String"));
        //var typeName = String.Empty;
        //for (var i = 0; i < dt.Rows.Count; i++)
        //{
        //    typeEntity = typeManager.GetEntity(dt.Rows[i]["TypeId"].ToInt());
        //    if (typeEntity != null)
        //    {
        //        typeName = typeEntity.Name;
        //    }
        //    else
        //    {
        //        typeName = "Unknown";
        //    }
        //    dt.Rows[i][dt.Columns.Count - 1] = typeName.ToString();
        //}
        //// 获取类型结束
        return dt;
    }
    #endregion

    #region private void SetControl() 设置控件状态
    /// <summary>
    /// 设置控件状态
    /// </summary>
    private void SetControl()
    {
        btnCheckAll.Enabled = gvList.Rows.Count > 0;
        //List页面隐藏掉可操作按钮
        //btnCheckAll.Visible = false;
        btnAdd.Visible = false;
        btnDelete.Visible = false;
        //btnUndoDelete.Visible = true;
        btnEnable.Visible = false;
        btnDisable.Visible = false;
        //btnAudit.Visible = true;
        //btnUndoAudit.Visible = true;
        //btnCancel.Visible = true;
        //btnUndoCancel.Visible = true;
        //btnExport.Visible = false;
        //btnExportAll.Visible = false;
        //有数据并且有删除权限的，才可以有删除按钮
        //btnDelete.Visible = gvList.Rows.Count > 0 && permissionDelete;
        //没有删除就没编辑，就不用显示这个列
        //gvList.Columns[3].Visible = permissionDelete;
        //没有删除权限，就不要显示这个列
        //gvList.Columns[4].Visible = permissionDelete;
        myNavigator.Visible = gvList.Rows.Count > 0;
    }
    #endregion

    #region private void GetDatabaseParameter() 从数据库获取参数
    /// <summary>
    /// 从数据库获取参数，每页显示几条
    /// </summary>
    private void GetDatabaseParameter()
    {
        var manager = new BaseParameterManager(UserInfo);
        var pageSize = manager.GetParameter("User", UserInfo.Id, "BaseUserLogon.PageSize");
        if (pageSize.Length > 0)
        {
            myNavigator.PageSize = pageSize.ToInt();
        }
    }
    #endregion

    #region private void SaveDatabaseParameter() 参数保存到数据库，每页显示几条
    /// <summary>
    /// 参数保存到数据库，每页显示几条
    /// </summary>
    private void SaveDatabaseParameter()
    {
        var manager = new BaseParameterManager(UserInfo);
        manager.SetParameter("User", UserInfo.Id, "BaseUserLogon.PageSize", myNavigator.PageSize.ToString());
    }
    #endregion

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        Search();
    }

    #region protected void btnExport_Click(object sender, EventArgs e) 导出当前数据
    /// <summary>
    /// 导出当前数据
    /// </summary>
    /// <param name="sender"></param>
    /// <param name="e"></param>
    protected void btnExport_Click(object sender, EventArgs e)
    {
        if (!PermissionExport)
        {
            Msg.LayerAlert("您没有权限导出！", true);
        }
        else
        {
            Export(PageIndex + 1, myNavigator.PageSize);
        }
    }
    #endregion

    #region protected void btnExportAll_Click(object sender, EventArgs e) 导出全部数据
    /// <summary>
    /// 导出全部数据
    /// </summary>
    /// <param name="sender"></param>
    /// <param name="e"></param>
    protected void btnExportAll_Click(object sender, EventArgs e)
    {
        if (!PermissionExport)
        {
            Msg.LayerAlert("您没有权限导出！", true);
        }
        else
        {
            Export(1, 1048576);
        }
    }
    #endregion

    #region Export
    private void Export(int pageNo, int pageSize)
    {
        var recordCount = 0;
        var dt = GetData(pageNo, pageSize, out recordCount);
        //提示信息
        if (dt == null)
        {
            Msg.LayerAlert("数据库查询出错啦！", true);
        }
        else
        {
            //构造fieldList
            var fieldList = new Dictionary<string, string>();
            fieldList.Add(BaseUserLogonEntity.FieldId, "主键");
            //fieldList.Add(BaseUserLogonEntity.FieldUserId, "用户编号");
            fieldList.Add(BaseUserLogonEntity.FieldUserPassword, "用户密码");
            fieldList.Add(BaseUserLogonEntity.FieldOpenId, "单点登录标识");
            fieldList.Add(BaseUserLogonEntity.FieldAllowStartTime, "允许登录时间开始");
            fieldList.Add(BaseUserLogonEntity.FieldAllowEndTime, "允许登录时间结束");
            fieldList.Add(BaseUserLogonEntity.FieldLockStartTime, "暂停用户开始日期");
            fieldList.Add(BaseUserLogonEntity.FieldLockEndTime, "暂停用户结束日期");
            fieldList.Add(BaseUserLogonEntity.FieldFirstVisitTime, "第一次访问时间");
            fieldList.Add(BaseUserLogonEntity.FieldPreviousVisitTime, "上一次访问时间");
            fieldList.Add(BaseUserLogonEntity.FieldLastVisitTime, "最后访问时间");
            fieldList.Add(BaseUserLogonEntity.FieldChangePasswordTime, "最后修改密码日期");
            fieldList.Add(BaseUserLogonEntity.FieldLogonCount, "登录次数");
            fieldList.Add(BaseUserLogonEntity.FieldConcurrentUser, "是否并发用户");
            fieldList.Add(BaseUserLogonEntity.FieldShowCount, "展示次数");
            fieldList.Add(BaseUserLogonEntity.FieldPasswordErrorCount, "密码连续错误次数");
            fieldList.Add(BaseUserLogonEntity.FieldUserOnline, "在线状态");
            fieldList.Add(BaseUserLogonEntity.FieldCheckIpAddress, "IP访问限制");
            fieldList.Add(BaseUserLogonEntity.FieldVerificationCode, "验证码");
            fieldList.Add(BaseUserLogonEntity.FieldIpAddress, "登录IP地址");
            fieldList.Add(BaseUserLogonEntity.FieldMacAddress, "登录MAC地址");
            fieldList.Add(BaseUserLogonEntity.FieldQuestion, "密码提示问题");
            fieldList.Add(BaseUserLogonEntity.FieldAnswerQuestion, "密码提示答案");
            fieldList.Add(BaseUserLogonEntity.FieldSalt, "密码加盐");
            fieldList.Add(BaseUserLogonEntity.FieldOpenIdTimeoutTime, "OpenId过期时间");
            fieldList.Add(BaseUserLogonEntity.FieldSystemCode, "子系统编码");
            fieldList.Add(BaseUserLogonEntity.FieldIpAddressName, "IP地址所在位置名称");
            fieldList.Add(BaseUserLogonEntity.FieldPasswordStrength, "密码强度");
            fieldList.Add(BaseUserLogonEntity.FieldComputerName, "电脑名");
            fieldList.Add(BaseUserLogonEntity.FieldNeedModifyPassword, "是否需要修改密码");
            fieldList.Add(BaseUserLogonEntity.FieldSortCode, "排序编号");
            fieldList.Add(BaseUserLogonEntity.FieldDeleted, "是否删除");
            fieldList.Add(BaseUserLogonEntity.FieldEnabled, "是否有效");
            fieldList.Add(BaseUserLogonEntity.FieldCreateTime, "创建时间");
            //fieldList.Add(BaseUserLogonEntity.FieldCreateUserId, "创建人编号");
            fieldList.Add(BaseUserLogonEntity.FieldCreateUserName, "创建人用户名");
            fieldList.Add(BaseUserLogonEntity.FieldCreateBy, "创建人姓名");
            fieldList.Add(BaseUserLogonEntity.FieldCreateIp, "创建IP");
            fieldList.Add(BaseUserLogonEntity.FieldUpdateTime, "修改时间");
            //fieldList.Add(BaseUserLogonEntity.FieldUpdateUserId, "修改人编号");
            fieldList.Add(BaseUserLogonEntity.FieldUpdateUserName, "修改人用户名");
            fieldList.Add(BaseUserLogonEntity.FieldUpdateBy, "修改人姓名");
            fieldList.Add(BaseUserLogonEntity.FieldUpdateIp, "修改IP");

            //fieldList.Add("TypeName", "类型名称");

            //导出数据到临时文件
            var filePath = Server.MapPath("../../../ExportFiles/" + "BaseUserLogon" + (UserInfo != null ? "-" + UserInfo.Id : "") + "-" + DateTime.Now.ToFileTime() + ".xlsx");
            ExcelUtil.ExportXlsxByNpoi(dt, fieldList, filePath);
            //下载文件
            Response.Redirect("../../../Download.aspx?FilePath=" + filePath, false);
        }
    }
    #endregion

    protected void gvList_ItemDataBound(object sender, GridViewRowEventArgs e)
    {
        //// 合计开始
        //if (e.Row.RowType == DataControlRowType.DataRow)
        //{
        //    //if (DataBinder.Eval(e.Row.DataItem, "IsCancelled").ToInt() == 0)
        //    //{
        //        totalQuantity += DataBinder.Eval(e.Row.DataItem, "InventoryQuantity").ToInt();
        //        totalWeight += DataBinder.Eval(e.Row.DataItem, "InventoryWeight").ToDecimal();
        //    //}
        //    //else
        //    //{
        //    // e.Row.ForeColor = System.Drawing.Color.Gold;
        //    //}
        //}
        //else if (e.Row.RowType == DataControlRowType.Footer)
        //{
        //    e.Row.Cells[0].Text = "合计";
        //    e.Row.Cells[10].Text = totalQuantity.ToString();
        //    e.Row.Cells[11].Text = totalWeight.ToString("0.0000");
        //    e.Row.Font.Bold = true;
        //    e.Row.ForeColor = System.Drawing.Color.Red;
        //}
        //// 合计结束

        if (e.Row.RowType == DataControlRowType.DataRow || e.Row.RowState == DataControlRowState.Normal && e.Row.RowState == DataControlRowState.Alternate)
        {

        }
    }

    protected void gvList_Sorting(object sender, GridViewSortEventArgs e)
    {
        if (SortDirection == "ASC")
        {
            SortDirection = "DESC";
        }
        else
        {
            SortDirection = "ASC";
        }
        SortExpression = e.SortExpression;
        DoSearch();
    }

    #region private void GetList(PageChangeEventArgs e)
    /// <summary>
    /// 绑定信息
    /// </summary>
    /// <param name="e">事件</param>
    private void GetList(PageChangeEventArgs e)
    {
        DoSearch();
        if (e.Action == "PageSizeChanged")
        {
            //保存分页参数
            SaveDatabaseParameter();
        }
    }
    #endregion

    protected void myNavigator_PageChange(object sender, PageChangeEventArgs e)
    {
        PageIndex = myNavigator.PageIndex;
        GetList(e);
    }

    protected void gvList_PreRender(object sender, EventArgs e)
    {
        if (gvList.Rows.Count > 0)
        {
            //使用<th>替换<td>
            gvList.UseAccessibleHeader = true;
            //HeaderRow放<thead>内，数据行放<tbody>内
            gvList.HeaderRow.TableSection = TableRowSection.TableHeader;
            //FooterRow放<tfoot>内
            gvList.FooterRow.TableSection = TableRowSection.TableFooter;
        }
    }
}
