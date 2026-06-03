CREATE DATABASE klinik_kecantikan_master;
USE klinik_kecantikan_master;

CREATE TABLE pasien (
    id_pasien INT PRIMARY KEY AUTO_INCREMENT,
    nama_pasien VARCHAR(100),
    jenis_kelamin VARCHAR(20),
    tanggal_lahir DATE,
    alamat TEXT,
    no_hp VARCHAR(15)
);


CREATE TABLE dokter (
    id_dokter INT PRIMARY KEY AUTO_INCREMENT,
    nama_dokter VARCHAR(100),
    spesialis VARCHAR(100),
    no_hp VARCHAR(15),
    jadwal_praktek VARCHAR(100)
);

CREATE TABLE pegawai (
    id_pegawai INT PRIMARY KEY AUTO_INCREMENT,
    nama_pegawai VARCHAR(100),
    jabatan VARCHAR(50),
    alamat TEXT,
    no_hp VARCHAR(15)
);


CREATE TABLE treatment (
    id_treatment INT PRIMARY KEY AUTO_INCREMENT,
    nama_treatment VARCHAR(100),
    kategori VARCHAR(50),
    harga DECIMAL(10,2),
    durasi_menit INT
);


CREATE TABLE produk (
    id_produk INT PRIMARY KEY AUTO_INCREMENT,
    nama_produk VARCHAR(100),
    kategori VARCHAR(50),
    stok INT,
    harga DECIMAL(10,2)
);


CREATE TABLE transaksi_perawatan (
    id_transaksi_perawatan INT PRIMARY KEY AUTO_INCREMENT,
    id_pasien INT,
    id_dokter INT,
    id_treatment INT,
    tanggal_perawatan DATE,
    total_bayar DECIMAL(10,2),
    FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    FOREIGN KEY (id_dokter) REFERENCES dokter(id_dokter),
    FOREIGN KEY (id_treatment) REFERENCES treatment(id_treatment)
);


CREATE TABLE transaksi_penjualan (
    id_transaksi_penjualan INT PRIMARY KEY AUTO_INCREMENT,
    id_pasien INT,
    id_produk INT,
    id_pegawai INT,
    tanggal_penjualan DATE,
    jumlah_beli INT,
    total_harga DECIMAL(10,2),
    FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    FOREIGN KEY (id_produk) REFERENCES produk(id_produk),
    FOREIGN KEY (id_pegawai) REFERENCES pegawai(id_pegawai)
);


INSERT INTO pasien (nama_pasien, jenis_kelamin, tanggal_lahir, alamat, no_hp) VALUES
('Alya Putri','Perempuan','2001-05-10','Surabaya','081234567001'),
('Nabila Zahra','Perempuan','2000-11-21','Malang','081234567002'),
('Rina Safitri','Perempuan','1999-03-15','Sidoarjo','081234567003'),
('Dewi Lestari','Perempuan','2002-07-09','Gresik','081234567004'),
('Salsa Aulia','Perempuan','2001-08-17','Mojokerto','081234567005'),
('Putra Wijaya','Laki-laki','1998-09-20','Surabaya','081234567006'),
('Rizky Maulana','Laki-laki','1997-02-11','Lamongan','081234567007'),
('Fira Ananda','Perempuan','2003-01-05','Jombang','081234567008'),
('Tiara Khansa','Perempuan','2000-04-18','Pasuruan','081234567009'),
('Nanda Pratama','Laki-laki','1996-12-22','Kediri','081234567010');


INSERT INTO dokter (nama_dokter, spesialis, no_hp, jadwal_praktek) VALUES
('dr. Clara Amanda','Dokter Kulit','081300001001','Senin-Rabu'),
('dr. Kevin Saputra','Dokter Estetika','081300001002','Selasa-Kamis'),
('dr. Sinta Maharani','Dokter Kecantikan','081300001003','Senin-Jumat'),
('dr. Reza Firmansyah','Dokter Kulit','081300001004','Rabu-Sabtu'),
('dr. Maya Putri','Dokter Estetika','081300001005','Senin-Kamis'),
('dr. Indra Setiawan','Dokter Kulit','081300001006','Selasa-Jumat'),
('dr. Nadia Rahma','Dokter Kecantikan','081300001007','Senin-Sabtu'),
('dr. Andi Prakoso','Dokter Estetika','081300001008','Kamis-Sabtu'),
('dr. Livia Angelina','Dokter Kulit','081300001009','Rabu-Jumat'),
('dr. Bima Saputro','Dokter Kecantikan','081300001010','Senin-Rabu');


INSERT INTO pegawai (nama_pegawai, jabatan, alamat, no_hp) VALUES
('Siti Rahma','Kasir','Surabaya','082200001001'),
('Andika Putra','Admin','Malang','082200001002'),
('Rani Oktavia','Beautician','Sidoarjo','082200001003'),
('Dimas Prasetyo','Kasir','Gresik','082200001004'),
('Vina Melati','Beautician','Mojokerto','082200001005'),
('Agus Salim','Admin','Lamongan','082200001006'),
('Niken Larasati','Beautician','Pasuruan','082200001007'),
('Yoga Saputra','Kasir','Kediri','082200001008'),
('Mila Kurnia','Admin','Jombang','082200001009'),
('Rico Fernando','Beautician','Surabaya','082200001010');


INSERT INTO treatment (nama_treatment, kategori, harga, durasi_menit) VALUES
('Facial Brightening','Facial',150000,60),
('Acne Treatment','Facial',200000,75),
('Chemical Peeling','Peeling',300000,90),
('Laser Wajah','Laser',500000,120),
('Microdermabrasion','Facial',350000,90),
('Body Spa','Body Care',250000,120),
('Whitening Injection','Injection',450000,45),
('Hair Removal','Laser',400000,60),
('Anti Aging Treatment','Facial',550000,100),
('Skin Booster','Injection',600000,60);


INSERT INTO produk (nama_produk, kategori, stok, harga) VALUES
('Brightening Cream','Skincare',50,120000),
('Acne Serum','Skincare',40,150000),
('Facial Wash','Cleanser',60,80000),
('Sunscreen SPF 50','Protection',70,95000),
('Night Cream','Skincare',45,130000),
('Toner Glow','Toner',55,90000),
('Moisturizer Gel','Moisturizer',35,110000),
('Masker Wajah','Mask',80,50000),
('Body Lotion','Body Care',65,85000),
('Lip Serum','Lip Care',30,75000);


INSERT INTO transaksi_perawatan (id_pasien, id_dokter, id_treatment, tanggal_perawatan, total_bayar) VALUES
(1,1,1,'2026-05-01',150000),
(2,2,2,'2026-05-02',200000),
(3,3,3,'2026-05-03',300000),
(4,4,4,'2026-05-04',500000),
(5,5,5,'2026-05-05',350000),
(6,6,6,'2026-05-06',250000),
(7,7,7,'2026-05-07',450000),
(8,8,8,'2026-05-08',400000),
(9,9,9,'2026-05-09',550000),
(10,10,10,'2026-05-10',600000);


INSERT INTO transaksi_penjualan (id_pasien, id_produk, id_pegawai, tanggal_penjualan, jumlah_beli, total_harga) VALUES
(1,1,1,'2026-05-01',1,120000),
(2,2,2,'2026-05-02',2,300000),
(3,3,3,'2026-05-03',1,80000),
(4,4,4,'2026-05-04',1,95000),
(5,5,5,'2026-05-05',2,260000),
(6,6,6,'2026-05-06',1,90000),
(7,7,7,'2026-05-07',1,110000),
(8,8,8,'2026-05-08',3,150000),
(9,9,9,'2026-05-09',2,170000),
(10,10,10,'2026-05-10',1,75000);


SELECT * FROM dokter;
SELECT * FROM pegawai;
SELECT * FROM pelanggan;
SELECT * FROM treatment;
SELECT * FROM produk;
SELECT * FROM penjualan_produk;
SELECT * FROM perawatan;

ALTER TABLE pasien RENAME TO pelanggan;
ALTER TABLE transaksi_perawatan RENAME TO perawatan;
ALTER TABLE transaksi_penjualan RENAME TO penjualan_produk;



SELECT nama_dokter, no_hp
FROM dokter;

SELECT *
FROM treatment
WHERE harga > 200000;


SELECT
tp.id_transaksi_perawatan, p.nama_pasien,d.nama_dokter,t.nama_treatment,tp.tanggal_perawatan,tp.total_bayar
FROM transaksi_perawatan tp
JOIN pasien p
ON tp.id_pasien = p.id_pasien
JOIN dokter d
ON tp.id_dokter = d.id_dokter
JOIN treatment t
ON tp.id_treatment = t.id_treatment;

SELECT
tr.id_transaksi_penjualan,p.nama_pasien,pr.nama_produk,pg.nama_pegawai,tr.jumlah_beli,tr.total_harga
FROM transaksi_penjualan tr
JOIN pasien p
ON tr.id_pasien = p.id_pasien
JOIN produk pr
ON tr.id_produk = pr.id_produk
JOIN pegawai pg
ON tr.id_pegawai = pg.id_pegawai;


SELECT *
FROM treatment
WHERE harga >
	(SELECT AVG(harga FROM treatment);


SELECT *
FROM produk
WHERE harga =
	(SELECT MAX(harga)FROM produk);


CREATE VIEW view_laporan_perawatan AS
SELECT tp.id_transaksi_perawatan,p.nama_pasien,d.nama_dokter,t.nama_treatment,tp.tanggal_perawatan,tp.total_bayar
FROM transaksi_perawatan tp
JOIN pasien p
ON tp.id_pasien = p.id_pasien
JOIN dokter d
ON tp.id_dokter = d.id_dokter
JOIN treatment t
ON tp.id_treatment = t.id_treatment;


SELECT * FROM view_laporan_perawatan;
