# BÁO CÁO TIẾN ĐỘ ĐỒ ÁN — TUẦN 1
**Đề tài 12:** Xây dựng website nghe nhạc trực tuyến (V-Sound)  
**Sinh viên thực hiện:** Nguyễn Quang Vinh  
**Lớp:** [DT24TTC8] | **MSSV:** [170124942]  
**Thời gian báo cáo:** Tuần 1 (21/12/2026)

## 1. Công việc đã hoàn thành trong tuần
- Đăng ký đề tài số 12: Xây dựng website nghe nhạc trực tuyến (V-Sound).
- Tạo GitHub Repository đúng cú pháp: `ASPNET-<malop>-nguyenquangvinh-vsound`.
- Mời giảng viên hướng dẫn (`antonio86doan@gmail.com`) tham gia làm Collaborator.
- Cập nhật file `README.md` mô tả tổng quan đề tài, công nghệ sử dụng (ASP.NET Web Forms, C#, SQL Server, ADO.NET) và thông tin liên lạc.
- Phân tích yêu cầu bài toán:
  - Phân hệ người dùng: nghe nhạc trực tuyến, lọc theo chủ đề, tìm kiếm tương đối, đăng ký/đăng nhập.
  - Phân hệ quản trị (Admin): quản lý bài hát (CRUD), upload file MP3 và ảnh bìa, báo cáo thống kê lượt nghe.
- Thiết kế cơ sở dữ liệu `VSoundDB` (gồm 5 bảng: `tblChuDe`, `tblCaSi`, `tblAlbum`, `tblBaiHat`, `tblThanhVien`) và tạo file script SQL tại `setup/vsound_db.sql`.

## 2. Khó khăn / Vướng mắc
- Chưa có khó khăn. Đang tổ chức cây thư mục repository theo đúng quy định môn học.

## 3. Kế hoạch tuần tiếp theo (Tuần 2)
- Xây dựng giao diện dùng chung với `MasterPage.master`, điều hướng bằng `Web.sitemap` và `Menu`.
- Cấu hình chuỗi kết nối CSDL trong `Web.config`.
- Xây dựng trang chủ `Default.aspx` hiển thị danh sách bài hát bằng `DataList` và lọc theo `QueryString`.
