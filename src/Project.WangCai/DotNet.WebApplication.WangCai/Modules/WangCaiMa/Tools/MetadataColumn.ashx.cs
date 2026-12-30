using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.SessionState;
using DotNet.Model;
using DotNet.Util;
using DotNet.Business;

namespace DotNet.WebApplication.Modules.WangCaiMa.Tools
{

    /// <summary>
    /// MetadataColumn
    /// </summary>
    public class MetadataColumn : IHttpHandler, IRequiresSessionState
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
            //写操作强制 POST 并校验同源（读操作白名单内放行 GET）
            if (!DotNet.WebApplication.Tools.AshxWriteGuard.Guard(context, action))
            {
                return;
            }
            switch (action)
            {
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

        #region GetList获取清单
        private void GetList(HttpContext context)
        {
            //检查操作权限
            if (!CheckAction("MetadataColumn.List", "获取清单"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看清单！"));
                return;
            }
            var recordCount = 0;
            var list = new List<MetadataColumnEntity>();
            //获取参数
            var pageNo = RequestUtil.GetInt("pageNo", 1);
            var pageSize = RequestUtil.GetInt("pageSize", 20);
            if (pageSize < 1 || pageSize > 1000)
            {
                context.Response.Write(new AshxResult().Fail("请提供合法的每页记录数（1~1000）！"));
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
                list = new MetadataColumnManager(_currentUserInfo).GetDataTableByPage(string.Empty, string.Empty,
                string.Empty, startTime, endTime, searchKey, out recordCount, pageNo: pageNo, pageSize: pageSize,
                sortExpression: sortExpression, sortDirection: sortDirection, showDisabled: false, showDeleted: false).ToList<MetadataColumnEntity>();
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
            if (!CheckAction("MetadataColumn.View", "获取实体"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限查看！"));
                return;
            }
            MetadataColumnEntity entity = null;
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
                entity = new MetadataColumnManager(_currentUserInfo).GetEntity(id);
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
            if (!CheckAction("MetadataColumn.Add", "添加"))
            {
                context.Response.Write(new AshxResult().Fail("您没有权限添加！"));
                return;
            }
            //获取参数
            //表编号
            var tableId = RequestUtil.GetInt("TableId", 0);
            if (tableId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入表编号！"));
                return;
            }
            //表名
            var tableName = RequestUtil.GetString("TableName");
            //字段/列名
            var columnName = RequestUtil.GetString("ColumnName");
            if (columnName.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入字段/列名！"));
                return;
            }
            //字段/列描述
            var columnDescription = RequestUtil.GetString("ColumnDescription");
            //属性名
            var propertyName = RequestUtil.GetString("PropertyName");
            //属性描述
            var propertyDescription = RequestUtil.GetString("PropertyDescription");
            //标签文本
            var labelName = RequestUtil.GetString("LabelName");
            //标签中文文本
            var labelChineseName = RequestUtil.GetString("LabelChineseName");
            //数据域类型
            var domainType = RequestUtil.GetString("DomainType");
            //数据类型
            var dataType = RequestUtil.GetString("DataType");
            //主键
            var isPrimaryKey = RequestUtil.GetInt("IsPrimaryKey", 0);
            //if (isPrimaryKey == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入主键！"));
                //return;
            //}
            //自增
            var isIdentity = RequestUtil.GetInt("IsIdentity", 0);
            //if (isIdentity == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入自增！"));
                //return;
            //}
            //允许为空
            var allowNull = RequestUtil.GetInt("AllowNull", 0);
            if (allowNull == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入允许为空！"));
                return;
            }
            //长度
            var length = RequestUtil.GetInt("Length", 0);
            //精度
            var precision = RequestUtil.GetInt("Precision", 0);
            //刻度
            var scale = RequestUtil.GetInt("Scale", 0);
            //默认值
            var defaultValue = RequestUtil.GetString("DefaultValue");
            //前端输入类型
            var inputType = RequestUtil.GetString("InputType");
            //索引
            var isIndexed = RequestUtil.GetInt("IsIndexed", 0);
            //if (isIndexed == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入索引！"));
                //return;
            //}
            //索引类型
            var indexType = RequestUtil.GetString("IndexType");
            //备注
            var description = RequestUtil.GetString("Description");

            var result = string.Empty;
            var entity = new MetadataColumnEntity();
            var manager = new MetadataColumnManager(_currentUserInfo);
            entity.TableId = tableId;
            entity.TableName = Utils.DropHtml(tableName);
            entity.ColumnName = Utils.DropHtml(columnName);
            entity.ColumnDescription = Utils.DropHtml(columnDescription);
            entity.PropertyName = Utils.DropHtml(propertyName);
            entity.PropertyDescription = Utils.DropHtml(propertyDescription);
            entity.LabelName = Utils.DropHtml(labelName);
            entity.LabelChineseName = Utils.DropHtml(labelChineseName);
            entity.DomainType = Utils.DropHtml(domainType);
            entity.DataType = Utils.DropHtml(dataType);
            entity.IsPrimaryKey = isPrimaryKey;
            entity.IsIdentity = isIdentity;
            entity.AllowNull = allowNull;
            entity.Length = length;
            entity.Precision = precision;
            entity.Scale = scale;
            entity.DefaultValue = Utils.DropHtml(defaultValue);
            entity.InputType = Utils.DropHtml(inputType);
            entity.IsIndexed = isIndexed;
            entity.IndexType = Utils.DropHtml(indexType);
            entity.Description = Utils.DropHtml(description);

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
            if (!CheckAction("MetadataColumn.Edit", "修改"))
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
            var manager = new MetadataColumnManager(_currentUserInfo);
            var entity = manager.GetEntity(id);
            if (entity == null)
            {
                context.Response.Write(new AshxResult().Fail("请选择正确的记录！"));
                return;
            }
            //表编号
            var tableId = RequestUtil.GetInt("TableId", 0);
            if (tableId == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入表编号！"));
                return;
            }
            //表名
            var tableName = RequestUtil.GetString("TableName");
            //字段/列名
            var columnName = RequestUtil.GetString("ColumnName");
            if (columnName.IsNullOrEmpty())
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入字段/列名！"));
                return;
            }
            //字段/列描述
            var columnDescription = RequestUtil.GetString("ColumnDescription");
            //属性名
            var propertyName = RequestUtil.GetString("PropertyName");
            //属性描述
            var propertyDescription = RequestUtil.GetString("PropertyDescription");
            //标签文本
            var labelName = RequestUtil.GetString("LabelName");
            //标签中文文本
            var labelChineseName = RequestUtil.GetString("LabelChineseName");
            //数据域类型
            var domainType = RequestUtil.GetString("DomainType");
            //数据类型
            var dataType = RequestUtil.GetString("DataType");
            //主键
            var isPrimaryKey = RequestUtil.GetInt("IsPrimaryKey", 0);
            //if (isPrimaryKey == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入主键！"));
                //return;
            //}
            //自增
            var isIdentity = RequestUtil.GetInt("IsIdentity", 0);
            //if (isIdentity == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入自增！"));
                //return;
            //}
            //允许为空
            var allowNull = RequestUtil.GetInt("AllowNull", 0);
            if (allowNull == 0)
            {
                context.Response.Write(new AshxResult().Fail("对不起，请输入允许为空！"));
                return;
            }
            //长度
            var length = RequestUtil.GetInt("Length", 0);
            //精度
            var precision = RequestUtil.GetInt("Precision", 0);
            //刻度
            var scale = RequestUtil.GetInt("Scale", 0);
            //默认值
            var defaultValue = RequestUtil.GetString("DefaultValue");
            //前端输入类型
            var inputType = RequestUtil.GetString("InputType");
            //索引
            var isIndexed = RequestUtil.GetInt("IsIndexed", 0);
            //if (isIndexed == 0)
            //{
                //context.Response.Write(new AshxResult().Fail("对不起，请输入索引！"));
                //return;
            //}
            //索引类型
            var indexType = RequestUtil.GetString("IndexType");
            //备注
            var description = RequestUtil.GetString("Description");

            var result = 0;
            entity.TableId = tableId;
            entity.TableName = Utils.DropHtml(tableName);
            entity.ColumnName = Utils.DropHtml(columnName);
            entity.ColumnDescription = Utils.DropHtml(columnDescription);
            entity.PropertyName = Utils.DropHtml(propertyName);
            entity.PropertyDescription = Utils.DropHtml(propertyDescription);
            entity.LabelName = Utils.DropHtml(labelName);
            entity.LabelChineseName = Utils.DropHtml(labelChineseName);
            entity.DomainType = Utils.DropHtml(domainType);
            entity.DataType = Utils.DropHtml(dataType);
            entity.IsPrimaryKey = isPrimaryKey;
            entity.IsIdentity = isIdentity;
            entity.AllowNull = allowNull;
            entity.Length = length;
            entity.Precision = precision;
            entity.Scale = scale;
            entity.DefaultValue = Utils.DropHtml(defaultValue);
            entity.InputType = Utils.DropHtml(inputType);
            entity.IsIndexed = isIndexed;
            entity.IndexType = Utils.DropHtml(indexType);
            entity.Description = Utils.DropHtml(description);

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
            if (!CheckAction("MetadataColumn.Delete", "删除"))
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
            //if (new MetadataColumnManager(_currentUserInfo).IsUsed(ids, MetadataColumnEntity.CurrentTableName, MetadataColumnEntity.FieldId, checkUserCompany: false))
            //{
            //    context.Response.Write(new AshxResult().Fail("无法删除所选记录，此数据已被使用！"));
            //    return;
            //}
            var recordCount = ids.Count();
            var result = 0;
            var manager = new MetadataColumnManager(_currentUserInfo);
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
            if (!CheckAction("MetadataColumn.UndoDelete", "撤销删除"))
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
            var manager = new MetadataColumnManager(_currentUserInfo);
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
            if (!CheckAction("MetadataColumn.Enable", "启用"))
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
            var manager = new MetadataColumnManager(_currentUserInfo);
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
            if (!CheckAction("MetadataColumn.Disable", "禁用"))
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
            var manager = new MetadataColumnManager(_currentUserInfo);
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
            //管理员
            if (_currentUserInfo.IsAdministrator && BaseSystemInfo.AdministratorEnabled)
            {
                result = true;
            }
            if (!result && basePage.IsAuthorized(code))
            {
                result = true;
            }

            return result;
        }
        #endregion

        public bool IsReusable => false;
    }
}

