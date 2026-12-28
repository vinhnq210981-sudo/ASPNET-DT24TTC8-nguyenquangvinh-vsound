<%@ Page Title="Trang chủ - V-Sound Music" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2 style="margin-top:0;color:#f4ece4;">
        <asp:Label ID="lblTieuDe" runat="server" Text="Bài hát mới nhất"></asp:Label>
    </h2>

    <div class="chips">
        <a href="~/Default.aspx" runat="server">Tất cả</a>
        <a href="~/Default.aspx?MaCD=NHV" runat="server">Nhạc Hot Việt</a>
        <a href="~/Default.aspx?MaCD=NVM" runat="server">Nhạc Việt Mới</a>
        <a href="~/Default.aspx?MaCD=NHAM" runat="server">Nhạc Âu Mỹ</a>
        <a href="~/Default.aspx?MaCD=NHHQ" runat="server">Nhạc Hàn Quốc</a>
    </div>

    <asp:DataList ID="dlBaiHat" runat="server" RepeatColumns="4" RepeatDirection="Horizontal" CellPadding="6" Width="100%">
        <ItemTemplate>
            <div class="card">
                <a href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'>
                    <img src='<%# ResolveUrl("~/images/" + Eval("HinhAnh")) %>' onerror="this.src='images/default.jpg'" alt='<%# Eval("TenBH") %>' />
                </a>
                <a class="tt" href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'><%# Eval("TenBH") %></a>
                <div class="ca"><%# Eval("TenCS") %></div>
                <div class="ln">&#9835; <%# Eval("LuotNghe") %> lượt nghe</div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
