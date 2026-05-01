CREATE DATABASE EDU_PRO;
USE EDU_PRO;
-- 2. TẠO BẢNG
CREATE TABLE GiangVien (
    MaGiangVien INT PRIMARY KEY,
    TenGiangVien NVARCHAR(100)
);

CREATE TABLE KhoaHoc (
    MaKhoaHoc INT PRIMARY KEY,
    TenKhoaHoc NVARCHAR(100),
    MaGiangVien INT NULL,
    FOREIGN KEY (MaGiangVien) REFERENCES GiangVien(MaGiangVien)
);

CREATE TABLE SinhVien (
    MaSinhVien INT PRIMARY KEY,
    TenSinhVien NVARCHAR(100),
    NgaySinh DATE
);

CREATE TABLE Diem (
    MaSinhVien INT,
    MaKhoaHoc INT,
    DiemThi FLOAT,
    PRIMARY KEY (MaSinhVien, MaKhoaHoc),
    FOREIGN KEY (MaSinhVien) REFERENCES SinhVien(MaSinhVien),
    FOREIGN KEY (MaKhoaHoc) REFERENCES KhoaHoc(MaKhoaHoc)
);
-- 3. DỮ LIỆU MẪU
INSERT INTO GiangVien VALUES
(1, N'Nguyễn Văn A'),
(2, N'Trần Thị B');

INSERT INTO KhoaHoc VALUES
(101, N'Lập trình Web', 1),
(102, N'Cơ sở dữ liệu', 2),
(103, N'AI cơ bản', NULL); -- chưa có giảng viên

INSERT INTO SinhVien VALUES
(201, N'Lê Minh H', '2005-03-12'),
(202, N'Phạm Ngọc K', '2004-07-21'),
(203, N'Nguyễn Anh T', '2005-11-05');

INSERT INTO Diem VALUES
(201, 101, 8.5),
(202, 101, 7.0),
(203, 101, 9.2),
(201, 102, 6.5);
-- 4. TRUY VẤN THEO YÊU CẦU
-- 4.1 Danh sách tất cả khóa học kèm giảng viên
SELECT 
    kh.MaKhoaHoc,
    kh.TenKhoaHoc,
    gv.TenGiangVien
FROM KhoaHoc kh
LEFT JOIN GiangVien gv 
    ON kh.MaGiangVien = gv.MaGiangVien;

-- 4.2 Sinh viên sinh năm 2005
SELECT 
    MaSinhVien,
    TenSinhVien,
    NgaySinh
FROM SinhVien
WHERE YEAR(NgaySinh) = 2005;

-- 4.3 Bảng điểm môn "Lập trình Web"
SELECT 
    sv.TenSinhVien,
    sv.MaSinhVien,
    d.DiemThi
FROM Diem d
JOIN SinhVien sv 
    ON d.MaSinhVien = sv.MaSinhVien
JOIN KhoaHoc kh 
    ON d.MaKhoaHoc = kh.MaKhoaHoc
WHERE kh.TenKhoaHoc = N'Lập trình Web'
ORDER BY d.DiemThi DESC;

-- 4.4 Báo cáo tổng hợp
SELECT 
    sv.TenSinhVien,
    kh.TenKhoaHoc,
    gv.TenGiangVien
FROM SinhVien sv
JOIN Diem d 
    ON sv.MaSinhVien = d.MaSinhVien
JOIN KhoaHoc kh 
    ON d.MaKhoaHoc = kh.MaKhoaHoc
LEFT JOIN GiangVien gv 
    ON kh.MaGiangVien = gv.MaGiangVien;