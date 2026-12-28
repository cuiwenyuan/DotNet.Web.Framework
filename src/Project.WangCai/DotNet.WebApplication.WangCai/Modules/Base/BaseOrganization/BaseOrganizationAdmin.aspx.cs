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
/// BaseOrganizationAdmin
/// 组织机构管理
///
/// 2025-12-09 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2025-12-09</date>
/// </author>
/// </remarks>
public partial class BaseOrganizationAdmin : BasePage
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
        var module = "BaseOrganization";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionList || PermissionView))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseOrganizationAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块主管
        if (!allowAccess && (IsUserInRole("BaseSupervisor") || IsUserInRole("BaseBaseOrganizationSupervisor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块审核员
        if (!allowAccess && (IsUserInRole("BaseAuditor") || IsUserInRole("BaseBaseOrganizationAuditor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseOrganizationOperator")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块访客，仅用于List页面
        if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseBaseOrganizationGuest")))
        {
            allowAccess = true;
        }
        //判断权限是否是含有本模块编码，仅用于List页面
        if (!allowAccess && IsUserHasRoleContains("BaseBaseOrganization"))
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
        // 绑定子系统
        //WebUtil.BindBaseSystem(UserInfo, ddlSystemCode, addEmptyItem: false);
        //ddlSystemCode.SelectedValue = UserInfo.SystemCode;
        //绑定树形组织机构
        GetOrganizationTree(ddlParentId, true, false);
        //绑定默认组织机构类别
        WebUtil.BindBaseOrganizationCategory(UserInfo, ddlOrganizationCategory);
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
        var pageIndex = myNavigator.PageIndex;
        var pageSize = myNavigator.PageSize;
        if (ddlShowType.SelectedValue == "treetable")
        {
            pageIndex = 0;
            pageSize = 9999;
        }
        var dt = GetData(pageIndex + 1, pageSize, out recordCount);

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
        //绑定到Repeater
        myNavigator.BindData(rptList, new BaseOrganizationManager(UserInfo).GetTreeTable(dt, ddlParentId.SelectedValue));
        SetControl();
    }
    #endregion

    #region private DataTable GetData(int pageNo, int pageSize, out int recordCount) 获取数据
    /// <summary>
    /// 获取数据
    /// </summary>
    private DataTable GetData(int pageNo, int pageSize, out int recordCount)
    {
        var searchKey = txtSearch.Text.Trim();
        //string systemCode = ddlSystemCode.SelectedValue;
        var categoryCode = ddlOrganizationCategory.SelectedValue;
        var showDisabled = false;
        if (ddlShowDisabled.SelectedValue.Equals("1"))
        {
            showDisabled = true;
        }
        var showDeleted = false;
        if (ddlShowDeleted.SelectedValue.Equals("1"))
        {
            showDeleted = true;
        }
        var parentId = ddlParentId.SelectedValue;


        var manager = new BaseOrganizationManager(UserInfo);

        var dt = manager.GetDataTableByPage(BaseSystemInfo.SystemCode, categoryCode, null, null, null, null, null, null, parentId, null, null, searchKey, out recordCount, pageNo, pageSize, SortExpression, SortDirection, showDisabled, showDeleted);

        return dt;
    }
    #endregion

    #region private void SetControl() 设置控件状态
    /// <summary>
    /// 设置控件状态
    /// </summary>
    private void SetControl()
    {
        if (ddlShowType.SelectedValue == "treetable")
        {
            gvList.Visible = false;
            rptList.Visible = true;
            btnCheckAll.Visible = false;
            btnCheckAllRepeater.Visible = true;
        }
        else
        {
            gvList.Visible = true;
            rptList.Visible = false;
            btnCheckAll.Visible = true;
            btnCheckAllRepeater.Visible = false;
        }


        btnCheckAll.Enabled = gvList.Rows.Count > 0;
        //List页面隐藏掉可操作按钮
        //btnCheckAll.Visible = false;
        btnAdd.Visible = false;
        //btnDelete.Visible = false;
        //btnUndoDelete.Visible = true;
        //btnEnable.Visible = false;
        //btnDisable.Visible = false;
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
        var pageSize = manager.GetParameter("User", UserInfo.Id, "BaseOrganization.PageSize");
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
        manager.SetParameter("User", UserInfo.Id, "BaseOrganization.PageSize", myNavigator.PageSize.ToString());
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
            fieldList.Add(BaseOrganizationEntity.FieldId, "主键");
            fieldList.Add(BaseOrganizationEntity.FieldParentId, "父级主键");
            fieldList.Add(BaseOrganizationEntity.FieldParentName, "父级名称");
            fieldList.Add(BaseOrganizationEntity.FieldCode, "编号");
            fieldList.Add(BaseOrganizationEntity.FieldName, "名称");
            fieldList.Add(BaseOrganizationEntity.FieldShortName, "简称");
            fieldList.Add(BaseOrganizationEntity.FieldStandardName, "标准名称");
            fieldList.Add(BaseOrganizationEntity.FieldStandardCode, "标准编号");
            fieldList.Add(BaseOrganizationEntity.FieldQuickQuery, "快速查询");
            fieldList.Add(BaseOrganizationEntity.FieldSimpleSpelling, "简拼");
            fieldList.Add(BaseOrganizationEntity.FieldCategoryCode, "分类编码");
            fieldList.Add(BaseOrganizationEntity.FieldOuterPhone, "外线电话");
            fieldList.Add(BaseOrganizationEntity.FieldInnerPhone, "内线电话");
            fieldList.Add(BaseOrganizationEntity.FieldFax, "传真");
            fieldList.Add(BaseOrganizationEntity.FieldPostalCode, "邮编");
            fieldList.Add(BaseOrganizationEntity.FieldProvince, "省名称");
            fieldList.Add(BaseOrganizationEntity.FieldCity, "市名称");
            fieldList.Add(BaseOrganizationEntity.FieldDistrict, "县名称");
            fieldList.Add(BaseOrganizationEntity.FieldCompanyId, "所属公司主键");
            fieldList.Add(BaseOrganizationEntity.FieldCompanyCode, "所属公司编号");
            fieldList.Add(BaseOrganizationEntity.FieldCompanyName, "所属公司名称");
            fieldList.Add(BaseOrganizationEntity.FieldArea, "所属区域");
            fieldList.Add(BaseOrganizationEntity.FieldCostCenter, "成本中心");
            fieldList.Add(BaseOrganizationEntity.FieldFinancialCenter, "财务中心");
            fieldList.Add(BaseOrganizationEntity.FieldAddress, "地址");
            fieldList.Add(BaseOrganizationEntity.FieldWeb, "网址");
            fieldList.Add(BaseOrganizationEntity.FieldBank, "开户行");
            fieldList.Add(BaseOrganizationEntity.FieldBankAccount, "银行帐号");
            fieldList.Add(BaseOrganizationEntity.FieldLayer, "层");
            fieldList.Add(BaseOrganizationEntity.FieldLongitude, "百度经度");
            fieldList.Add(BaseOrganizationEntity.FieldLatitude, "百度维度");
            fieldList.Add(BaseOrganizationEntity.FieldContainChildNodes, "是否有子节点");
            fieldList.Add(BaseOrganizationEntity.FieldIsInnerOrganization, "是否内部组织机构");
            fieldList.Add(BaseOrganizationEntity.FieldProvinceId, "省主键");
            fieldList.Add(BaseOrganizationEntity.FieldCityId, "市主键");
            fieldList.Add(BaseOrganizationEntity.FieldDistrictId, "县主键");
            fieldList.Add(BaseOrganizationEntity.FieldStreetId, "街道主键");
            fieldList.Add(BaseOrganizationEntity.FieldStreet, "街道名称");
            fieldList.Add(BaseOrganizationEntity.FieldCostCenterId, "成本中心主键");
            fieldList.Add(BaseOrganizationEntity.FieldFinancialCenterId, "财务中心主键");
            fieldList.Add(BaseOrganizationEntity.FieldLeader, "领导");
            fieldList.Add(BaseOrganizationEntity.FieldLeaderMobile, "领导手机");
            fieldList.Add(BaseOrganizationEntity.FieldManager, "经理");
            fieldList.Add(BaseOrganizationEntity.FieldManagerMobile, "经理手机");
            fieldList.Add(BaseOrganizationEntity.FieldEmergencyCall, "紧急联系电话");
            fieldList.Add(BaseOrganizationEntity.FieldBusinessPhone, "业务咨询电话");
            fieldList.Add(BaseOrganizationEntity.FieldDescription, "描述");
            fieldList.Add(BaseOrganizationEntity.FieldSortCode, "排序编号");
            fieldList.Add(BaseOrganizationEntity.FieldDeleted, "是否删除");
            fieldList.Add(BaseOrganizationEntity.FieldEnabled, "是否有效");
            fieldList.Add(BaseOrganizationEntity.FieldCreateTime, "创建时间");
            //fieldList.Add(BaseOrganizationEntity.FieldCreateUserId, "创建人编号");
            fieldList.Add(BaseOrganizationEntity.FieldCreateUserName, "创建人用户名");
            fieldList.Add(BaseOrganizationEntity.FieldCreateBy, "创建人姓名");
            fieldList.Add(BaseOrganizationEntity.FieldCreateIp, "创建IP");
            fieldList.Add(BaseOrganizationEntity.FieldUpdateTime, "修改时间");
            //fieldList.Add(BaseOrganizationEntity.FieldUpdateUserId, "修改人编号");
            fieldList.Add(BaseOrganizationEntity.FieldUpdateUserName, "修改人用户名");
            fieldList.Add(BaseOrganizationEntity.FieldUpdateBy, "修改人姓名");
            fieldList.Add(BaseOrganizationEntity.FieldUpdateIp, "修改IP");

            //fieldList.Add("TypeName", "类型名称");

            //导出数据到临时文件
            var filePath = Server.MapPath("../../../ExportFiles/" + "BaseOrganization" + (UserInfo != null ? "-" + UserInfo.Id : "") + "-" + DateTime.Now.ToFileTime() + ".xlsx");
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

    protected void ddlSystemCode_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }
    protected void ddlOrganizationCategory_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }

    protected void ddlShowType_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }

    protected void ddlShowDisabled_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }

    protected void ddlShowDeleted_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }

    protected void ddlParentId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }
}