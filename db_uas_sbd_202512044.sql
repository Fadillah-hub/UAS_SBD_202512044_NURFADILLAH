-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 30, 2026 at 08:06 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_uas_sbd_202512044`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_transaksi`
--

CREATE TABLE `detail_transaksi` (
  `id_detail` int NOT NULL,
  `id_transaksi` int NOT NULL,
  `id_produk` int NOT NULL,
  `jumlah` int NOT NULL,
  `harga_satuan` decimal(12,2) NOT NULL
) ;

--
-- Dumping data for table `detail_transaksi`
--

INSERT INTO `detail_transaksi` (`id_detail`, `id_transaksi`, `id_produk`, `jumlah`, `harga_satuan`) VALUES
(1, 1, 1, 2, 3000.00),
(2, 1, 4, 1, 7000.00),
(3, 2, 2, 3, 5000.00),
(4, 2, 3, 2, 4000.00),
(5, 3, 5, 4, 3500.00),
(6, 3, 6, 1, 8000.00),
(7, 4, 7, 2, 6000.00),
(8, 4, 1, 3, 3000.00),
(9, 5, 8, 1, 10000.00),
(10, 5, 9, 2, 9000.00),
(11, 6, 10, 2, 12000.00),
(12, 6, 3, 3, 4000.00),
(13, 7, 4, 2, 7000.00),
(14, 8, 5, 3, 3500.00),
(15, 9, 2, 2, 5000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kasir`
--

CREATE TABLE `kasir` (
  `id_kasir` int NOT NULL,
  `nama_kasir` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `no_telepon` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kasir`
--

INSERT INTO `kasir` (`id_kasir`, `nama_kasir`, `username`, `password`, `no_telepon`) VALUES
(1, 'Rina Amelia', 'rina01', 'hash_demo_01', '081111111101'),
(2, 'Doni Saputra', 'doni02', 'hash_demo_02', '081111111102'),
(3, 'Siti Rahma', 'siti03', 'hash_demo_03', '081111111103'),
(4, 'Agus Setiawan', 'agus04', 'hash_demo_04', '081111111104'),
(5, 'Maya Putri', 'maya05', 'hash_demo_05', '081111111105');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int NOT NULL,
  `nama_pelanggan` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `no_telepon` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `alamat` text COLLATE utf8mb4_general_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama_pelanggan`, `no_telepon`, `alamat`) VALUES
(1, 'Andi Saputra', '081234567801', 'Samarinda'),
(2, 'Budi Santoso', '081234567802', 'Balikpapan'),
(3, 'Citra Amelia', '081234567803', 'Tenggarong'),
(4, 'Dewi Lestari', '081234567804', 'Samarinda'),
(5, 'Eko Prasetyo', '081234567805', 'Bontang'),
(6, 'Fitri Handayani', '081234567806', 'Balikpapan'),
(7, 'Gilang Ramadhan', '081234567807', 'Samarinda'),
(8, 'Hana Putri', '081234567808', 'Tenggarong'),
(9, 'Indra Wijaya', '081234567809', 'Bontang'),
(10, 'Joko Susilo', '081234567810', 'Balikpapan');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` int NOT NULL,
  `nama_produk` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `kategori` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `stok` int NOT NULL DEFAULT '0'
) ;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `nama_produk`, `kategori`, `harga`, `stok`) VALUES
(1, 'Kopi Sachet', 'Minuman', 3000.00, 100),
(2, 'Teh Botol', 'Minuman', 5000.00, 80),
(3, 'Air Mineral', 'Minuman', 4000.00, 120),
(4, 'Roti Cokelat', 'Makanan', 7000.00, 50),
(5, 'Mie Instan', 'Makanan', 3500.00, 90),
(6, 'Biskuit', 'Makanan', 8000.00, 60),
(7, 'Susu Kotak', 'Minuman', 6000.00, 70),
(8, 'Keripik Kentang', 'Makanan', 10000.00, 40),
(9, 'Cokelat Batang', 'Makanan', 9000.00, 45),
(10, 'Jus Buah', 'Minuman', 12000.00, 35);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int NOT NULL,
  `id_pelanggan` int DEFAULT NULL,
  `id_kasir` int NOT NULL,
  `tanggal_transaksi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `metode_pembayaran` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Selesai'
) ;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_pelanggan`, `id_kasir`, `tanggal_transaksi`, `metode_pembayaran`, `status`) VALUES
(1, 1, 1, '2026-12-01 09:00:00', 'Tunai', 'Selesai'),
(2, 2, 2, '2026-12-01 10:15:00', 'QRIS', 'Selesai'),
(3, 3, 3, '2026-12-02 11:00:00', 'Transfer', 'Selesai'),
(4, 4, 1, '2026-12-03 12:30:00', 'Tunai', 'Selesai'),
(5, 5, 4, '2026-12-04 13:00:00', 'QRIS', 'Selesai'),
(6, 6, 5, '2026-12-05 14:15:00', 'Tunai', 'Selesai'),
(7, 7, 2, '2026-12-06 15:00:00', 'Transfer', 'Selesai'),
(8, 8, 3, '2026-12-07 16:30:00', 'QRIS', 'Selesai'),
(9, 9, 4, '2026-12-08 17:00:00', 'Tunai', 'Selesai'),
(10, 10, 5, '2026-12-09 18:00:00', 'QRIS', 'Selesai');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_laporan_penjualan`
-- (See below for the actual view)
--
CREATE TABLE `view_laporan_penjualan` (
`id_transaksi` int
,`tanggal_transaksi` datetime
,`nama_pelanggan` varchar(100)
,`nama_kasir` varchar(100)
,`metode_pembayaran` varchar(30)
,`total_belanja` decimal(44,2)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_transaksi` (`id_transaksi`),
  ADD KEY `fk_detail_produk` (`id_produk`);

--
-- Indexes for table `kasir`
--
ALTER TABLE `kasir`
  ADD PRIMARY KEY (`id_kasir`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `fk_transaksi_pelanggan` (`id_pelanggan`),
  ADD KEY `fk_transaksi_kasir` (`id_kasir`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kasir`
--
ALTER TABLE `kasir`
  MODIFY `id_kasir` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Structure for view `view_laporan_penjualan`
--
DROP TABLE IF EXISTS `view_laporan_penjualan`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_laporan_penjualan`  AS SELECT `t`.`id_transaksi` AS `id_transaksi`, `t`.`tanggal_transaksi` AS `tanggal_transaksi`, `p`.`nama_pelanggan` AS `nama_pelanggan`, `k`.`nama_kasir` AS `nama_kasir`, `t`.`metode_pembayaran` AS `metode_pembayaran`, sum((`dt`.`jumlah` * `dt`.`harga_satuan`)) AS `total_belanja` FROM (((`transaksi` `t` join `pelanggan` `p` on((`t`.`id_pelanggan` = `p`.`id_pelanggan`))) join `kasir` `k` on((`t`.`id_kasir` = `k`.`id_kasir`))) join `detail_transaksi` `dt` on((`t`.`id_transaksi` = `dt`.`id_transaksi`))) WHERE (`t`.`status` = 'Selesai') GROUP BY `t`.`id_transaksi`, `t`.`tanggal_transaksi`, `p`.`nama_pelanggan`, `k`.`nama_kasir`, `t`.`metode_pembayaran` ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD CONSTRAINT `fk_detail_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_transaksi` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `fk_transaksi_kasir` FOREIGN KEY (`id_kasir`) REFERENCES `kasir` (`id_kasir`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transaksi_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
