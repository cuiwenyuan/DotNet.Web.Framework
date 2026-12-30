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
using System.DirectoryServices;
using System.ServiceModel;

/// <remarks>
/// BaseImportLADPUser
/// 导入LDAP用户
///
/// 2017-02-08 版本：1.0  Troy.Cui 创建代码。
///
/// <author>
///	<name>Troy.Cui</name>
///	<date>2016-07-24</date>
/// </author>
/// </remarks>
public partial class BaseImportLadpUser : BasePage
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
        GetParameter();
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
        PermissionDelete = false;
        PermissionAdmin = true;
        //每个人都可以管理自己的页面，不需要判断权限
        //PermissionDelete = IsAuthorized("BaseUser.Delete", "用户账号.删除权限");

        //var allowAccess = true;
        var allowAccess = UserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled;
        //判断权限是否是子系统管理员
        if (!allowAccess && IsUserInRole("BaseAdmin"))
        {
            allowAccess = true;
        }
        //判断权限是否是本模块管理员
        if (!allowAccess && IsUserInRole("BaseUserAdmin"))
        {
            allowAccess = true;
        }
        //判断权限是否是本模块访客，仅用于List页面
        //if (!allowAccess && (IsUserInRole("BaseUserGuest")))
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
        if (Page.Request["Search"] != null)
        {
            txtSearch.Text = Page.Request["Search"];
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
        this.txtLDAPPath.Text = BaseSystemInfo.LdapPath;
        this.txtLDAPDomain.Text = BaseSystemInfo.LdapDomain;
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
        var ldapPath = txtLDAPPath.Text.Trim();
        var ldapDomain = txtLDAPDomain.Text.Trim();
        var ldapUserName = txtLDAPUserName.Text.Trim();
        var ldapPassword = txtLDAPPassword.Text.Trim();
        var searchKey = txtSearch.Text.Trim();


        //int totalCount = 0;
        //BaseUserManager manager = new BaseUserManager(UserInfo);
        //自定义LDAP用户表
        DataTable dtLdapUser = null;
        dtLdapUser = new DataTable();
        DataColumn[] columns =
        {
            new DataColumn(BaseUserEntity.FieldId),
            new DataColumn(BaseUserEntity.FieldUserName),
            new DataColumn(BaseUserEntity.FieldRealName),
            new DataColumn(BaseUserEntity.FieldUserFrom)
        };
        dtLdapUser.Columns.AddRange(columns);
        try
        {
            // 读取用户
            using (var de = new DirectoryEntry())
            {
                de.Path = ldapPath;
                if (!ldapUserName.IsNullOrEmpty())
                {
                    if (ldapDomain.IsNullOrEmpty())
                    {
                        de.Username = ldapUserName;
                    }
                    else
                    {
                        de.Username = ldapDomain + "\\" + ldapUserName;
                    }
                }
                //密码为空就默认不验证用户密码
                if (!ldapPassword.IsNullOrEmpty())
                {
                    de.Password = ldapPassword;
                    de.AuthenticationType = AuthenticationTypes.Secure;
                }
                //刷新缓存
                de.RefreshCache();

                using (var searcher = new DirectorySearcher())
                {
                    searcher.SearchRoot = de;
                    //searcher.Filter = "(&(objectClass=user))";
                    //searcher.Filter = "(&(objectCategory=person)(objectClass=user))";
                    
                    List<string> filterItems = new List<string>();
                    if (!searchKey.IsNullOrEmpty())
                    {
                        filterItems.Add(string.Format(@"(sAMAccountName={0})", searchKey));
                    }
                    if (!searchKey.IsNullOrEmpty())
                    {
                        filterItems.Add(string.Format(@"(name={0})", searchKey));
                    }
                    //Exclude Disabled Users
                    filterItems.Add(@"(!(userAccountControl:1.2.840.113556.1.4.803:=2))");

                    searcher.Filter = string.Format(@"(&{0}(objectCategory=person)(objectClass=user))", string.Concat(filterItems));
                    //根据当前页的大小来读取用户页数
                    searcher.PageSize = pageSize;

                    searcher.SearchScope = SearchScope.Subtree;

                    //需要导入的属性
                    //登录名
                    searcher.PropertiesToLoad.Add("userprincipalname");
                    //姓名
                    searcher.PropertiesToLoad.Add("name");

                    //定义排序方式
                    searcher.Sort = new SortOption("givenName", System.DirectoryServices.SortDirection.Ascending);

                    var results = searcher.FindAll();
                    var i = 0;
                    foreach (SearchResult result in results)
                    {
                        var row = dtLdapUser.NewRow();

                        var props = result.Properties;
                        string[] userNameArray = null;
                        if (props.PropertyNames != null)
                        {
                            foreach (string propName in props.PropertyNames)
                            {
                                if (propName == "userprincipalname")
                                {
                                    userNameArray = props[propName][0].ToString().Split('@');
                                    //只保留@前的用户名
                                    row[BaseUserEntity.FieldUserName] = userNameArray[0];
                                }
                                if (propName == "name")
                                {
                                    row[BaseUserEntity.FieldRealName] = props[propName][0];
                                }
                            }
                        }
                        row[BaseUserEntity.FieldUserFrom] = "AD";
                        if (userNameArray != null && !userNameArray[0].IsNullOrEmpty())
                        {
                            i++;
                            row[BaseUserEntity.FieldId] = i;
                            dtLdapUser.Rows.Add(row);
                        }
                    }
                }
            }

            recordCount = dtLdapUser.Rows.Count;

        }
        catch (Exception)
        {
            recordCount = 0;
        }
        return dtLdapUser;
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
        btnAdd.Visible = true;
        //btnDelete.Visible = false;
        ////btnUndoDelete.Visible = true;
        //btnLock.Visible = false;
        //btnUnlock.Visible = false;
        //btnAudit.Visible = true;
        //btnUndoAudit.Visible = true;
        //btnCancel.Visible = true;
        //btnUndoCancel.Visible = true;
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
        var pageSize = manager.GetParameter("User", UserInfo.Id, "ImportLDAPUser.PageSize");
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
        manager.SetParameter("User", UserInfo.Id, "ImportLDAPUser.PageSize", myNavigator.PageSize.ToString());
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

        //构造fieldList
        var fieldList = new Dictionary<string, string>();
        fieldList.Add(BaseUserEntity.FieldId, "主键");
        fieldList.Add(BaseUserEntity.FieldUserFrom, "来源");
        fieldList.Add(BaseUserEntity.FieldUserName, "登录名，用户名");
        fieldList.Add(BaseUserEntity.FieldRealName, "姓名");

        //fieldList.Add("TypeName", "类型名称");

        //导出数据到临时文件
        var filePath = Server.MapPath("../../../ExportFiles/" + "ImportLDAPUser" + (UserInfo != null ? "-" + UserInfo.Id : "") + "-" + DateTime.Now.ToFileTime() + ".xlsx");
        ExcelUtil.ExportXlsxByNpoi(dt, fieldList, filePath);
        //下载文件
        Response.Redirect("../../../Download.aspx?FilePath=" + filePath, false);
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

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        var recordCount = 0;
        var dtLdapUser = GetData(0, myNavigator.PageSize, out recordCount);

        // 一次性加载现有用户名，避免逐行 Exists 造成的 N+1 数据库往返
        var baseManager = new BaseManager(UserInfo, BaseUserEntity.CurrentTableName);
        var userManager = new BaseUserManager(UserInfo, BaseUserEntity.CurrentTableName);
        var existingUsersDataTable = baseManager.GetDataTable(new[] { BaseUserEntity.FieldUserName });
        var seenUserNames = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        if (existingUsersDataTable != null)
        {
            foreach (DataRow existingRow in existingUsersDataTable.Rows)
            {
                var existingUserName = existingRow[BaseUserEntity.FieldUserName].ToString();
                if (!existingUserName.IsNullOrEmpty())
                {
                    seenUserNames.Add(existingUserName);
                }
            }
        }

        //筛选出不存在的用户，导入数据库
        var status = Status.Ok;
        var statusMessage = string.Empty;
        var importUserCount = 0;
        foreach (DataRow row in dtLdapUser.Rows)
        {
            // 删除用户名为空的用户
            var userName = row[BaseUserEntity.FieldUserName].ToString();
            if (userName.IsNullOrEmpty())
            {
                continue;
            }
            // HashSet.Add 返回 false 表示库中已存在或本批重复，一次判断替代Exists查询
            if (!seenUserNames.Add(userName))
            {
                continue;
            }
            var userEntity = new BaseUserEntity();
            userEntity.UserName = userName;
            userEntity.RealName = row[BaseUserEntity.FieldRealName].ToString();
            userEntity.UserFrom = row[BaseUserEntity.FieldUserFrom].ToString();
            userEntity.Deleted = 0;
            userEntity.Enabled = 1;
            userManager.CreateUser(UserInfo, userEntity, null, null, out status, out statusMessage);

            // 仅统计实际创建成功的用户
            if (status == Status.OkAdd)
            {
                importUserCount++;
            }
        }
        if (status == Status.OkAdd)
        {
            Msg.LayerAlert("共有" + importUserCount + "个用户被导入。", false, true);
        }
        if (importUserCount == 0)
        {
            Msg.LayerAlert("操作完成，没有新用户被导入，请重试。", true, true);
        }
    }

}
