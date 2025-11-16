
-- bài 1
CREATE TABLE KhachHang (
    MaKH INT,
    HoTen VARCHAR(255),
    Email VARCHAR(255),
    SoDienThoai VARCHAR(15),
    NgayDangKy DATE
    );
 
INSERT INTO KhachHang (MaKH, HoTen, Email, SoDienThoai, NgayDangKy) VALUES
(1, 'Nguyễn Văn An', 'an.nguyen@email.com', '0901234567', '2023-10-25'),
(2, 'Trần Thị Bình', 'binh.tran@email.com', '0912345678', '2023-10-26'),
(3, 'Lê Minh Cường', 'cuong.le@email.com', '0987654321', '2023-11-01');
INSERT INTO KhachHang (MaKH, HoTen, Email, SoDienThoai, NgayDangKy)
VALUES (4, 'Phạm Thị Dung', 'dung.pham@email.com', '0934567890', '2023-11-02');
INSERT INTO KhachHang (MaKH, HoTen, Email, SoDienThoai, NgayDangKy)
VALUES (5, 'Hoàng Văn Em', 'em.hoang@email.com', '0945678901', '2023-11-03');
SELECT* FROM KHACHHANG;
SELECT HOTEN, EMAIL FROM KHACHHANG;
-- bài 2
CREATE TABLE Sach (
    MaSach VARCHAR(10),
    TenSach VARCHAR(255),
    TacGia VARCHAR(255),
    TheLoai VARCHAR(100),
    GiaBan INT
);
 
INSERT INTO Sach (MaSach, TenSach, TacGia, TheLoai, GiaBan) VALUES
('SGK01', 'Đắc Nhân Tâm', 'Dale Carnegie', 'Kỹ năng sống', 120000),
('SVK02', 'Nhà Giả Kim', 'Paulo Coelho', 'Văn học', 89000),
('STN03', 'Lược Sử Loài Người', 'Yuval Noah Harari', 'Lịch sử', 150000),
('SKD04', 'Tư Duy Nhanh và Chậm', 'Daniel Kahneman', 'Kinh doanh', 99000);
UPDATE SACH 
SET GIABAN= 180000
WHERE MASACH= 'SKD04';
UPDATE SACH 
SET TACGIA ='PAULO COELHO'
WHERE MASACH = 'SVK02';
DELETE FROM SACH
WHERE MASACH='SGK01';
SELECT* FROM SACH;
SET SQL_SAFE_UPDATES = 0;
-- bài 3

CREATE TABLE DonHang (
    MaDonHang INT,
    NgayDatHang DATE,
    TongGiaTri INT,
    ThanhPhoGiaoHang VARCHAR(100)
);
 
INSERT INTO DonHang (MaDonHang, NgayDatHang, TongGiaTri, ThanhPhoGiaoHang) VALUES
(101, '2023-10-15', 1500000, 'Hà Nội'),
(102, '2023-10-18', 800000, 'Đà Nẵng'),
(103, '2023-10-20', 2200000, 'TP. Hồ Chí Minh'),
(104, '2023-10-22', 750000, 'Hà Nội'),
(105, '2023-10-25', 3100000, 'TP. Hồ Chí Minh');
SELECT*
FROM DONHANG
WHERE TONGGIATRI>1000000;
SELECT*
FROM DONHANG
WHERE THANHPHOGIAOHANG='TP.HỒ CHÍ MINH';
SELECT*
FROM DONHANG
ORDER BY TONGGIATRI DESC;
SELECT DISTINCT THANHPHOGIAOHANG
FROM DONHANG;
-- bài 4
CREATE TABLE NhanVien (
    MaNV VARCHAR(10),
    HoTen VARCHAR(255),
    PhongBan VARCHAR(100),
    ChucVu VARCHAR(100),
    NamSinh INT
);
 
INSERT INTO NhanVien (MaNV, HoTen, PhongBan, ChucVu, NamSinh) VALUES
('NV01', 'Trần Văn Mạnh', 'Kinh doanh', 'Nhân viên', 1995),
('NV02', 'Lê Thị Hoa', 'Marketing', 'Trưởng phòng', 1990),
('NV03', 'Nguyễn Anh Dũng', 'Kinh doanh', 'Nhân viên', 1998),
('NV04', 'Phạm Thị Lan', 'Nhân sự', 'Chuyên viên', 1992),
('NV05', 'Hoàng Minh Tuấn', 'Kỹ thuật', 'Trưởng nhóm', 1991);
SELECT*
FROM NHANVIEN
WHERE PHONGBAN='KINHDOANH'
	AND NAMSINH<1996;
 SELECT*
 FROM NHANVIEN
 WHERE CHUCVU=' TRƯỞNG PHÒNG'
	OR CHUCVU =' TRƯỞNG NHÓM';
SELECT*
FROM NHANVIEN
WHERE PHONGBAN !=' KỸ THUẬT';
SELECT*
FROM NHANVIEN
WHERE PHONGBAN='MARKETING'
 AND CHUCVU=' TRƯỞNG PHÒNG';    
-- bài 5
CREATE TABLE KhachHangThanThiet (
 MaKH INT,
 HoTen VARCHAR(255),
 ThanhPho VARCHAR(100),
 TongChiTieu INT,
 SoDonHang INT,
 LanCuoiMuaHang DATE
);

INSERT INTO KhachHangThanThiet (MaKH, HoTen, ThanhPho, TongChiTieu, SoDonHang, LanCuoiMuaHang) VALUES
(1, 'Nguyễn Thị Mai', 'Hà Nội', 15000000, 12, '2023-10-28'),
(2, 'Trần Văn Nam', 'TP. Hồ Chí Minh', 25000000, 20, '2023-10-15'),
(3, 'Lê Minh Anh', 'Hà Nội', 3000000, 2, '2023-10-05'),
(4, 'Phạm Hồng Nhung', 'Đà Nẵng', 8000000, 8, '2023-05-20'),
(5, 'Hoàng Tuấn Kiệt', 'Hà Nội', 18000000, 15, '2023-09-30'),
(6, 'Vũ Bích Phương', 'TP. Hồ Chí Minh', 4500000, 3, '2023-04-11');

SELECT *
FROM KhachHangThanThiet
WHERE TongChiTieu > 10000000
AND SoDonHang >= 10
ORDER BY TongChiTieu DESC;

SELECT *
FROM KhachHangThanThiet
WHERE ThanhPho = 'Hà Nội'
AND SoDonHang < 5
AND TongChiTieu > 2000000;

SELECT *
FROM KhachHangThanThiet
WHERE LanCuoiMuaHang < '2023-09-01';

UPDATE KhachHangThanThiet
SET ThanhPho = 'Khách hàng cũ'
WHERE LanCuoiMuaHang < '2023-09-01';
-- bài 6 
CREATE TABLE SanPham (
    MaSP VARCHAR(10),
    TenSP VARCHAR(255),
    DanhMuc VARCHAR(100),
    SoLuongTon INT,
    NhaCungCap VARCHAR(100),
    NgayNhapKho DATE,
    TrangThai VARCHAR(50)
);
 INSERT INTO SanPham (MaSP, TenSP, DanhMuc, SoLuongTon, NhaCungCap, NgayNhapKho, TrangThai) VALUES
('DB001', 'Nồi chiên không dầu', 'Đồ bếp', 25, 'Sunhouse Group', '2023-03-15', 'Bán chạy'),
('DD002', 'Máy sấy tóc', 'Điện gia dụng', 50, 'Philips VN', '2023-09-05', 'Hàng mới'),
('DB003', 'Bộ dao làm bếp', 'Đồ bếp', 15, 'Elmich', '2023-02-20', 'Bán chạy'),
('TT004', 'Bàn ủi hơi nước', 'Thiết bị tiện ích', 30, 'Philips VN', '2023-08-10', 'Bán chạy'),
('DB005', 'Máy xay sinh tố', 'Đồ bếp', 8, 'Sunhouse Group', '2023-04-01', 'Tồn kho');
UPDATE SanPham
SET NhaCungCap = 'Tập đoàn Sunhouse'
WHERE NhaCungCap = 'Sunhouse Group';
SELECT *
FROM SanPham
WHERE DanhMuc = 'Đồ bếp'
  AND NgayNhapKho < '2023-05-01';
UPDATE SanPham
SET TrangThai = 'Xả hàng tồn kho'
WHERE DanhMuc = 'Đồ bếp'
  AND NgayNhapKho < '2023-05-01';
SELECT *
FROM SanPham
WHERE TrangThai = 'Xả hàng tồn kho'
   OR SoLuongTon < 10
ORDER BY SoLuongTon ASC;
-- bài 7
SELECT customer_id, amount, payment_date
FROM sakila.payment
WHERE payment_date > '2005-08-01'
AND amount > 9.00
ORDER BY amount DESC;

SELECT payment_id, customer_id, staff_id, amount
FROM sakila.payment
WHERE amount = 0.00
OR (staff_id = 1 AND amount > 10.00)
ORDER BY customer_id ASC;
-- bài 8

INSERT INTO sakila.customer (store_id,first_name,last_name,email,address_id,active )
VALUES (2,'ANNA','HILL','ANNA.HILL@sakilacustomer.org', 5, 1);

UPDATE sakila.customer
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com')
WHERE first_name = 'JENNIFER';

UPDATE sakila.customer
SET active = 0
WHERE customer_id = 25;

-- bài 9
SELECT film_id, title, rating, length, rental_rate
FROM sakila.film
WHERE (rating = 'PG' OR rating = 'G')
AND length > 100
AND rental_rate >= 2.99
ORDER BY rental_rate DESC;

UPDATE sakila.film
SET rental_rate = rental_rate / 2
WHERE (rating = 'PG' OR rating = 'G')
AND length > 100
AND rental_rate >= 2.99;