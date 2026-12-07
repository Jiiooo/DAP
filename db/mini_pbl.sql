-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 06, 2023 at 12:05 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.1.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mini_pbl`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Id_Admin` int(11) NOT NULL,
  `Nama_Admin` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`Id_Admin`, `Nama_Admin`, `Email`) VALUES
(1201, 'Admin Satu', 'admin1@example.com'),
(1202, 'Admin Dua', 'admin2@example.com'),
(1203, 'Admin Tiga', 'admin3@example.com');

-- --------------------------------------------------------

--
-- Table structure for table `dap`
--

CREATE TABLE `dap` (
  `Id_Dompet` int(11) NOT NULL,
  `Total_Dana` int(11) NOT NULL,
  `Id_Laporan` int(11) NOT NULL,
  `Id_Transaksi` int(11) NOT NULL,
  `Id_Setoran` int(11) NOT NULL,
  `Id_Pengajuan` int(11) NOT NULL,
  `Id_Admin` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dap`
--

INSERT INTO `dap` (`Id_Dompet`, `Total_Dana`, `Id_Laporan`, `Id_Transaksi`, `Id_Setoran`, `Id_Pengajuan`, `Id_Admin`) VALUES
(2341, 20000000, 20003, 10101, 771, 252, 1201),
(2342, 2000000, 20002, 10102, 772, 253, 1203),
(2343, 100000, 20001, 10103, 773, 251, 1202);

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `Id_Karyawan` int(11) NOT NULL,
  `Id_Setoran` int(11) NOT NULL,
  `Id_Pengajuan` int(11) NOT NULL,
  `Nama_Karyawan` varchar(255) NOT NULL,
  `Posisi_Karyawan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`Id_Karyawan`, `Id_Setoran`, `Id_Pengajuan`, `Nama_Karyawan`, `Posisi_Karyawan`) VALUES
(6661, 771, 251, 'John ', 'Dosen Pengajar'),
(6662, 772, 253, 'Putri', 'Dosen Pengajar'),
(6663, 773, 253, 'Siti', 'Dosen Pengajar');

-- --------------------------------------------------------

--
-- Table structure for table `kriteria`
--

CREATE TABLE `kriteria` (
  `Id_Kriteria` int(11) NOT NULL,
  `Jenis_Kriteria` varchar(255) NOT NULL,
  `Keterangan_Kriteria` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kriteria`
--

INSERT INTO `kriteria` (`Id_Kriteria`, `Jenis_Kriteria`, `Keterangan_Kriteria`) VALUES
(501, 'Pernikahan', 'Bantuan untuk pernikahan antara john dengan putri'),
(502, 'Melahirkan', 'Bantuan atas kelahiran seorang bayi atas nama didit syahputra dengan orang tua yakni john dan putri'),
(503, 'Berobat', 'Bantuan atas pembayaran obat yang diderita oleh john yaitu penyakit kanker paru-paru');

-- --------------------------------------------------------

--
-- Table structure for table `laporan_keuangan`
--

CREATE TABLE `laporan_keuangan` (
  `Id_Laporan` int(11) NOT NULL,
  `Jenis_Laporan` varchar(255) NOT NULL,
  `Tgl_Laporan` date NOT NULL,
  `Keterangan_Laporan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_keuangan`
--

INSERT INTO `laporan_keuangan` (`Id_Laporan`, `Jenis_Laporan`, `Tgl_Laporan`, `Keterangan_Laporan`) VALUES
(20001, 'Laporan Harian', '2022-04-01', 'Rincian donasi yang diterima dan pengeluaran pada hari tersebut'),
(20002, 'Laporan Keuangan Bulanan', '2023-05-31', 'Rincian donasi dan pengeluaran selama bulan Mei 2023'),
(20003, 'Laporan Keuangan Tahunan', '2022-12-31', 'Rincian donasi dan pengeluaran selama tahun 2022 untuk semua proyek');

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_bantuan`
--

CREATE TABLE `pengajuan_bantuan` (
  `Id_Pengajuan` int(11) NOT NULL,
  `Jenis_Bantuan` varchar(255) NOT NULL,
  `Jumlah_Bantuan` int(11) NOT NULL,
  `Tgl_Pengajuan` date NOT NULL,
  `Dokumen_Bukti` varchar(255) NOT NULL,
  `Status` varchar(255) NOT NULL,
  `Id_Kriteria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengajuan_bantuan`
--

INSERT INTO `pengajuan_bantuan` (`Id_Pengajuan`, `Jenis_Bantuan`, `Jumlah_Bantuan`, `Tgl_Pengajuan`, `Dokumen_Bukti`, `Status`, `Id_Kriteria`) VALUES
(251, 'Pernikahan', 1500000, '2023-01-01', 'Foto Pernikahan', 'Sedang diproses', 501),
(252, 'Berobat', 1000000, '2023-08-17', 'Foto Rawat Inap', 'Sedang diproses', 503),
(253, 'Melahirkan', 500000, '2023-02-15', 'Foto Melahirkan', 'Sedang diproses', 502);

-- --------------------------------------------------------

--
-- Table structure for table `setoran`
--

CREATE TABLE `setoran` (
  `Id_Setoran` int(11) NOT NULL,
  `Jumlah_Setoran` int(11) NOT NULL,
  `Tgl_Setoran` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `setoran`
--

INSERT INTO `setoran` (`Id_Setoran`, `Jumlah_Setoran`, `Tgl_Setoran`) VALUES
(771, 100000, '2022-01-01'),
(772, 100000, '2023-02-01'),
(773, 100000, '2023-06-01');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `Id_Transaksi` int(11) NOT NULL,
  `Jenis_Transaksi` varchar(255) NOT NULL,
  `Jumlah_Transaksi` int(11) NOT NULL,
  `Tgl_Transaksi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`Id_Transaksi`, `Jenis_Transaksi`, `Jumlah_Transaksi`, `Tgl_Transaksi`) VALUES
(10101, 'Transfer Bank', 1000000, '01-01-2023'),
(10102, 'Transfer Bank', 500000, '01-02-2023'),
(10103, 'Transfer Bank', 1500000, '01-03-2023');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`Id_Admin`);

--
-- Indexes for table `dap`
--
ALTER TABLE `dap`
  ADD PRIMARY KEY (`Id_Dompet`),
  ADD KEY `Id_Laporan` (`Id_Laporan`),
  ADD KEY `Id_Transaksi` (`Id_Transaksi`),
  ADD KEY `Id_Admin` (`Id_Admin`),
  ADD KEY `Id_Pengajuan_Bantuan` (`Id_Pengajuan`),
  ADD KEY `Id_Setoran` (`Id_Setoran`);

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`Id_Karyawan`),
  ADD KEY `Id_Setoran` (`Id_Setoran`),
  ADD KEY `Id_Pengajuan` (`Id_Pengajuan`);

--
-- Indexes for table `kriteria`
--
ALTER TABLE `kriteria`
  ADD PRIMARY KEY (`Id_Kriteria`);

--
-- Indexes for table `laporan_keuangan`
--
ALTER TABLE `laporan_keuangan`
  ADD PRIMARY KEY (`Id_Laporan`);

--
-- Indexes for table `pengajuan_bantuan`
--
ALTER TABLE `pengajuan_bantuan`
  ADD PRIMARY KEY (`Id_Pengajuan`),
  ADD KEY `pengajuan_bantuan_ibfk_1` (`Id_Kriteria`);

--
-- Indexes for table `setoran`
--
ALTER TABLE `setoran`
  ADD PRIMARY KEY (`Id_Setoran`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`Id_Transaksi`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `Id_Admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1204;

--
-- AUTO_INCREMENT for table `dap`
--
ALTER TABLE `dap`
  MODIFY `Id_Dompet` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2344;

--
-- AUTO_INCREMENT for table `karyawan`
--
ALTER TABLE `karyawan`
  MODIFY `Id_Karyawan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6664;

--
-- AUTO_INCREMENT for table `kriteria`
--
ALTER TABLE `kriteria`
  MODIFY `Id_Kriteria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=504;

--
-- AUTO_INCREMENT for table `laporan_keuangan`
--
ALTER TABLE `laporan_keuangan`
  MODIFY `Id_Laporan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20005;

--
-- AUTO_INCREMENT for table `pengajuan_bantuan`
--
ALTER TABLE `pengajuan_bantuan`
  MODIFY `Id_Pengajuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=254;

--
-- AUTO_INCREMENT for table `setoran`
--
ALTER TABLE `setoran`
  MODIFY `Id_Setoran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=774;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `Id_Transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10104;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dap`
--
ALTER TABLE `dap`
  ADD CONSTRAINT `dap_ibfk_1` FOREIGN KEY (`Id_Laporan`) REFERENCES `laporan_keuangan` (`Id_Laporan`),
  ADD CONSTRAINT `dap_ibfk_2` FOREIGN KEY (`Id_Transaksi`) REFERENCES `transaksi` (`Id_Transaksi`),
  ADD CONSTRAINT `dap_ibfk_3` FOREIGN KEY (`Id_Admin`) REFERENCES `admin` (`Id_Admin`),
  ADD CONSTRAINT `dap_ibfk_4` FOREIGN KEY (`Id_Pengajuan`) REFERENCES `pengajuan_bantuan` (`Id_Pengajuan`),
  ADD CONSTRAINT `dap_ibfk_5` FOREIGN KEY (`Id_Setoran`) REFERENCES `setoran` (`Id_Setoran`);

--
-- Constraints for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD CONSTRAINT `karyawan_ibfk_1` FOREIGN KEY (`Id_Setoran`) REFERENCES `setoran` (`Id_Setoran`),
  ADD CONSTRAINT `karyawan_ibfk_2` FOREIGN KEY (`Id_Pengajuan`) REFERENCES `pengajuan_bantuan` (`Id_Pengajuan`);

--
-- Constraints for table `pengajuan_bantuan`
--
ALTER TABLE `pengajuan_bantuan`
  ADD CONSTRAINT `pengajuan_bantuan_ibfk_1` FOREIGN KEY (`Id_Kriteria`) REFERENCES `kriteria` (`Id_Kriteria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
