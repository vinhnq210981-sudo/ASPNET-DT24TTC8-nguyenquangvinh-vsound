# BÁO CÁO TIẾN ĐỘ ĐỒ ÁN — TUẦN 1
- **Học phần:** Chuyên đề ASP.NET (Mã học phần: 220064 )
- **Đề tài 12:** Xây dựng website nghe nhạc trực tuyến (V-Sound)  
- **Sinh viên thực hiện:** Nguyễn Quang Vinh  
- **Lớp:**   DT24TTC8 | **MSSV:** 170124942 | **SDT:** 0932793078.
- **Giảng viên hướng dẫn:** TS. Đoàn Phước Miền.
- **Kho lưu trữ GitHub:** [ASPNET-DT24TTC8-nguyenquangvinh-vsound](https://github.com/vinhnq210981-sudo/ASPNET-DT24TTC8-nguyenquangvinh-vsound)

## 1. Công việc đã hoàn thành trong tuần
- Đăng ký đề tài số 12: Xây dựng website nghe nhạc trực tuyến.
- ASPNET-DT24TTC8-nguyenquangvinh-vsound
- Mời giảng viên hướng dẫn (`antonio86doan@gmail.com`) tham gia làm Collaborator.
- Khởi tạo file `README.md` mô tả tổng quan đề tài, công nghệ sử dụng và thông tin liên lạc.
- Phân tích yêu cầu bài toán: xác định các chức năng cho người dùng (nghe nhạc, lọc theo chủ đề, tìm kiếm tương đối, đăng ký/đăng nhập) và quản trị viên (CRUD bài hát, upload MP3/ảnh bìa, thống kê lượt nghe).
- Thiết kế cơ sở dữ liệu `VSoundDB` (các bảng: `tblChuDe`, `tblCaSi`, `tblAlbum`, `tblBaiHat`, `tblThanhVien`) và viết script SQL (`setup/vsound_db.sql`).

## 2. Khó khăn / Vướng mắc
- Chưa có. Đang thống nhất cấu trúc thư mục dự án trên GitHub theo quy định môn học.

## 3. Kế hoạch tuần tiếp theo
- Xây dựng giao diện chung bằng `MasterPage.master`, điều hướng với `Web.sitemap` và `Menu`.
- Thiết kế trang chủ (`Default.aspx`) hiển thị danh sách bài hát bằng `DataList`.
- Cấu hình chuỗi kết nối `strVSound` trong `Web.config`.
