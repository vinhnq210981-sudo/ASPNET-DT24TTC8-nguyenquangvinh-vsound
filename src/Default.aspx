<%@ Page Title="Trang chủ - V-Sound Music" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
        .grid-demo{display:grid;grid-template-columns:repeat(4,1fr);gap:14px}
        .card-demo{background:#211a17;border:1px solid #352b26;border-radius:12px;padding:10px;transition:transform .15s}
        .card-demo:hover{transform:translateY(-3px);border-color:#f2a33a}
        .card-demo img{width:100%;border-radius:8px;display:block;aspect-ratio:1/1;object-fit:cover}
        .card-demo .tt{font-weight:700;margin-top:8px;display:block;color:#f4ece4;text-decoration:none;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
        .card-demo .tt:hover{color:#f2a33a}
        .card-demo .ca,.card-demo .ln{color:#a89b91;font-size:13px;margin-top:2px}
        @media(max-width:900px){.grid-demo{grid-template-columns:repeat(2,1fr)}}
    </style>

    <h2 style="margin-top:0;color:#f4ece4;">
        <asp:Label ID="lblTieuDe" runat="server" Text="Bài hát mới nhất"></asp:Label>
    </h2>

    <div class="chips">
        <a href="Default.aspx" class='<%= string.IsNullOrEmpty(Request.QueryString["MaCD"]) ? "on" : "" %>'>Tất cả</a>
        <a href="Default.aspx?MaCD=NHV" class='<%= Request.QueryString["MaCD"] == "NHV" ? "on" : "" %>'>Nhạc Hot Việt</a>
        <a href="Default.aspx?MaCD=NVM" class='<%= Request.QueryString["MaCD"] == "NVM" ? "on" : "" %>'>Nhạc Việt Mới</a>
        <a href="Default.aspx?MaCD=NHAM" class='<%= Request.QueryString["MaCD"] == "NHAM" ? "on" : "" %>'>Nhạc Âu Mỹ</a>
        <a href="Default.aspx?MaCD=NHHQ" class='<%= Request.QueryString["MaCD"] == "NHHQ" ? "on" : "" %>'>Nhạc Hàn Quốc</a>
    </div>

    <div class="grid-demo">
        <asp:Repeater ID="rptBaiHat" runat="server">
            <ItemTemplate>
                <div class="card-demo">
                    <a href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'>
                        <img src='<%# ResolveUrl("~/images/" + Eval("HinhAnh")) %>' onerror="this.src='images/default.jpg'" alt='<%# Eval("TenBH") %>' />
                    </a>
                    <a class="tt" href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'><%# Eval("TenBH") %></a>
                    <div class="ca"><%# Eval("TenCS") %></div>
                    <div class="ln">&#9835; <%# Eval("LuotNghe") %> lượt nghe</div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
