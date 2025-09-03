-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 03, 2025 at 01:50 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gudang`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_barang`
--

CREATE TABLE `tbl_barang` (
  `id_barang` varchar(5) NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `jenis` int NOT NULL,
  `stok_minimum` int NOT NULL,
  `stok` int NOT NULL DEFAULT '0',
  `satuan` int NOT NULL,
  `id_rak` int DEFAULT NULL,
  `id_keranjang` int DEFAULT NULL,
  `foto` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_barang`
--

INSERT INTO `tbl_barang` (`id_barang`, `nama_barang`, `serial_number`, `jenis`, `stok_minimum`, `stok`, `satuan`, `id_rak`, `id_keranjang`, `foto`) VALUES
('B0001', 'kabel fiber', NULL, 3, 15, 10, 3, NULL, NULL, 'a38ac1d57719b10936dbd01b159abebdce134625.jpg'),
('B0002', 'router', NULL, 3, 20, 9, 1, NULL, NULL, 'dbdc61d947e815defd1a30bb3211c91a0945607a.jpg'),
('B0003', 'tang crimping', NULL, 3, 3, 5, 1, NULL, NULL, 'cb80c0ad9a19ab5e125e67bc132fd35ce833f7bc.jpg'),
('B0004', 'modem baru', '4752224002136', 5, 1, 2, 1, NULL, NULL, '7801bdd9827793c3459b404dd4dc3ee7aaf32ade.jpg'),
('B0005', 'tes', '', 3, 2, 0, 1, 2, 4, 'd81c622a0d75e4e9cc0371082c9ae0bc6a5a3d1b.png');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_barang_keluar`
--

CREATE TABLE `tbl_barang_keluar` (
  `id` int NOT NULL,
  `id_transaksi` varchar(10) NOT NULL,
  `tanggal` date NOT NULL,
  `tanggal_pengembalian` date DEFAULT NULL,
  `barang` varchar(5) NOT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `pemohon` varchar(100) DEFAULT NULL,
  `jenis` varchar(50) DEFAULT NULL,
  `id_rak` int DEFAULT NULL,
  `id_keranjang` int DEFAULT NULL,
  `status` enum('Menunggu Persetujuan','Disetujui','Ditolak') DEFAULT 'Menunggu Persetujuan',
  `tanggal_persetujuan` datetime DEFAULT NULL,
  `tanggal_penolakan` datetime DEFAULT NULL,
  `kondisi` varchar(50) DEFAULT NULL,
  `catatan` text,
  `foto_pengembalian` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_barang_keluar`
--

INSERT INTO `tbl_barang_keluar` (`id`, `id_transaksi`, `tanggal`, `tanggal_pengembalian`, `barang`, `serial_number`, `jumlah`, `pemohon`, `jenis`, `id_rak`, `id_keranjang`, `status`, `tanggal_persetujuan`, `tanggal_penolakan`, `kondisi`, `catatan`, `foto_pengembalian`) VALUES
(1, 'TK-0000001', '2025-08-18', NULL, 'B0001', NULL, 3, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(2, 'TK-0000002', '2025-08-18', NULL, 'B0001', NULL, 2, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(3, 'TK-0000004', '2025-08-19', NULL, 'B0001', NULL, 5, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(4, 'TK-0000005', '2025-08-22', NULL, 'B0001', NULL, 2, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(5, 'TK-0000006', '2025-08-22', NULL, 'B0001', NULL, 2, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(6, 'TK-0000007', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(7, 'TK-0000008', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(8, 'TK-0000009', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(9, 'TK-0000010', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(10, 'TK-0000011', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(11, 'TK-0000012', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(12, 'TK-0000013', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(13, 'TK-0000014', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(14, 'TK-0000015', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(15, 'TK-0000016', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(16, 'TK-0000018', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(17, 'TK-0000021', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(18, 'TK-0000022', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(19, 'TK-0000023', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(20, 'TK-0000024', '2025-08-22', NULL, 'B0001', NULL, 2, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(21, 'TK-0000025', '2025-08-22', NULL, 'B0001', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(22, 'TK-0000026', '2025-08-22', NULL, 'B0002', NULL, 2, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(23, 'TK-0000027', '2025-08-22', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(24, 'TK-0000028', '2025-08-22', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(25, 'TK-0000029', '2025-08-22', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(26, 'TK-0000030', '2025-08-22', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(27, 'TK-0000031', '2025-08-22', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(28, 'TK-0000032', '2025-08-22', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(29, 'TK-0000033', '2025-08-22', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', '2025-08-29 07:58:09', NULL, NULL, NULL, NULL),
(30, 'TK-0000034', '2025-08-22', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(31, 'TK-0000035', '2025-08-22', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(32, 'TK-0000036', '2025-08-22', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(33, 'TK-0000037', '2025-08-22', NULL, 'B0002', NULL, 2, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(34, 'TK-0000038', '2025-08-22', NULL, 'B0001', NULL, 2, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(35, 'TK-0000039', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(36, 'TK-0000040', '2025-08-23', NULL, 'B0001', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(37, 'TK-0000041', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(38, 'TK-0000042', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(39, 'TK-0000043', '2025-08-23', NULL, 'B0001', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(40, 'TK-0000044', '2025-08-23', NULL, 'B0001', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(41, 'TK-0000045', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(42, 'TK-0000046', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(43, 'TK-0000047', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(44, 'TK-0000048', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(45, 'TK-0000049', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(46, 'TK-0000050', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(47, 'TK-0000051', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(48, 'TK-0000052', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(49, 'TK-0000053', '2025-08-23', '2025-08-27', 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, 'Baik', 'test\r\n`', 'TK-0000053_20250827040233.png'),
(50, 'TK-0000054', '2025-08-23', NULL, 'B0002', NULL, 1, 'teknisi', 'Keluar', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(51, 'TK-0000055', '2025-08-23', NULL, 'B0001', NULL, 1, 'teknisi', 'Keluar', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(53, 'TK-0000057', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(54, 'TK-0000058', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(55, 'TK-0000059', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(57, 'TK-0000060', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(58, 'TK-0000061', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(59, 'TK-0000062', '2025-08-23', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(60, 'TK-0000063', '2025-08-23', '2025-08-26', 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, 'Baik', '', 'TK-0000063_20250826010844.jpg'),
(61, 'TK-0000064', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(62, 'TK-0000065', '2025-08-23', NULL, 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(63, 'TK-0000066', '2025-08-23', '2025-08-26', 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, 'Baik', 'ets', 'TK-0000066_20250826042534.png'),
(65, 'TK-0000067', '2025-08-25', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, NULL, NULL, NULL),
(66, 'TK-0000068', '2025-08-25', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(67, 'TK-0000069', '2025-08-25', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(68, 'TK-0000070', '2025-08-25', '2025-08-27', 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, 'Baik', 'tts', 'TK-0000070_20250827014850.png'),
(69, 'TK-0000071', '2025-08-25', '2025-08-26', 'B0002', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', NULL, NULL, 'Baik', 'tes', 'TK-0000071_20250826041533.png'),
(83, 'TK-0000072', '2025-08-28', NULL, 'B0004', '7747828624', 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, NULL, NULL, NULL, NULL),
(86, 'TK-0000074', '2025-08-28', NULL, 'B0004', '7747828624', 1, NULL, 'Keluar', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(88, 'TK-0000075', '2025-08-29', NULL, 'B0004', '7747828624', 1, NULL, 'Keluar', NULL, NULL, 'Disetujui', '2025-08-29 08:27:20', NULL, NULL, NULL, NULL),
(89, 'TK-0000076', '2025-08-29', NULL, 'B0004', '764728864', 1, NULL, 'Keluar', NULL, NULL, 'Menunggu Persetujuan', NULL, NULL, NULL, NULL, NULL),
(90, 'TK-0000077', '2025-08-29', NULL, 'B0004', '764728864', 1, NULL, 'Keluar', NULL, NULL, 'Disetujui', '2025-08-29 08:07:23', NULL, NULL, NULL, NULL),
(91, 'TK-0000078', '2025-08-29', NULL, 'B0004', '7747828624', 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, '2025-08-29 08:07:50', NULL, NULL, NULL),
(93, 'TK-0000080', '2025-08-29', NULL, 'B0004', '38287737323', 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', '2025-08-29 08:29:06', NULL, NULL, NULL, NULL),
(94, 'TK-0000081', '2025-08-30', NULL, 'B0003', NULL, 1, NULL, 'Keluar', NULL, NULL, 'Ditolak', NULL, '2025-08-30 08:44:55', NULL, NULL, NULL),
(95, 'TK-0000082', '2025-08-30', NULL, 'B0004', '738764827378', 1, NULL, 'Keluar', NULL, NULL, 'Disetujui', '2025-08-30 09:07:12', NULL, NULL, NULL, NULL),
(96, 'TK-0000083', '2025-08-30', '2025-08-30', 'B0004', '273648273', 1, NULL, 'Pinjam', NULL, NULL, 'Disetujui', '2025-08-30 09:08:02', NULL, 'Baik', 'tes', 'TK-0000083_20250830032547.jpg'),
(97, 'TK-0000084', '2025-08-30', NULL, 'B0003', NULL, 1, NULL, 'Pinjam', NULL, NULL, 'Ditolak', NULL, '2025-08-30 09:42:28', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_barang_masuk`
--

CREATE TABLE `tbl_barang_masuk` (
  `id_transaksi` varchar(10) NOT NULL,
  `tanggal` date NOT NULL,
  `barang` varchar(5) NOT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `id_rak` int DEFAULT NULL,
  `id_keranjang` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_barang_masuk`
--

INSERT INTO `tbl_barang_masuk` (`id_transaksi`, `tanggal`, `barang`, `serial_number`, `jumlah`, `id_rak`, `id_keranjang`) VALUES
('TM-0000001', '2025-08-18', 'B0001', NULL, 5, NULL, NULL),
('TM-0000002', '2025-08-18', 'B0001', NULL, 1, NULL, NULL),
('TM-0000003', '2025-08-19', 'B0001', NULL, 20, NULL, NULL),
('TM-0000004', '2025-08-22', 'B0001', NULL, 12, NULL, NULL),
('TM-0000005', '2025-08-22', 'B0002', NULL, 12, NULL, NULL),
('TM-0000006', '2025-08-22', 'B0003', NULL, 6, NULL, NULL),
('TM-0000007', '2025-08-23', 'B0002', NULL, 12, NULL, NULL),
('TM-0000008', '2025-08-23', 'B0003', NULL, 3, NULL, NULL),
('TM-0000009', '2025-08-23', 'B0003', NULL, 5, NULL, NULL),
('TM-0000010', '2025-08-27', 'B0001', NULL, 10, NULL, NULL),
('TM-0000011', '2025-08-28', 'B0004', '4752224002136', 1, NULL, NULL),
('TM-0000012', '2025-08-28', 'B0004', '7747828624', 1, NULL, NULL),
('TM-0000013', '2025-08-28', 'B0004', '764728864', 1, NULL, NULL),
('TM-0000014', '2025-08-29', 'B0004', '38287737323', 1, NULL, NULL),
('TM-0000015', '2025-08-30', 'B0004', '738764827378', 1, NULL, NULL),
('TM-0000016', '2025-08-30', 'B0004', '273648273', 1, NULL, NULL),
('TM-0000017', '2025-09-03', 'B0004', '129102100', 1, 3, 5);

--
-- Triggers `tbl_barang_masuk`
--
DELIMITER $$
CREATE TRIGGER `hapus_stok_masuk` BEFORE DELETE ON `tbl_barang_masuk` FOR EACH ROW BEGIN
UPDATE tbl_barang SET stok=stok-OLD.jumlah
WHERE id_barang=OLD.barang;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `stok_masuk` AFTER INSERT ON `tbl_barang_masuk` FOR EACH ROW BEGIN
UPDATE tbl_barang SET stok=stok+NEW.jumlah
WHERE id_barang=NEW.barang;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_jenis`
--

CREATE TABLE `tbl_jenis` (
  `id_jenis` int NOT NULL,
  `nama_jenis` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_jenis`
--

INSERT INTO `tbl_jenis` (`id_jenis`, `nama_jenis`) VALUES
(1, 'Minuman'),
(3, 'Elektronik'),
(5, 'MODEM');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_keranjang`
--

CREATE TABLE `tbl_keranjang` (
  `id_keranjang` int NOT NULL,
  `kode_keranjang` varchar(10) NOT NULL,
  `nama_keranjang` varchar(100) NOT NULL,
  `id_rak` int DEFAULT NULL,
  `kapasitas` int DEFAULT '0',
  `kondisi` varchar(50) DEFAULT 'Baik',
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_keranjang`
--

INSERT INTO `tbl_keranjang` (`id_keranjang`, `kode_keranjang`, `nama_keranjang`, `id_rak`, `kapasitas`, `kondisi`, `keterangan`) VALUES
(3, 'K003', 'Keranjang B1', 2, 15, 'Baik', 'Keranjang untuk kabel'),
(4, 'K004', 'Keranjang B2', 2, 15, 'Baik', 'keranjang buat barang'),
(5, 'K005', 'Keranjang C1', 3, 8, 'Baik', 'ppp'),
(6, 'K006', 'pppp', 3, 5, 'Baik', ''),
(8, 'K002', 'test', 4, 11, 'Baik', 'test'),
(9, 'K010', 'keranjang paling atas', 4, 13, 'Rusak', 'kabel');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_rak`
--

CREATE TABLE `tbl_rak` (
  `id_rak` int NOT NULL,
  `kode_rak` varchar(10) NOT NULL,
  `nama_rak` varchar(100) NOT NULL,
  `lokasi` varchar(200) DEFAULT NULL,
  `kapasitas` int DEFAULT '0',
  `keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_rak`
--

INSERT INTO `tbl_rak` (`id_rak`, `kode_rak`, `nama_rak`, `lokasi`, `kapasitas`, `keterangan`) VALUES
(2, 'R002', 'Rak Utama 2', 'Lantai 1 - Sektor B', 50, 'Rak untuk penyimpanan kabel dan aksesoris'),
(3, 'R003', 'Rak Cadangan', 'Lantai 2 - Sektor A', 30, 'Rak cadangan untuk barang overflow'),
(4, 'RO01', 'Rak Utama 1', 'Lantai 1', 100, 'test');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_satuan`
--

CREATE TABLE `tbl_satuan` (
  `id_satuan` int NOT NULL,
  `nama_satuan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_satuan`
--

INSERT INTO `tbl_satuan` (`id_satuan`, `nama_satuan`) VALUES
(1, 'pcs'),
(2, 'box'),
(3, 'Meter'),
(4, 'Kg'),
(5, 'Cm');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_serial_inventory`
--

CREATE TABLE `tbl_serial_inventory` (
  `id` int NOT NULL,
  `id_barang` varchar(5) NOT NULL,
  `serial_number` varchar(100) NOT NULL,
  `status` enum('Available','Reserved','Used','Returned') DEFAULT 'Available',
  `reserved_for_transaction` varchar(10) DEFAULT NULL,
  `used_in_transaction` varchar(10) DEFAULT NULL,
  `created_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_serial_inventory`
--

INSERT INTO `tbl_serial_inventory` (`id`, `id_barang`, `serial_number`, `status`, `reserved_for_transaction`, `used_in_transaction`, `created_date`, `updated_date`) VALUES
(14, 'B0004', '364828648', 'Used', NULL, 'TK-0000079', '2025-08-28 06:22:53', '2025-08-28 06:23:22'),
(22, 'B0004', '876368163', 'Used', NULL, 'TK-0000072', '2025-08-28 06:59:08', '2025-08-28 06:59:39'),
(23, 'B0004', '4752224002136', 'Used', NULL, 'TK-0000072', '2025-08-28 07:03:14', '2025-08-28 07:03:53'),
(24, 'B0004', '7747828624', 'Used', NULL, 'TK-0000075', '2025-08-28 07:33:15', '2025-08-29 01:27:20'),
(25, 'B0004', '764728864', 'Used', NULL, 'TK-0000077', '2025-08-28 07:56:45', '2025-08-29 01:07:23'),
(26, 'B0004', '38287737323', 'Used', NULL, 'TK-0000080', '2025-08-29 01:28:06', '2025-08-29 01:29:06'),
(27, 'B0004', '738764827378', 'Used', NULL, 'TK-0000082', '2025-08-30 02:06:49', '2025-08-30 02:07:12'),
(28, 'B0004', '273648273', 'Used', NULL, 'TK-0000083', '2025-08-30 02:07:43', '2025-08-30 02:08:02'),
(29, 'B0004', '129102100', 'Available', NULL, NULL, '2025-09-03 01:38:47', '2025-09-03 01:38:47');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `id_user` int NOT NULL,
  `nama_user` varchar(30) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `hak_akses` enum('Administrator','Admin Gudang','Kepala Gudang','User','Teknisi') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`id_user`, `nama_user`, `username`, `password`, `hak_akses`) VALUES
(1, 'Admin', 'administrator', '$2y$12$Yi/I5f1jPoQNQnh6lWoVfuz.RtZ3OHcKN6PU.I62P0fYK1tJ7xMRi', 'Administrator'),
(2, 'Admin Gudang', 'admin gudang', '$2y$12$BeRYh13zfPXej97VgcfeNucYJGTElha5sRyIUQm1278D2u2Aqf6DS', 'Admin Gudang'),
(3, 'Kepala Gudang', 'kepala gudang', '$2y$12$odXcPs.RLJJH6Ghv3s42c.5zg5qAOz/S3Adr0lXGNcVSJ6f1hHS6G', 'Kepala Gudang'),
(4, 'teknisi', 'teknisi', '$2y$12$UeGjpw3hEKiiKMtqEun6n.Rv3ls5RjtLV5F4ckNYWVx63yxTkO78C', 'Teknisi');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_barang`
--
ALTER TABLE `tbl_barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD KEY `fk_barang_rak` (`id_rak`),
  ADD KEY `fk_barang_keranjang` (`id_keranjang`);

--
-- Indexes for table `tbl_barang_keluar`
--
ALTER TABLE `tbl_barang_keluar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `fk_barang_keluar_rak` (`id_rak`),
  ADD KEY `fk_barang_keluar_keranjang` (`id_keranjang`);

--
-- Indexes for table `tbl_barang_masuk`
--
ALTER TABLE `tbl_barang_masuk`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `fk_barang_masuk_rak` (`id_rak`),
  ADD KEY `fk_barang_masuk_keranjang` (`id_keranjang`);

--
-- Indexes for table `tbl_jenis`
--
ALTER TABLE `tbl_jenis`
  ADD PRIMARY KEY (`id_jenis`);

--
-- Indexes for table `tbl_keranjang`
--
ALTER TABLE `tbl_keranjang`
  ADD PRIMARY KEY (`id_keranjang`),
  ADD UNIQUE KEY `kode_keranjang` (`kode_keranjang`),
  ADD KEY `fk_rak` (`id_rak`);

--
-- Indexes for table `tbl_rak`
--
ALTER TABLE `tbl_rak`
  ADD PRIMARY KEY (`id_rak`),
  ADD UNIQUE KEY `kode_rak` (`kode_rak`);

--
-- Indexes for table `tbl_satuan`
--
ALTER TABLE `tbl_satuan`
  ADD PRIMARY KEY (`id_satuan`);

--
-- Indexes for table `tbl_serial_inventory`
--
ALTER TABLE `tbl_serial_inventory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_serial` (`serial_number`),
  ADD KEY `idx_id_barang` (`id_barang`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_barang_keluar`
--
ALTER TABLE `tbl_barang_keluar`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `tbl_jenis`
--
ALTER TABLE `tbl_jenis`
  MODIFY `id_jenis` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_keranjang`
--
ALTER TABLE `tbl_keranjang`
  MODIFY `id_keranjang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tbl_rak`
--
ALTER TABLE `tbl_rak`
  MODIFY `id_rak` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_satuan`
--
ALTER TABLE `tbl_satuan`
  MODIFY `id_satuan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_serial_inventory`
--
ALTER TABLE `tbl_serial_inventory`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_barang`
--
ALTER TABLE `tbl_barang`
  ADD CONSTRAINT `fk_barang_keranjang` FOREIGN KEY (`id_keranjang`) REFERENCES `tbl_keranjang` (`id_keranjang`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_barang_rak` FOREIGN KEY (`id_rak`) REFERENCES `tbl_rak` (`id_rak`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `tbl_barang_keluar`
--
ALTER TABLE `tbl_barang_keluar`
  ADD CONSTRAINT `fk_barang_keluar_keranjang` FOREIGN KEY (`id_keranjang`) REFERENCES `tbl_keranjang` (`id_keranjang`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_barang_keluar_rak` FOREIGN KEY (`id_rak`) REFERENCES `tbl_rak` (`id_rak`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `tbl_barang_masuk`
--
ALTER TABLE `tbl_barang_masuk`
  ADD CONSTRAINT `fk_barang_masuk_keranjang` FOREIGN KEY (`id_keranjang`) REFERENCES `tbl_keranjang` (`id_keranjang`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_barang_masuk_rak` FOREIGN KEY (`id_rak`) REFERENCES `tbl_rak` (`id_rak`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `tbl_keranjang`
--
ALTER TABLE `tbl_keranjang`
  ADD CONSTRAINT `tbl_keranjang_ibfk_1` FOREIGN KEY (`id_rak`) REFERENCES `tbl_rak` (`id_rak`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
