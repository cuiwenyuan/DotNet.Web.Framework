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
/// BaseRoleModuleAdd
/// 角色菜单模块管理添加菜单模块
///
/// 2016-09-18 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-09-18</date>
/// </author>
/// </remarks>
public partial class BaseRoleModuleAdd : BasePage
{
    /// <summary>
    /// 主键
    /// </summary>
    public string Id
    {
        get => hfId.Value;
        set => hfId.Value = value;
    }

    /// <summary>
    /// 是否为菜单
    /// </summary>
    public string IsMenu
    {
        get => hfIsMenu.Value;
        set => hfIsMenu.Value = value;
    }

    /// <summary>
    /// 返回url
    /// </summary>
    public string ReturnUrl
    {
        get => hfReturnUrl.Value;
        set => hfReturnUrl.Value = value;
    }

    /// <summary>
    /// 子系统
    /// </summary>
    public string SystemCode
    {
        get => hfSystemCode.Value;
        set => hfSystemCode.Value = value;
    }

    #region private void GetParameter() 获取参数
    /// <summary>
    /// 获取参数
    /// </summary>
    private void GetParameter()
    {
        if (Page.Request["Id"] != null)
        {
            hfId.Value = Page.Request["Id"];
        }
        if (Page.Request["IsMenu"] != null)
        {
            hfIsMenu.Value = Page.Request["IsMenu"];
        }
        if (Page.Request["ReturnUrl"] != null)
        {
            hfReturnUrl.Value = Page.Request["ReturnUrl"];
        }
        if (Page.Request["SystemCode"] != null)
        {
            hfSystemCode.Value = Page.Request["SystemCode"];
        }
        if (Page.Request["Code"] != null)
        {
            var code = Page.Request["Code"];
            var roleManager = new BaseRoleManager(UserInfo);
            hfId.Value = roleManager.GetIdByCode(code);
        }
    }
    #endregion

    #region private void ShowEntity()
    /// <summary>
    /// 显示实体
    /// </summary>
    private void ShowEntity()
    {
        if (!Id.IsNullOrEmpty())
        {
            var tableName = BaseManager.GetRoleTableName(SystemCode);
            var entity = new BaseRoleManager(UserInfo, tableName).GetEntity(Id);
            if (entity != null)
            {
                lblCode.Text = entity.Code;
                lblName.Text = entity.Name;
                lblDescription.Text = entity.Description;
            }
        }
        else
        {
            // 重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
        }
    }
    #endregion

    #region private void GetList() 获取列表
    /// <summary>
    /// 获取列表
    /// </summary>
    private void GetList()
    {
        var tableName = BaseManager.GetUserRoleTableName(SystemCode);
        var userManager = new BaseUserManager(UserInfo, tableName);
        var entityList = userManager.GetListByRole(BaseSystemInfo.SystemCode, new string[] { Id });
        gvList.DataSource = entityList;
        gvList.DataBind();
    }
    #endregion

    protected void Page_Load(object sender, EventArgs e)
    {
        //判断是否登录
        var url = Request.Url.AbsolutePath.Remove(0, 1);
        //url = "../../../" + WebUtil.UserLogonPage + "?ReturnUrl=/" + Server.UrlPathEncode(url);
        url = HttpUtility.UrlEncode(url.Replace("RoleAdmin/RoleModuleAdd", "RoleAdmin/RoleAdmin"));
        WebUtil.CheckIsLogon(url);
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
        GetParameter();
        //绑定业务下拉框数据
        SetDdl();
        ShowEntity();
        SetControl();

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
        var module = "BaseRole";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionList || PermissionView))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseModuleAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块主管
        if (!allowAccess && (IsUserInRole("BaseSupervisor") || IsUserInRole("BaseSupervisor") || IsUserInRole("BaseBaseModuleSupervisor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块审核员
        if (!allowAccess && (IsUserInRole("BaseAuditor") || IsUserInRole("BaseAuditor") || IsUserInRole("BaseBaseModuleAuditor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseModuleOperator")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块访客，仅用于List页面
        //if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseGuest") || IsUserInRole("BaseBaseModuleGuest")))
        //{
        //    allowAccess = true;
        //}
        //判断权限是否是含有本模块编码，仅用于List页面
        //if (!allowAccess && (IsUserHasRoleContains("BaseBaseModule")))
        //{
        //    allowAccess = true;
        //}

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
        //绑定默认菜单模块类别
        WebUtil.BindBaseModuleCategory(UserInfo, ddlModuleCategory);
        //绑定树形菜单模块
        if (IsMenu.ToInt() == 1)
        {
            GetModuleTree(SystemCode, ddlParentId, insertBlank: true, isMenu: IsMenu);
        }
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
        var searchKey = txtSearch.Text.Trim();
        var categoryCode = ddlModuleCategory.SelectedValue;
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
        var showInvisible = false;
        if (ddlShowInvisible.SelectedValue.Equals("1"))
        {
            showInvisible = true;
        }
        var parentId = ddlParentId.SelectedValue;



        var manager = new BaseModuleManager(UserInfo);
        var dt = manager.GetDataTableByPage(SystemCode, categoryCode, null, null, null, Id, showInvisible, IsMenu, parentId, null, null, searchKey, out recordCount, pageNo, pageSize, SortExpression, SortDirection, showDisabled, showDeleted);

        /*
        foreach (DataRow dr in dt.Rows)
        {
            dr[BaseUtil.FieldAuditStatus] = BaseUtil.GetAuditStatus(dr[BaseUtil.FieldAuditStatus].ToString());
        }
        */

        //// 获取类型开始
        //var typeManager = new BaseModuleTypeManager(UserInfo);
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
        var pageSize = manager.GetParameter("User", UserInfo.Id, "BaseRoleModule.PageSize");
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
        manager.SetParameter("User", UserInfo.Id, "BaseRoleModule.PageSize", myNavigator.PageSize.ToString());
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
            fieldList.Add(BaseModuleEntity.FieldId, "主键");
            fieldList.Add(BaseModuleEntity.FieldParentId, "父节点主键");
            fieldList.Add(BaseModuleEntity.FieldCode, "编号");
            fieldList.Add(BaseModuleEntity.FieldName, "名称");
            fieldList.Add(BaseModuleEntity.FieldCategoryCode, "菜单分类");
            fieldList.Add(BaseModuleEntity.FieldImageUrl, "图标位置");
            fieldList.Add(BaseModuleEntity.FieldImageIndex, "图标编号");
            fieldList.Add(BaseModuleEntity.FieldSelectedImageIndex, "选中状态图标编号");
            fieldList.Add(BaseModuleEntity.FieldNavigateUrl, "Web网址");
            fieldList.Add(BaseModuleEntity.FieldTarget, "目标窗体中打开BS");
            fieldList.Add(BaseModuleEntity.FieldFormName, " 窗体名CS");
            fieldList.Add(BaseModuleEntity.FieldAssemblyName, "动态连接库CS");
            fieldList.Add(BaseModuleEntity.FieldPermissionScopeTables, "需要数据权限过滤的表(,符号分割)");
            fieldList.Add(BaseModuleEntity.FieldIsMenu, "是菜单项");
            fieldList.Add(BaseModuleEntity.FieldIsPublic, "是否公开");
            fieldList.Add(BaseModuleEntity.FieldIsExpand, "是否展开");
            fieldList.Add(BaseModuleEntity.FieldIsScope, "权限域");
            fieldList.Add(BaseModuleEntity.FieldIsVisible, "是否可见");
            fieldList.Add(BaseModuleEntity.FieldAllowEdit, "允许编辑");
            fieldList.Add(BaseModuleEntity.FieldAllowDelete, "允许删除");
            fieldList.Add(BaseModuleEntity.FieldLastCall, "最后呼叫时间");
            fieldList.Add(BaseModuleEntity.FieldWebBrowser, "浏览器");
            fieldList.Add(BaseModuleEntity.FieldAuthorizedDays, "认证天数");
            fieldList.Add(BaseModuleEntity.FieldDescription, "描述");
            fieldList.Add(BaseModuleEntity.FieldSortCode, "排序编号");
            fieldList.Add(BaseModuleEntity.FieldDeleted, "是否删除");
            fieldList.Add(BaseModuleEntity.FieldEnabled, "是否有效");
            fieldList.Add(BaseModuleEntity.FieldCreateTime, "创建时间");
            //fieldList.Add(BaseModuleEntity.FieldCreateUserId, "创建人编号");
            fieldList.Add(BaseModuleEntity.FieldCreateUserName, "创建人用户名");
            fieldList.Add(BaseModuleEntity.FieldCreateBy, "创建人姓名");
            fieldList.Add(BaseModuleEntity.FieldCreateIp, "创建IP");
            fieldList.Add(BaseModuleEntity.FieldUpdateTime, "修改时间");
            //fieldList.Add(BaseModuleEntity.FieldUpdateUserId, "修改人编号");
            fieldList.Add(BaseModuleEntity.FieldUpdateUserName, "修改人用户名");
            fieldList.Add(BaseModuleEntity.FieldUpdateBy, "修改人姓名");
            fieldList.Add(BaseModuleEntity.FieldUpdateIp, "修改IP");

            //fieldList.Add("TypeName", "类型名称");

            //导出数据到临时文件
            var filePath = Server.MapPath("../../../ExportFiles/" + "BaseRoleModule" + (UserInfo != null ? "-" + UserInfo.Id : "") + "-" + DateTime.Now.ToFileTime() + ".xlsx");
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
    protected void btnReturn_Click(object sender, EventArgs e)
    {
        Page.Response.Redirect(ReturnUrl);
    }

    protected void ddlModuleCategory_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }
    protected void ddlIsMenu_OnSelectedIndexChanged(object sender, EventArgs e)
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

    protected void ddlShowInvisible_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }

    protected void ddlParentId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }
}

