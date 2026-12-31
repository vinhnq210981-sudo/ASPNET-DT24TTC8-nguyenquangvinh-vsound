<%@ Page Title="Tìm kiếm - V-Sound Music" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="TimKiem.aspx.cs" Inherits="TimKiem" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
        .search-bar { display: flex; flex-wrap: wrap; gap: 10px; margin-bottom: 16px; align-items: center; }
        .search-bar input[type=text] { flex: 1; min-width: 220px; }
        .search-bar select { min-width: 170px; }
        .grid-demo { display: grid; grid-template-columns: repeat(4, 1fr); gap: 14px; }
        .card-demo { background: #211a17; border: 1px solid #352b26; border-radius: 12px; padding: 10px; transition: transform .15s; }
        .card-demo:hover { transform: translateY(-3px); border-color: #f2a33a; }
        .card-demo img { width: 100%; border-radius: 8px; display: block; aspect-ratio: 1/1; object-fit: cover; }
        .card-demo .tt { font-weight: 700; margin-top: 8px; display: block; color: #f4ece4; text-decoration: none; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .card-demo .tt:hover { color: #f2a33a; }
        .card-demo .ca, .card-demo .ln { color: #a89b91; font-size: 13px; margin-top: 2px; }
        .empty-msg { padding: 24px; text-align: center; color: #a89b91; background: #211a17; border: 1px dashed #352b26; border-radius: 12px; }
        @media(max-width:900px){ .grid-demo { grid-template-columns: repeat(2, 1fr); } }
    </style>

    <h2 style="margin-top:0;color:#f4ece4;">Tìm kiếm bài hát</h2>

    <div class="box">
        <div class="search-bar">
            <asp:TextBox ID="txtTuKhoa" runat="server" placeholder="Nhập tên bài hát hoặc ca sĩ..."></asp:TextBox>
            <asp:DropDownList ID="ddlChuDe" runat="server">
                <asp:ListItem Value="" Text="-- Tất cả chủ đề --"></asp:ListItem>
                <asp:ListItem Value="NHV" Text="Nhạc Hot Việt"></asp:ListItem>
                <asp:ListItem Value="NVM" Text="Nhạc Việt Mới"></asp:ListItem>
                <asp:ListItem Value="NHAM" Text="Nhạc Âu Mỹ"></asp:ListItem>
                <asp:ListItem Value="NHHQ" Text="Nhạc Hàn Quốc"></asp:ListItem>
            </asp:DropDownList>
            <asp:Button ID="btnTim" runat="server" Text="Tìm kiếm" CssClass="btn" OnClick="btnTim_Click" />
        </div>
        <div style="color:#a89b91;font-size:13px;">
            <asp:Label ID="lblKetQua" runat="server"></asp:Label>
        </div>
    </div>

    <asp:Panel ID="pnlKetQua" runat="server">
        <div class="grid-demo">
            <asp:Repeater ID="rptKetQua" runat="server">
                <ItemTemplate>
                    <div class="card-demo">
                        <a href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'>
                            <img src='<%# ResolveUrl("~/images/" + Eval("HinhAnh")) %>' onerror="this.src='images/default.jpg'" alt='<%# Eval("TenBH") %>' />
                        </a>
                        <a class="tt" href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'><%# Eval("TenBH") %></a>
                        <div class="ca"><%# Eval("TenCS") %> &middot; <%# Eval("TenCD") %></div>
                        <div class="ln">&#9835; <%# Eval("LuotNghe") %> lượt nghe</div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlTrong" runat="server" Visible="false">
        <div class="empty-msg">
            Không tìm thấy bài hát phù hợp với từ khóa bạn nhập. Vui lòng thử lại với từ khóa khác!
        </div>
    </asp:Panel>
</asp:Content>
