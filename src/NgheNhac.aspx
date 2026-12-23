<%@ Page Title="Nghe nhạc - V-Sound" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="NgheNhac.aspx.cs" Inherits="NgheNhac" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .player-container {
            background: #ffffff;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .song-header {
            display: flex;
            gap: 20px;
            align-items: center;
            flex-wrap: wrap;
        }
        .song-cover {
            width: 180px;
            height: 180px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #ddd;
        }
        .song-info h2 {
            margin: 0 0 8px 0;
            color: #1a237e;
        }
        .song-meta {
            margin: 4px 0;
            color: #444;
            font-size: 14px;
        }
        .audio-box {
            margin-top: 18px;
            padding: 12px;
            background: #f5f7ff;
            border-radius: 6px;
        }
        .audio-box audio {
            width: 100%;
            outline: none;
        }
        .lyrics-box {
            margin-top: 20px;
            padding: 15px;
            background: #fafafa;
            border-left: 4px solid #1a237e;
            white-space: pre-line;
            line-height: 1.6;
        }
        .error-msg {
            color: #d32f2f;
            font-weight: bold;
            padding: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="error-msg">
        <asp:Label ID="lblError" runat="server"></asp:Label>
        <br /><br />
        <a href="Default.aspx">&larr; Quay lại trang chủ</a>
    </asp:Panel>

    <asp:Panel ID="pnlPlayer" runat="server" CssClass="player-container">
        <div class="song-header">
            <asp:Image ID="imgBia" runat="server" CssClass="song-cover" AlternateText="Ảnh bìa bài hát" />
            <div class="song-info">
                <h2><asp:Label ID="lblTenBH" runat="server"></asp:Label></h2>
                <p class="song-meta"><strong>Ca sĩ:</strong> <asp:Label ID="lblCaSi" runat="server"></asp:Label></p>
                <p class="song-meta"><strong>Chủ đề:</strong> <asp:Label ID="lblChuDe" runat="server"></asp:Label></p>
                <p class="song-meta"><strong>Lượt nghe:</strong> <asp:Label ID="lblLuotNghe" runat="server"></asp:Label></p>
                <p class="song-meta"><strong>Ngày đăng:</strong> <asp:Label ID="lblNgayDang" runat="server"></asp:Label></p>
            </div>
        </div>

        <div class="audio-box">
            <asp:Literal ID="litAudioPlayer" runat="server"></asp:Literal>
        </div>

        <div class="lyrics-box">
            <strong>Lời bài hát:</strong>
            <br />
            <asp:Label ID="lblLoiBaiHat" runat="server"></asp:Label>
        </div>

        <div style="margin-top: 15px;">
            <a href="Default.aspx">&larr; Quay lại danh sách bài hát</a>
        </div>
    </asp:Panel>
</asp:Content>
