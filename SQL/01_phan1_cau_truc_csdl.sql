/* =====================================================================
   FILE 1/3: TẠO LẬP CẤU TRÚC CSDL — PHẦN 1 (JOKAuthenticDB)
   Phạm vi: Mục I.1 & I.2 (Bước 1 - Bước 3: Tiếp nhận, Tạo đơn cọc 30%,
            Theo dõi đơn đặt nhà cung cấp)
   ===================================================================== */

IF DB_ID(N'JOKAuthenticDB') IS NULL
    CREATE DATABASE JOKAuthenticDB;
GO

USE JOKAuthenticDB;
GO

IF OBJECT_ID(N'dbo.VaiTro', N'U') IS NULL
CREATE TABLE VaiTro (
    VaiTroID INT IDENTITY(1,1) PRIMARY KEY,
    TenVaiTro NVARCHAR(50) NOT NULL
);
GO

IF OBJECT_ID(N'dbo.NhanVien', N'U') IS NULL
CREATE TABLE NhanVien (
    NhanVienID INT IDENTITY(1,1) PRIMARY KEY,
    VaiTroID INT NOT NULL,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15),
    Email VARCHAR(100),
    TenDangNhap VARCHAR(50) UNIQUE NOT NULL,
    MatKhau VARCHAR(255) NOT NULL,
    TrangThai NVARCHAR(30) DEFAULT N'Đang hoạt động',
    FOREIGN KEY (VaiTroID) REFERENCES VaiTro(VaiTroID)
);
GO

IF OBJECT_ID(N'dbo.KhachHang', N'U') IS NULL
CREATE TABLE KhachHang (
    KhachHangID INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15) UNIQUE NOT NULL,
    Email VARCHAR(100),
    DiaChi NVARCHAR(255)
);
GO

IF OBJECT_ID(N'dbo.NhaCungCap', N'U') IS NULL
CREATE TABLE NhaCungCap (
    NhaCungCapID INT IDENTITY(1,1) PRIMARY KEY,
    TenNhaCungCap NVARCHAR(150) NOT NULL,
    SoDienThoai VARCHAR(15),
    Email VARCHAR(100),
    DiaChi NVARCHAR(255)
);
GO

IF OBJECT_ID(N'dbo.DanhMuc', N'U') IS NULL
CREATE TABLE DanhMuc (
    DanhMucID INT IDENTITY(1,1) PRIMARY KEY,
    TenDanhMuc NVARCHAR(100) NOT NULL
);
GO

IF OBJECT_ID(N'dbo.SanPham', N'U') IS NULL
CREATE TABLE SanPham (
    SanPhamID INT IDENTITY(1,1) PRIMARY KEY,
    DanhMucID INT NOT NULL,
    NhaCungCapID INT,
    MaSanPham VARCHAR(30) UNIQUE NOT NULL,
    TenSanPham NVARCHAR(150) NOT NULL,
    ThuongHieu NVARCHAR(100),
    GiaNhap DECIMAL(18,2),
    GiaBan DECIMAL(18,2) NOT NULL,
    MauSac NVARCHAR(50),
    KichThuoc NVARCHAR(50),
    TrangThai NVARCHAR(30),
    FOREIGN KEY (DanhMucID) REFERENCES DanhMuc(DanhMucID),
    FOREIGN KEY (NhaCungCapID) REFERENCES NhaCungCap(NhaCungCapID)
);
GO

IF OBJECT_ID(N'dbo.DonHang', N'U') IS NULL
CREATE TABLE DonHang (
    DonHangID INT IDENTITY(1,1) PRIMARY KEY,
    MaDonHang VARCHAR(30) UNIQUE NOT NULL,
    KhachHangID INT NOT NULL,
    NhanVienID INT NOT NULL,
    NgayDat DATETIME DEFAULT GETDATE(),
    NgayDuKienHangVe DATE,
    TrangThai NVARCHAR(40),
    TongTien DECIMAL(18,2) DEFAULT 0,
    TienCoc DECIMAL(18,2) DEFAULT 0,
    DaThanhToan DECIMAL(18,2) DEFAULT 0,
    FOREIGN KEY (KhachHangID) REFERENCES KhachHang(KhachHangID),
    FOREIGN KEY (NhanVienID) REFERENCES NhanVien(NhanVienID)
);
GO

IF OBJECT_ID(N'dbo.ChiTietDonHang', N'U') IS NULL
CREATE TABLE ChiTietDonHang (
    ChiTietID INT IDENTITY(1,1) PRIMARY KEY,
    DonHangID INT NOT NULL,
    SanPhamID INT NOT NULL,
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18,2) NOT NULL,
    ThanhTien DECIMAL(18,2),
    FOREIGN KEY (DonHangID) REFERENCES DonHang(DonHangID),
    FOREIGN KEY (SanPhamID) REFERENCES SanPham(SanPhamID)
);
GO

IF OBJECT_ID(N'dbo.DonDatNCC', N'U') IS NULL
CREATE TABLE DonDatNCC (
    DonDatNCCID INT IDENTITY(1,1) PRIMARY KEY,
    DonHangID INT NOT NULL,
    NhaCungCapID INT NOT NULL,
    NgayDat DATETIME DEFAULT GETDATE(),
    NgayDuKien DATE,
    TrangThai NVARCHAR(40),
    FOREIGN KEY (DonHangID) REFERENCES DonHang(DonHangID),
    FOREIGN KEY (NhaCungCapID) REFERENCES NhaCungCap(NhaCungCapID)
);
GO

PRINT N'Đã tạo cấu trúc CSDL Phần 1 (JOKAuthenticDB) thành công.';
GO
