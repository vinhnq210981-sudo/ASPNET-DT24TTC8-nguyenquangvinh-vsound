CREATE DATABASE VSoundDB;
GO
USE VSoundDB;
GO

-- 1. Bảng Chủ đề / Thể loại nhạc
CREATE TABLE tblChuDe (
    MaChuDe VARCHAR(10) PRIMARY KEY,
    TenChuDe NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(255)
);

-- 2. Bảng Ca sĩ
CREATE TABLE tblCaSi (
    MaCaSi INT IDENTITY(1,1) PRIMARY KEY,
    TenCaSi NVARCHAR(100) NOT NULL,
    GioiTinh BIT DEFAULT 0, -- 0: Nam, 1: Nữ
    QuocTich NVARCHAR(50) DEFAULT N'Việt Nam',
    TomTat NVARCHAR(500)
);

-- 3. Bảng Album
CREATE TABLE tblAlbum (
    MaAlbum INT IDENTITY(1,1) PRIMARY KEY,
    TenAlbum NVARCHAR(150) NOT NULL,
    HinhAnhUrl NVARCHAR(255),
    ThongTinAlbum NVARCHAR(500),
    NgayPhatHanh DATETIME DEFAULT GETDATE()
);

-- 4. Bảng Bài hát
CREATE TABLE tblBaiHat (
    MaBH INT IDENTITY(1,1) PRIMARY KEY,
    TenBH NVARCHAR(150) NOT NULL,
    MaChuDe VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES tblChuDe(MaChuDe),
    MaCaSi INT NOT NULL FOREIGN KEY REFERENCES tblCaSi(MaCaSi),
    MaAlbum INT NULL FOREIGN KEY REFERENCES tblAlbum(MaAlbum),
    DuongDanMP3 NVARCHAR(255) NOT NULL,
    HinhAnh NVARCHAR(255),
    LoiBaiHat NVARCHAR(MAX),
    LuotNghe INT DEFAULT 0 CHECK (LuotNghe >= 0),
    NgayDang DATETIME DEFAULT GETDATE()
);

-- 5. Bảng Thành viên / Quản trị
CREATE TABLE tblThanhVien (
    TenDangNhap VARCHAR(50) PRIMARY KEY,
    MatKhau VARCHAR(100) NOT NULL,
    HoTen NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Quyen INT DEFAULT 0 -- 0: User, 1: Admin
);

-- Dữ liệu mẫu
INSERT INTO tblChuDe VALUES 
('NHV', N'Nhạc Hot Việt', N'Các ca khúc Việt Nam thịnh hành'),
('NVM', N'Nhạc Việt Mới', N'Ca khúc mới phát hành'),
('NHAM', N'Nhạc Âu Mỹ', N'US-UK Pop, Ballad, EDM'),
('NHHQ', N'Nhạc Hàn Quốc', N'K-Pop mới nhất');

INSERT INTO tblCaSi (TenCaSi, GioiTinh, QuocTich, TomTat) VALUES
(N'Mỹ Tâm', 1, N'Việt Nam', N'Ca sĩ nhạc Pop hàng đầu Việt Nam'),
(N'Đan Trường', 0, N'Việt Nam', N'Ca sĩ nổi tiếng với dòng nhạc trẻ và dân ca'),
(N'Sơn Tùng M-TP', 0, N'Việt Nam', N'Ca sĩ, nhạc sĩ nổi tiếng');

INSERT INTO tblAlbum (TenAlbum, HinhAnhUrl, ThongTinAlbum) VALUES
(N'Tuyển Tập Nhạc Trẻ 2026', N'images/album1.jpg', N'Tổng hợp các ca khúc được yêu thích nhất'),
(N'Giai Điệu Acoustic', N'images/album2.jpg', N'Những bản tình ca nhẹ nhàng thư giãn');

INSERT INTO tblBaiHat (TenBH, MaChuDe, MaCaSi, MaAlbum, DuongDanMP3, HinhAnh, LuotNghe) VALUES
(N'Ước Gì', 'NHV', 1, 1, N'music/uocgi.mp3', N'images/uocgi.jpg', 1250),
(N'Tình Khúc Vàng', 'NHV', 2, 1, N'music/tinhkhucvang.mp3', N'images/tinhkhucvang.jpg', 980),
(N'Lạc Trôi', 'NVM', 3, 2, N'music/lactroi.mp3', N'images/lactroi.jpg', 3400);

INSERT INTO tblThanhVien VALUES
('admin', '123456', N'Nguyễn Quang Vinh', 'admin@vsound.vn', 1),
('user01', '123456', N'Nguyễn Văn A', 'user01@vsound.vn', 0);
GO
