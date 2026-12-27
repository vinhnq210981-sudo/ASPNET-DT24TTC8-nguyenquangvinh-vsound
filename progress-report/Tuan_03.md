# BÁO CÁO TIẾN ĐỘ TUẦN 03

- **Đề tài 12:** Xây dựng Website Nghe Nhạc Trực Tuyến (V-Sound Music)
- **Học phần:** Chuyên đề ASP.NET (Mã học phần: `220064`)
- **Sinh viên thực hiện:** Nguyễn Quang Vinh
- **MSSV:** `170124942`
- **Lớp:** `DT24TTC8`
- **Giảng viên hướng dẫn:** TS. Đoàn Phước Miền
- **Thời gian báo cáo:** Tuần 03 — Cập nhật lần 2 (28/12/2026) *(Lộ trình tuần 3: 23/12/2026 – 09/01/2027)*

---

## 1. Công việc đã hoàn thành (Tính đến Đợt 2)
1. **Xây dựng giao diện và xử lý nghe nhạc (`NgheNhac.aspx` & `NgheNhac.aspx.cs`):**
   - Đã hoàn thiện giao diện `src/NgheNhac.aspx` hiển thị ảnh bìa, tên bài hát, ca sĩ, chủ đề, lượt nghe, ngày đăng, khung phát nhạc HTML5 Audio và khu vực lời bài hát.
   - Đẩy và hoàn thiện file code-behind `src/NgheNhac.aspx.cs` (truy vấn thông tin bài hát theo `MaBH` và tự động tăng lượt nghe bằng tham số SQL an toàn).
2. **Triển khai bản Demo trực tuyến (GitHub Pages):**
   - Đưa bản trình diễn giao diện tĩnh (HTML/CSS/JS) vào thư mục `demo/` (`index.html`, `images/`, `music/`).
   - Kích hoạt thành công **GitHub Pages** tại địa chỉ: `https://vinhnq210981-sudo.github.io/ASPNET-DT24TTC8-nguyenquangvinh-vsound/demo/` và gắn đường dẫn xem nhanh vào `README.md`.
3. **Cài đặt môi trường & khởi tạo cơ sở dữ liệu:**
   - Hoàn tất cài đặt **Visual Studio Community 2026** (18.13.2), **Microsoft SQL Server 2019 (64-bit)** và **SQL Server Management Studio 22 (SSMS 22)**.
   - Kết nối thành công SSMS 22 vào `.\SQLEXPRESS` (*Windows Authentication*), tạo cơ sở dữ liệu `VSoundDB` và thực thi kịch bản `setup/vsound_db.sql`.

## 2. Kế hoạch tiếp theo — Đợt 3/3 (Từ nay đến 09/01/2027)
- Đẩy cặp file tìm kiếm **`src/TimKiem.aspx`** và **`src/TimKiem.aspx.cs`** (tìm kiếm tương đối theo tên bài hát / tên ca sĩ).
- Mở thư mục `src/` bằng **Visual Studio Community 2026**, kiểm tra chuỗi kết nối trong `Web.config` và chạy kiểm thử thực tế các trang (`Default.aspx`, `NgheNhac.aspx`, `TimKiem.aspx`) trên `localhost`.
- Chốt hoàn toàn báo cáo Tuần 03 vào ngày **09/01/2027** để chuyển sang Tuần 04 (Đăng nhập & Quản trị bài hát).

## 3. Khó khăn và giải pháp
- **Vấn đề:** Giúp giảng viên xem nhanh giao diện website ngay trên trình duyệt mà không cần cài đặt máy chủ cục bộ.
- **Giải pháp:** Tách riêng thư mục `demo/` chạy HTML/CSS/JS tĩnh trên GitHub Pages, trong khi toàn bộ mã nguồn ASP.NET Web Forms và SQL Server chính thức vẫn đặt đầy đủ tại thư mục `src/` và `setup/`.
