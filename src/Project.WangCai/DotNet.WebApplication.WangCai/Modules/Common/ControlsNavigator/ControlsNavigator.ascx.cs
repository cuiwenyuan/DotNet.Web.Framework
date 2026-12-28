//-----------------------------------------------------------------
// All Rights Reserved. Copyright (c) 2026, DotNet.
//-----------------------------------------------------------------

using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

using DotNet.Business;
using DotNet.Util;

/// <summary>
/// 分页控件 
/// </summary>
public partial class ControlsNavigator : UserControl
{
    /// <summary>
    /// 页数
    /// </summary>
    public int PageCount
    {
        get
        {
            if (_pageSize == 0)
            {
                return 0;
            }
            var pageCount = (double)RowCount / PageSize;
            return (int)Math.Ceiling(pageCount);
        }
    }

    /// <summary>
    /// 记录数
    /// </summary>
    public int RowCount
    {
        get => txtRowCount.Value.ToInt();
        set => txtRowCount.Value = value.ToString();
    }

    private bool _allowPaging = false;
    /// <summary>
    /// 是否进行分页
    /// </summary>
    public bool AllowPaging
    {
        get => _allowPaging;
        set => _allowPaging = value;
    }

    //2012.05.02 Pcsky 未用的功能，禁用
    //private int pageNo = 0;
    /// <summary>
    /// 当前第几页
    /// </summary>
    public int PageIndex
    {
        get => txtPageIndex.Value.ToInt();
        set
        {
            if (PageCount <= 0 || value < 0)
            {
                txtPageIndex.Value = "0";
            }
            else if (value >= PageCount)
            {
                txtPageIndex.Value = (PageCount - 1).ToString();
            }
            else
            {
                txtPageIndex.Value = value.ToString();
            }
        }
    }

    int _pageSize = 20;
    /// <summary>
    /// 每页显示几条数据
    /// </summary>
    public int PageSize
    {
        get
        {
            var perPage = ddlPerPage.SelectedValue;
            if (perPage.Length > 0)
            {
                _pageSize = perPage.ToInt();
            }
            return _pageSize;
        }
        set
        {
            _pageSize = value;
            //修复报错：有一个无效 SelectedValue，因为它不在项目列表中
            //ddlPerPage.SelectedValue = _pageSize.ToString();
            ddlPerPage.SelectedIndex = ddlPerPage.Items.IndexOf(ddlPerPage.Items.FindByValue(_pageSize.ToString()));
        }
    }
    int _maxPageSize = 500;
    public int MaxPageSize
    {
        get
        {
            var maxPerPage = txtMaxPageSize.Value.ToInt();
            if (maxPerPage > 0)
            {
                _maxPageSize = maxPerPage.ToInt();
            }
            return _maxPageSize;
        }
        set
        {
            _maxPageSize = value;
            txtMaxPageSize.Value = _maxPageSize.ToString();
        }
    }

    public void Initialize()
    {
        if (ddlPerPage != null && ddlPerPage.Items.Count > 0)
        {
            ddlPerPage.SelectedIndex = 0;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            if (txtMaxPageSize.Value.ToInt() >= 500 && txtMaxPageSize.Value.ToInt() < 1000)
            {
                if (ddlPerPage.Items.FindByValue("500") == null)
                {
                    ddlPerPage.Items.Add("500");
                }
                if (ddlPerPage.Items.FindByValue(txtMaxPageSize.Value) == null)
                {
                    ddlPerPage.Items.Add(txtMaxPageSize.Value.ToString());
                }
            }
            else if (txtMaxPageSize.Value.ToInt() >= 1000 && txtMaxPageSize.Value.ToInt() < 2000)
            {
                if (ddlPerPage.Items.FindByValue("500") == null)
                {
                    ddlPerPage.Items.Add("500");
                }
                if (ddlPerPage.Items.FindByValue("1000") == null)
                {
                    ddlPerPage.Items.Add("1000");
                }
                if (ddlPerPage.Items.FindByValue(txtMaxPageSize.Value) == null)
                {
                    ddlPerPage.Items.Add(txtMaxPageSize.Value.ToString());
                }
            }
            else if (txtMaxPageSize.Value.ToInt() >= 2000 && ddlPerPage.Items.FindByValue(txtMaxPageSize.Value) == null)
            {
                if (ddlPerPage.Items.FindByValue("500") == null)
                {
                    ddlPerPage.Items.Add("500");
                }
                if (ddlPerPage.Items.FindByValue("1000") == null)
                {
                    ddlPerPage.Items.Add("1000");
                }
                if (ddlPerPage.Items.FindByValue("2000") == null)
                {
                    ddlPerPage.Items.Add("2000");
                }
                if (ddlPerPage.Items.FindByValue(txtMaxPageSize.Value) == null)
                {
                    ddlPerPage.Items.Add(txtMaxPageSize.Value.ToString());
                }
            }
        }
    }

    #region private void SetControl();
    /// <summary>
    /// 设置按钮的状态
    /// </summary>
    private void SetControl()
    {
        // 在中间的页面时
        lbtnFirst.Enabled = true;
        lbtnPrevious.Enabled = true;
        lbtnNext.Enabled = true;
        lbtnLast.Enabled = true;
        // 第一页时候
        if (PageIndex == 0)
        {
            lbtnFirst.Enabled = false;
            lbtnPrevious.Enabled = false;
            lbtnNext.Enabled = true;
            lbtnLast.Enabled = true;
        }
        // 第后页时候
        if (PageIndex == PageCount - 1)
        {
            lbtnFirst.Enabled = true;
            lbtnPrevious.Enabled = true;
            lbtnNext.Enabled = false;
            lbtnLast.Enabled = false;
        }
        // 只有1页或者没内容时
        if (PageCount < 2)
        {
            lbtnFirst.Enabled = false;
            lbtnPrevious.Enabled = false;
            lbtnNext.Enabled = false;
            lbtnLast.Enabled = false;
        }
        // 当前页面的信息
        if (AllowPaging)
        {
        }
        lblPageIndex.Text = PageCount > 0 ? (PageIndex + 1).ToString() : "0";
        lblPageCount.Text = PageCount.ToString();
        lblRowCount.Text = RowCount.ToString();
    }
    #endregion

    #region public void BindData(GridView gv, DataTable dt)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="gv">当前Grid</param>
    /// <param name="dt">数据源</param>
    public void BindData(GridView gv, DataTable dt)
    {
        // 绑定数据
        var e = new PageChangeEventArgs();
        e.Action = "BindData";
        BindData(gv, dt, e);
    }
    #endregion

    #region public void BindData(GridView gv, DataTable dt, PageChangeEventArgs e)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="gv">当前GridView</param>
    /// <param name="dt">数据源</param>
    /// <param name="e">事件</param>
    public void BindData(GridView gv, DataTable dt, PageChangeEventArgs e)
    {
        // 计算页面数
        if (RowCount == 0)
        {
            // 若是真分页不能执行这个程序（读取部分程序的），是假分页才可以执行这个程序
            if (dt != null) RowCount = dt.Rows.Count;
        }
        if (!Page.IsPostBack || e.Action.Equals("BindData"))
        {
            BindGoPage(PageCount);
        }

        if (dt != null)
        {
            gv.DataSource = dt;
            // 设置每页显示多少
            gv.PageSize = PageSize;
            // 页数不够了，进行调整
            if (gv.PageIndex >= PageCount)
            {
                gv.PageIndex = PageCount == 0 ? 0 : PageCount - 1;
            }
            else
            {
                // 这里是判断是真分页还是假分页
                if (dt != null && dt.Rows.Count <= PageSize)
                {
                    gv.PageIndex = 0;
                }
                else
                {
                    gv.PageIndex = PageIndex;
                }
            }
        }

        gv.DataBind();
        // 设置按钮的状态
        SetControl();
    }
    #endregion

    #region public void BindData<T>(GridView gv, List<T> ls)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="gv">当前Grid</param>
    /// <param name="ls">List数据源</param>
    public void BindData<T>(GridView gv, List<T> ls)
    {
        // 绑定数据
        var e = new PageChangeEventArgs();
        e.Action = "BindData";
        BindData(gv, ls, e);
    }
    #endregion

    #region public void BindData<T>(GridView gv, List<T> ls, PageChangeEventArgs e)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="gv">当前GridView</param>
    /// <param name="ls">List数据源</param>
    /// <param name="e">事件</param>
    public void BindData<T>(GridView gv, List<T> ls, PageChangeEventArgs e)
    {
        // 计算页面数
        if (RowCount == 0)
        {
            // 若是真分页不能执行这个程序（读取部分程序的），是假分页才可以执行这个程序
            if (ls != null) RowCount = ls.Count;
        }
        if (!Page.IsPostBack || e.Action.Equals("BindData"))
        {
            BindGoPage(PageCount);
        }

        if (ls != null)
        {
            gv.DataSource = ls;
            // 设置每页显示多少
            gv.PageSize = PageSize;
            // 页数不够了，进行调整
            if (gv.PageIndex >= PageCount)
            {
                gv.PageIndex = PageCount == 0 ? 0 : PageCount - 1;
            }
            else
            {
                // 这里是判断是真分页还是假分页
                if (ls.Count <= PageSize)
                {
                    gv.PageIndex = 0;
                }
                else
                {
                    gv.PageIndex = PageIndex;
                }
            }
        }

        gv.DataBind();
        // 设置按钮的状态
        SetControl();
    }
    #endregion

    #region public void BindData(Repeater rpt, DataTable dt)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="rpt">当前Repeater</param>
    /// <param name="dt">数据源</param>
    /// <param name="e">事件</param>
    public void BindData(Repeater rpt, DataTable dt)
    {
        // 绑定数据
        var e = new PageChangeEventArgs();
        e.Action = "BindData";
        BindData(rpt, dt, e);
    }
    #endregion

    #region public void BindData(Repeater rpt, DataTable dt, PageChangeEventArgs e)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="rpt">当前Repeater</param>
    /// <param name="dt">数据源</param>
    /// <param name="e">事件</param>
    public void BindData(Repeater rpt, DataTable dt, PageChangeEventArgs e)
    {
        // 计算页面数
        if (RowCount == 0)
        {
            // 若是真分页不能执行这个程序（读取部分程序的），是假分页才可以执行这个程序
            if (dt != null) RowCount = dt.Rows.Count;
        }
        if (!Page.IsPostBack || e.Action.Equals("BindData"))
        {
            BindGoPage(PageCount);
        }

        if (dt != null) rpt.DataSource = dt;
        // 设置每页显示多少
        //rpt.PageSize = PageSize;
        // 页数不够了，进行调整
        //if (rpt.PageIndex >= PageCount)
        //{
        //    rpt.PageIndex = PageCount == 0 ? 0 : PageCount - 1;
        //}
        //else
        //{
        //    // 这里是判断是真分页还是假分页
        //    if (dt != null && dt.Rows.Count <= PageSize)
        //    {
        //        rpt.PageIndex = 0;
        //    }
        //    else
        //    {
        //        rpt.PageIndex = PageIndex;
        //    }
        //}
        rpt.DataBind();
        // 设置按钮的状态
        SetControl();
    }
    #endregion

    #region public void BindData<T>(Repeater rpt, List<T> ls)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="rpt">当前Repeater</param>
    /// <param name="ls">List数据源</param>
    public void BindData<T>(Repeater rpt, List<T> ls)
    {
        // 绑定数据
        var e = new PageChangeEventArgs();
        e.Action = "BindData";
        BindData(rpt, ls, e);
    }
    #endregion

    #region public void BindData<T>(Repeater rpt, List<T> ls, PageChangeEventArgs e)
    /// <summary>
    /// 页面不存在添加功能
    /// </summary>
    /// <param name="rpt">当前Repeater</param>
    /// <param name="ls">List数据源</param>
    /// <param name="e">事件</param>
    public void BindData<T>(Repeater rpt, List<T> ls, PageChangeEventArgs e)
    {
        // 计算页面数
        if (RowCount == 0)
        {
            // 若是真分页不能执行这个程序（读取部分程序的），是假分页才可以执行这个程序
            if (ls != null) RowCount = ls.Count;
        }
        if (!Page.IsPostBack || e.Action.Equals("BindData"))
        {
            BindGoPage(PageCount);
        }

        if (ls != null) rpt.DataSource = ls;
        // 设置每页显示多少
        //rpt.PageSize = PageSize;
        // 页数不够了，进行调整
        //if (rpt.PageIndex >= PageCount)
        //{
        //    rpt.PageIndex = PageCount == 0 ? 0 : PageCount - 1;
        //}
        //else
        //{
        //    // 这里是判断是真分页还是假分页
        //    if (dt != null && dt.Rows.Count <= PageSize)
        //    {
        //        rpt.PageIndex = 0;
        //    }
        //    else
        //    {
        //        rpt.PageIndex = PageIndex;
        //    }
        //}
        rpt.DataBind();
        // 设置按钮的状态
        SetControl();
    }
    #endregion

    /// <summary>
    /// 总共有几页的设置
    /// </summary>
    /// <param name="pageCount">页数</param>
    private void BindGoPage(int pageCount)
    {
        // 这里是为了优化超级多的数据时的处理方法
        var step = 1;
        if (pageCount >= 200 && pageCount < 500)
        {
            step = 5;
        }
        else if (pageCount >= 500 && pageCount < 1000)
        {
            step = 10;
        }
        else if (pageCount >= 1000 && pageCount < 5000)
        {
            step = 25;
        }
        else if (pageCount >= 5000 && pageCount < 10000)
        {
            step = 50;
        }
        else if (pageCount >= 10000)
        {
            step = 1000;
        }

        ddlGoPage.Items.Clear();
        for (var i = 1; i < pageCount + step; i += step)
        {
            if (step != 1 && i != 1)
            {
                ddlGoPage.Items.Add((i - 1).ToString());
            }
            else
            {
                ddlGoPage.Items.Add(i.ToString());
            }
        }
        WebUtil.SetDropDownListValue(ddlGoPage, (PageIndex + 1).ToString());
    }

    protected void ddlGoPage_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        OnPageChange(new PageChangeEventArgs(sender, "GoPage"));
    }

    protected void lbtnFirst_Click(object sender, EventArgs e)
    {
        OnPageChange(new PageChangeEventArgs(sender, "First"));
    }

    protected void lbtnPrevious_Click(object sender, EventArgs e)
    {
        OnPageChange(new PageChangeEventArgs(sender, "Previous"));
    }

    protected void lbtnLast_Click(object sender, EventArgs e)
    {
        OnPageChange(new PageChangeEventArgs(sender, "Last"));
    }

    protected void lbtnNext_Click(object sender, EventArgs e)
    {
        OnPageChange(new PageChangeEventArgs(sender, "Next"));
    }

    protected void ddlPerPage_OnSelectedIndexChanged(object sender, EventArgs e)
    {
        OnPageChange(new PageChangeEventArgs(sender, "PageSizeChanged"));
    }

    public event PageChangeHandler PageChange;

    protected virtual void OnPageChange(PageChangeEventArgs e)
    {
        switch (e.Action)
        {
            case "":
            case "Search":
            case "Sorting":
            case "RowEditing":
            case "RowCancelingEdit":
            case "RowUpdating":
            case "Delete":
            case "Refresh":
                break;
            case "PageLoad":
            case "BindData":
            case "First":
            case "PageSizeChanged":
                PageIndex = 0;
                BindGoPage(PageCount);
                break;
            case "Previous":
                PageIndex--;
                break;
            case "Next":
                PageIndex++;
                break;
            case "Last":
                PageIndex = PageCount - 1;
                break;
            case "GoPage":
                PageIndex = ddlGoPage.SelectedValue.ToInt() - 1;
                break;
            default:
                PageIndex = 0;
                break;
        }
        if (PageChange != null)
        {
            PageChange(this, e);
        }
    }
}

public class PageChangeEventArgs : EventArgs
{
    private string _action = string.Empty;
    public string Action
    {
        get => _action;
        set => _action = value;
    }

    public PageChangeEventArgs()
    {
    }

    public PageChangeEventArgs(object sender, string paramAction)
    {
        Action = paramAction;

    }
}

/// <summary>
/// 自定义翻页控件的页码委托
/// </summary>
/// <param name="sender"></param>
/// <param name="e"></param>
public delegate void PageChangeHandler(object sender, PageChangeEventArgs e);