use PRJ301_SU25_DatVeXeDB
go

-- Bảng 1: KhachHang (Thông tin khách hàng)
CREATE TABLE KhachHang (
    MaKhachHang INT PRIMARY KEY IDENTITY(1,1),
    HoTen NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    MatKhau NVARCHAR(255) NOT NULL,
    SoDienThoai NVARCHAR(20),
    DiaChi NVARCHAR(255),
    NgayDangKy DATETIME DEFAULT GETDATE()
);

-- Bảng 2: DiaDiem (Các điểm đi/đến chung của nhà xe, ví dụ: "Hà Nội", "Đà Nẵng")
CREATE TABLE DiaDiem (
    MaDiaDiem INT PRIMARY KEY IDENTITY(1,1),
    TenDiaDiem NVARCHAR(100) NOT NULL UNIQUE,
    MoTa NVARCHAR(255)
);

-- Bảng 3: LoaiXe (Các loại xe khác nhau của nhà xe)
CREATE TABLE LoaiXe (
    MaLoaiXe INT PRIMARY KEY IDENTITY(1,1),
    TenLoaiXe NVARCHAR(100) NOT NULL, -- Ví dụ: Thaco Mobihome 2024, Huyndai Universe
    SoPhongHoacGiuong INT NOT NULL, -- Ví dụ: 22 phòng, 34 giường
    MoTa NVARCHAR(MAX) -- Thông tin chi tiết về loại xe (tiện nghi, hình ảnh...)
);

-- Bảng 4: Xe (Quản lí thông tin chi tiết từng chiếc xe cụ thể)
CREATE TABLE Xe (
    MaXe INT PRIMARY KEY IDENTITY(1,1),
    BienSoXe NVARCHAR(20) NOT NULL UNIQUE,
    MaLoaiXe INT NOT NULL,
    FOREIGN KEY (MaLoaiXe) REFERENCES LoaiXe(MaLoaiXe)
);

-- Bảng 5: TuyenDuong (Các tuyến đường nhà xe cung cấp, ví dụ: Sài Gòn - Đà Lạt)
CREATE TABLE TuyenDuong (
    MaTuyenDuong INT PRIMARY KEY IDENTITY(1,1),
    DiemDi INT NOT NULL,
    DiemDen INT NOT NULL,
    KhoangCach FLOAT, -- Khoảng cách ước tính (km)
    ThoiGianUocTinh DECIMAL(5,2), -- Thời gian di chuyển ước tính (giờ)
    FOREIGN KEY (DiemDi) REFERENCES DiaDiem(MaDiaDiem),
    FOREIGN KEY (DiemDen) REFERENCES DiaDiem(MaDiaDiem),
    CONSTRAINT CK_DiemDiDiemDen CHECK (DiemDi != DiemDen) -- Đảm bảo điểm đi khác điểm đến
);

-- Bảng 6: TaiXe (Thông tin tài xế)
CREATE TABLE TaiXe (
    MaTaiXe INT PRIMARY KEY IDENTITY(1,1),
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai NVARCHAR(20),
    SoBangLai NVARCHAR(50) UNIQUE,
    NgayVaoLam DATE,
    TrangThai NVARCHAR(50) DEFAULT N'Sẵn sàng' -- 'Sẵn sàng', 'Bận', 'Không hoạt động'
);

-- Bảng 7: TiepVien (Thông tin tiếp viên)
CREATE TABLE TiepVien (
    MaTiepVien INT PRIMARY KEY IDENTITY(1,1),
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai NVARCHAR(20),
    NgayVaoLam DATE,
    TrangThai NVARCHAR(50) DEFAULT N'Sẵn sàng' -- 'Sẵn sàng', 'Bận', 'Không hoạt động'
);

-- Bảng 8: BaiDo (Thông tin các bãi đỗ/bến xe cụ thể)
CREATE TABLE BaiDo (
    MaBaiDo INT PRIMARY KEY IDENTITY(1,1),
    TenBaiDo NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255),
    SoDienThoaiLienHe NVARCHAR(20),
    MoTa NVARCHAR(MAX),
    MaDiaDiem INT NOT NULL, -- Liên kết bãi đỗ với một địa điểm chung
    FOREIGN KEY (MaDiaDiem) REFERENCES DiaDiem(MaDiaDiem)
);

-- Bảng 9: ChuyenDi (Các chuyến đi cụ thể theo lịch trình)
CREATE TABLE ChuyenDi (
    MaChuyenDi INT PRIMARY KEY IDENTITY(1,1),
    MaTuyenDuong INT NOT NULL,
    MaXe INT NOT NULL,
    MaTaiXe INT, -- Thêm cột MaTaiXe
    MaTiepVien INT, -- Thêm cột MaTiepVien
    MaBaiDoKhoiHanh INT NOT NULL, -- Bãi đỗ khởi hành cụ thể
    MaBaiDoKetThuc INT NOT NULL, -- Bãi đỗ kết thúc cụ thể
    ThoiGianKhoiHanh DATETIME NOT NULL,
    GiaVeCoBan DECIMAL(18,0) NOT NULL, -- Giá vé cơ bản cho 1 chỗ trên chuyến này
    TrangThai NVARCHAR(50) DEFAULT N'Sắp khởi hành', -- Ví dụ: Sắp khởi hành, Đã hủy, Đã hoàn thành
    FOREIGN KEY (MaTuyenDuong) REFERENCES TuyenDuong(MaTuyenDuong),
    FOREIGN KEY (MaXe) REFERENCES Xe(MaXe),
    FOREIGN KEY (MaTaiXe) REFERENCES TaiXe(MaTaiXe), -- Khóa ngoại đến bảng TaiXe
    FOREIGN KEY (MaTiepVien) REFERENCES TiepVien(MaTiepVien), -- Khóa ngoại đến bảng TiepVien
    FOREIGN KEY (MaBaiDoKhoiHanh) REFERENCES BaiDo(MaBaiDo), -- Khóa ngoại đến bảng BaiDo
    FOREIGN KEY (MaBaiDoKetThuc) REFERENCES BaiDo(MaBaiDo) -- Khóa ngoại đến bảng BaiDo
);

-- Bảng 10: ChoNgoi (Sơ đồ chỗ ngồi chung cho từng loại xe)
CREATE TABLE ChoNgoi (
    MaChoNgoi INT PRIMARY KEY IDENTITY(1,1),
    MaLoaiXe INT NOT NULL,
    SoCho NVARCHAR(10) NOT NULL, -- Ví dụ: A1, B2, Tầng 1-Phòng 1
    ViTriMoTa NVARCHAR(50), -- Ví dụ: Cửa sổ, Lối đi, Giường đơn, Giường đôi
    FOREIGN KEY (MaLoaiXe) REFERENCES LoaiXe(MaLoaiXe),
    CONSTRAINT UQ_ChoNgoi_LoaiXe_SoCho UNIQUE (MaLoaiXe, SoCho) -- Đảm bảo số chỗ là duy nhất trong mỗi loại xe
);

-- Bảng 11: TrangThaiChoNgoi (Trạng thái chỗ ngồi trên từng chuyến đi cụ thể)
CREATE TABLE TrangThaiChoNgoi (
    MaTrangThaiChoNgoi INT PRIMARY KEY IDENTITY(1,1),
    MaChuyenDi INT NOT NULL,
    MaChoNgoi INT NOT NULL,
    TrangThai NVARCHAR(20) NOT NULL DEFAULT N'Còn trống', -- 'Còn trống', 'Đã đặt', 'Đang giữ'
    FOREIGN KEY (MaChuyenDi) REFERENCES ChuyenDi(MaChuyenDi),
    FOREIGN KEY (MaChoNgoi) REFERENCES ChoNgoi(MaChoNgoi),
    CONSTRAINT UQ_TrangThaiChoNgoi_ChuyenDi_ChoNgoi UNIQUE (MaChuyenDi, MaChoNgoi)
);

-- Bảng 12: DatVe (Thông tin tổng quát của một lần đặt vé)
CREATE TABLE DatVe (
    MaDatVe INT PRIMARY KEY IDENTITY(1,1),
    MaKhachHang INT NOT NULL,
    MaChuyenDi INT NOT NULL,
    NgayDatVe DATETIME DEFAULT GETDATE(),
    TongTien DECIMAL(18,0) NOT NULL,
    TrangThaiThanhToan NVARCHAR(50) NOT NULL DEFAULT N'Chưa thanh toán', -- 'Chưa thanh toán', 'Đã thanh toán', 'Đã hủy'
    LoaiVe NVARCHAR(20) NOT NULL DEFAULT N'Một chiều', -- 'Một chiều', 'Khứ hồi'
    FOREIGN KEY (MaKhachHang) REFERENCES KhachHang(MaKhachHang),
    FOREIGN KEY (MaChuyenDi) REFERENCES ChuyenDi(MaChuyenDi)
);

-- Bảng 13: ChiTietDatVe (Chi tiết các chỗ ngồi được đặt trong một lần đặt vé)
CREATE TABLE ChiTietDatVe (
    MaChiTietDatVe INT PRIMARY KEY IDENTITY(1,1),
    MaDatVe INT NOT NULL,
    MaChoNgoi INT NOT NULL, -- Chỗ ngồi cụ thể được chọn trên chuyến đi đó
    GiaVe DECIMAL(18,0) NOT NULL,
    FOREIGN KEY (MaDatVe) REFERENCES DatVe(MaDatVe),
    FOREIGN KEY (MaChoNgoi) REFERENCES ChoNgoi(MaChoNgoi)
    -- Cần thêm logic kiểm tra ở tầng ứng dụng để đảm bảo MaChoNgoi thuộc MaLoaiXe của MaChuyenDi
);

-- Bảng 14: LichSuThanhToan (Lịch sử các giao dịch thanh toán)
CREATE TABLE LichSuThanhToan (
    MaGiaoDich INT PRIMARY KEY IDENTITY(1,1),
    MaDatVe INT NOT NULL UNIQUE,
    PhuongThucThanhToan NVARCHAR(50) NOT NULL, -- Ví dụ: Chuyển khoản, Tiền mặt, Thẻ
    SoTienThanhToan DECIMAL(18,0) NOT NULL,
    ThoiGianThanhToan DATETIME DEFAULT GETDATE(),
    TrangThaiGiaoDich NVARCHAR(50) NOT NULL, -- Ví dụ: Thành công, Thất bại, Đang chờ
    GhiChu NVARCHAR(MAX),
    FOREIGN KEY (MaDatVe) REFERENCES DatVe(MaDatVe)
);

-- Bảng 15: NhanVien (Thông tin nhân viên quản trị hệ thống - nếu có)
CREATE TABLE NhanVien (
    MaNhanVien INT PRIMARY KEY IDENTITY(1,1),
    HoTen NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    MatKhau NVARCHAR(255) NOT NULL,
    VaiTro NVARCHAR(50) NOT NULL DEFAULT N'Nhân viên', -- Ví dụ: Admin, Nhân viên bán vé
    SoDienThoai NVARCHAR(20)
);

-- Bảng 16: BinhLuanDanhGia (Bảng mới: Phản hồi và đánh giá của khách hàng)
CREATE TABLE BinhLuanDanhGia (
    MaBinhLuan INT PRIMARY KEY IDENTITY(1,1),
    MaKhachHang INT NOT NULL,
    MaChuyenDi INT NOT NULL,
    NoiDungBinhLuan NVARCHAR(MAX) NOT NULL,
    DiemDanhGia INT, -- Điểm đánh giá (ví dụ: 1-5 sao)
    ThoiGianBinhLuan DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaKhachHang) REFERENCES KhachHang(MaKhachHang),
    FOREIGN KEY (MaChuyenDi) REFERENCES ChuyenDi(MaChuyenDi),
    CONSTRAINT CK_DiemDanhGia CHECK (DiemDanhGia >= 1 AND DiemDanhGia <= 5)
);
