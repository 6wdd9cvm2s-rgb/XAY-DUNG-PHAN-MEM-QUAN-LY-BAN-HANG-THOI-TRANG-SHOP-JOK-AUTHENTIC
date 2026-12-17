/* =====================================================================
   FILE 2/3: DỮ LIỆU MẪU — PHẦN 1 (JOKAuthenticDB)
   Phạm vi: Dữ liệu kiểm thử Bước 1 - Bước 3 (không ghi tên thành viên nhóm)
   ===================================================================== */

USE JOKAuthenticDB;
GO

INSERT INTO VaiTro (TenVaiTro)
VALUES (N'Quản lý'), (N'Nhân viên');
GO

INSERT INTO NhanVien (VaiTroID, HoTen, SoDienThoai, Email, TenDangNhap, MatKhau)
VALUES
(1, N'Trần Minh Quân', '0900000001', 'quanly@jokauthentic.example', 'quanly01', 'hash_quanly_01'),
(2, N'Lê Thu Hà', '0900000002', 'nhanvien01@jokauthentic.example', 'nhanvien01', 'hash_nhanvien_01'),
(2, N'Phạm Quốc Bảo', '0900000003', 'nhanvien02@jokauthentic.example', 'nhanvien02', 'hash_nhanvien_02');
GO

INSERT INTO KhachHang (HoTen, SoDienThoai, Email, DiaChi)
VALUES
(N'Nguyễn Minh Anh', '0911111111', 'minhanh@gmail.com', N'Hà Nội'),
(N'Trần Thu Hà', '0922222222', 'thuha@gmail.com', N'Hà Nội'),
(N'Lê Hoàng Nam', '0933333333', 'nam@gmail.com', N'Hải Phòng');
GO

INSERT INTO NhaCungCap (TenNhaCungCap, SoDienThoai, Email, DiaChi)
VALUES
(N'Fashion Global', '0988000001', 'fashion@gmail.com', N'Hà Nội'),
(N'Urban Store', '0988000002', 'urban@gmail.com', N'Hồ Chí Minh');
GO

INSERT INTO DanhMuc (TenDanhMuc)
VALUES (N'Áo'), (N'Quần'), (N'Phụ kiện');
GO

INSERT INTO SanPham
(DanhMucID, NhaCungCapID, MaSanPham, TenSanPham, ThuongHieu,
 GiaNhap, GiaBan, MauSac, KichThuoc, TrangThai)
VALUES
(1, 1, 'JOK001', N'Áo thun basic', N'Basic Wear',
 250000, 390000, N'Trắng', N'M', N'Đặt trước'),
(2, 2, 'JOK002', N'Quần jeans', N'Urban Denim',
 420000, 590000, N'Xanh', N'L', N'Đặt trước'),
(3, 1, 'JOK003', N'Túi đeo chéo', N'Urban Style',
 310000, 450000, N'Đen', N'Free size', N'Đặt trước');
GO

INSERT INTO DonHang
(MaDonHang, KhachHangID, NhanVienID, NgayDuKienHangVe,
 TrangThai, TongTien, TienCoc, DaThanhToan)
VALUES
('JOK001', 1, 2, '2027-01-05', N'Chờ đặt cọc', 390000, 117000, 0),
('JOK002', 2, 3, '2027-01-10', N'Đã đặt nhà cung cấp', 590000, 177000, 177000);
GO

INSERT INTO ChiTietDonHang (DonHangID, SanPhamID, SoLuong, DonGia, ThanhTien)
VALUES
(1, 1, 1, 390000, 390000),
(2, 2, 1, 590000, 590000);
GO

INSERT INTO DonDatNCC (DonHangID, NhaCungCapID, NgayDuKien, TrangThai)
VALUES
(1, 1, '2027-01-05', N'Chờ đặt nhà cung cấp'),
(2, 2, '2027-01-10', N'Nhà cung cấp xác nhận');
GO

PRINT N'Đã nhập dữ liệu mẫu Phần 1 (JOKAuthenticDB) thành công.';
GO
