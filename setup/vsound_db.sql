IF DB_ID('VSoundDB') IS NULL
    CREATE DATABASE VSoundDB;
GO

USE VSoundDB;
GO

IF OBJECT_ID('tblBaiHat', 'U') IS NOT NULL DROP TABLE tblBaiHat;
IF OBJECT_ID('tblCaSi', 'U') IS NOT NULL DROP TABLE tblCaSi;
IF OBJECT_ID('tblChuDe', 'U') IS NOT NULL DROP TABLE tblChuDe;
IF OBJECT_ID('tblUser', 'U') IS NOT NULL DROP TABLE tblUser;
GO

CREATE TABLE tblChuDe (
    MaCD NVARCHAR(10) PRIMARY KEY,
    TenCD NVARCHAR(100) NOT NULL
);

CREATE TABLE tblCaSi (
    MaCS INT IDENTITY(1,1) PRIMARY KEY,
    TenCS NVARCHAR(100) NOT NULL
);

CREATE TABLE tblBaiHat (
    MaBH INT IDENTITY(1,1) PRIMARY KEY,
    TenBH NVARCHAR(150) NOT NULL,
    MaCD NVARCHAR(10) NOT NULL FOREIGN KEY REFERENCES tblChuDe(MaCD),
    MaCS INT NOT NULL FOREIGN KEY REFERENCES tblCaSi(MaCS),
    HinhAnh NVARCHAR(200) NULL,
    FileNhac NVARCHAR(300) NOT NULL,
    LoiBaiHat NVARCHAR(MAX) NULL,
    LuotNghe INT NOT NULL DEFAULT 0,
    NgayCapNhat DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE tblUser (
    TenDN NVARCHAR(50) PRIMARY KEY,
    MatKhau NVARCHAR(100) NOT NULL,
    HoTen NVARCHAR(100) NULL,
    Quyen INT NOT NULL DEFAULT 0
);
GO

INSERT INTO tblChuDe (MaCD, TenCD) VALUES
('NHV', N'Nhạc Hot Việt'),
('NVM', N'Nhạc Việt Mới'),
('NHAM', N'Nhạc Âu Mỹ'),
('NHHQ', N'Nhạc Hàn Quốc');

INSERT INTO tblCaSi (TenCS) VALUES
(N'V-Sound Band'),
(N'Sao Đêm'),
(N'Gió Lofi'),
(N'Mây Trắng'),
(N'Lam Giang'),
(N'Tia Nắng'),
(N'Neon Waves'),
(N'Harbor Lights'),
(N'Daydream Club'),
(N'Seoul Echo'),
(N'Moon Bloom'),
(N'K-Wave Demo');

INSERT INTO tblUser (TenDN, MatKhau, HoTen, Quyen) VALUES
('admin', '123456', N'Quản trị viên', 1),
('user01', '123456', N'Nguyễn Quang Vinh', 0);

INSERT INTO tblBaiHat (TenBH, MaCD, MaCS, HinhAnh, FileNhac, LoiBaiHat, LuotNghe) VALUES
(N'Nắng Trên Phố', 'NHV', 1, 'c1.jpg', '1.mp3', N'Nắng lên trên phố, ta cùng bước đi
Nhịp tim rộn ràng theo từng giai điệu
Ngày mới bắt đầu, nụ cười ở đây
Hát lên thật to, đừng ngại ngần gì
Thành phố thức dậy, tay trong tay nhau
Cùng nhau tận hưởng khoảnh khắc này', 1520),
(N'Nhịp Tim Sài Gòn', 'NHV', 2, 'c2.jpg', '2.mp3', N'Nắng lên trên phố, ta cùng bước đi
Nhịp tim rộn ràng theo từng giai điệu
Ngày mới bắt đầu, nụ cười ở đây
Hát lên thật to, đừng ngại ngần gì
Thành phố thức dậy, tay trong tay nhau
Cùng nhau tận hưởng khoảnh khắc này', 1380),
(N'Mùa Hè Rực Rỡ', 'NHV', 3, 'c3.jpg', '3.mp3', N'Nắng lên trên phố, ta cùng bước đi
Nhịp tim rộn ràng theo từng giai điệu
Ngày mới bắt đầu, nụ cười ở đây
Hát lên thật to, đừng ngại ngần gì
Thành phố thức dậy, tay trong tay nhau
Cùng nhau tận hưởng khoảnh khắc này', 1275),
(N'Lối Về Quen', 'NVM', 4, 'c4.jpg', '4.mp3', N'Con đường quen thuộc, chiều buông nhẹ nhàng
Gió mang kỷ niệm về trên vai áo
Ta ngồi lặng im nghe tim thổn thức
Giai điệu êm đềm cho đêm dài thêm
Mai này dù xa vẫn nhớ nơi đây
Bình yên là khi có người bên cạnh', 1190),
(N'Hoa Giấy Bay', 'NVM', 5, 'c5.jpg', '5.mp3', N'Con đường quen thuộc, chiều buông nhẹ nhàng
Gió mang kỷ niệm về trên vai áo
Ta ngồi lặng im nghe tim thổn thức
Giai điệu êm đềm cho đêm dài thêm
Mai này dù xa vẫn nhớ nơi đây
Bình yên là khi có người bên cạnh', 1105),
(N'Đêm Không Ngủ', 'NVM', 6, 'c6.jpg', '6.mp3', N'Con đường quen thuộc, chiều buông nhẹ nhàng
Gió mang kỷ niệm về trên vai áo
Ta ngồi lặng im nghe tim thổn thức
Giai điệu êm đềm cho đêm dài thêm
Mai này dù xa vẫn nhớ nơi đây
Bình yên là khi có người bên cạnh', 980),
(N'Neon Highway', 'NHAM', 7, 'c7.jpg', '7.mp3', N'City lights are calling, we drive all night
Windows rolled down, the radio is loud
Hold on to the moment, never let it go
We are chasing the sunset, feeling alive
Golden skies above and the road ahead
Sing it together, one more time', 2100),
(N'Blue Harbor', 'NHAM', 8, 'c8.jpg', '8.mp3', N'City lights are calling, we drive all night
Windows rolled down, the radio is loud
Hold on to the moment, never let it go
We are chasing the sunset, feeling alive
Golden skies above and the road ahead
Sing it together, one more time', 1840),
(N'Golden Hour', 'NHAM', 9, 'c9.jpg', '9.mp3', N'City lights are calling, we drive all night
Windows rolled down, the radio is loud
Hold on to the moment, never let it go
We are chasing the sunset, feeling alive
Golden skies above and the road ahead
Sing it together, one more time', 1620),
(N'Han River Night', 'NHHQ', 10, 'c10.jpg', '10.mp3', N'Dưới ánh sao đêm, ta khiêu vũ cùng nhau
Mưa hoa anh đào rơi trên bờ sông
Nhịp chân hòa theo từng tiếng trống
Đêm nay thật dài, đừng vội chia tay
Ngôi sao dẫn lối đến nơi bình minh
Cùng cất tiếng hát giữa trời đêm', 1750),
(N'Cherry Rain', 'NHHQ', 11, 'c11.jpg', '11.mp3', N'Dưới ánh sao đêm, ta khiêu vũ cùng nhau
Mưa hoa anh đào rơi trên bờ sông
Nhịp chân hòa theo từng tiếng trống
Đêm nay thật dài, đừng vội chia tay
Ngôi sao dẫn lối đến nơi bình minh
Cùng cất tiếng hát giữa trời đêm', 1560),
(N'Starlight Step', 'NHHQ', 12, 'c12.jpg', '12.mp3', N'Dưới ánh sao đêm, ta khiêu vũ cùng nhau
Mưa hoa anh đào rơi trên bờ sông
Nhịp chân hòa theo từng tiếng trống
Đêm nay thật dài, đừng vội chia tay
Ngôi sao dẫn lối đến nơi bình minh
Cùng cất tiếng hát giữa trời đêm', 1430);
GO
