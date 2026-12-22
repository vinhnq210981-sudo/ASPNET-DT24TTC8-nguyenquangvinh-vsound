<%@ Page Title="Trang chủ" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>Danh sách bài hát mới</h2>
    <asp:DataList ID="dlBaiHat" runat="server" RepeatColumns="2" RepeatDirection="Horizontal" CellPadding="10">
        <ItemTemplate>
            <div style="border:1px solid #ddd; padding:10px; width:250px; border-radius:6px;">
                <asp:Image ID="imgBH" runat="server" ImageUrl='<%# Eval("HinhAnh") %>' Width="230px" Height="140px" /><br />
                <b><asp:HyperLink ID="hlTenBH" runat="server" Text='<%# Eval("TenBH") %>' 
                    NavigateUrl='<%# "NgheNhac.aspx?mabh=" + Eval("MaBH") %>' /></b><br />
                Ca sĩ: <asp:Label ID="lblCaSi" runat="server" Text='<%# Eval("TenCaSi") %>' /><br />
                Lượt nghe: <asp:Label ID="lblLuot" runat="server" Text='<%# Eval("LuotNghe") %>' />
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
