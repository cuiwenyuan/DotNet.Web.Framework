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
/// BaseUserCopyPermission
/// 用户复制权限管理 - 选择目标用户
///
/// 2016-07-24 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-07-24</date>
/// </author>
/// </remarks>
public partial class BaseUserCopyPermission : BasePage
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
        GetParameter();
        //绑定业务下拉框数据
        SetDdl();
        ShowEntity();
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
        var module = "BaseUser";
        GetActionPermission(module);

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断操作权限
        if (!allowAccess && (PermissionList || PermissionView))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块管理员
        if (!allowAccess && (IsUserInRole("BaseAdmin") || IsUserInRole("BaseAdmin") || IsUserInRole("BaseBaseUserAdmin")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块主管
        if (!allowAccess && (IsUserInRole("BaseSupervisor") || IsUserInRole("BaseSupervisor") || IsUserInRole("BaseBaseUserSupervisor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块审核员
        if (!allowAccess && (IsUserInRole("BaseAuditor") || IsUserInRole("BaseAuditor") || IsUserInRole("BaseBaseUserAuditor")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块操作员
        if (!allowAccess && (IsUserInRole("BaseOperator") || IsUserInRole("BaseOperator") || IsUserInRole("BaseBaseUserOperator")))
        {
            allowAccess = true;
        }
        //判断权限是否是子系统、父/本模块访客，仅用于List页面
        //if (!allowAccess && (IsUserInRole("BaseGuest") || IsUserInRole("BaseGuest") || IsUserInRole("BaseBaseUserGuest")))
        //{
        //    allowAccess = true;
        //}
        //判断权限是否是含有本模块编码，仅用于List页面
        //if (!allowAccess && (IsUserHasRoleContains("BaseBaseUser")))
        //{
        //    allowAccess = true;
        //}

        if (!allowAccess)
        {
            Page.Response.Redirect(WebUtil.AccessDenyPage);
        }
    }
    #endregion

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
            var userManager = new BaseUserManager(UserInfo);
            hfId.Value = userManager.GetIdByCode(code);
        }
        if (Page.Request["Search"] != null)
        {
            txtSearch.Text = Page.Request["Search"];
        }
        if (Page.Request["Role"] != null)
        {
            ddlRole.SelectedValue = Page.Request["Role"];
            ddlRole.Enabled = false;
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

        //// 绑定部门
        //DataTable dtDepartment = dotNetService.OrganizationService.GetDepartmentDT(UserInfo, null);
        //ddlDepartment.DataSource = dtDepartment;
        //ddlDepartment.DataTextField = BaseOrganizationEntity.FieldCompanyName;
        //ddlDepartment.DataValueField = BaseOrganizationEntity.FieldId;
        //ddlDepartment.DataBind();
        //ddlDepartment.Items.Insert(0, new ListItem());

        //// 绑定公司
        //DataTable dtCompany = dotNetService.OrganizationService.GetCompanyDT(UserInfo, null);
        //ddlCompany.DataSource = dtCompany;
        //ddlCompany.DataTextField = BaseOrganizationEntity.FieldCompanyName;
        //ddlCompany.DataValueField = BaseOrganizationEntity.FieldId;
        //ddlCompany.DataBind();
        //ddlCompany.Items.Insert(0, new ListItem());

        // 绑定部门
        //GetDepartmentByPermissionScope(ddlDepartment);

        GetOrganizationTree(ddlOrganizationId, true, false);

        // 绑定默认角色
        //先判断用户的子系统
        var dtRole = new BaseRoleManager(UserInfo).GetApplicationRole(UserInfo, SystemCode);
        ddlRole.DataSource = dtRole;
        ddlRole.DataTextField = BaseRoleEntity.FieldName;
        ddlRole.DataValueField = BaseRoleEntity.FieldId;
        ddlRole.DataBind();
        ddlRole.Items.Insert(0, new ListItem());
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
        string roleId = null;
        if (ValidateUtil.IsInt(ddlRole.SelectedValue))
        {
            roleId = ddlRole.SelectedValue;
        }
        var OrganizationId = ddlOrganizationId.SelectedValue;
        //已禁用
        var disabledUserOnly = false;
        if (ddlDisabledOnly.SelectedValue.Equals("1"))
        {
            disabledUserOnly = true;
        }


        var manager = new BaseUserManager(UserInfo);
        var dt = manager.GetDataTableByPage(BaseSystemInfo.SystemCode, OrganizationId, UserInfo.Id, roleId, null, null, null, showInvisible, disabledUserOnly, null, null, searchKey, out recordCount, pageNo, pageSize, SortExpression, SortDirection, showDisabled, showDeleted);
        
	/*
        foreach (DataRow dr in dt.Rows)
        {
            dr[BaseUtil.FieldAuditStatus] = BaseUtil.GetAuditStatus(dr[BaseUtil.FieldAuditStatus].ToString());
        }
        */

        //// 获取类型开始
        //var typeManager = new BaseUserTypeManager(UserInfo);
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
        btnDisable.Visible = false;
        btnEnable.Visible = false;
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
        var pageSize = manager.GetParameter("User", UserInfo.Id, "BaseUser.PageSize");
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
        manager.SetParameter("User", UserInfo.Id, "BaseUser.PageSize", myNavigator.PageSize.ToString());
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
            fieldList.Add(BaseUserEntity.FieldId, "主键");
            fieldList.Add(BaseUserEntity.FieldUserFrom, "来源");
            fieldList.Add(BaseUserEntity.FieldUserName, "用户名");
            fieldList.Add(BaseUserEntity.FieldRealName, "姓名");
            fieldList.Add(BaseUserEntity.FieldNickName, "呢称");
            fieldList.Add(BaseUserEntity.FieldCode, "编号");
            fieldList.Add(BaseUserEntity.FieldEmployeeNumber, "工号");
            fieldList.Add(BaseUserEntity.FieldIdCard, "身份证号码");
            fieldList.Add(BaseUserEntity.FieldQuickQuery, "快速查询");
            fieldList.Add(BaseUserEntity.FieldSimpleSpelling, "简拼");
            fieldList.Add(BaseUserEntity.FieldCompanyId, "公司主键");
            fieldList.Add(BaseUserEntity.FieldCompanyCode, "公司编码");
            fieldList.Add(BaseUserEntity.FieldCompanyName, "公司名称");
            fieldList.Add(BaseUserEntity.FieldSubCompanyId, "分支机构主键");
            fieldList.Add(BaseUserEntity.FieldSubCompanyName, "分支机构名称");
            fieldList.Add(BaseUserEntity.FieldDepartmentId, "部门主键");
            fieldList.Add(BaseUserEntity.FieldDepartmentName, "部门名称");
            fieldList.Add(BaseUserEntity.FieldSubDepartmentId, "子部门主键");
            fieldList.Add(BaseUserEntity.FieldSubDepartmentName, "子部门名称");
            fieldList.Add(BaseUserEntity.FieldWorkgroupId, "工作组主键");
            fieldList.Add(BaseUserEntity.FieldWorkgroupName, "工作组名称");
            fieldList.Add(BaseUserEntity.FieldWorkCategory, "工作行业");
            fieldList.Add(BaseUserEntity.FieldSecurityLevel, "安全级别");
            fieldList.Add(BaseUserEntity.FieldTitle, "职称、职位");
            fieldList.Add(BaseUserEntity.FieldDuty, "岗位");
            fieldList.Add(BaseUserEntity.FieldLang, "语言");
            fieldList.Add(BaseUserEntity.FieldGender, "性别");
            fieldList.Add(BaseUserEntity.FieldBirthday, "生日");
            fieldList.Add(BaseUserEntity.FieldScore, "积分");
            fieldList.Add(BaseUserEntity.FieldFans, "粉丝数量");
            fieldList.Add(BaseUserEntity.FieldHomeAddress, "家庭住址");
            fieldList.Add(BaseUserEntity.FieldSignature, "个性签名");
            fieldList.Add(BaseUserEntity.FieldTheme, "系统样式选择");
            fieldList.Add(BaseUserEntity.FieldIsStaff, "是否员工");
            fieldList.Add(BaseUserEntity.FieldIsVisible, "是否显示");
            fieldList.Add(BaseUserEntity.FieldCountry, "国家");
            fieldList.Add(BaseUserEntity.FieldState, "州");
            fieldList.Add(BaseUserEntity.FieldProvince, "省份");
            fieldList.Add(BaseUserEntity.FieldCity, "城市");
            fieldList.Add(BaseUserEntity.FieldDistrict, "区域");
            fieldList.Add(BaseUserEntity.FieldAuditStatus, "审核状态");
            //fieldList.Add(BaseUserEntity.FieldManagerUserId, "经理用户编号");
            fieldList.Add(BaseUserEntity.FieldIsAdministrator, "是否系统管理员");
            fieldList.Add(BaseUserEntity.FieldIsCheckBalance, "是否检查余额");
            fieldList.Add(BaseUserEntity.FieldDescription, "描述");
            fieldList.Add(BaseUserEntity.FieldSortCode, "排序编号");
            fieldList.Add(BaseUserEntity.FieldDeleted, "是否删除");
            fieldList.Add(BaseUserEntity.FieldEnabled, "是否有效");
            fieldList.Add(BaseUserEntity.FieldCreateTime, "创建时间");
            //fieldList.Add(BaseUserEntity.FieldCreateUserId, "创建人编号");
            fieldList.Add(BaseUserEntity.FieldCreateUserName, "创建人用户名");
            fieldList.Add(BaseUserEntity.FieldCreateBy, "创建人姓名");
            fieldList.Add(BaseUserEntity.FieldCreateIp, "创建IP");
            fieldList.Add(BaseUserEntity.FieldUpdateTime, "修改时间");
            //fieldList.Add(BaseUserEntity.FieldUpdateUserId, "修改人编号");
            fieldList.Add(BaseUserEntity.FieldUpdateUserName, "修改人用户名");
            fieldList.Add(BaseUserEntity.FieldUpdateBy, "修改人姓名");
            fieldList.Add(BaseUserEntity.FieldUpdateIp, "修改IP");

            //fieldList.Add("TypeName", "类型名称");

            //导出数据到临时文件
            var filePath = Server.MapPath("../../../ExportFiles/" + "BaseUser" + (UserInfo != null ? "-" + UserInfo.Id : "") + "-" + DateTime.Now.ToFileTime() + ".xlsx");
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

    protected void ddlRole_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }

    protected void ddlOrganizationId_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
    }

    protected void ddlDisabledOnly_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        Search();
        //将显示禁用选项改为是
        ddlShowDisabled.SelectedValue = "1";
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

    #region private void ShowEntity()
    /// <summary>
    /// 显示实体
    /// </summary>
    private void ShowEntity()
    {
        if (!Id.IsNullOrEmpty())
        {
            var entity = new BaseUserManager(UserInfo).GetEntity(Id);
            lblUserName.Text = entity.UserName;
            lblRealName.Text = entity.RealName;
        }
        else
        {
            // 重新定向到内容没找到页面
            Page.Response.Redirect(WebUtil.NotFoundPage);
        }
    }
    #endregion
}
