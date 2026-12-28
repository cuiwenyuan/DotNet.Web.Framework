//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2023, DotNet.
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
/// HardwareAssetAdmin
/// 硬件资产管理
///
/// 2022-03-01 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2022-03-01</date>
/// </author>
/// </remarks>
public partial class HardwareAssetAdmin : BasePage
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
        //读取参数
        //GetParameter();
        //绑定业务下拉框数据
        SetDdl();
        try
        {
            //从数据库读取参数，每页显示几条
            GetDataBaseParameter();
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
        var module = "HardwareAsset";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionList || PermissionView))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("ITAMSAdmin") || IsUserInRole("ITAMSHardwareAssetAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块主管
        if (!allowAccess && (IsUserInRole("ITAMSSupervisor") || IsUserInRole("ITAMSHardwareAssetSupervisor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块审核员
        if (!allowAccess && (IsUserInRole("ITAMSAuditor") || IsUserInRole("ITAMSHardwareAssetAuditor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSHardwareAssetOperator")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块访客，仅用于List页面
        if (!allowAccess && (IsUserInRole("ITAMSGuest") || IsUserInRole("ITAMSHardwareAssetGuest")))
        {
            allowAccess = true;
        }
        //判断权限是否是含有本模块编码，仅用于List页面
        if (!allowAccess && (IsUserHasRoleContains("ITAMSHardwareAsset")))
        {
            allowAccess = true;
        }
        //模块的权限
        if (!allowAccess && (IsUserInRole("ITAMSGuest") || IsUserInRole("ITAMSOperator") || IsUserInRole("ITAMSAuditor") || IsUserInRole("ITAMSSupervisor") || IsUserInRole("ITAMSAdmin")))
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
        var dt = new HardwareAssetTypeManager(UserInfo).GetDataTable();
        WebUtil.SetDropDownList(ddlTypeId, dt, "Id", "Name", "SortCode", true);
    }
    #endregion

    #region private void Search() 查询
    /// <summary>
    /// 查询
    /// </summary>
    private void Search()
    {
        gvList.PageIndex = 0;
        myNavigator.PageIndex = 0;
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
        if ((WebUtil.ShowInformation) && (gvList.Rows.Count == 0))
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
        var dt = GetData(myNavigator.PageIndex + 1, myNavigator.PageSize, out recordCount);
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
        var typeId = ddlTypeId.SelectedValue;
        var currentCompany = txtCurrentCompany.Text.Trim();
        var searchKey = txtSearch.Text.Trim();

        var manager = new HardwareAssetManager(UserInfo);
        var dt = manager.GetDataTableByPage(string.Empty, string.Empty, UserInfo.Id, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize, sortExpression: SortExpression, sortDirection: SortDirection, showDisabled: false, showDeleted: false, typeId: typeId, currentCompany: currentCompany);

        /*
        foreach (DataRow dr in dt.Rows)
        {
            dr[BaseUtil.FieldAuditStatus] = BaseUtil.GetAuditStatus(dr[BaseUtil.FieldAuditStatus].ToString());
        }
        */

        //// 获取类型开始
        //var typeManager = new HardwareAssetTypeManager(UserInfo);
        //var typeEntity = null;
        //dt.Columns.Add("TypeName", Type.GetType("System.String"));
        //var typeName = String.Empty;
        //for (int i = 0; i < dt.Rows.Count; i++)
        //{
        //    typeEntity = typeManager.GetEntity(int.Parse(dt.Rows[i]["TypeId"].ToString()));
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
        //btnAdd.Visible = false;
        //btnDelete.Visible = false;
        btnUndoDelete.Visible = false;
        btnEnable.Visible = false;
        btnDisable.Visible = false;
        btnAudit.Visible = false;
        btnUndoAudit.Visible = false;
        btnCancel.Visible = false;
        btnUndoCancel.Visible = false;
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

    #region private void GetDataBaseParameter() 从数据库读取参数
    /// <summary>
    /// 从数据库读取参数，每页显示几条
    /// </summary>
    private void GetDataBaseParameter()
    {
        var manager = new BaseParameterManager(UserInfo);
        var pageSize = manager.GetParameter("User", UserInfo.Id, "HardwareAsset.PageSize");
        if (pageSize.Length > 0)
        {
            myNavigator.PageSize = int.Parse(pageSize);
        }
    }
    #endregion

    #region private void SaveDataBaseParameter() 参数保存到数据库，每页显示几条
    /// <summary>
    /// 参数保存到数据库，每页显示几条
    /// </summary>
    private void SaveDataBaseParameter()
    {
        var manager = new BaseParameterManager(UserInfo);
        manager.SetParameter("User", UserInfo.Id, "HardwareAsset.PageSize", myNavigator.PageSize.ToString());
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
            Export(myNavigator.PageIndex + 1, myNavigator.PageSize);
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
            fieldList.Add(HardwareAssetEntity.FieldId, "编号");
            fieldList.Add(HardwareAssetEntity.FieldAssetCode, "资产编码");
            fieldList.Add(HardwareAssetEntity.FieldAssetName, "资产名称");
            fieldList.Add(HardwareAssetEntity.FieldCurrentCompany, "使用公司");
            fieldList.Add(HardwareAssetEntity.FieldCurrentDepartment, "使用部门");
            fieldList.Add(HardwareAssetEntity.FieldCurrentLocation, "存放地点");
            fieldList.Add(HardwareAssetEntity.FieldCurrentOwner, "负责人");
            fieldList.Add(HardwareAssetEntity.FieldCurrentUserName, "当前使用人账号");
            fieldList.Add(HardwareAssetEntity.FieldCurrentUser, "当前使用人");
            fieldList.Add(HardwareAssetEntity.FieldTypeId, "类别编号");
            fieldList.Add(HardwareAssetEntity.FieldTypeName, "类别");
            fieldList.Add(HardwareAssetEntity.FieldBrand, "品牌");
            fieldList.Add(HardwareAssetEntity.FieldModel, "型号");
            fieldList.Add(HardwareAssetEntity.FieldInternalCode, "内部编码");
            fieldList.Add(HardwareAssetEntity.FieldFixAssetCode, "固定资产编码");
            fieldList.Add(HardwareAssetEntity.FieldPurchaseDate, "采购日期");
            fieldList.Add(HardwareAssetEntity.FieldPurchasePrice, "采购价格");
            fieldList.Add(HardwareAssetEntity.FieldFirstUser, "初次使用者");
            fieldList.Add(HardwareAssetEntity.FieldServiceTag, "服务编号");
            fieldList.Add(HardwareAssetEntity.FieldExpressServiceTag, "快速服务代码");
            fieldList.Add(HardwareAssetEntity.FieldOs, "操作系统");
            fieldList.Add(HardwareAssetEntity.FieldCpu, "CPU");
            fieldList.Add(HardwareAssetEntity.FieldHardDisk, "硬盘");
            fieldList.Add(HardwareAssetEntity.FieldMemory, "内存");
            fieldList.Add(HardwareAssetEntity.FieldMonitor, "显示器");
            fieldList.Add(HardwareAssetEntity.FieldConfiguration, "配置");
            fieldList.Add(HardwareAssetEntity.FieldCurrentStatus, "当前状态");
            fieldList.Add(HardwareAssetEntity.FieldSupplierCode, "供应商编码");
            fieldList.Add(HardwareAssetEntity.FieldSupplierName, "供应商名称");
            fieldList.Add(HardwareAssetEntity.FieldRemark, "备注");
            fieldList.Add(HardwareAssetEntity.FieldIsScraped, "是否报废");
            fieldList.Add(HardwareAssetEntity.FieldScrapedDate, "报废日期");
            fieldList.Add(HardwareAssetEntity.FieldSortCode, "排序编号");
            fieldList.Add(HardwareAssetEntity.FieldDeleted, "是否删除");
            fieldList.Add(HardwareAssetEntity.FieldEnabled, "是否有效");
            fieldList.Add(HardwareAssetEntity.FieldCreateTime, "创建时间");
            //fieldList.Add(HardwareAssetEntity.FieldCreateUserId, "创建人编号");
            fieldList.Add(HardwareAssetEntity.FieldCreateUserName, "创建人用户名");
            fieldList.Add(HardwareAssetEntity.FieldCreateBy, "创建人姓名");
            fieldList.Add(HardwareAssetEntity.FieldCreateIp, "创建IP");
            fieldList.Add(HardwareAssetEntity.FieldUpdateTime, "修改时间");
            //fieldList.Add(HardwareAssetEntity.FieldUpdateUserId, "修改人编号");
            fieldList.Add(HardwareAssetEntity.FieldUpdateUserName, "修改人用户名");
            fieldList.Add(HardwareAssetEntity.FieldUpdateBy, "修改人姓名");
            fieldList.Add(HardwareAssetEntity.FieldUpdateIp, "修改IP");

            //fieldList.Add("TypeName", "类型名称");

            //导出数据到临时文件
            var filePath = Server.MapPath("../../../ExportFiles/" + "HardwareAsset" + (UserInfo != null ? "-" + UserInfo.Id : "") + "-" + DateTime.Now.ToFileTime() + ".xlsx");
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
        //    //if (Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "IsCancelled")) == 0)
        //    //{
        //        totalQuantity += Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "InventoryQuantity"));
        //        totalWeight += Convert.ToDecimal(DataBinder.Eval(e.Row.DataItem, "InventoryWeight"));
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
            SaveDataBaseParameter();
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

    protected void ddlTypeId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }
}
