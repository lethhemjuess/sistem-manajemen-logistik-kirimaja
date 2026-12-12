CREATE DATABASE IF NOT EXISTS `db_ekspedisi` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `db_ekspedisi`;

-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 04, 2026 at 09:57 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_ekspedisi`
--

-- --------------------------------------------------------

--
-- Table structure for table `armada`
--

CREATE TABLE `armada` (
  `id_armada` int NOT NULL,
  `id_agen` int NOT NULL,
  `jenis_armada` varchar(50) NOT NULL,
  `nomor_polisi` varchar(15) NOT NULL,
  `kapasitas` decimal(10,2) NOT NULL,
  `status_armada` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `biaya_pengiriman`
--

CREATE TABLE `biaya_pengiriman` (
  `id_biaya` int NOT NULL,
  `id_pengiriman` int NOT NULL,
  `tanggal_pembayaran` datetime NOT NULL,
  `metode_pembayaran` varchar(30) NOT NULL,
  `status_pembayaran` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cabang_agen`
--

CREATE TABLE `cabang_agen` (
  `id_agen` int NOT NULL,
  `nama_cabang` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `no_telepon` varchar(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kurir`
--

CREATE TABLE `kurir` (
  `id_kurir` int NOT NULL,
  `id_agen` int NOT NULL,
  `alamat` text NOT NULL,
  `no_telepon` varchar(12) NOT NULL,
  `status_kurir` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `paket`
--

CREATE TABLE `paket` (
  `id_paket` int NOT NULL,
  `id_pengiriman` int NOT NULL,
  `nama_barang` varchar(100) NOT NULL,
  `berat` decimal(10,2) NOT NULL,
  `keterangan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penerima`
--

CREATE TABLE `penerima` (
  `id_penerima` int NOT NULL,
  `nama_penerima` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `no_telepon` varchar(12) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengirim`
--

CREATE TABLE `pengirim` (
  `id_pengirim` int NOT NULL,
  `nama_pengirim` varchar(100) NOT NULL,
  `alamat_pengirim` text NOT NULL,
  `no_telepon` varchar(12) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengiriman`
--

CREATE TABLE `pengiriman` (
  `id_pengiriman` int NOT NULL,
  `id_pengirim` int NOT NULL,
  `id_penerima` int NOT NULL,
  `id_cabang_agen` int NOT NULL,
  `id_kurir` int NOT NULL,
  `id_armada` int NOT NULL,
  `id_tarif` int NOT NULL,
  `tanggal_pengiriman` date NOT NULL,
  `estimasi_tiba` date NOT NULL,
  `tanggal_tiba` date NOT NULL,
  `status_pengiriman` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_tracking`
--

CREATE TABLE `riwayat_tracking` (
  `id_tracking` int NOT NULL,
  `id_pengiriman` int NOT NULL,
  `waktu_tracking` datetime NOT NULL,
  `lokasi` varchar(150) NOT NULL,
  `keterangan` text NOT NULL,
  `status_tracking` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tarif_wilayah`
--

CREATE TABLE `tarif_wilayah` (
  `id_tarif` int NOT NULL,
  `kota_asal` varchar(100) NOT NULL,
  `kota_tujuan` varchar(100) NOT NULL,
  `tarif_per_kg` decimal(12,2) NOT NULL,
  `estimasi_harian` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `armada`
--
ALTER TABLE `armada`
  ADD PRIMARY KEY (`id_armada`),
  ADD KEY `id_agen` (`id_agen`);

--
-- Indexes for table `biaya_pengiriman`
--
ALTER TABLE `biaya_pengiriman`
  ADD PRIMARY KEY (`id_biaya`),
  ADD KEY `id_pengiriman` (`id_pengiriman`);

--
-- Indexes for table `cabang_agen`
--
ALTER TABLE `cabang_agen`
  ADD PRIMARY KEY (`id_agen`);

--
-- Indexes for table `kurir`
--
ALTER TABLE `kurir`
  ADD PRIMARY KEY (`id_kurir`),
  ADD KEY `fk_kurir_cabang_agen` (`id_agen`);

--
-- Indexes for table `paket`
--
ALTER TABLE `paket`
  ADD PRIMARY KEY (`id_paket`),
  ADD KEY `fk_paket_pengiriman` (`id_pengiriman`);

--
-- Indexes for table `penerima`
--
ALTER TABLE `penerima`
  ADD PRIMARY KEY (`id_penerima`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pengirim`
--
ALTER TABLE `pengirim`
  ADD PRIMARY KEY (`id_pengirim`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pengiriman`
--
ALTER TABLE `pengiriman`
  ADD PRIMARY KEY (`id_pengiriman`),
  ADD KEY `id_pengirim` (`id_pengirim`),
  ADD KEY `id_armada` (`id_armada`),
  ADD KEY `fk_id_agen` (`id_cabang_agen`),
  ADD KEY `id_kurir` (`id_kurir`),
  ADD KEY `id_penerima` (`id_penerima`),
  ADD KEY `id_tarif` (`id_tarif`);

--
-- Indexes for table `riwayat_tracking`
--
ALTER TABLE `riwayat_tracking`
  ADD PRIMARY KEY (`id_tracking`),
  ADD KEY `fk_id_pengiriman` (`id_pengiriman`);

--
-- Indexes for table `tarif_wilayah`
--
ALTER TABLE `tarif_wilayah`
  ADD PRIMARY KEY (`id_tarif`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `armada`
--
ALTER TABLE `armada`
  MODIFY `id_armada` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `biaya_pengiriman`
--
ALTER TABLE `biaya_pengiriman`
  MODIFY `id_biaya` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cabang_agen`
--
ALTER TABLE `cabang_agen`
  MODIFY `id_agen` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kurir`
--
ALTER TABLE `kurir`
  MODIFY `id_kurir` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `paket`
--
ALTER TABLE `paket`
  MODIFY `id_paket` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penerima`
--
ALTER TABLE `penerima`
  MODIFY `id_penerima` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengirim`
--
ALTER TABLE `pengirim`
  MODIFY `id_pengirim` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengiriman`
--
ALTER TABLE `pengiriman`
  MODIFY `id_pengiriman` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `riwayat_tracking`
--
ALTER TABLE `riwayat_tracking`
  MODIFY `id_tracking` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tarif_wilayah`
--
ALTER TABLE `tarif_wilayah`
  MODIFY `id_tarif` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `armada`
--
ALTER TABLE `armada`
  ADD CONSTRAINT `id_agen` FOREIGN KEY (`id_agen`) REFERENCES `cabang_agen` (`id_agen`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `biaya_pengiriman`
--
ALTER TABLE `biaya_pengiriman`
  ADD CONSTRAINT `id_pengiriman` FOREIGN KEY (`id_pengiriman`) REFERENCES `pengiriman` (`id_pengiriman`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `kurir`
--
ALTER TABLE `kurir`
  ADD CONSTRAINT `fk_kurir_cabang_agen` FOREIGN KEY (`id_agen`) REFERENCES `cabang_agen` (`id_agen`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `paket`
--
ALTER TABLE `paket`
  ADD CONSTRAINT `fk_paket_pengiriman` FOREIGN KEY (`id_pengiriman`) REFERENCES `pengiriman` (`id_pengiriman`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pengiriman`
--
ALTER TABLE `pengiriman`
  ADD CONSTRAINT `fk_id_agen` FOREIGN KEY (`id_cabang_agen`) REFERENCES `cabang_agen` (`id_agen`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_armada` FOREIGN KEY (`id_armada`) REFERENCES `armada` (`id_armada`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_kurir` FOREIGN KEY (`id_kurir`) REFERENCES `kurir` (`id_kurir`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_penerima` FOREIGN KEY (`id_penerima`) REFERENCES `penerima` (`id_penerima`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_pengirim` FOREIGN KEY (`id_pengirim`) REFERENCES `pengirim` (`id_pengirim`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `id_tarif` FOREIGN KEY (`id_tarif`) REFERENCES `tarif_wilayah` (`id_tarif`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `riwayat_tracking`
--
ALTER TABLE `riwayat_tracking`
  ADD CONSTRAINT `fk_id_pengiriman` FOREIGN KEY (`id_pengiriman`) REFERENCES `pengiriman` (`id_pengiriman`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- Tambahan aplikasi web: autentikasi dan relasi kepemilikan pengiriman.
CREATE TABLE IF NOT EXISTS `users` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `no_telepon` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `pengiriman` MODIFY `tanggal_tiba` date DEFAULT NULL;

ALTER TABLE `pengiriman`
  ADD COLUMN `id_user` int DEFAULT NULL AFTER `id_pengiriman`;
ALTER TABLE `pengiriman`
  ADD KEY `idx_pengiriman_user` (`id_user`),
  ADD CONSTRAINT `fk_pengiriman_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE;


-- Data master awal agar user dapat langsung mencoba formulir pengiriman.
INSERT INTO `cabang_agen` (`id_agen`,`nama_cabang`,`alamat`,`no_telepon`) VALUES
(1,'Cabang Pusat Surakarta','Jl. Slamet Riyadi, Surakarta','0271123456');
INSERT INTO `kurir` (`id_kurir`,`id_agen`,`alamat`,`no_telepon`,`status_kurir`) VALUES
(1,1,'Surakarta','081234567801','Aktif');
INSERT INTO `armada` (`id_armada`,`id_agen`,`jenis_armada`,`nomor_polisi`,`kapasitas`,`status_armada`) VALUES
(1,1,'Motor','AD 1234 KJ',25.00,'Tersedia');
INSERT INTO `tarif_wilayah` (`id_tarif`,`kota_asal`,`kota_tujuan`,`tarif_per_kg`,`estimasi_harian`) VALUES
(1,'Surakarta','Yogyakarta',8000.00,2),
(2,'Surakarta','Semarang',9000.00,2),
(3,'Surakarta','Jakarta',15000.00,4);
