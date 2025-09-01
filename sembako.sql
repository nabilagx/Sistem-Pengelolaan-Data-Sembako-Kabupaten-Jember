-- ====================================================================
-- SKEMA DATABASE UNTUK SISTEM PENGELOLAAN DATA SEMBAKO KAB. JEMBER
-- Versi 1.1 (Kompatibel dengan PostgreSQL)
--
-- BAGIAN 1: PEMBUATAN TABEL (CREATE TABLE)
-- Bagian ini membuat struktur untuk 5 tabel utama.
-- ====================================================================
-- Tabel 1: Barang_Sembako
-- Menyimpan data master semua jenis barang sembako.
CREATE TABLE Barang_Sembako (
id_barang SERIAL PRIMARY KEY,
kode_barang VARCHAR(10) NOT NULL UNIQUE,
nama_barang VARCHAR(100) NOT NULL,
satuan VARCHAR(10) NOT NULL,
kategori VARCHAR(50)
);
-- Tabel 2: Distributor
-- Menyimpan data semua pemasok atau distributor sembako.
CREATE TABLE Distributor (
id_distributor SERIAL PRIMARY KEY,
nama_distributor VARCHAR(100) NOT NULL,
alamat TEXT,
no_telepon VARCHAR(20) UNIQUE
);
-- Tabel 3: Transaksi_Masuk
-- Mencatat setiap barang yang masuk ke gudang dari distributor.
CREATE TABLE Transaksi_Masuk (
id_transaksi_masuk SERIAL PRIMARY KEY,
id_barang INT NOT NULL,
id_distributor INT NOT NULL,
jumlah_masuk DECIMAL(10, 2) NOT NULL,
harga_beli_satuan DECIMAL(15, 2) NOT NULL,
tanggal_masuk DATE NOT NULL,
nomor_invoice VARCHAR(50),
FOREIGN KEY (id_barang) REFERENCES Barang_Sembako(id_barang),
FOREIGN KEY (id_distributor) REFERENCES Distributor(id_distributor)
);
-- Tabel 4: Transaksi_Keluar
-- Mencatat setiap barang yang keluar dari gudang untuk didistribusikan.
CREATE TABLE Transaksi_Keluar (
id_transaksi_keluar SERIAL PRIMARY KEY,
id_barang INT NOT NULL,
jumlah_keluar DECIMAL(10, 2) NOT NULL,
tanggal_keluar DATE NOT NULL,
tujuan_distribusi VARCHAR(255) NOT NULL,
nomor_surat_jalan VARCHAR(50),
FOREIGN KEY (id_barang) REFERENCES Barang_Sembako(id_barang)
);
-- Tabel 5: Stok_Gudang
-- Menyimpan data jumlah stok terkini untuk setiap barang di setiap gudang.
CREATE TABLE Stok_Gudang (
id_stok SERIAL PRIMARY KEY,
id_gudang INT NOT NULL,
id_barang INT NOT NULL,
jumlah_stok DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
tanggal_update_terakhir TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
UNIQUE (id_gudang, id_barang),
FOREIGN KEY (id_barang) REFERENCES Barang_Sembako(id_barang)
);
-- ====================================================================
-- BAGIAN 2: PENGISIAN DATA (INSERT INTO)
-- Bagian ini mengisi setiap tabel dengan 20 data sampel.
-- ====================================================================
-- Isi data untuk tabel: Barang_Sembako
INSERT INTO Barang_Sembako (kode_barang, nama_barang, satuan, kategori) VALUES
('BRS001', 'Beras Premium Wangi', 'Kg', 'Karbohidrat'),
('MYK001', 'Minyak Goreng Kemasan', 'Liter', 'Minyak & Lemak'),
('GLA001', 'Gula Pasir Kristal Putih', 'Kg', 'Pemanis'),
('TLR001', 'Telur Ayam Ras', 'Kg', 'Protein'),
('TPG001', 'Tepung Terigu Serbaguna', 'Kg', 'Bahan Pokok'),
('GRM001', 'Garam Beryodium', 'Gram', 'Bumbu'),
('MIE001', 'Mie Instan Goreng', 'Pcs', 'Karbohidrat'),
('SSU001', 'Susu Kental Manis', 'Kaleng', 'Susu & Olahan'),
('KPI001', 'Kopi Bubuk Robusta', 'Gram', 'Minuman'),
('TEH001', 'Teh Celup Melati', 'Box', 'Minuman'),
('BWG001', 'Bawang Merah Lokal', 'Kg', 'Bumbu'),
('BWG002', 'Bawang Putih Impor', 'Kg', 'Bumbu'),
('CBE001', 'Cabai Rawit Merah', 'Kg', 'Bumbu'),
('DGA001', 'Daging Ayam Potong', 'Kg', 'Protein'),
('DGS001', 'Daging Sapi Beku', 'Kg', 'Protein'),
('IKN001', 'Ikan Tongkol Segar', 'Kg', 'Protein'),
('TMP001', 'Tempe Papan', 'Pcs', 'Protein Nabati'),
('THU001', 'Tahu Putih', 'Pcs', 'Protein Nabati'),
('GAS001', 'Gas LPG 3kg', 'Tabung', 'Energi'),
('KCP001', 'Kecap Manis Botol', 'Ml', 'Bumbu');
-- Isi data untuk tabel: Distributor
INSERT INTO Distributor (nama_distributor, alamat, no_telepon) VALUES
('PT. Jember Pangan Sejahtera', 'Jl. Gajah Mada No. 10, Jember', '081234567890'),
('CV. Sumber Rejeki Ambulu', 'Jl. Raya Ambulu No. 15, Ambulu', '081234567891'),
('UD. Tani Makmur Tanggul', 'Jl. Merdeka No. 20, Tanggul', '081234567892'),
('PT. Agromart Indonesia', 'Jl. Hayam Wuruk No. 5, Jember', '081234567893'),
('CV. Berkah Tani Sentosa', 'Jl. PB Sudirman No. 8, Kencong', '081234567894'),
('UD. Sinar Pagi', 'Jl. Teuku Umar No. 1, Jember', '081234567895'),
('PT. Lumbung Padi Jatim', 'Jl. Nasional III No. 100, Balung', '081234567896'),
('CV. Mitra Usaha', 'Jl. Diponegoro No. 30, Jember', '081234567897'),
('UD. Barokah Jaya', 'Jl. Kenanga No. 5, Patrang', '081234567898'),
('PT. Indofood Sukses Makmur Tbk', 'Jl. Industri No. 1, Surabaya', '081234567899'),
('CV. Aneka Bumbu', 'Jl. Rembangan No. 12, Arjasa', '081234567880'),
('UD. Telur Emas', 'Jl. Kaliurang No. 7, Sumbersari', '081234567881'),
('PT. Wings Surya', 'Jl. Rungkut Industri Raya No. 10, Surabaya', '081234567882'),
('CV. Gula Manis Nusantara', 'Jl. Semeru No. 9, Jember', '081234567883'),
('UD. Minyakita Jaya', 'Jl. Karimata No. 22, Jember', '081234567884'),
('PT. Charoen Pokphand Indonesia', 'Jl. Raya Wringinanom No. 18, Gresik', '081234567885'),
('CV. Laut Biru Sejahtera', 'Jl. Puger No. 45, Puger', '081234567886'),
('UD. Kedelai Unggul', 'Jl. Bangsalsari No. 3, Bangsalsari', '081234567887'),
('PT. Pertamina Patra Niaga', 'Jl. Jagir Wonokromo No. 100, Surabaya', '081234567888'),
('CV. Sari Rasa', 'Jl. Jawa No. 55, Jember', '081234567889');
-- Isi data untuk tabel: Transaksi_Masuk
INSERT INTO Transaksi_Masuk (id_barang, id_distributor, jumlah_masuk, harga_beli_satuan, tanggal_masuk, nomor_invoice) VALUES
(1, 1, 5000.00, 12500.00, '2025-01-10', 'INV/2025/01/001'),
(2, 5, 2000.00, 14000.00, '2025-01-12', 'INV/2025/01/002'),
(3, 14, 3000.00, 13000.00, '2025-01-15', 'INV/2025/01/003'),
(4, 12, 1000.00, 24000.00, '2025-02-01', 'INV/2025/02/004'),
(5, 4, 1500.00, 9000.00, '2025-02-05', 'INV/2025/02/005'),
(7, 10, 10000.00, 2500.00, '2025-02-20', 'INV/2025/02/006'),
(19, 19, 500.00, 18000.00, '2025-03-01', 'INV/2025/03/007'),
(1, 7, 2500.00, 12600.00, '2025-03-05', 'INV/2025/03/008'),
(11, 2, 800.00, 30000.00, '2025-03-10', 'INV/2025/03/009'),
(12, 2, 700.00, 28000.00, '2025-03-11', 'INV/2025/03/010'),
(6, 11, 2000.00, 4000.00, '2025-04-02', 'INV/2025/04/011'),
(8, 13, 1200.00, 9500.00, '2025-04-08', 'INV/2025/04/012'),
(9, 3, 500.00, 15000.00, '2025-04-15', 'INV/2025/04/013'),
(10, 3, 600.00, 6000.00, '2025-05-01', 'INV/2025/05/014'),
(14, 16, 1000.00, 35000.00, '2025-05-10', 'INV/2025/05/015'),
(17, 18, 2000.00, 4000.00, '2025-05-12', 'INV/2025/05/016'),
(18, 18, 2500.00, 3000.00, '2025-05-13', 'INV/2025/05/017'),
(20, 20, 1000.00, 7000.00, '2025-06-01', 'INV/2025/06/018'),
(15, 16, 500.00, 110000.00, '2025-06-05', 'INV/2025/06/019'),
(2, 15, 3000.00, 13800.00, '2025-06-10', 'INV/2025/06/020');
-- Isi data untuk tabel: Transaksi_Keluar
INSERT INTO Transaksi_Keluar (id_barang, jumlah_keluar, tanggal_keluar, tujuan_distribusi, nomor_surat_jalan) VALUES
(1, 1000.00, '2025-02-15', 'Operasi Pasar Murah Kec. Sumbersari', 'SJ/2025/02/001'),
(2, 500.00, '2025-02-16', 'Operasi Pasar Murah Kec. Patrang', 'SJ/2025/02/002'),
(3, 800.00, '2025-02-17', 'Bantuan Bencana Kec. Ambulu', 'SJ/2025/02/003'),
(4, 200.00, '2025-03-01', 'Distribusi ke Agen Wilayah Tanggul', 'SJ/2025/03/004'),
(7, 2000.00, '2025-03-05', 'Program Bantuan Pangan Jember', 'SJ/2025/03/005'),
(19, 100.00, '2025-03-20', 'Distribusi ke Warung Kec. Kencong', 'SJ/2025/03/006'),
(1, 500.00, '2025-04-01', 'Operasi Pasar Murah Kec. Kaliwates', 'SJ/2025/04/007'),
(11, 150.00, '2025-04-02', 'Distribusi ke Pasar Gebang', 'SJ/2025/04/008'),
(12, 100.00, '2025-04-03', 'Distribusi ke Pasar Tanjung', 'SJ/2025/04/009'),
(8, 300.00, '2025-04-20', 'Bantuan Panti Asuhan Jember', 'SJ/2025/04/010'),
(5, 500.00, '2025-04-25', 'Program Bantuan UMKM Kue', 'SJ/2025/04/011'),
(14, 250.00, '2025-05-15', 'Operasi Pasar Daging Murah', 'SJ/2025/05/012'),
(17, 1000.00, '2025-05-20', 'Distribusi ke Pengrajin Tempe', 'SJ/2025/05/013'),
(18, 1000.00, '2025-05-21', 'Distribusi ke Pengrajin Tahu', 'SJ/2025/05/014'),
(10, 200.00, '2025-06-01', 'Acara Gerak Jalan Tanggul-Jember', 'SJ/2025/06/015'),
(20, 500.00, '2025-06-10', 'Bantuan Warung Tegal Jember', 'SJ/2025/06/016'),
(15, 100.00, '2025-06-15', 'Operasi Pasar Daging Murah II', 'SJ/2025/06/017'),
(1, 1500.00, '2025-07-01', 'Persiapan Bantuan Idul Adha', 'SJ/2025/07/018'),
(3, 1000.00, '2025-07-02', 'Persiapan Bantuan Idul Adha', 'SJ/2025/07/019'),
(2, 800.00, '2025-07-03', 'Persiapan Bantuan Idul Adha', 'SJ/2025/07/020');
-- Isi data untuk tabel: Stok_Gudang
-- Diasumsikan ada 2 gudang: Gudang 1 (Utara) dan Gudang 2 (Selatan)
INSERT INTO Stok_Gudang (id_gudang, id_barang, jumlah_stok) VALUES
(1, 1, 4500.00),
(1, 2, 2200.00),
(1, 3, 1500.00),
(1, 4, 800.00),
(1, 5, 1000.00),
(1, 6, 2000.00),
(1, 7, 8000.00),
(1, 8, 900.00),
(1, 9, 500.00),
(1, 10, 400.00),
(2, 11, 650.00),
(2, 12, 600.00),
(2, 13, 0.00), -- Stok habis
(2, 14, 750.00),
(2, 15, 400.00),
(2, 16, 0.00), -- Stok habis
(2, 17, 1000.00),
(2, 18, 1500.00),
(2, 19, 400.00),
(2, 20, 500.00);
select * from Stok_Gudang
-- ====================================================================
-- BAGIAN 3: IMPLEMENTASI FRAGMENTASI HORIZONTAL
--
-- Tabel target: Transaksi_Keluar
-- Strategi: Berdasarkan Tahun Transaksi (kolom: tanggal_keluar)
-- ====================================================================
-- Tabel Fragmen 1: Untuk menampung semua data transaksi keluar tahun 2024
CREATE TABLE Transaksi_Keluar_2024 (
-- Strukturnya sama persis dengan tabel Transaksi_Keluar asli
id_transaksi_keluar INT PRIMARY KEY,
id_barang INT NOT NULL,
jumlah_keluar DECIMAL(10, 2) NOT NULL,
tanggal_keluar DATE NOT NULL,
tujuan_distribusi VARCHAR(255) NOT NULL,
nomor_surat_jalan VARCHAR(50),
-- Ini adalah "aturan" yang memastikan hanya data tahun 2024 yang bisa masuk
CONSTRAINT chk_tahun_2024 CHECK (EXTRACT(YEAR FROM tanggal_keluar) = 2024)
);
-- Tabel Fragmen 2: Untuk menampung semua data transaksi keluar tahun 2025
CREATE TABLE Transaksi_Keluar_2025 (
id_transaksi_keluar INT PRIMARY KEY,
id_barang INT NOT NULL,
jumlah_keluar DECIMAL(10, 2) NOT NULL,
tanggal_keluar DATE NOT NULL,
tujuan_distribusi VARCHAR(255) NOT NULL,
nomor_surat_jalan VARCHAR(50),
-- Aturan untuk tahun 2025
CONSTRAINT chk_tahun_2025 CHECK (EXTRACT(YEAR FROM tanggal_keluar) = 2025)
);
-- Tabel Fragmen 3 (Contoh untuk masa depan): Untuk data tahun 2026
CREATE TABLE Transaksi_Keluar_2026 (
id_transaksi_keluar INT PRIMARY KEY,
id_barang INT NOT NULL,
jumlah_keluar DECIMAL(10, 2) NOT NULL,
tanggal_keluar DATE NOT NULL,
tujuan_distribusi VARCHAR(255) NOT NULL,
nomor_surat_jalan VARCHAR(50),
-- Aturan untuk tahun 2026
CONSTRAINT chk_tahun_2026 CHECK (EXTRACT(YEAR FROM tanggal_keluar) = 2026)
);
-- ====================================================================
-- BAGIAN 4: IMPLEMENTASI FRAGMENTASI VERTIKAL
--
-- Tabel target: Transaksi_Keluar
-- Strategi: Memisahkan kolom yang sering diakses (panas)
-- dari kolom yang jarang diakses (dingin).
-- ====================================================================
-- Tabel Fragmen Vertikal 1 (Data Panas / Sering Diakses)
-- Isinya hanya data ringkas untuk laporan cepat.
CREATE TABLE Transaksi_Keluar_Utama (
id_transaksi_keluar INT PRIMARY KEY,
id_barang INT NOT NULL,
jumlah_keluar DECIMAL(10, 2) NOT NULL,
tanggal_keluar DATE NOT NULL,
FOREIGN KEY (id_barang) REFERENCES Barang_Sembako(id_barang)
);
-- Tabel Fragmen Vertikal 2 (Data Dingin / Jarang Diakses)
-- Isinya data detail yang lebih deskriptif.
CREATE TABLE Transaksi_Keluar_Detail (
id_transaksi_keluar INT PRIMARY KEY, -- Primary Key yang sama untuk join
tujuan_distribusi VARCHAR(255) NOT NULL,
nomor_surat_jalan VARCHAR(50),
-- Kunci asing ini menyambungkan ke tabel data panas
FOREIGN KEY (id_transaksi_keluar) REFERENCES Transaksi_Keluar_Utama(id_transaksi_keluar)
);
-- ====================================================================
-- BAGIAN 5: IMPLEMENTASI FRAGMENTASI HYBRID
--
-- Tabel target: Transaksi_Keluar
-- Strategi: Menggabungkan Horizontal (berdasarkan tahun) dan
-- Vertikal (pemisahan kolom panas & dingin).
-- ====================================================================
-- HIBRIDA UNTUK TAHUN 2025 --
-- Fragmen Hybrid 1: Data Panas untuk tahun 2025
CREATE TABLE Transaksi_Keluar_2025_Utama (
id_transaksi_keluar INT PRIMARY KEY,
id_barang INT NOT NULL,
jumlah_keluar DECIMAL(10, 2) NOT NULL,
tanggal_keluar DATE NOT NULL,
CONSTRAINT chk_tahun_2025_utama CHECK (EXTRACT(YEAR FROM tanggal_keluar) = 2025)
);
-- Fragmen Hybrid 2: Data Dingin untuk tahun 2025
CREATE TABLE Transaksi_Keluar_2025_Detail (
id_transaksi_keluar INT PRIMARY KEY,
tujuan_distribusi VARCHAR(255) NOT NULL,
nomor_surat_jalan VARCHAR(50),
FOREIGN KEY (id_transaksi_keluar) REFERENCES Transaksi_Keluar_2025_Utama(id_transaksi_keluar)
);
-- HIBRIDA UNTUK TAHUN 2024 (sebagai contoh lain) --
-- Fragmen Hybrid 3: Data Panas untuk tahun 2024
CREATE TABLE Transaksi_Keluar_2024_Utama (
id_transaksi_keluar INT PRIMARY KEY,
id_barang INT NOT NULL,
jumlah_keluar DECIMAL(10, 2) NOT NULL,
tanggal_keluar DATE NOT NULL,
CONSTRAINT chk_tahun_2024_utama CHECK (EXTRACT(YEAR FROM tanggal_keluar) = 2024)
);
-- Fragmen Hybrid 4: Data Dingin untuk tahun 2024
CREATE TABLE Transaksi_Keluar_2024_Detail (
id_transaksi_keluar INT PRIMARY KEY,
tujuan_distribusi VARCHAR(255) NOT NULL,
nomor_surat_jalan VARCHAR(50),
FOREIGN KEY (id_transaksi_keluar) REFERENCES Transaksi_Keluar_2024_Utama(id_transaksi_keluar)
);
-- ====================================================================
-- SKRIP PENGUJIAN FRAGMENTASI
--
-- Tujuan: Memverifikasi bahwa data terdistribusi dengan benar
-- ke dalam tabel-tabel fragmen dan dapat diakses kembali.
-- ====================================================================
-- ====================================================================
-- BAGIAN A: PENGUJIAN FRAGMENTASI HORIZONTAL
-- ====================================================================
-- Langkah 1: Pindahkan data dari tabel asli ke tabel fragmen.
-- Kita akan memindahkan semua data dari `Transaksi_Keluar` ke `Transaksi_Keluar_2025`
-- karena semua data sampel kita ada di tahun 2025.
INSERT INTO Transaksi_Keluar_2025
SELECT * FROM Transaksi_Keluar WHERE EXTRACT(YEAR FROM tanggal_keluar) = 2025;
-- Cek Langkah 1: Lihat isi tabel fragmen 2025.
-- Harusnya sekarang berisi 20 baris data.
SELECT * FROM Transaksi_Keluar_2025;
-- Cek Langkah 1 (Bagian 2): Lihat isi tabel fragmen 2024.
-- Harusnya KOSONG, karena tidak ada data tahun 2024 di tabel asli.
SELECT * FROM Transaksi_Keluar_2024;
-- Langkah 2: Uji Aturan (CONSTRAINT).
-- Coba masukkan data dengan TAHUN YANG SALAH ke tabel fragmen 2025.
-- Perintah di bawah ini HARUS GAGAL dan menghasilkan ERROR.
-- Ini membuktikan bahwa sekat/aturan kita bekerja dengan baik.
INSERT INTO Transaksi_Keluar_2025 (id_transaksi_keluar, id_barang, jumlah_keluar, tanggal_keluar, tujuan_distribusi, nomor_surat_jalan)
VALUES (99, 1, 10.00, '2024-01-01', 'Tujuan Tes Gagal', 'SJ/TEST/FAIL');
-- Langkah 3: Buat VIEW untuk menggabungkan semua fragmen.
-- VIEW ini bertindak seperti "jendela" yang membuat semua tabel fragmen
-- terlihat seolah-olah menjadi satu tabel besar lagi.
CREATE OR REPLACE VIEW Transaksi_Keluar_View AS
SELECT * FROM Transaksi_Keluar_2024
UNION ALL
SELECT * FROM Transaksi_Keluar_2025
UNION ALL
SELECT * FROM Transaksi_Keluar_2026;
-- Cek Langkah 3: Query data melalui VIEW.
-- Harusnya menampilkan semua 20 data dari tahun 2025, seolah-olah kita
-- memanggil tabel aslinya.
SELECT * FROM Transaksi_Keluar_View WHERE tujuan_distribusi LIKE '%Sumbersari%';
-- ====================================================================
-- BAGIAN B: PENGUJIAN FRAGMENTASI VERTIKAL
-- ====================================================================
-- Langkah 1: Pindahkan data dari tabel asli, pecah ke dua tabel fragmen vertikal.
-- Masukkan data "panas" ke tabel _Utama
INSERT INTO Transaksi_Keluar_Utama (id_transaksi_keluar, id_barang, jumlah_keluar, tanggal_keluar)
SELECT id_transaksi_keluar, id_barang, jumlah_keluar, tanggal_keluar FROM Transaksi_Keluar;
-- Masukkan data "dingin" ke tabel _Detail
INSERT INTO Transaksi_Keluar_Detail (id_transaksi_keluar, tujuan_distribusi, nomor_surat_jalan)
SELECT id_transaksi_keluar, tujuan_distribusi, nomor_surat_jalan FROM Transaksi_Keluar;
-- Cek Langkah 1: Lihat isi masing-masing fragmen.
-- Tabel _Utama hanya berisi kolom-kolom ringkas.
SELECT * FROM Transaksi_Keluar_Utama LIMIT 5;
-- Tabel _Detail hanya berisi kolom-kolom deskriptif.
SELECT * FROM Transaksi_Keluar_Detail LIMIT 5;
-- Langkah 2: Uji penggabungan data (JOIN).
-- Ini adalah cara kita melihat data secara utuh kembali.
-- Query ini menggabungkan data panas dan dingin menjadi satu tampilan lengkap.
SELECT
utama.id_transaksi_keluar,
utama.tanggal_keluar,
utama.jumlah_keluar,
detail.tujuan_distribusi
FROM
Transaksi_Keluar_Utama utama
JOIN
Transaksi_Keluar_Detail detail ON utama.id_transaksi_keluar = detail.id_transaksi_keluar
WHERE
utama.id_barang = 1; -- Contoh filter
-- ====================================================================
-- BAGIAN C: PENGUJIAN FRAGMENTASI HYBRID
-- (Cukup menjalankan salah satu, misal untuk 2025)
-- ====================================================================
-- Langkah 1: Pindahkan data dari tabel asli, pecah ke fragmen hybrid 2025.
-- Masukkan data "panas" tahun 2025
INSERT INTO Transaksi_Keluar_2025_Utama (id_transaksi_keluar, id_barang, jumlah_keluar, tanggal_keluar)
SELECT id_transaksi_keluar, id_barang, jumlah_keluar, tanggal_keluar
FROM Transaksi_Keluar WHERE EXTRACT(YEAR FROM tanggal_keluar) = 2025;
-- Masukkan data "dingin" tahun 2025
INSERT INTO Transaksi_Keluar_2025_Detail (id_transaksi_keluar, tujuan_distribusi, nomor_surat_jalan)
SELECT id_transaksi_keluar, tujuan_distribusi, nomor_surat_jalan
FROM Transaksi_Keluar WHERE EXTRACT(YEAR FROM tanggal_keluar) = 2025;
-- Langkah 2: Uji penggabungan data (JOIN) untuk tahun 2025.
-- Query ini hanya akan menampilkan data lengkap untuk tahun 2025.
SELECT
utama.id_transaksi_keluar,
utama.tanggal_keluar,
utama.jumlah_keluar,
detail.tujuan_distribusi
FROM
Transaksi_Keluar_2025_Utama utama
JOIN
Transaksi_Keluar_2025_Detail detail ON utama.id_transaksi_keluar = detail.id_transaksi_keluar;
