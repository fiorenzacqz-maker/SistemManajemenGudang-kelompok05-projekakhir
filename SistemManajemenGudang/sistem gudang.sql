CREATE DATABASE sistem_manajemen_gudang;
USE sistem_manajemen_gudang;

CREATE TABLE karyawan (
    id_karyawan BIGINT PRIMARY KEY,
    nama_karyawan VARCHAR(100) NOT NULL,
    username VARCHAR(100) UNIQUE NOT NULL,
    PASSWORD VARCHAR(100) NOT NULL,
    ROLE CHAR(5) CHECK (ROLE IN ('admin', 'user', 'staff'))
);

INSERT INTO karyawan VALUES
(1, 'Budi Santoso', 'budi.s', 'Budi@2024', 'admin'),
(2, 'Agus Setiawan', 'agus.stw', 'Agus#321', 'user'),
(3, 'Siti Aminah', 'siti.am', 'Siti$456', 'staff'),
(4, 'Rudi Hartono', 'rudi.hrt', 'Rudi@789', 'staff'),
(5, 'Andi Wijaya', 'andi.wjy', 'Andi#012', 'user'),
(6, 'Dewi Lestari', 'dewi.lst', 'Dewi$135', 'staff'),
(7, 'Rahmat Hidayat', 'rahmat.h', 'Rhmt@246', 'user'),
(8, 'Nina Marlina', 'nina.mrl', 'Nina#357', 'staff'),
(9, 'Fajar Nugroho', 'fajar.ng', 'Fjr@468', 'user'),
(10, 'Intan Permata', 'intan.pm', 'Int$579', 'staff');

CREATE TABLE supplier (
    id_supplier INT PRIMARY KEY,
    nama_supplier VARCHAR(100) NOT NULL,
    alamat VARCHAR(100),
    no_telp VARCHAR(20),
    email VARCHAR(100)
);

INSERT INTO supplier VALUES
(1, 'PT Sumber Jaya Abadi', 'Jl. Mangga Dua No. 17, Jakarta', '021-6231-4701', 'purchasing@sumberjaya.co.id'),
(2, 'PT Matahari Terbenam', 'Jl. Raya Darmo No. 45, Surabaya', '031-5678-9012', 'order@matahari-tb.com'),
(3, 'PT Cahaya Abadi Sentosa', 'Jl. Soekarno Hatta No. 88, Bandung', '022-7891-2345', 'supply@cahayaabadi.id'),
(4, 'PT Mitra Sejahtera', 'Jl. Gatot Subroto No. 12, Medan', '061-4567-8901', 'mitra.sejahtera@gmail.com'),
(5, 'PT Nusantara Jaya', 'Jl. AP Pettarani No. 33, Makassar', '0411-3456-7890', 'nusantara.jaya@yahoo.com'),
(6, 'PT Bintang Timur Perkasa', 'Jl. Malioboro No. 5, Yogyakarta', '0274-5678-901', 'info@bintangtimur.co.id'),
(7, 'PT Global Sentosa Utama', 'Jl. Pemuda No. 77, Semarang', '024-6789-0123', 'global.sentosa@gmail.com'),
(8, 'PT Karya Mandiri Jaya', 'Jl. Ijen No. 22, Malang', '0341-7890-1234', 'karyamandiri@outlook.com'),
(9, 'PT Sukses Bersama', 'Jl. MT Haryono No. 9, Balikpapan', '0542-8901-2345', 'sukses.bersama@gmail.com'),
(10, 'PT Harapan Baru Indonesia', 'Jl. Ahmad Yani No. 55, Pontianak', '0561-9012-3456', 'harapanbaru@gmail.com');

CREATE TABLE kategori (
    id_kategori INT PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL,
    deskripsi TEXT
);

INSERT INTO kategori VALUES
(1, 'Elektronik', 'Perangkat elektronik rumah tangga dan perkantoran'),
(2, 'Furniture', 'Perlengkapan perabot kantor dan rumah tangga'),
(3, 'Komputer', 'Perangkat keras dan aksesoris komputer'),
(4, 'Aksesoris', 'Aksesoris dan peripheral elektronik'),
(5, 'ATK', 'Alat tulis dan perlengkapan kantor'),
(6, 'Peralatan Rumah Tangga', 'Kebutuhan dan peralatan rumah tangga'),
(7, 'Peralatan Dapur', 'Perlengkapan memasak dan dapur'),
(8, 'Olahraga', 'Peralatan dan perlengkapan olahraga'),
(9, 'Otomotif', 'Suku cadang dan peralatan kendaraan'),
(10, 'Kesehatan', 'Alat medis dan peralatan kesehatan');

CREATE TABLE gudang (
    id_gudang INT PRIMARY KEY,
    nama_gudang VARCHAR(100) NOT NULL,
    lokasi VARCHAR(100)
);

INSERT INTO gudang VALUES
(1, 'Gudang Utama', 'Jl. Raya Bekasi Km.18, Jakarta Timur'),
(2, 'Gudang Cabang Barat', 'Jl. A. Yani No. 10, Banjarmasin'),
(3, 'Gudang Transit Surabaya', 'Jl. Margomulyo No. 4, Surabaya'),
(4, 'Gudang Timur', 'Jl. Sultan Alauddin No. 99, Makassar'),
(5, 'Gudang Selatan', 'Jl. Kopo Sayati No. 33, Bandung'),
(6, 'Gudang Utara', 'Jl. Sisingamangaraja No. 7, Medan'),
(7, 'Gudang Tengah', 'Jl. Magelang Km. 5, Yogyakarta'),
(8, 'Gudang Kalimantan', 'Jl. DI Panjaitan No. 14, Samarinda'),
(9, 'Gudang Sumatera', 'Jl. Demang Lebar Daun No. 8, Palembang'),
(10, 'Gudang Bali', 'Jl. Sunset Road No. 21, Denpasar');

CREATE TABLE barang (
    id_barang BIGINT PRIMARY KEY,
    nama_barang VARCHAR(100) NOT NULL,
    id_kategori INT,
    stok_total INT DEFAULT 0,
    satuan VARCHAR(20),
    harga BIGINT,
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori) ON DELETE RESTRICT
);

INSERT INTO barang VALUES
(101, 'Laptop Asus VivoBook 14', 3, 50, 'Unit', 7250000),
(102, 'TV LED Samsung 43 Inch', 1, 25, 'Unit', 4875000),
(103, 'Meja Makan 6 Kursi Minimalis', 2, 15, 'Set', 3450000),
(104, 'Kursi Kerja Ergonomis', 2, 100, 'Pcs', 875000),
(105, 'AC Sharp 1 PK Low Watt', 1, 30, 'Unit', 3175000),
(106, 'Kulkas Samsung 2 Pintu 320L', 1, 15, 'Unit', 5250000),
(107, 'Printer Epson L3210 Infus', 3, 20, 'Unit', 2350000),
(108, 'Lemari Pakaian 4 Pintu Kayu Jati', 2, 8, 'Pcs', 4650000),
(109, 'Sofa L-Shape Minimalis Modern', 2, 12, 'Pcs', 6350000),
(110, 'Meja Belajar Anak + Laci', 2, 40, 'Pcs', 725000),
(111, 'Monitor LG 24 Inch IPS Full HD', 3, 18, 'Unit', 1975000),
(112, 'Keyboard Mechanical Rexus K9', 4, 50, 'Pcs', 485000),
(113, 'Mouse Wireless Logitech M280', 4, 60, 'Pcs', 265000),
(114, 'Buku Tulis Sidu 58 Lembar', 5, 200, 'Pcs', 7500),
(115, 'Dispenser Miyako WD-389 Hot & Cool', 6, 25, 'Unit', 375000),
(116, 'Kompor Gas Rinnai 2 Tungku', 7, 20, 'Unit', 625000),
(117, 'Treadmill Elektrik Lifesport LS-729', 8, 5, 'Unit', 4750000),
(118, 'Dongkrak Buaya 3 Ton', 9, 15, 'Pcs', 315000),
(119, 'Tensimeter Digital Omron HEM-7121', 10, 12, 'Unit', 575000),
(120, 'Rak Arsip Besi 5 Susun', 2, 30, 'Pcs', 975000);

CREATE TABLE barang_masuk (
    id_masuk INT PRIMARY KEY,
    id_barang BIGINT,
    id_supplier INT,
    id_gudang INT,
    tanggal_masuk DATE NOT NULL,
    jumlah BIGINT NOT NULL,
    id_karyawan BIGINT,
    FOREIGN KEY (id_barang) REFERENCES barang(id_barang) ON DELETE RESTRICT,
    FOREIGN KEY (id_supplier) REFERENCES supplier(id_supplier) ON DELETE RESTRICT,
    FOREIGN KEY (id_gudang) REFERENCES gudang(id_gudang) ON DELETE RESTRICT,
    FOREIGN KEY (id_karyawan) REFERENCES karyawan(id_karyawan) ON DELETE RESTRICT
);

INSERT INTO barang_masuk VALUES
(1, 101, 1, 1, '2026-05-01', 10, 1),
(2, 102, 2, 1, '2026-05-03', 5, 1),
(3, 103, 2, 2, '2026-05-05', 7, 2),
(4, 104, 3, 3, '2026-05-06', 50, 3),
(5, 105, 1, 1, '2026-05-10', 15, 1),
(6, 106, 1, 1, '2026-05-11', 5, 1),
(7, 107, 3, 2, '2026-05-12', 10, 2),
(8, 108, 2, 2, '2026-05-12', 4, 2),
(9, 109, 2, 3, '2026-05-13', 6, 3),
(10, 110, 3, 3, '2026-05-14', 20, 3),
(11, 101, 1, 1, '2026-05-15', 8, 1),
(12, 102, 2, 2, '2026-05-16', 6, 2),
(13, 103, 2, 3, '2026-05-17', 5, 3),
(14, 104, 3, 1, '2026-05-18', 25, 1),
(15, 105, 1, 2, '2026-05-19', 10, 2),
(16, 106, 1, 3, '2026-05-20', 7, 3);

CREATE TABLE barang_keluar (
    id_keluar INT PRIMARY KEY,
    id_barang BIGINT,
    id_gudang INT,
    tanggal_keluar DATE NOT NULL,
    jumlah BIGINT NOT NULL,
    tujuan VARCHAR(100),
    id_karyawan BIGINT,
    FOREIGN KEY (id_barang) REFERENCES barang(id_barang) ON DELETE RESTRICT,
    FOREIGN KEY (id_gudang) REFERENCES gudang(id_gudang) ON DELETE RESTRICT,
    FOREIGN KEY (id_karyawan) REFERENCES karyawan(id_karyawan) ON DELETE RESTRICT
);

INSERT INTO barang_keluar VALUES
(1, 101, 1, '2026-05-07', 2, 'Cabang Jakarta Selatan', 2),
(2, 102, 1, '2026-05-08', 1, 'Cabang Surabaya', 1),
(3, 104, 3, '2026-05-09', 20, 'Cabang Banjarmasin', 3),
(4, 105, 1, '2026-05-15', 3, 'Cabang Bandung', 1),
(5, 106, 1, '2026-05-16', 2, 'Cabang Semarang', 2),
(6, 107, 2, '2026-05-17', 4, 'Cabang Surabaya', 2),
(7, 109, 3, '2026-05-18', 2, 'Cabang Yogyakarta', 3),
(8, 108, 2, '2026-05-19', 1, 'Cabang Jakarta Barat', 1),
(9, 110, 3, '2026-05-20', 5, 'Cabang Malang', 2),
(10, 103, 2, '2026-05-21', 2, 'Cabang Medan', 3);


CREATE VIEW v_barang_masuk AS
SELECT
    bm.id_masuk,
    b.nama_barang,
    s.nama_supplier,
    g.nama_gudang,
    bm.jumlah,
    bm.tanggal_masuk
FROM barang_masuk bm
JOIN barang b
    ON bm.id_barang = b.id_barang
JOIN supplier s
    ON bm.id_supplier = s.id_supplier
JOIN gudang g
    ON bm.id_gudang = g.id_gudang;



CREATE VIEW v_barang_keluar AS
SELECT
    bk.id_keluar,
    b.nama_barang,
    g.nama_gudang,
    bk.jumlah,
    bk.tujuan,
    bk.tanggal_keluar
FROM barang_keluar bk
JOIN barang b
    ON bk.id_barang = b.id_barang
JOIN gudang g
    ON bk.id_gudang = g.id_gudang;