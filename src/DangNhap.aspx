<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="DangNhap.aspx.cs" Inherits="DangNhap" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div style="max-width: 420px; margin: 40px auto; padding: 24px; background-color: #1a1510; border: 1px solid #3d352e; border-radius: 10px;">
        <h2 style="color: #f5a642; text-align: center; margin-top: 0;">Đăng nhập / Quản trị</h2>
        
        <div style="margin-bottom: 14px;">
            <label style="display: block; margin-bottom: 6px; color: #d6cfc7;">Tên đăng nhập:</label>
            <asp:TextBox ID="txtTenDN" runat="server" Width="100%" 
                style="padding: 8px; border-radius: 6px; border: 1px solid #3d352e; background-color: #120f0c; color: #fff; box-sizing: border-box;"></asp:TextBox>
        </div>

        <div style="margin-bottom: 18px;">
            <label style="display: block; margin-bottom: 6px; color: #d6cfc7;">Mật khẩu:</label>
            <asp:TextBox ID="txtMatKhau" runat="server" TextMode="Password" Width="100%" 
                style="padding: 8px; border-radius: 6px; border: 1px solid #3d352e; background-color: #120f0c; color: #fff; box-sizing: border-box;"></asp:TextBox>
        </div>

        <asp:Button ID="btnDangNhap" runat="server" Text="Đăng nhập" OnClick="btnDangNhap_Click"
            style="width: 100%; padding: 10px; border: none; border-radius: 6px; background-color: #f5a642; color: #120f0c; font-weight: bold; cursor: pointer;" />

        <div style="margin-top: 12px; text-align: center;">
            <asp:Label ID="lblThongBao" runat="server" ForeColor="#ff6b6b"></asp:Label>
        </div>
    </div>
</asp:Content>
