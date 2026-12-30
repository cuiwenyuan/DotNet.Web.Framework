using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.SessionState;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;
using System.Data;

namespace DotNet.WebApplication.Modules.ITAMS.Tools
{

    /// <summary>
    /// HardwareAsset
    /// </summary>
    public class HardwareAsset : IHttpHandler, IRequiresSessionState
    {
        //当前用户
        CurrentUserInfo _currentUserInfo = null;
        public void ProcessRequest(HttpContext context)
        {
            if (!WebUtil.UserIsLogon())
            {
                context.Response.Write(new AshxResult().Fail("尚未登录或已登录超时，请先登录！"));
                return;
            }
            //获取当前用户
            if (HttpContext.Current != null && HttpContext.Current.Session != null)
            {
                _currentUserInfo = (CurrentUserInfo)HttpContext.Current.Session["UserInfo"];
            }
            //取得处事类型
            var action = RequestUtil.GetQueryString("action").ToLower();
            switch (action)
            {
                //SummaryReport统计
                case "summaryreport":
                    SummaryReport(context);
                    break;
                //获取清单
                case "getlist":
                    GetList(context);
                    break;
                //获取实体
                case "getentity":
                    GetEntity(context);
                    break;
                //添加
                case "add":
                    Add(context);
                    break;
                //修改
                case "edit":
                    Edit(context);
                    break;
                //删除
                case "delete":
                    Delete(context);
                    break;
                //撤销删除
                case "undodelete":
                    UndoDelete(context);
                    break;
                //启用
                case "enable":
                    Enable(context);
                    break;
                //禁用
                case "disable":
                    Disable(context);
                    break;
                //默认
                default:
                    Default(context);
                    break;
            }
        }

        #region 获取汇总报表SummaryReport
        private void SummaryReport(HttpContext context)
        {
            //检查操作权限（与 ITAMS/Default.aspx 首页门槛一致：管理员、ITAMSAdmin、ITAMSGuest 及以上角色）
            if (!CheckAction("HardwareAsset.Get", "查看汇总报表"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看汇总报表！"));
                return;
            }
            //获取参数
            var days = RequestUtil.GetInt("Days", 30);
            if (days < 1 || days > 3660)
            {
                context.Response.Write(new AshxResult().Fail("查询天数必须在 1 到 3660 之间！"));
                return;
            }
            var startTime = RequestUtil.GetString("SystemStartDate");
            if (!startTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(startTime))
            {
                context.Response.Write(new AshxResult().Fail("开始日期格式不正确！"));
                return;
            }
            var endTime = RequestUtil.GetString("SystemEndDate");
            if (!endTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(endTime))
            {
                context.Response.Write(new AshxResult().Fail("结束日期格式不正确！"));
                return;
            }
            if (!startTime.IsNullOrEmpty() && !endTime.IsNullOrEmpty() && DateTime.Parse(startTime) > DateTime.Parse(endTime))
            {
                context.Response.Write(new AshxResult().Fail("开始日期不能大于结束日期！"));
                return;
            }
            var isScraped = RequestUtil.GetString("IsScraped");
            var group = RequestUtil.GetString("Group");
            DataTable dt = null;
            if (group.Equals("Type", StringComparison.OrdinalIgnoreCase))
            {
                dt = new HardwareAssetManager().GetSummaryByType(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isScraped: isScraped);
            }
            else if (group.Equals("Brand", StringComparison.OrdinalIgnoreCase))
            {
                dt = new HardwareAssetManager().GetSummaryByBrand(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isScraped: isScraped);
            }
            else if (group.Equals("Supplier", StringComparison.OrdinalIgnoreCase))
            {
                dt = new HardwareAssetManager().GetSummaryBySupplier(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isScraped: isScraped);
            }
            else if (group.Equals("OS", StringComparison.OrdinalIgnoreCase))
            {
                dt = new HardwareAssetManager().GetSummaryByOs(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isScraped: isScraped);
            }
            else if (group.Equals("CurrentStatus", StringComparison.OrdinalIgnoreCase))
            {
                dt = new HardwareAssetManager().GetSummaryByCurrentStatus(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isScraped: isScraped);
            }
            else if (group.Equals("PurchaseYear", StringComparison.OrdinalIgnoreCase))
            {
                dt = new HardwareAssetManager().GetSummaryByPurchaseYear(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isScraped: isScraped);
            }
            else
            {
                dt = new HardwareAssetManager().GetSummaryByType(days: days, startPurchaseDate: startTime, endPurchaseDate: endTime, isScraped: isScraped);
            }

            //var sb = Pool.StringBuilder.Get();
            //sb.Append("{\"data\": ");
            //if (dt != null)
            //{
            //    sb.Append(JsonUtil.DataTableToJson(dt));
            //}
            //sb.Append("}");
            //context.Response.Write(sb.Put());

            context.Response.Write(new AshxResult().Success("获取成功！", dt));
            return;
        }
        #endregion

        #region GetList获取清单
        private void GetList(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.List", "获取清单"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看清单！"));
                return;
            }
            var recordCount = 0;
            var list = new List<HardwareAssetEntity>();
            //获取参数
            var pageNo = RequestUtil.GetInt("pageNo", 1);
            var pageSize = RequestUtil.GetInt("pageSize", 20);
            if (pageSize < 0 || pageSize > 10000)
            {
                context.Response.Write(new AshxResult().Fail("请提供合法的每页记录数！"));
                return;
            }
            var startTime = RequestUtil.GetString("startTime");
            if (!startTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(startTime))
            {
                context.Response.Write(new AshxResult().Fail("请提供合法的开始时间！"));
                return;
            }
            var endTime = RequestUtil.GetString("endTime");
            if (!endTime.IsNullOrEmpty() && !ValidateUtil.IsDateTime(endTime))
            {
                context.Response.Write(new AshxResult().Fail("请提供合法的结束日期！"));
                return;
            }
            var searchKey = RequestUtil.GetString("searchKey");
            var sortExpression = RequestUtil.GetString("sortExpression");
            if (sortExpression.IsNullOrEmpty())
            {
                sortExpression = "Id";
            }
            var sortDirection = RequestUtil.GetString("sortDirection");
            if (sortDirection.IsNullOrEmpty())
            {
                sortDirection = "DESC";
            }

            try
            {
                list = new HardwareAssetManager(_currentUserInfo).GetDataTableByPage(string.Empty, string.Empty,
                string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize,
                sortExpression: sortExpression, sortDirection: sortDirection, showDisabled: false, showDeleted: false).ToList<HardwareAssetEntity>();
                context.Response.Write(new AshxResult().Success("获取成功！", list));
                return;
            }
            catch (Exception ex)
            {
                LogUtil.WriteException(ex);
                context.Response.Write(new AshxResult().Fail("获取失败，请重试！", string.Empty));
                return;
            }
        }
        #endregion

        #region GetEntity获取实体
        private void GetEntity(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.View", "获取实体"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看！"));
                return;
            }
            HardwareAssetEntity entity = null;
            //获取参数
            //编号
            var id = RequestUtil.GetInt("Id", 0);
            if (id == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请选择记录编号！"));
                return;
            }
            else
            {
                entity = new HardwareAssetManager(_currentUserInfo).GetEntity(id);
                if (entity == null)
                {
                    context.Response.Write(new AshxResult().Success("记录不存在！", string.Empty));
                    return;
                }
            }

            context.Response.Write(new AshxResult().Success("获取成功！", entity));
            return;
        }
        #endregion

        #region Add添加
        private void Add(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.Add", "添加"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加！"));
                return;
            }
            //获取参数
            //资产编码
            var assetCode = RequestUtil.GetString("AssetCode");
            //资产名称
            var assetName = RequestUtil.GetString("AssetName");
            if (assetName.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入资产名称！"));
                return;
            }
            //使用公司
            var currentCompany = RequestUtil.GetString("CurrentCompany");
            //使用部门
            var currentDepartment = RequestUtil.GetString("CurrentDepartment");
            //存放地点
            var currentLocation = RequestUtil.GetString("CurrentLocation");
            //负责人
            var currentOwner = RequestUtil.GetString("CurrentOwner");
            //当前使用人账号
            var currentUserName = RequestUtil.GetString("CurrentUserName");
            //当前使用人
            var currentUser = RequestUtil.GetString("CurrentUser");
            //类别编号
            var typeId = RequestUtil.GetInt("TypeId", 0);
            if (typeId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入类别编号！"));
                return;
            }
            //类别
            var typeName = RequestUtil.GetString("TypeName");
            //品牌
            var brand = RequestUtil.GetString("Brand");
            //型号
            var model = RequestUtil.GetString("Model");
            //内部编码
            var internalCode = RequestUtil.GetString("InternalCode");
            //固定资产编码
            var fixAssetCode = RequestUtil.GetString("FixAssetCode");
            //采购日期
            var purchaseDate = RequestUtil.GetString("PurchaseDate");
            if (purchaseDate.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入采购日期！"));
                return;
            }
            //采购价格
            var purchasePrice = RequestUtil.GetDecimal("PurchasePrice", 0M);
            //初次使用者
            var firstUser = RequestUtil.GetString("FirstUser");
            //服务编号
            var serviceTag = RequestUtil.GetString("ServiceTag");
            //快速服务代码
            var expressServiceTag = RequestUtil.GetString("ExpressServiceTag");
            //操作系统
            var os = RequestUtil.GetString("Os");
            //CPU
            var cpu = RequestUtil.GetString("Cpu");
            //硬盘
            var hardDisk = RequestUtil.GetString("HardDisk");
            //内存
            var memory = RequestUtil.GetString("Memory");
            //显示器
            var monitor = RequestUtil.GetString("Monitor");
            //配置
            var configuration = RequestUtil.GetString("Configuration");
            //当前状态
            var currentStatus = RequestUtil.GetString("CurrentStatus");
            if (currentStatus.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入当前状态！"));
                return;
            }
            //供应商编码
            var supplierCode = RequestUtil.GetString("SupplierCode");
            //供应商名称
            var supplierName = RequestUtil.GetString("SupplierName");
            //备注
            var remark = RequestUtil.GetString("Remark");
            //是否报废
            var isScraped = RequestUtil.GetInt("IsScraped", 0);
            //if (isScraped == 0)
            //{
            //context.Response.Write(new AshxResult().Fail("对不起，请输入是否报废！"));
            //return;
            //}
            //报废日期
            var scrapedDate = RequestUtil.GetString("ScrapedDate");

            var result = string.Empty;
            var entity = new HardwareAssetEntity();
            var manager = new HardwareAssetManager(_currentUserInfo);
            entity.AssetCode = Utils.DropHtml(assetCode);
            entity.AssetName = Utils.DropHtml(assetName);
            entity.CurrentCompany = Utils.DropHtml(currentCompany);
            entity.CurrentDepartment = Utils.DropHtml(currentDepartment);
            entity.CurrentLocation = Utils.DropHtml(currentLocation);
            entity.CurrentOwner = Utils.DropHtml(currentOwner);
            entity.CurrentUserName = Utils.DropHtml(currentUserName);
            entity.CurrentUser = Utils.DropHtml(currentUser);
            entity.TypeId = typeId;
            entity.TypeName = Utils.DropHtml(typeName);
            entity.Brand = Utils.DropHtml(brand);
            entity.Model = Utils.DropHtml(model);
            entity.InternalCode = Utils.DropHtml(internalCode);
            entity.FixAssetCode = Utils.DropHtml(fixAssetCode);
            entity.PurchaseDate = DateTime.Parse(purchaseDate);
            entity.PurchasePrice = purchasePrice;
            entity.FirstUser = Utils.DropHtml(firstUser);
            entity.ServiceTag = Utils.DropHtml(serviceTag);
            entity.ExpressServiceTag = Utils.DropHtml(expressServiceTag);
            entity.Os = Utils.DropHtml(os);
            entity.Cpu = Utils.DropHtml(cpu);
            entity.HardDisk = Utils.DropHtml(hardDisk);
            entity.Memory = Utils.DropHtml(memory);
            entity.Monitor = Utils.DropHtml(monitor);
            entity.Configuration = Utils.DropHtml(configuration);
            entity.CurrentStatus = Utils.DropHtml(currentStatus);
            entity.SupplierCode = Utils.DropHtml(supplierCode);
            entity.SupplierName = Utils.DropHtml(supplierName);
            entity.Remark = Utils.DropHtml(remark);
            entity.IsScraped = isScraped;
            entity.ScrapedDate = DateTime.Parse(scrapedDate);

            result = manager.AddEntity(entity);
            if (!result.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Success("保存成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("保存失败，请重试！"));
                return;
            }
        }
        #endregion

        #region Edit修改
        private void Edit(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.Edit", "修改"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限修改！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetInt("id", 0);
            if (id == 0)
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var manager = new HardwareAssetManager(_currentUserInfo);
            var entity = manager.GetEntity(id);
            if (entity == null)
            {
                context.Response.Write(new AshxResult().Fail("请选择正确的记录！"));
                return;
            }
            //资产编码
            var assetCode = RequestUtil.GetString("AssetCode");
            //资产名称
            var assetName = RequestUtil.GetString("AssetName");
            if (assetName.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入资产名称！"));
                return;
            }
            //使用公司
            var currentCompany = RequestUtil.GetString("CurrentCompany");
            //使用部门
            var currentDepartment = RequestUtil.GetString("CurrentDepartment");
            //存放地点
            var currentLocation = RequestUtil.GetString("CurrentLocation");
            //负责人
            var currentOwner = RequestUtil.GetString("CurrentOwner");
            //当前使用人账号
            var currentUserName = RequestUtil.GetString("CurrentUserName");
            //当前使用人
            var currentUser = RequestUtil.GetString("CurrentUser");
            //类别编号
            var typeId = RequestUtil.GetInt("TypeId", 0);
            if (typeId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入类别编号！"));
                return;
            }
            //类别
            var typeName = RequestUtil.GetString("TypeName");
            //品牌
            var brand = RequestUtil.GetString("Brand");
            //型号
            var model = RequestUtil.GetString("Model");
            //内部编码
            var internalCode = RequestUtil.GetString("InternalCode");
            //固定资产编码
            var fixAssetCode = RequestUtil.GetString("FixAssetCode");
            //采购日期
            var purchaseDate = RequestUtil.GetString("PurchaseDate");
            if (purchaseDate.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入采购日期！"));
                return;
            }
            //采购价格
            var purchasePrice = RequestUtil.GetDecimal("PurchasePrice", 0M);
            //初次使用者
            var firstUser = RequestUtil.GetString("FirstUser");
            //服务编号
            var serviceTag = RequestUtil.GetString("ServiceTag");
            //快速服务代码
            var expressServiceTag = RequestUtil.GetString("ExpressServiceTag");
            //操作系统
            var os = RequestUtil.GetString("Os");
            //CPU
            var cpu = RequestUtil.GetString("Cpu");
            //硬盘
            var hardDisk = RequestUtil.GetString("HardDisk");
            //内存
            var memory = RequestUtil.GetString("Memory");
            //显示器
            var monitor = RequestUtil.GetString("Monitor");
            //配置
            var configuration = RequestUtil.GetString("Configuration");
            //当前状态
            var currentStatus = RequestUtil.GetString("CurrentStatus");
            if (currentStatus.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入当前状态！"));
                return;
            }
            //供应商编码
            var supplierCode = RequestUtil.GetString("SupplierCode");
            //供应商名称
            var supplierName = RequestUtil.GetString("SupplierName");
            //备注
            var remark = RequestUtil.GetString("Remark");
            //是否报废
            var isScraped = RequestUtil.GetInt("IsScraped", 0);
            //if (isScraped == 0)
            //{
            //context.Response.Write(new AshxResult().Fail("对不起，请输入是否报废！"));
            //return;
            //}
            //报废日期
            var scrapedDate = RequestUtil.GetString("ScrapedDate");

            var result = 0;
            entity.AssetCode = Utils.DropHtml(assetCode);
            entity.AssetName = Utils.DropHtml(assetName);
            entity.CurrentCompany = Utils.DropHtml(currentCompany);
            entity.CurrentDepartment = Utils.DropHtml(currentDepartment);
            entity.CurrentLocation = Utils.DropHtml(currentLocation);
            entity.CurrentOwner = Utils.DropHtml(currentOwner);
            entity.CurrentUserName = Utils.DropHtml(currentUserName);
            entity.CurrentUser = Utils.DropHtml(currentUser);
            entity.TypeId = typeId;
            entity.TypeName = Utils.DropHtml(typeName);
            entity.Brand = Utils.DropHtml(brand);
            entity.Model = Utils.DropHtml(model);
            entity.InternalCode = Utils.DropHtml(internalCode);
            entity.FixAssetCode = Utils.DropHtml(fixAssetCode);
            entity.PurchaseDate = DateTime.Parse(purchaseDate);
            entity.PurchasePrice = purchasePrice;
            entity.FirstUser = Utils.DropHtml(firstUser);
            entity.ServiceTag = Utils.DropHtml(serviceTag);
            entity.ExpressServiceTag = Utils.DropHtml(expressServiceTag);
            entity.Os = Utils.DropHtml(os);
            entity.Cpu = Utils.DropHtml(cpu);
            entity.HardDisk = Utils.DropHtml(hardDisk);
            entity.Memory = Utils.DropHtml(memory);
            entity.Monitor = Utils.DropHtml(monitor);
            entity.Configuration = Utils.DropHtml(configuration);
            entity.CurrentStatus = Utils.DropHtml(currentStatus);
            entity.SupplierCode = Utils.DropHtml(supplierCode);
            entity.SupplierName = Utils.DropHtml(supplierName);
            entity.Remark = Utils.DropHtml(remark);
            entity.IsScraped = isScraped;
            entity.ScrapedDate = DateTime.Parse(scrapedDate);

            result = manager.UpdateEntity(entity);
            if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("保存成功！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("保存失败，请重试！"));
                return;
            }
        }
        #endregion

        #region Delete删除
        private void Delete(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.Delete", "删除"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限删除！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            //是否被用过
            //if (new HardwareAssetManager(_currentUserInfo).IsUsed(ids, HardwareAssetEntity.CurrentTableName, HardwareAssetEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new HardwareAssetManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.SetDeleted(ids, true, true);
            //result = manager.SetDeleted(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("删除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("删除成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("删除失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region UndoDelete撤销删除
        private void UndoDelete(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.UndoDelete", "撤销删除"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限撤销删除！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            var manager = new HardwareAssetManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.UndoSetDeleted(ids, true, true);
            //result = manager.UndoSetDeleted(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("撤销删除成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("撤销删除成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("撤销删除失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region Enable启用
        private void Enable(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.Enable", "启用"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限启用！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            var manager = new HardwareAssetManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.SetEnabled(ids, true, true);
            //result = manager.SetEnabled(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("启用成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("启用成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("启用失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region Disable禁用
        private void Disable(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("HardwareAsset.Disable", "禁用"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限禁用！"));
                return;
            }
            //获取参数
            var id = RequestUtil.GetString("id");
            if (id.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("尚未选择记录，请重试！"));
                return;
            }
            var ids = id.Split(',');
            foreach (var i in ids)
            {
                if (!ValidateUtil.IsInt(i))
                {
                    context.Response.Write(new AshxResult().Fail("所选记录编号有误，请重试！"));
                    return;
                }
            }
            var recordCount = ids.Count();
            var result = 0;
            var manager = new HardwareAssetManager(_currentUserInfo);
            var errorMessage = @"请重试！";
            result = manager.SetDisabled(ids, true);
            //result = manager.SetDisabled(ids, out errorMessage);
            if (result == recordCount)
            {
                context.Response.Write(new AshxResult().Success("禁用成功" + result + "条！"));
                return;
            }
            else if (result > 0)
            {
                context.Response.Write(new AshxResult().Success("禁用成功" + result + "条，失败" + (recordCount - result) + "条！"));
                return;
            }
            else
            {
                context.Response.Write(new AshxResult().Fail("禁用失败" + (recordCount - result) + "条，" + errorMessage + "！"));
                return;
            }
        }
        #endregion

        #region Default默认
        private void Default(HttpContext context)
        {
            context.Response.Write(new AshxResult().Fail("未找到您要的操作！"));
            return;
        }
        #endregion

        #region 检查操作权限
        private bool CheckAction(string code, string message)
        {
            var result = false;
            var basePage = new BasePage();
            // 管理员
            if (_currentUserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled)
            {
                result = true;
            }
            if (!result && basePage.IsAuthorized(code))
            {
                result = true;
            }
            if (!result && code.EndsWith(".Audit"))
            {
                if (basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSHardwareAssetAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoAudit"))
            {
                if (basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSHardwareAssetAuditor"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Cancel"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSHardwareAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoCancel"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSHardwareAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Delete"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSHardwareAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".UndoDelete"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSHardwareAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && (code.EndsWith(".Add") || code.EndsWith(".Save")))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSHardwareAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Edit"))
            {
                if (basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSHardwareAssetOperator"))
                {
                    result = true;
                }
            }
            if (!result && code.EndsWith(".Get"))
            {
                if (basePage.IsUserInRole("ITAMSGuest") || basePage.IsUserInRole("ITAMSGuest") || basePage.IsUserInRole("ITAMSHardwareAssetGuest") ||
                    basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSOperator") || basePage.IsUserInRole("ITAMSHardwareAssetOperator") ||
                    basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSAuditor") || basePage.IsUserInRole("ITAMSHardwareAssetAuditor") ||
                    basePage.IsUserInRole("ITAMSSupervisor") || basePage.IsUserInRole("ITAMSSupervisor") || basePage.IsUserInRole("ITAMSHardwareAssetSupervisor"))
                {
                    result = true;
                }
            }
            if (!result && (basePage.IsUserInRole("ITAMSAdmin") || basePage.IsUserInRole("ITAMSAdmin") || basePage.IsUserInRole("ITAMSHardwareAssetAdmin")))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

