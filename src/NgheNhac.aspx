<%@ Page Title="Nghe nhạc - V-Sound Music" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="NgheNhac.aspx.cs" Inherits="NgheNhac" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="box" style="display:flex;gap:18px;flex-wrap:wrap;align-items:center;">
        <asp:Image ID="imgBia" runat="server" Width="190px" Height="190px" style="border-radius:14px;object-fit:cover;" />
        <div style="flex:1;min-width:220px;">
            <div style="color:#f2a33a;font-size:13px;font-weight:700;">ĐANG PHÁT</div>
            <h2 style="margin:6px 0;"><asp:Label ID="lblTenBH" runat="server"></asp:Label></h2>
            <div>Ca sĩ: <b><asp:Label ID="lblCaSi" runat="server"></asp:Label></b></div>
            <div>Chủ đề: <asp:Label ID="lblChuDe" runat="server"></asp:Label></div>
            <div>Lượt nghe: <b><asp:Label ID="lblLuotNghe" runat="server"></asp:Label></b></div>
            <div style="margin-top:14px;">
                <audio id="audioPlayer" controls="controls" autoplay="autoplay" style="width:100%;">
                    <source runat="server" id="audioSource" type="audio/mpeg" />
                    Trình duyệt không hỗ trợ phát nhạc HTML5.
                </audio>
            </div>
        </div>
    </div>

    <div class="box">
        <h3 style="margin-top:0;color:#f2a33a;">Lời bài hát</h3>
        <div style="color:#a89b91;line-height:1.8;white-space:pre-line;">
            <asp:Label ID="lblLoi" runat="server"></asp:Label>
        </div>
    </div>

    <div class="box">
        <h3 style="margin-top:0;color:#f2a33a;">Phát tiếp theo - Gợi ý cho bạn</h3>
        <asp:DataList ID="dlGoiY" runat="server" Width="100%">
            <ItemTemplate>
                <div style="display:flex;align-items:center;gap:10px;padding:8px 0;border-bottom:1px solid #352b26;">
                    <img src='<%# ResolveUrl("~/images/" + Eval("HinhAnh")) %>' style="width:44px;height:44px;border-radius:8px;object-fit:cover;" />
                    <div style="flex:1;">
                        <a href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'><b><%# Eval("TenBH") %></b></a><br />
                        <span class="ca"><%# Eval("TenCS") %> &middot; <%# Eval("LuotNghe") %> lượt nghe</span>
                    </div>
                    <a class="btn" href='<%# "NgheNhac.aspx?MaBH=" + Eval("MaBH") %>'>&#9654; Phát</a>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>
