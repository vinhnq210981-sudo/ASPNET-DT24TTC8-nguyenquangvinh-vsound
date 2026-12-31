# Báo cáo tiến độ Tuần 3 - Đồ án V-Sound Music

- **Học phần:** Chuyên đề ASP.NET (Mã học phần: 220064 )
- **Tên đề tài:** Đề tài 12 - Xây dựng Website Nghe Nhạc Trực Tuyến (V-Sound Music)
- **Sinh viên thực hiện:** Nguyễn Quang Vinh
- **MSSV:** `170124942`
- **Lớp:** `DT24TTC8`
- **Giảng viên hướng dẫn:** TS. Đoàn Phước Miền
- **Kho lưu trữ GitHub:** [ASPNET-DT24TTC8-nguyenquangvinh-vsound](https://github.com/vinhnq210981-sudo/ASPNET-DT24TTC8-nguyenquangvinh-vsound)
- **Trạng thái:** Đã hoàn thành 100% mục tiêu Tuần 3

---

## 1. Mục tiêu Tuần 3
- Hoàn thiện chức năng **Tìm kiếm bài hát** kết hợp lọc theo chủ đề và kết nối thanh tìm kiếm nhanh trên thanh Header.
- Xây dựng trang **Giới thiệu** đồ án trình bày đầy đủ thông tin sinh viên, giảng viên hướng dẫn, kiến trúc hệ thống và các chức năng chính.
- Đồng bộ lại điều hướng `Web.sitemap` và kiểm thử toàn bộ liên kết giữa các trang đã triển khai.

---

## 2. Công việc đã hoàn thành

### 2.1. Xây dựng trang Tìm kiếm (`src/TimKiem.aspx` & `src/TimKiem.aspx.cs`)
- Thiết kế giao diện đồng bộ nền tối `#16110f` tông vàng cam `#f2a33a`, hiển thị kết quả bằng lưới **CSS Grid 4 cột** (`Repeater`).
- Tìm kiếm theo **tên bài hát** hoặc **tên ca sĩ** sử dụng truy vấn SQL có tham số (`@TuKhoa`, `@MaCD`) chống SQL Injection.
- Hỗ trợ lọc theo 4 chủ đề chuẩn (`NHV`, `NVM`, `NHAM`, `NHHQ`) với `AutoPostBack="true"` trên `DropDownList`.
- Bổ sung nút **Đặt lại**, hỗ trợ nhấn phím **`Enter`** để tìm nhanh (`DefaultButton="btnTim"`) và hiển thị thông báo thân thiện khi không tìm thấy kết quả.

### 2.2. Kết nối thanh Tìm kiếm nhanh trên `src/MasterPage.master.cs`
- Hoàn thiện sự kiện `btnTimNhanh_Click` chuyển hướng trực tiếp từ mọi trang về `~/TimKiem.aspx?q=...` (có mã hóa URL bằng `Server.UrlEncode`).
- Giữ ổn định trạng thái đăng nhập/đăng xuất qua `Session["TenDN"]` và `Session["HoTen"]`.

### 2.3. Xây dựng trang Giới thiệu (`src/GioiThieu.aspx`)
- Trình bày thông tin đề tài, thông tin sinh viên (**Nguyễn Quang Vinh - 170124942 - DT24TTC8**), GVHD (**TS. Đoàn Phước Miền**).
- Liệt kê công nghệ sử dụng (ASP.NET Web Forms, SQL Server `VSoundDB`, HTML5 Audio, CSS Grid/Flexbox, SiteMap & TreeView, AdRotator).
- Tổng hợp các chức năng cốt lõi đã và đang triển khai.

### 2.4. Đồng bộ điều hướng `src/Web.sitemap`
- Cập nhật đầy đủ các nút menu: **Trang chủ**, **Nhạc Hot Việt**, **Nhạc Việt Mới**, **Nhạc Âu Mỹ**, **Nhạc Hàn Quốc**, **Tìm kiếm**, **Giới thiệu**, **Đăng nhập / Quản trị**.
- Đảm bảo không còn lỗi liên kết 404 khi thao tác trên menu bên trái (`TreeView`).

---

## 3. Danh sách file cập nhật trong Tuần 3
| STT | Đường dẫn file | Mô tả thay đổi |
| :---: | :--- | :--- |
| 1 | `src/TimKiem.aspx` | Tạo mới giao diện tìm kiếm bài hát, lọc chủ đề, lưới 4 cột CSS Grid |
| 2 | `src/TimKiem.aspx.cs` | Tạo mới code-behind xử lý tìm kiếm `LIKE`, lọc chủ đề, đặt lại bộ lọc |
| 3 | `src/GioiThieu.aspx` | Tạo mới trang giới thiệu đồ án, công nghệ và chức năng |
| 4 | `src/MasterPage.master.cs` | Cập nhật chuyển hướng tìm nhanh trên Header sang `TimKiem.aspx?q=...` |
| 5 | `src/Web.sitemap` | Đồng bộ đầy đủ các mục điều hướng, loại bỏ lỗi 404 |
| 6 | `progress-report/Tuan_03.md` | Cập nhật báo cáo tiến độ Tuần 3 |

---

## 4. Kết quả kiểm thử (Test Cases)
- [x] Gõ từ khóa ở thanh Header từ `Default.aspx` / `NgheNhac.aspx` → chuyển đúng sang `TimKiem.aspx?q=...` và hiển thị kết quả khớp.
- [x] Lọc theo từng chủ đề (`NHV`, `NVM`, `NHAM`, `NHHQ`) trên `TimKiem.aspx` → danh sách tự động cập nhật.
- [x] Bấm nút **Đặt lại** → xóa từ khóa, đưa chủ đề về `-- Tất cả chủ đề --` và hiển thị lại đủ 12 bài hát.
- [x] Nhập từ khóa không tồn tại → hiển thị khung thông báo rỗng đúng giao diện, không phát sinh lỗi hệ thống.
- [x] Bấm vào bài hát bất kỳ từ trang kết quả tìm kiếm → mở đúng `NgheNhac.aspx?MaBH=...`, thanh Play dưới footer hoạt động bình thường.
- [x] Truy cập trang **Giới thiệu** từ menu trái → hiển thị đúng tiếng Việt UTF-8, bố cục cân đối trên nền tối.

---

## 5. Kế hoạch Tuần 4
- Xây dựng trang **Quản trị bài hát** (`src/Admin.aspx` & `src/Admin.aspx.cs`).
- Phân quyền truy cập bằng `Session` (chỉ tài khoản `admin` mới vào được trang Quản trị).
- Cài đặt đầy đủ chức năng **Thêm / Sửa / Xóa** bài hát, hiển thị danh sách dạng `GridView` và hỗ trợ upload file nhạc `.mp3`.
