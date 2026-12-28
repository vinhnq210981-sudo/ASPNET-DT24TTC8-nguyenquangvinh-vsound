<%@ Page Title="Đăng nhập - V-Sound Music" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="DangNhap.aspx.cs" Inherits="DangNhap" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2 style="margin-top:0;">Đăng nhập</h2>
    <div class="box" style="max-width:460px;">
        <table style="width:100%;border-collapse:collapse;">
            <tr>
                <td style="padding:8px;width:130px;">Tên đăng nhập</td>
                <td style="padding:8px;"><asp:TextBox ID="txtTenDN" runat="server" Width="100%"></asp:TextBox></td>
            </tr>
            <tr>
                <td style="padding:8px;">Mật khẩu</td>
                <td style="padding:8px;"><asp:TextBox ID="txtMatKhau" runat="server" TextMode="Password" Width="100%"></asp:TextBox></td>
            </tr>
            <tr>
                <td></td>
                <td style="padding:8px;"><asp:CheckBox ID="chkGhiNho" runat="server" Text=" Ghi nhớ tên đăng nhập" /></td>
            </tr>
            <tr>
                <td></td>
                <td style="padding:8px;">
                    <asp:Button ID="btnDangNhap" runat="server" Text="Đăng nhập" CssClass="btn" OnClick="btnDangNhap_Click" /><br />
                    <asp:Label ID="lblThongBao" runat="server" ForeColor="#ff7b6b" Font-Bold="true"></asp:Label>
                </td>
            </tr>
        </table>
        <p style="color:#a89b91;font-size:13px;margin-bottom:0;">
            Tài khoản mẫu: <b>admin / 123456</b> (quản trị) và <b>user01 / 123456</b> (người dùng).
        </p>
    </div>
</asp:Content>
