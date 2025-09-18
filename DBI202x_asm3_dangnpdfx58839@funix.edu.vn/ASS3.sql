Drop database ass3;
create database ass3;
use ass3;

CREATE TABLE NhanVien (
    MaNV INT PRIMARY KEY,
    TenNV VARCHAR(100),
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15),
    TenDangNhap VARCHAR(50),
    MatKhau VARCHAR(100),
    QuyenDangNhap BOOLEAN DEFAULT 1
);

CREATE TABLE HangHoa (
    MaHangHoa VARCHAR(20) PRIMARY KEY,
    TenHangHoa VARCHAR(100),
    DonViTinhLe VARCHAR(20),
    GiaMuaLe DECIMAL(12,2),
    GiaBanLe DECIMAL(12,2),
    GiaBinhQuan DECIMAL(12,2),
    NgayCapNhat DATE
);
CREATE TABLE DonViQuyDoi (
    MaHangHoa VARCHAR(20),
    TenDonVi VARCHAR(20),
    SoLuongQuyDoi INT,
    GiaMuaQuyDoi DECIMAL(12,2),
    GiaBanQuyDoi DECIMAL(12,2),
    PRIMARY KEY (MaHangHoa, TenDonVi),
    FOREIGN KEY (MaHangHoa) REFERENCES HangHoa(MaHangHoa)
);
CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY,
    TenKH VARCHAR(100),
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15)
);
CREATE TABLE NhaCungCap (
    MaNCC INT PRIMARY KEY,
    TenNCC VARCHAR(100),
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15)
);
CREATE TABLE DonHangBan (
    MaDHB INT PRIMARY KEY,
    NgayBan DATE,
    MaNV INT,
    MaKH INT,
    TongTien DECIMAL(15,2),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);
CREATE TABLE ChiTietDonHangBan (
    MaDHB INT,
    MaHangHoa VARCHAR(20),
    DonGiaBan DECIMAL(12,2),
    SoLuong INT,
    ThanhTien DECIMAL(15,2),
    PRIMARY KEY (MaDHB, MaHangHoa),
    FOREIGN KEY (MaDHB) REFERENCES DonHangBan(MaDHB),
    FOREIGN KEY (MaHangHoa) REFERENCES HangHoa(MaHangHoa)
);
CREATE TABLE DonHangMua (
    MaDHM INT PRIMARY KEY,
    NgayMua DATE,
    MaNV INT,
    MaNCC INT,
    TongTien DECIMAL(15,2),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV),
    FOREIGN KEY (MaNCC) REFERENCES NhaCungCap(MaNCC)
);
CREATE TABLE ChiTietDonHangMua (
    MaDHM INT,
    MaHangHoa VARCHAR(20),
    DonGiaMua DECIMAL(12,2),
    SoLuong INT,
    ThanhTien DECIMAL(15,2),
    PRIMARY KEY (MaDHM, MaHangHoa),
    FOREIGN KEY (MaDHM) REFERENCES DonHangMua(MaDHM),
    FOREIGN KEY (MaHangHoa) REFERENCES HangHoa(MaHangHoa)
);
