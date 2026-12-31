<%@ Page Title="Giới thiệu - V-Sound Music" Language="C#" MasterPageFile="~/MasterPage.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2 style="margin-top:0;color:#f4ece4;">Giới thiệu đồ án V-Sound Music</h2>

    <div class="box">
        <h3 style="margin-top:0;color:#f2a33a;">1. Thông tin chung</h3>
        <ul style="line-height:1.9;color:#f4ece4;margin:0;padding-left:20px;">
            <li><b>Tên đề tài:</b> Đề tài 12 - Xây dựng Website Nghe Nhạc Trực Tuyến (V-Sound Music)</li>
            <li><b>Học phần:</b> Chuyên đề ASP.NET &nbsp;|&nbsp; <b>Mã học phần:</b> 220064</li>
            <li><b>Sinh viên thực hiện:</b> Nguyễn Quang Vinh</li>
            <li><b>MSSV:</b> 170124942 &nbsp;|&nbsp; <b>Lớp:</b> DT24TTC8</li>
            <li><b>Giảng viên hướng dẫn:</b> TS. Đoàn Phước Miền</li>
            <li><b>Trường:</b> Trường Đại học Trà Vinh</li>
        </ul>
    </div>

    <div class="box">
        <h3 style="margin-top:0;color:#f2a33a;">2. Công nghệ & Kiến trúc hệ thống</h3>
        <ul style="line-height:1.9;color:#f4ece4;margin:0;padding-left:20px;">
            <li><b>Nền tảng:</b> ASP.NET Web Forms (C# / .NET Framework)</li>
            <li><b>Cơ sở dữ liệu:</b> Microsoft SQL Server (<code>VSoundDB</code> trên <code>.\SQLEXPRESS</code>) gồm 4 bảng chuẩn: <code>tblChuDe</code>, <code>tblCaSi</code>, <code>tblBaiHat</code>, <code>tblUser</code></li>
            <li><b>Giao diện:</b> HTML5, CSS3 (CSS Grid, Flexbox nền tối tông vàng cam <code>#f2a33a</code>), Master Page, SiteMap &amp; TreeView, AdRotator (<code>QuangCao.xml</code>)</li>
            <li><b>Trình phát nhạc:</b> HTML5 Audio tích hợp thanh điều khiển cố định dưới Footer và đồng bộ lời bài hát chạy theo từng dòng</li>
        </ul>
    </div>

    <div class="box">
        <h3 style="margin-top:0;color:#f2a33a;">3. Chức năng chính</h3>
        <ul style="line-height:1.9;color:#f4ece4;margin:0;padding-left:20px;">
            <li>Xem danh sách bài hát mới nhất và lọc theo 4 chủ đề (Nhạc Hot Việt, Nhạc Việt Mới, Nhạc Âu Mỹ, Nhạc Hàn Quốc)</li>
            <li>Nghe nhạc trực tuyến, tự động tăng lượt nghe, hiển thị lời bài hát chạy sáng theo thời gian và gợi ý phát tiếp theo</li>
            <li>Tìm kiếm bài hát, ca sĩ theo từ khóa kết hợp lọc theo chủ đề</li>
            <li>Đăng nhập xác thực người dùng qua Session/Cookie (chuẩn bị mở rộng trang Quản trị ở Tuần 4)</li>
        </ul>
    </div>
</asp:Content>
