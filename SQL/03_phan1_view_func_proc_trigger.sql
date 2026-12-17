/* =====================================================================
   FILE 3/3: VIEW, FUNCTION, STORED PROCEDURE & TRIGGER — PHẦN 1
   CSDL: JOKAuthenticDB (SQL Server / T-SQL)
   ===================================================================== */

USE JOKAuthenticDB;
GO

/* 1. VIEW: Theo dõi tiến độ đơn order & đặt nhà cung cấp (Bước 1 - Bước 3) */
CREATE OR ALTER VIEW vw_TienDoDonOrderPhan1
AS
SELECT
    dh.MaDonHang,
    kh.HoTen AS TenKhachHang,
    kh.SoDienThoai,
    sp.MaSanPham,
    sp.TenSanPham,
    sp.MauSac,
    sp.KichThuoc,
    ct.SoLuong,
    dh.TongTien,
    dh.TienCoc,
    (dh.TongTien - dh.DaThanhToan) AS ConPhaiThanhToan,
    dh.TrangThai AS TrangThaiDon,
    ncc.TenNhaCungCap,
    dncc.TrangThai AS TrangThaiDatNCC,
    dh.NgayDuKienHangVe
FROM DonHang dh
JOIN KhachHang kh ON dh.KhachHangID = kh.KhachHangID
JOIN ChiTietDonHang ct ON dh.DonHangID = ct.DonHangID
JOIN SanPham sp ON ct.SanPhamID = sp.SanPhamID
LEFT JOIN DonDatNCC dncc ON dh.DonHangID = dncc.DonHangID
LEFT JOIN NhaCungCap ncc ON COALESCE(dncc.NhaCungCapID, sp.NhaCungCapID) = ncc.NhaCungCapID;
GO

/* 2. FUNCTION: Tính tiền đặt cọc 30% theo chính sách cửa hàng (Bước 2) */
CREATE OR ALTER FUNCTION fn_TinhTienCocPhan1
(
    @TongTien DECIMAL(18,2)
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    RETURN ROUND(@TongTien * 0.30, 2);
END;
GO

/* 3. STORED PROCEDURE: Tạo đơn order & tự động tính tiền cọc 30% (Bước 2) */
CREATE OR ALTER PROCEDURE sp_TaoDonOrderBuoc2
    @MaDonHang VARCHAR(30),
    @KhachHangID INT,
    @NhanVienID INT,
    @SanPhamID INT,
    @SoLuong INT,
    @NgayDuKienHangVe DATE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @GiaBan DECIMAL(18,2);
    SELECT @GiaBan = GiaBan FROM SanPham WHERE SanPhamID = @SanPhamID;

    DECLARE @TongTien DECIMAL(18,2) = @GiaBan * @SoLuong;
    DECLARE @TienCoc DECIMAL(18,2) = dbo.fn_TinhTienCocPhan1(@TongTien);

    INSERT INTO DonHang (
        MaDonHang, KhachHangID, NhanVienID, NgayDuKienHangVe,
        TrangThai, TongTien, TienCoc, DaThanhToan
    )
    VALUES (
        @MaDonHang, @KhachHangID, @NhanVienID, @NgayDuKienHangVe,
        N'Chờ đặt cọc', @TongTien, @TienCoc, 0
    );

    DECLARE @DonHangID INT = SCOPE_IDENTITY();

    INSERT INTO ChiTietDonHang (DonHangID, SanPhamID, SoLuong, DonGia, ThanhTien)
    VALUES (@DonHangID, @SanPhamID, @SoLuong, @GiaBan, @TongTien);
END;
GO

/* 4. TRIGGER: Tự động cập nhật ThanhTien trên ChiTietDonHang */
CREATE OR ALTER TRIGGER trg_TinhThanhTienPhan1
ON ChiTietDonHang
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE ct
    SET ThanhTien = ct.SoLuong * ct.DonGia
    FROM ChiTietDonHang ct
    JOIN inserted i ON ct.ChiTietID = i.ChiTietID;
END;
GO

PRINT N'Đã tạo View, Function, Stored Procedure và Trigger Phần 1 thành công.';
GO
