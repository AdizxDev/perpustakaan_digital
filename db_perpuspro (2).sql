-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 01, 2025 at 02:29 PM
-- Server version: 10.1.38-MariaDB
-- PHP Version: 5.6.40

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_perpuspro`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `user_id` int(2) NOT NULL,
  `username` varchar(15) NOT NULL,
  `password` varchar(15) NOT NULL,
  `fullname` varchar(30) NOT NULL,
  `gambar` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`user_id`, `username`, `password`, `fullname`, `gambar`) VALUES
(3, 'adidev', 'adidev21', 'ADI SAPUTRA', 'gambar_admin/ADI SAPUTRA.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `data_anggota`
--

CREATE TABLE `data_anggota` (
  `id` int(4) NOT NULL,
  `no_induk` varchar(5) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `jk` varchar(2) NOT NULL,
  `kelas` varchar(5) NOT NULL,
  `ttl` varchar(100) NOT NULL,
  `alamat` varchar(250) NOT NULL,
  `foto` varchar(75) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `data_anggota`
--

INSERT INTO `data_anggota` (`id`, `no_induk`, `nama`, `jk`, `kelas`, `ttl`, `alamat`, `foto`) VALUES
(14, '00432', 'ADI SAPUTRA', 'L', '12', 'Soriutu 21 mei 2025', 'mataram', 'gambar_anggota/adi saputra_divisi pdd.jpg'),
(15, '12345', 'RIZKI', 'L', '12', 'Lombok  04 april 2004', 'Lotim', 'gambar_anggota/polo1.jpeg'),
(16, '00432', 'JUL BULAT', 'L', '12', 'lotim 01 januari 2004', 'Lotim', 'gambar_anggota/polo2.jpeg'),
(17, '09876', 'IMAM', 'L', '12', 'dompu 02 januari 2004', 'Dompu', 'gambar_anggota/kameja2.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `data_buku`
--

CREATE TABLE `data_buku` (
  `id` int(5) NOT NULL,
  `judul` varchar(250) NOT NULL,
  `pengarang` varchar(250) NOT NULL,
  `th_terbit` varchar(4) NOT NULL,
  `penerbit` varchar(250) NOT NULL,
  `isbn` varchar(25) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `kode_klas` varchar(20) NOT NULL,
  `jumlah_buku` int(2) NOT NULL,
  `lokasi` varchar(50) NOT NULL,
  `asal` varchar(50) NOT NULL,
  `jum_temp` int(4) NOT NULL,
  `tgl_input` varchar(75) NOT NULL,
  `gambar` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `data_buku`
--

INSERT INTO `data_buku` (`id`, `judul`, `pengarang`, `th_terbit`, `penerbit`, `isbn`, `kategori`, `kode_klas`, `jumlah_buku`, `lokasi`, `asal`, `jum_temp`, `tgl_input`, `gambar`) VALUES
(2, 'Membangun Toko Online Dengan PHP dan MySQL', 'Adi Saputra', '2025', 'Gagal Koding', 'QWERT122345566', '1300', 'XII-Utama', 10, 'Rak A1', 'Pembelian', 0, '2015-10-10 07:47:40', 'gambar_buku/fotoCoding.jpg'),
(3, 'Aplikasi Penggajian Karyawan dengan PHP', 'Adi Saputraa', '2025', 'adidev NTB', 'QWERT1232446', '1300', 'XI-Utama', 10, 'Rak A2', 'Pembelian', 9, '2015-10-10 07:46:00', 'gambar_buku/fotoadi.jpg'),
(4, 'Membangun Aplikasi Perpustakaan Berbasis Web', 'Adi Saputra', '2024', 'adidev NTB', 'QWERT12234985', '1300', 'X-Utama', 10, 'Rak A2', 'Pembelian', 9, '2015-10-10 07:44:54', 'gambar_buku/fotoadi.jpg'),
(6, 'Pengantar Jaringan Komputer', 'Adi Saputra', '2025', 'adidev ntb', 'XX1234567', 'Jaringan Komputer', 'XI', 10, 'RAK 1', 'Pembelian', 1, '2025/05/10', 'gambar_buku/fotoadi.jpg'),
(7, 'CODING DENGAN CINTA', 'ADI SAPUTRA', '2025', 'adidev ntb', 'XX1234556', 'pemograman', 'XII', 10, 'RAK 5', 'Sumbangan', 3, '2025/05/11', 'gambar_buku/fotoadi.jpg'),
(8, 'BELAJAR CLOUD COMPUTING DENGAN AWS', 'ADI SAPUTRAA', '2025', 'adidev ntb', 'XX76543321', 'cloud computing', 'XII', 20, 'RAK 6', 'Pembelian', 4, '2025/05/11', 'gambar_buku/fotoadi.jpg'),
(9, 'REKAYASA PERANGKAT LUNAK', 'ADI SAPUTRA', '2024', 'adidev ntb', 'XX123456', 'RPL', 'XI', 15, 'RAK 5', 'Pembelian', 2, '2025/05/11', 'gambar_buku/adi saputra_divisi pdd.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `pengunjung`
--

CREATE TABLE `pengunjung` (
  `id` int(6) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `jk` varchar(2) NOT NULL,
  `kelas` varchar(17) NOT NULL,
  `perlu1` varchar(15) NOT NULL,
  `cari` varchar(255) NOT NULL,
  `saran` varchar(255) NOT NULL,
  `tgl_kunjung` date NOT NULL,
  `jam_kunjung` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pengunjung`
--

INSERT INTO `pengunjung` (`id`, `nama`, `jk`, `kelas`, `perlu1`, `cari`, `saran`, `tgl_kunjung`, `jam_kunjung`) VALUES
(1, 'Sebastian Hadi Prasetyo', 'L', '9a', 'Membaca', 'Antropologi', 'Pelayanan di tingkatkan lagi', '2015-10-11', '07:23:40'),
(2, 'Sarjana Komedi', 'L', 'XII4', 'Membaca', 'Buku Pemrograman', 'Perbanyak Buku Pemrograman', '0000-00-00', '04:21:50'),
(3, 'Niqo Bio Haqqul Yaqin', 'L', 'X2', 'Membaca', 'Buku Pemrograman', 'Tingkatkan Pelayanan', '2015-10-18', '04:23:04'),
(4, 'Ujang Syamsuddin', 'L', 'XII5', 'Membaca', 'Buku Paket', 'Tingkatkan Pelayanan', '2015-10-19', '19:40:59'),
(5, 'Sugiarto Cokro', 'L', 'XI5', 'Pinjam Buku', 'Biologi', 'Kalo telat jangan di denda dong.', '2015-10-19', '19:42:22'),
(6, 'Agung Purnomo', 'L', 'XI2', 'Membaca', 'Teknik Informatika', 'Lebih ditingkatkan lagi', '2017-04-26', '03:54:30'),
(7, 'Danu Budi Kuncoro', 'L', 'XII1', 'Membaca', 'Ilmu Komputer', 'Fasilitas meja untuk para pembaca kurang', '2017-04-26', '03:56:11'),
(8, 'Syafira Mutia Syahida', 'P', 'XI2', 'Pinjam Buku', 'Indahnya Membangun Cinta', 'No comment', '2017-04-26', '03:57:13'),
(9, 'Monika Widya Katerine', 'P', 'XII5', 'Membaca', 'Harap bersama Kekasih', 'Ruang perpustakaan mungkin lebih baik sering dibersihkan', '2017-04-26', '03:57:58'),
(10, 'ADI SAPUTRA', 'L', 'X2', 'cari buku', 'buku pemograman', '', '2025-05-10', '10:49:36'),
(11, 'RIZKI', 'L', 'XII1', 'cari buku', 'buku jago ngoding', '', '2025-05-10', '11:00:42'),
(12, 'IMAM', 'L', 'XI5', 'BACA BUKU DEK', 'BUKU CINTA ', '', '2025-05-10', '11:01:17'),
(13, 'JUL BULAT', 'L', 'XI4', 'INGIN BACA BUKU', 'BUKU MACHINE LEARNING', 'AMAN MANTAP', '2025-05-10', '11:02:12'),
(14, 'adidev', 'L', 'XII2', 'cari bukuu', 'buku pemograman web', '', '2025-05-10', '11:03:31'),
(15, 'adidev 21', 'L', 'XII1', 'cari bukuu', 'buku jago ngoding', '', '2025-05-11', '10:20:31'),
(16, 'imam', 'L', 'XI3', 'cari buku', 'BUKU MACHINE LEARNING', '', '2025-05-11', '10:21:24'),
(17, 'JEK komandan', 'L', 'XII1', 'cari buku', 'buku pemograman', '', '2025-05-11', '10:21:48'),
(18, 'Sari Rizki', 'L', 'XII4', 'BACA BUKU DEK', 'buku jago ngoding', '', '2025-05-11', '10:22:49'),
(19, 'adi', 'L', 'XII1', 'INGIN BACA BUKU', 'BUKU CINTA ', '', '2025-05-11', '10:23:24'),
(20, 'MUHAMMAD HAMIDUN', 'L', 'XI2', 'mencari', 'buku ngoding', '', '2025-05-14', '03:43:51'),
(21, 'adiiii devvv', 'L', 'XII1', 'cari buku', 'buku jago ngoding', '', '2025-06-19', '02:48:04');

-- --------------------------------------------------------

--
-- Table structure for table `trans_pinjam`
--

CREATE TABLE `trans_pinjam` (
  `id` int(5) NOT NULL,
  `judul_buku` varchar(250) NOT NULL,
  `id_peminjam` int(4) NOT NULL,
  `nama_peminjam` varchar(100) NOT NULL,
  `tgl_pinjam` varchar(15) NOT NULL,
  `tgl_kembali` varchar(15) NOT NULL,
  `status` varchar(10) NOT NULL,
  `ket` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `trans_pinjam`
--

INSERT INTO `trans_pinjam` (`id`, `judul_buku`, `id_peminjam`, `nama_peminjam`, `tgl_pinjam`, `tgl_kembali`, `status`, `ket`) VALUES
(2, 'Membangun', 2, 'AHMAD', '31-10-2015', '07-11-2015', 'kembali', 'buku'),
(3, 'Membangun', 4, 'ANTON', '31-10-2015', '07-11-2015', 'kembali', 'pinjam donk'),
(4, 'Membangun', 5, 'SARJANA', '03-11-2015', '10-11-2015', 'kembali', 'Referensi Skripsi'),
(5, 'BELAJAR', 8, 'JUL', '11-05-2025', '18-05-2025', 'pinjam', '18-05-2005'),
(6, 'Pengantar', 6, 'RIZKI', '11-05-2025', '18-05-2025', 'kembali', '18-05-2005'),
(7, 'Aplikasi', 3, 'RIZKI', '11-05-2025', '18-05-2025', 'pinjam', '18-05-2005'),
(8, 'REKAYASA', 9, 'IMAM', '11-05-2025', '18-05-2025', 'kembali', '18-05-2005'),
(9, 'Pengantar', 6, 'RIZKI', '11-05-2025', '18-05-2025', 'kembali', 'pinjam buat baca hehe'),
(10, 'BELAJAR', 8, 'IMAM', '11-05-2025', '18-05-2025', 'pinjam', 'ingin belajar agar jago');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `data_anggota`
--
ALTER TABLE `data_anggota`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `data_buku`
--
ALTER TABLE `data_buku`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengunjung`
--
ALTER TABLE `pengunjung`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trans_pinjam`
--
ALTER TABLE `trans_pinjam`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `user_id` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `data_anggota`
--
ALTER TABLE `data_anggota`
  MODIFY `id` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `data_buku`
--
ALTER TABLE `data_buku`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `pengunjung`
--
ALTER TABLE `pengunjung`
  MODIFY `id` int(6) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `trans_pinjam`
--
ALTER TABLE `trans_pinjam`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
