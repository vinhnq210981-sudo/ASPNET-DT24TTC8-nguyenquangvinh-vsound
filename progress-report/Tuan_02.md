# BÁO CÁO TIẾN ĐỘ ĐỒ ÁN — TUẦN 2
- **Học phần:** Chuyên đề ASP.NET (Mã học phần: 220064 )
- **Tên đề tài:** Đề tài 12 - Xây dựng Website Nghe Nhạc Trực Tuyến (V-Sound Music)
- **Sinh viên thực hiện:** Nguyễn Quang Vinh
- **MSSV:** `170124942`
- **Lớp:** `DT24TTC8`
- **Giảng viên hướng dẫn:** TS. Đoàn Phước Miền
- **Kho lưu trữ GitHub:** [ASPNET-DT24TTC8-nguyenquangvinh-vsound](https://github.com/vinhnq210981-sudo/ASPNET-DT24TTC8-nguyenquangvinh-vsound)
- **Thời gian báo cáo:** Tuần 2 (28/12/2026)

## 1. Công việc đã hoàn thành trong tuần
- Thiết lập cấu trúc thư mục mã nguồn `src/` và cấu hình chuỗi kết nối CSDL `strVSound` trong `Web.config`.
- Tạo giao diện dùng chung `MasterPage.master` gồm 5 vùng chuẩn (Header/Banner, Left Menu, Content, Right AdRotator, Footer) kèm chữ chạy `<marquee>`.
- Xây dựng menu điều hướng chủ đề nhạc bằng `Web.sitemap` kết hợp `Menu` và `SiteMapDataSource`.
- Xây dựng trang chủ `Default.aspx` và `Default.aspx.cs` hiển thị danh sách bài hát bằng `DataList` và lọc bài hát theo chủ đề thông qua `QueryString`.
- Chạy file `setup/vsound_db.sql` trên SQL Server để nạp dữ liệu mẫu và kiểm tra hiển thị dữ liệu.

## 2. Khó khăn / Vướng mắc
- Xử lý hiển thị hình ảnh bìa bài hát khi đường dẫn tương đối thay đổi giữa thư mục gốc và thư mục con (`Admin/`). Đã khắc phục bằng cách dùng `ResolveUrl("~/...")`.

## 3. Kế hoạch tuần tiếp theo (Tuần 3)
- Xây dựng trang nghe nhạc chi tiết `NgheNhac.aspx` (phát file MP3, tự động tăng lượt nghe).
- Xây dựng trang tìm kiếm tương đối `TimKiem.aspx` bằng `GridView`.
- Xây dựng chức năng đăng nhập `DangNhap.aspx` (quản lý phiên bằng `Session` và `Cookies`) và trang quản trị `Admin/QuanLyBaiHat.aspx`.
