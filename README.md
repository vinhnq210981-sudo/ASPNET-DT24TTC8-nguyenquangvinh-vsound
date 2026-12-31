# ĐỒ ÁN MÔN HỌC: CHUYÊN ĐỀ ASP.NET (MÃ HP: 220064)
## Đề tài 12: Xây dựng Website Nghe Nhạc Trực Tuyến (V-Sound)
- **Xem nhanh giao diện Demo:** [Mở V-Sound Music Demo](https://vinhnq210981-sudo.github.io/ASPNET-DT24TTC8-nguyenquangvinh-vsound/demo/)

### Thông tin sinh viên thực hiện
- **Họ và tên:** Nguyễn Quang Vinh
- **Lớp:** DT24TTC8
- **MSSV:** 170124942
- **Số điện thoại:** 0932793078
- **Email:** vinhnq210981@tvu-onschool.edu.vn
- **Giảng viên hướng dẫn:** TS. Đoàn Phước Miền (Collaborator: `antonio86doan@gmail.com`)

### Mô tả đồ án
Website nghe nhạc trực tuyến **V-Sound** được xây dựng trên nền tảng **ASP.NET Web Forms (C#)** kết hợp hệ quản trị cơ sở dữ liệu **SQL Server** thông qua **ADO.NET**. Hệ thống cho phép người dùng nghe nhạc trực tuyến theo chủ đề/album/ca sĩ, tìm kiếm tương đối, đăng ký/đăng nhập thành viên và cung cấp trang quản trị (Admin) để thêm, xóa, sửa bài hát, upload file MP3/ảnh bìa và thống kê lượt nghe.

### Công nghệ sử dụng
- **Ngôn ngữ & Framework:** C#, ASP.NET Web Forms (.NET Framework)
- **Giao diện:** MasterPage, Web.sitemap, Menu, DataList, GridView, AdRotator, Validation Controls
- **Cơ sở dữ liệu:** Microsoft SQL Server (ADO.NET: SqlConnection, SqlCommand, SqlDataAdapter, DataSet)
- **Quản lý trạng thái:** QueryString, Session, Cookies

### Hướng dẫn cài đặt
1. Chạy file `setup/vsound_db.sql` trên SQL Server Management Studio (SSMS) để khởi tạo CSDL `VSoundDB` và dữ liệu mẫu.
2. Mở solution trong thư mục `src/` bằng Visual Studio.
3. Cập nhật chuỗi kết nối `strVSound` trong file `Web.config` theo tên máy chủ SQL Server của bạn.
4. Nhấn `F5` để chạy ứng dụng.
