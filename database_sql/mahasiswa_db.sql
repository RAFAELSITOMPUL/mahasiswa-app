-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 26, 2026 at 12:29 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mahasiswa_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('sistem_manajemen_mahasiswa_cache_livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3', 'i:2;', 1774413777),
('sistem_manajemen_mahasiswa_cache_livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3:timer', 'i:1774413777;', 1774413777);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswas`
--

CREATE TABLE `mahasiswas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `jurusan` varchar(100) NOT NULL,
  `prodi` varchar(100) DEFAULT NULL,
  `angkatan` year(4) NOT NULL,
  `semester` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `ipk` decimal(3,2) NOT NULL DEFAULT 0.00,
  `status` enum('aktif','cuti','lulus','dropout') NOT NULL DEFAULT 'aktif',
  `jenis_kelamin` enum('L','P') NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswas`
--

INSERT INTO `mahasiswas` (`id`, `nim`, `nama`, `email`, `no_hp`, `jurusan`, `prodi`, `angkatan`, `semester`, `ipk`, `status`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `alamat`, `foto`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '2021110001', 'Budi Santoso', 'budi.santoso@mahasiswa.ac.id', '081234567890', 'Teknik Informatika', 'Teknik Informatika', '2021', 7, 3.75, 'aktif', 'L', 'Jakarta', '2001-05-15', 'Jl. Merdeka No. 10, Jakarta', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(2, '2021110002', 'Siti Rahayu', 'siti.rahayu@mahasiswa.ac.id', '082345678901', 'Sistem Informasi', 'Sistem Informasi', '2021', 7, 3.90, 'aktif', 'P', 'Bandung', '2001-08-20', 'Jl. Sudirman No. 5, Bandung', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(3, '2022110001', 'Ahmad Fauzi', 'ahmad.fauzi@mahasiswa.ac.id', '083456789012', 'Teknik Informatika', 'Teknik Informatika', '2022', 5, 3.50, 'aktif', 'L', 'Surabaya', '2002-03-10', 'Jl. Pahlawan No. 20, Surabaya', NULL, '2026-03-25 04:23:46', '2026-03-25 04:15:01', '2026-03-25 04:23:46'),
(4, '2020110001', 'Dewi Anggraini', 'dewi.anggraini@mahasiswa.ac.id', '084567890123', 'Manajemen', 'Manajemen', '2020', 8, 3.60, 'lulus', 'P', 'Medan', '2000-11-25', 'Jl. Diponegoro No. 15, Medan', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(5, '2023110001', 'Rizky Pratama', 'rizky.pratama@mahasiswa.ac.id', '085678901234', 'Teknik Elektro', 'Teknik Elektro', '2023', 3, 3.20, 'aktif', 'L', 'Yogyakarta', '2003-07-12', 'Jl. Malioboro No. 88, Yogyakarta', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(6, '2024343869', 'Estiawan Mustofa', 'hfujiati@example.org', '08756796475', 'Teknik Informatika', 'Teknik Informatika', '2024', 7, 2.68, 'lulus', 'P', 'Palangka Raya', '2001-08-13', 'Ki. Moch. Yamin No. 894, Administrasi Jakarta Timur 55765, NTT', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(7, '2020488844', 'Shania Hassanah', 'setya73@example.net', '08444730646', 'Hukum', 'Hukum', '2020', 7, 2.30, 'aktif', 'P', 'Payakumbuh', '2001-03-16', 'Psr. Moch. Yamin No. 368, Batam 11669, Kaltim', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(8, '2024676250', 'Mahesa Habibi', 'capa.pratama@example.com', '08992248832', 'Kedokteran', 'Kedokteran', '2024', 6, 3.50, 'lulus', 'P', 'Administrasi Jakarta Barat', '2000-10-12', 'Ds. Bass No. 992, Palu 94795, Malut', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(9, '2022342908', 'Silvia Yance Riyanti', 'hnarpati@example.net', '08180584440', 'Teknik Elektro', 'Teknik Elektro', '2022', 7, 3.26, 'aktif', 'L', 'Ambon', '2007-09-12', 'Psr. Jayawijaya No. 133, Tasikmalaya 56062, Gorontalo', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(10, '2021154600', 'Lurhur Hidayat', 'lili.maheswara@example.com', '08215893782', 'Akuntansi', 'Akuntansi', '2021', 6, 2.74, 'cuti', 'P', 'Bukittinggi', '2004-06-30', 'Ki. Ikan No. 449, Probolinggo 85080, Kaltara', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(11, '2019872937', 'Pranawa Kemba Tamba', 'catur69@example.net', '08218727504', 'Hukum', 'Hukum', '2019', 1, 3.59, 'cuti', 'L', 'Tangerang Selatan', '1998-04-03', 'Jr. Sam Ratulangi No. 942, Bogor 52555, Jatim', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(12, '2018922306', 'Eka Hasanah', 'oktaviani.parman@example.org', '08706067663', 'Hukum', 'Hukum', '2018', 7, 3.91, 'lulus', 'L', 'Serang', '2004-04-03', 'Kpg. Madrasah No. 116, Dumai 81243, Jabar', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(13, '2023843543', 'Cawisono Kuswoyo', 'permata.karna@example.org', '08204475639', 'Sistem Informasi', 'Sistem Informasi', '2023', 7, 3.02, 'aktif', 'L', 'Cilegon', '1999-10-10', 'Ki. Rajawali Barat No. 346, Samarinda 19163, Jatim', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(14, '2020868594', 'Wulan Ellis Astuti M.TI.', 'wsitumorang@example.net', '08574901480', 'Hukum', 'Hukum', '2020', 5, 3.71, 'aktif', 'P', 'Bekasi', '2004-08-24', 'Gg. Cihampelas No. 361, Tegal 52134, DKI', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(15, '2019791977', 'Dewi Anggraini', 'usada.raisa@example.org', '08232762730', 'Hukum', 'Hukum', '2019', 4, 2.28, 'aktif', 'L', 'Parepare', '1998-07-06', 'Ds. M.T. Haryono No. 502, Depok 47776, Gorontalo', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(16, '2019686894', 'Victoria Widiastuti M.Farm', 'tsuwarno@example.net', '08820497448', 'Manajemen', 'Manajemen', '2019', 3, 2.45, 'aktif', 'L', 'Bekasi', '2001-03-08', 'Jln. Bak Mandi No. 26, Balikpapan 67411, DIY', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(17, '2024364264', 'Maida Yulianti S.Sos', 'kuswandari.vinsen@example.org', '08159715175', 'Kedokteran', 'Kedokteran', '2024', 3, 3.73, 'aktif', 'P', 'Kendari', '2007-11-11', 'Jr. Sutoyo No. 663, Pekanbaru 44909, Kepri', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(18, '2021543434', 'Salimah Pratiwi', 'oprabowo@example.com', '08842844743', 'Hukum', 'Hukum', '2021', 8, 2.32, 'aktif', 'L', 'Subulussalam', '2002-06-26', 'Ki. Bakaru No. 916, Tidore Kepulauan 63914, Lampung', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(19, '2021961888', 'Caturangga Tampubolon', 'iutama@example.net', '08426992531', 'Kedokteran', 'Kedokteran', '2021', 6, 3.46, 'aktif', 'L', 'Jayapura', '1999-04-10', 'Ds. Dipatiukur No. 429, Palu 45554, NTB', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(20, '2023257231', 'Kasiyah Maimunah Suartini', 'samiah.ramadan@example.org', '08841407291', 'Sistem Informasi', 'Sistem Informasi', '2023', 8, 3.69, 'aktif', 'P', 'Banjarbaru', '2001-10-05', 'Ds. Bara Tambar No. 391, Pontianak 18346, Sumut', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(21, '2022185344', 'Gada Prasetyo', 'upadmasari@example.org', '08005516531', 'Teknik Mesin', 'Teknik Mesin', '2022', 2, 3.56, 'aktif', 'P', 'Sungai Penuh', '2006-01-27', 'Jr. Warga No. 149, Administrasi Jakarta Timur 94526, Sumut', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(22, '2024931730', 'Malika Hassanah', 'rahmi12@example.org', '08232793438', 'Teknik Informatika', 'Teknik Informatika', '2024', 6, 3.86, 'aktif', 'L', 'Parepare', '2005-10-20', 'Jr. Orang No. 432, Tegal 38822, Sumut', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(23, '2024155372', 'Cahyono Cengkal Hidayat', 'klailasari@example.com', '08284857061', 'Hukum', 'Hukum', '2024', 8, 3.16, 'cuti', 'L', 'Manado', '2003-11-07', 'Jln. Balikpapan No. 17, Tarakan 46657, DKI', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(24, '2021041840', 'Dalimin Wahyudin', 'hesti89@example.org', '08933794695', 'Sistem Informasi', 'Sistem Informasi', '2021', 8, 2.21, 'cuti', 'L', 'Pariaman', '2005-09-06', 'Jln. Warga No. 450, Balikpapan 94213, Malut', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(25, '2024394719', 'Sabrina Kezia Puspita', 'talia.salahudin@example.org', '08353134700', 'Teknik Elektro', 'Teknik Elektro', '2024', 5, 3.93, 'aktif', 'L', 'Tanjung Pinang', '2007-12-25', 'Ki. Bakau Griya Utama No. 599, Prabumulih 26002, Kalteng', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(26, '2020169816', 'Erik Hutasoit', 'pusamah@example.com', '08355915593', 'Teknik Mesin', 'Teknik Mesin', '2020', 6, 2.51, 'aktif', 'L', 'Singkawang', '2004-06-29', 'Jr. Yos Sudarso No. 257, Tangerang 59941, Sumbar', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(27, '2018381157', 'Banawa Hidayanto', 'silvia26@example.com', '08789413104', 'Kedokteran', 'Kedokteran', '2018', 2, 3.59, 'aktif', 'P', 'Sabang', '2005-12-19', 'Kpg. Honggowongso No. 466, Padangpanjang 97574, Riau', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(28, '2018985576', 'Azalea Kiandra Mandasari', 'padmasari.bakidin@example.org', '08401439880', 'Teknik Informatika', 'Teknik Informatika', '2018', 5, 2.54, 'lulus', 'L', 'Surakarta', '2005-01-24', 'Ki. Gardujati No. 316, Pekalongan 44927, DIY', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(29, '2023583942', 'Fitria Nasyidah', 'odongoran@example.org', '08675056094', 'Sistem Informasi', 'Sistem Informasi', '2023', 8, 2.08, 'aktif', 'P', 'Samarinda', '2002-05-07', 'Dk. Bambu No. 967, Ambon 49121, DIY', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(30, '2018778657', 'Silvia Permata', 'eman.ramadan@example.org', '08144854137', 'Teknik Mesin', 'Teknik Mesin', '2018', 5, 2.81, 'aktif', 'L', 'Pariaman', '2003-12-12', 'Jr. Bank Dagang Negara No. 239, Subulussalam 39316, Sulsel', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(31, '2021822150', 'Vino Prasasta', 'lbudiman@example.com', '08692074373', 'Sistem Informasi', 'Sistem Informasi', '2021', 8, 2.13, 'lulus', 'P', 'Padang', '2004-04-27', 'Kpg. Suryo No. 569, Payakumbuh 87181, Sulut', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(32, '2021781904', 'Patricia Zulaika', 'reksa79@example.net', '08478469674', 'Manajemen', 'Manajemen', '2021', 5, 2.48, 'lulus', 'L', 'Bontang', '2004-06-07', 'Gg. Sugiyopranoto No. 888, Bandar Lampung 99476, Sulsel', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(33, '2021091520', 'Bakda Banawi Narpati', 'yolanda.kamidin@example.org', '08413325988', 'Sistem Informasi', 'Sistem Informasi', '2021', 1, 3.71, 'aktif', 'P', 'Parepare', '2001-03-15', 'Ki. Flores No. 493, Cimahi 11639, Kaltim', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(34, '2018146826', 'Latika Puspasari', 'bsitompul@example.net', '08263109062', 'Hukum', 'Hukum', '2018', 3, 4.00, 'cuti', 'P', 'Manado', '2004-09-02', 'Ds. Reksoninten No. 316, Depok 66539, NTB', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(35, '2020100809', 'Tari Palastri', 'jagaraga06@example.org', '08705215124', 'Manajemen', 'Manajemen', '2020', 8, 3.26, 'cuti', 'L', 'Batam', '1999-12-30', 'Dk. Sudiarto No. 510, Payakumbuh 21948, DIY', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(36, '2023885970', 'Makara Surya Sitorus S.Sos', 'wahyuni.nadine@example.net', '08795700158', 'Teknik Elektro', 'Teknik Elektro', '2023', 5, 2.84, 'aktif', 'P', 'Parepare', '1999-12-12', 'Jr. Wahid No. 960, Palangka Raya 69116, Bengkulu', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(37, '2018210674', 'Cecep Kurnia Wahyudin', 'siregar.danuja@example.org', '08168617336', 'Teknik Informatika', 'Teknik Informatika', '2018', 3, 3.44, 'aktif', 'P', 'Lubuklinggau', '2002-08-07', 'Dk. Kebonjati No. 351, Kendari 96770, NTB', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(38, '2022648860', 'Nrima Damanik', 'siregar.xanana@example.net', '08176872517', 'Kedokteran', 'Kedokteran', '2022', 1, 2.82, 'cuti', 'L', 'Bandar Lampung', '2003-07-15', 'Ds. Yogyakarta No. 557, Solok 98597, Papua', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(39, '2023990119', 'Queen Oktaviani', 'fsusanti@example.net', '08373535507', 'Kedokteran', 'Kedokteran', '2023', 1, 3.63, 'aktif', 'P', 'Sawahlunto', '2008-03-03', 'Ds. Pasteur No. 485, Denpasar 40796, Riau', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(40, '2018684015', 'Luluh Widodo', 'sinaga.eva@example.net', '08293175131', 'Teknik Mesin', 'Teknik Mesin', '2018', 4, 3.29, 'aktif', 'L', 'Tidore Kepulauan', '2000-04-28', 'Ds. Jend. A. Yani No. 931, Pagar Alam 75557, Babel', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(41, '2020772481', 'Dalima Yessi Uyainah S.T.', 'osantoso@example.net', '08503203904', 'Manajemen', 'Manajemen', '2020', 5, 3.13, 'aktif', 'L', 'Padang', '2004-11-29', 'Jr. Nakula No. 774, Cimahi 85532, Sumut', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(42, '2023767141', 'Shakila Ifa Usamah M.Ak', 'csimbolon@example.com', '08408622022', 'Kedokteran', 'Kedokteran', '2023', 2, 2.20, 'aktif', 'P', 'Gunungsitoli', '2003-09-19', 'Ki. Umalas No. 750, Probolinggo 30738, Kalbar', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(43, '2024386191', 'Adiarja Halim S.I.Kom', 'ozy.natsir@example.org', '08574609527', 'Teknik Mesin', 'Teknik Mesin', '2024', 3, 2.52, 'cuti', 'P', 'Palangka Raya', '2003-08-13', 'Psr. Kyai Gede No. 665, Tangerang Selatan 72439, Kalteng', NULL, '2026-03-25 04:19:26', '2026-03-25 04:15:01', '2026-03-25 04:19:26'),
(44, '2021772138', 'Kayun Latupono M.M.', 'suryatmi.lidya@example.net', '08666569244', 'Teknik Informatika', 'Teknik Informatika', '2021', 2, 2.97, 'aktif', 'P', 'Langsa', '2006-08-13', 'Ds. Sentot Alibasa No. 814, Mataram 91885, Lampung', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(45, '2021692734', 'Agnes Lailasari', 'bambang.anggraini@example.org', '08156208559', 'Teknik Informatika', 'Teknik Informatika', '2021', 7, 3.51, 'lulus', 'P', 'Palangka Raya', '2008-01-11', 'Dk. Wahid Hasyim No. 977, Pasuruan 15338, Sumut', NULL, '2026-03-25 04:23:33', '2026-03-25 04:15:01', '2026-03-25 04:23:33'),
(46, '2021009303', 'Kartika Fujiati', 'candrakanta43@example.net', '08442280408', 'Sistem Informasi', 'Sistem Informasi', '2021', 5, 3.81, 'aktif', 'P', 'Manado', '2002-06-15', 'Ds. Hasanuddin No. 896, Tanjung Pinang 87322, Pabar', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(47, '2021495642', 'Panji Hardiansyah', 'nasyiah.luthfi@example.net', '08878461103', 'Teknik Mesin', 'Teknik Mesin', '2021', 1, 2.79, 'aktif', 'L', 'Balikpapan', '2004-12-10', 'Ki. Sumpah Pemuda No. 683, Tarakan 27104, Jambi', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(48, '2024037029', 'Elma Agustina S.Gz', 'maimunah08@example.org', '08674772436', 'Teknik Informatika', 'Teknik Informatika', '2024', 7, 2.14, 'aktif', 'P', 'Parepare', '1998-11-17', 'Kpg. Baabur Royan No. 318, Blitar 88805, Kalsel', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(49, '2024844758', 'Tantri Rahayu', 'palastri.ellis@example.com', '08846878299', 'Teknik Elektro', 'Teknik Elektro', '2024', 5, 2.06, 'cuti', 'P', 'Sukabumi', '2001-01-20', 'Jln. R.E. Martadinata No. 876, Tanjung Pinang 91607, Sulteng', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(50, '2024767814', 'Eluh Agus Rajasa S.IP', 'gada.wijayanti@example.org', '08122474996', 'Teknik Mesin', 'Teknik Mesin', '2024', 7, 3.28, 'aktif', 'L', 'Palu', '2004-04-23', 'Jln. Moch. Toha No. 149, Palu 12171, Pabar', NULL, '2026-03-25 04:24:05', '2026-03-25 04:15:01', '2026-03-25 04:24:05'),
(51, '2301029', 'rafael paulus sitompul', 'rafaelsitompoel@gmail.com', '089509789282', 'Teknik Informatika', 'Teknik Informatika', '2023', 6, 3.60, 'aktif', 'L', 'jakarta', '2004-08-08', 'jalan tarutung no,49', NULL, NULL, '2026-03-25 04:26:00', '2026-03-25 04:26:00'),
(52, '2401029', 'Rizki saragih', 'rizkisaragih@gmail.com', '089509789282', 'Teknik Informatika', 'Teknik Informatika', '2023', 6, 3.90, 'aktif', 'L', 'siantar', '2004-11-17', 'jalan tarutung no,49', NULL, NULL, '2026-03-25 04:35:25', '2026-03-25 04:35:25'),
(53, '30201928', 'pipit Silaban', 'pipitsilaban@gmail.com', '089271280', 'Teknik Elektro', 'Teknik Elektro', '2024', 1, 2.80, 'aktif', 'L', 'medan', '2009-02-18', NULL, NULL, NULL, '2026-03-25 04:37:38', '2026-03-25 04:37:38'),
(54, '50129087', 'siti rahayani', 'sitirahayani@gmail.com', '087829120', 'Hukum', 'Hukum', '2021', 8, 3.70, 'aktif', 'P', 'bandung', '2006-07-27', NULL, NULL, NULL, '2026-03-25 04:44:24', '2026-03-25 04:44:24');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_users_table', 1),
(2, '0001_01_01_000002_create_cache_table', 1),
(3, '0001_01_01_000003_create_jobs_table', 1),
(4, '2024_01_01_000001_create_mahasiswas_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('QTFp2V6UUDiGXmjDCPL6eBckJEwqUu18TttFAajT', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoidEp2TnplR3h0OW9HdDVYZ0ZmVkd0dlRMQXVST0VBQkNBanlYNEdobiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9tYWhhc2lzd2FzIjtzOjU6InJvdXRlIjtzOjQxOiJmaWxhbWVudC5hZG1pbi5yZXNvdXJjZXMubWFoYXNpc3dhcy5pbmRleCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6ImMwMTgxZmZmZDgxMTJiNDU5MDBiOGZjZTNkMmFmNjFlNjZiMWM5ZGZiYjRmNDMzY2NkYzkzZDFmZWI3ZTk0NWIiO3M6ODoiZmlsYW1lbnQiO2E6MDp7fX0=', 1774414053);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `avatar` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `avatar`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin@gmail.com', '2026-03-25 04:15:00', '$2y$12$khvi.lSUFKtT8g4i5Yit7.Q90bMxIRdWZtj21uZ6NyZn3beN6oOh.', 'admin', NULL, NULL, '2026-03-25 04:15:00', '2026-03-25 04:15:00'),
(8, 'rafael sitompul', 'rafaelsitompoel@gmail.com', NULL, '$2y$12$pHCHLktPpB5LXEFOsO38geJyIYAe3ca4NXBs47J0WmJrLGslRxvfe', 'user', NULL, NULL, '2026-03-25 04:41:25', '2026-03-25 04:41:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswas`
--
ALTER TABLE `mahasiswas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mahasiswas_nim_unique` (`nim`),
  ADD UNIQUE KEY `mahasiswas_email_unique` (`email`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mahasiswas`
--
ALTER TABLE `mahasiswas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
