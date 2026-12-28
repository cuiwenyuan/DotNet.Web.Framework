<%@ Control Language="C#" AutoEventWireup="true" Inherits="ControlsNavigator" CodeBehind="ControlsNavigator.ascx.cs" %>
<table class="table table-borderless table-auto table-condensed">
    <tr>
        <td>当前<asp:Label ID="lblPageIndex" runat="server" ForeColor="blue">0</asp:Label>/<asp:Label
            ID="lblPageCount" runat="server" ForeColor="blue">0</asp:Label>页 共<asp:Label ID="lblRowCount"
                runat="server" ForeColor="blue">0</asp:Label>记录
        </td>
        <td>
            <div class="btn-group">
                <asp:LinkButton ID="lbtnFirst" runat="server" CssClass="btn btn-sm" OnClick="lbtnFirst_Click">首页</asp:LinkButton>
                <asp:LinkButton ID="lbtnPrevious" runat="server" CssClass="btn btn-sm" OnClick="lbtnPrevious_Click">上页</asp:LinkButton>
                <asp:LinkButton ID="lbtnNext" runat="server" CssClass="btn btn-sm" OnClick="lbtnNext_Click">下页</asp:LinkButton>
                <asp:LinkButton ID="lbtnLast" runat="server" CssClass="btn btn-sm" OnClick="lbtnLast_Click">尾页</asp:LinkButton>
            </div>
        </td>
        <td>
            <asp:DropDownList ID="ddlPerPage" runat="server" CssClass="form-control input-sm" AutoPostBack="True"
                OnSelectedIndexChanged="ddlPerPage_OnSelectedIndexChanged">
                <asp:ListItem Value="10">10</asp:ListItem>
                <asp:ListItem Value="11">11</asp:ListItem>
                <asp:ListItem Value="12">12</asp:ListItem>
                <asp:ListItem Value="13">13</asp:ListItem>
                <asp:ListItem Value="14">14</asp:ListItem>
                <asp:ListItem Value="15">15</asp:ListItem>
                <asp:ListItem Value="16">16</asp:ListItem>
                <asp:ListItem Value="17">17</asp:ListItem>
                <asp:ListItem Value="18">18</asp:ListItem>
                <asp:ListItem Value="19">19</asp:ListItem>
                <asp:ListItem Value="20" Selected="True">20</asp:ListItem>
                <asp:ListItem Value="21">21</asp:ListItem>
                <asp:ListItem Value="22">22</asp:ListItem>
                <asp:ListItem Value="23">23</asp:ListItem>
                <asp:ListItem Value="24">24</asp:ListItem>
                <asp:ListItem Value="25">25</asp:ListItem>
                <asp:ListItem Value="26">26</asp:ListItem>
                <asp:ListItem Value="27">27</asp:ListItem>
                <asp:ListItem Value="28">28</asp:ListItem>
                <asp:ListItem Value="29">29</asp:ListItem>
                <asp:ListItem Value="30">30</asp:ListItem>
                <asp:ListItem Value="40">40</asp:ListItem>
                <asp:ListItem Value="50">50</asp:ListItem>
                <asp:ListItem Value="100">100</asp:ListItem>
                <asp:ListItem Value="200">200</asp:ListItem>
                <asp:ListItem Value="300">300</asp:ListItem>
                <asp:ListItem Value="400">400</asp:ListItem>
                <asp:ListItem Value="500">500</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td>条/页&nbsp;转到</td>
        <td>
            <asp:DropDownList ID="ddlGoPage" runat="server" CssClass="form-control input-sm" AutoPostBack="True"
                OnSelectedIndexChanged="ddlGoPage_OnSelectedIndexChanged">
            </asp:DropDownList>
        </td>
        <td>页
        </td>
    </tr>
</table>
<asp:HiddenField ID="txtPageCount" runat="server" Value="0" />
<asp:HiddenField ID="txtRowCount" runat="server" Value="0" />
<asp:HiddenField ID="txtPageIndex" runat="server" Value="0" />
<asp:HiddenField ID="txtAllowPaging" runat="server" Value="False" />
<asp:HiddenField ID="txtMaxPageSize" runat="server" Value="500" />
