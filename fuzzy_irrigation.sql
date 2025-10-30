-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 30, 2025 at 10:57 PM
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
-- Database: `fuzzy_irrigation`
--

-- --------------------------------------------------------

--
-- Table structure for table `calculation_insights`
--

CREATE TABLE `calculation_insights` (
  `id` int(11) NOT NULL,
  `insight_type` varchar(50) NOT NULL COMMENT 'Jenis insight (weather_analysis, humidity_trend, dll)',
  `insight_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Data insight dalam format JSON' CHECK (json_valid(`insight_data`)),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Tabel untuk menyimpan hasil analisis dan insights';

-- --------------------------------------------------------

--
-- Table structure for table `fuzzy_calculations`
--

CREATE TABLE `fuzzy_calculations` (
  `id` int(11) NOT NULL,
  `timestamp` datetime DEFAULT current_timestamp(),
  `kelembaban_input` decimal(5,2) NOT NULL COMMENT 'Input kelembaban tanah (%)',
  `cuaca_input` varchar(50) NOT NULL COMMENT 'Kondisi cuaca (Cerah, Berawan, Hujan Ringan, Hujan Lebat)',
  `durasi_output` decimal(5,2) NOT NULL COMMENT 'Output durasi irigasi (menit)',
  `volume_air` decimal(8,2) NOT NULL DEFAULT 0.00 COMMENT 'Volume air yang diprediksi (liter)',
  `tingkat_kebutuhan` varchar(20) NOT NULL COMMENT 'Tingkat kebutuhan air (Rendah, Sedang, Tinggi)',
  `kelembaban_tanah` decimal(5,2) DEFAULT NULL COMMENT 'Kelembaban tanah hasil sensor (%)',
  `suhu` decimal(4,1) DEFAULT NULL COMMENT 'Suhu lingkungan (?C)',
  `kelembaban_udara` decimal(5,2) DEFAULT NULL COMMENT 'Kelembaban udara (%)',
  `curah_hujan` decimal(5,2) DEFAULT NULL COMMENT 'Curah hujan (mm)',
  `status_pompa` varchar(20) DEFAULT NULL COMMENT 'Status pompa (Aktif/Tidak Aktif)',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Tabel untuk menyimpan hasil perhitungan fuzzy logic irigasi';

--
-- Dumping data for table `fuzzy_calculations`
--

INSERT INTO `fuzzy_calculations` (`id`, `timestamp`, `kelembaban_input`, `cuaca_input`, `durasi_output`, `volume_air`, `tingkat_kebutuhan`, `kelembaban_tanah`, `suhu`, `kelembaban_udara`, `curah_hujan`, `status_pompa`, `created_at`) VALUES
(1, '2025-10-06 21:31:10', 25.00, 'Cerah', 40.00, 4.00, 'Tinggi', 25.00, 32.0, 45.00, 0.00, 'Aktif', '2025-10-06 21:31:10'),
(2, '2025-10-06 21:31:10', 45.00, 'Berawan', 25.00, 2.50, 'Sedang', 45.00, 28.0, 60.00, 2.00, 'Aktif', '2025-10-06 21:31:10'),
(3, '2025-10-06 21:31:10', 65.00, 'Hujan Ringan', 10.00, 1.00, 'Rendah', 65.00, 25.0, 80.00, 15.00, 'Tidak Aktif', '2025-10-06 21:31:10'),
(4, '2025-10-31 03:55:28', 23.00, 'Cerah', 43.50, 4.35, 'Tinggi', 23.00, NULL, NULL, NULL, 'Aktif', '2025-10-31 03:55:28'),
(5, '2025-10-31 03:57:20', 30.00, 'Cerah', 40.00, 4.00, 'Tinggi', 30.00, NULL, NULL, NULL, 'Aktif', '2025-10-31 03:57:20'),
(6, '2025-10-31 04:13:05', 23.00, 'Cerah', 43.50, 4.35, 'Tinggi', 23.00, NULL, NULL, NULL, 'Aktif', '2025-10-31 04:13:05'),
(7, '2025-10-31 04:13:27', 90.00, 'Hujan Lebat', 0.00, 0.00, 'Rendah', 90.00, NULL, NULL, NULL, 'Tidak Aktif', '2025-10-31 04:13:27'),
(8, '2025-10-31 04:14:31', 20.00, 'Cerah', 45.00, 4.50, 'Tinggi', 20.00, NULL, NULL, NULL, 'Aktif', '2025-10-31 04:14:31'),
(9, '2025-10-31 04:16:47', 1.00, 'Cerah', 45.00, 4.50, 'Tinggi', 1.00, NULL, NULL, NULL, 'Aktif', '2025-10-31 04:16:47'),
(10, '2025-10-31 04:35:30', 23.00, 'Cerah', 43.50, 4.35, 'Tinggi', 23.00, NULL, NULL, NULL, 'Aktif', '2025-10-31 04:35:30'),
(11, '2025-10-31 04:56:45', 100.00, 'Cerah', 15.00, 1.50, 'Rendah', 100.00, NULL, NULL, NULL, 'Aktif', '2025-10-31 04:56:45');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL COMMENT 'Username unik untuk login',
  `email` varchar(100) NOT NULL COMMENT 'Email pengguna',
  `password_hash` varchar(255) NOT NULL COMMENT 'Hash password menggunakan bcrypt',
  `full_name` varchar(100) NOT NULL COMMENT 'Nama lengkap pengguna',
  `role` enum('admin','user') DEFAULT 'user' COMMENT 'Role pengguna (admin/user)',
  `is_active` tinyint(1) DEFAULT 1 COMMENT 'Status aktif pengguna',
  `last_login` datetime DEFAULT NULL COMMENT 'Waktu login terakhir',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Tabel untuk menyimpan data pengguna dan authentication';

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `full_name`, `role`, `is_active`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@fuzzyirrigation.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj3bp.93iHSS', 'Administrator', 'admin', 1, NULL, '2025-10-08 16:37:56', '2025-10-08 16:37:56'),
(2, 'user1', 'user1@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj3bp.93iHSS', 'Pengguna Demo', 'user', 1, NULL, '2025-10-08 16:37:56', '2025-10-08 16:37:56'),
(3, 'user', 'Muhkhadafi2309@gmail.com', '$2b$12$jNrHYO92nnG2f3dZ05qeee8F88EUxhPScVIMzQB8Fvi8Q0RVPWxf6', 'khadafi', 'user', 1, '2025-10-08 16:43:48', '2025-10-08 16:43:41', '2025-10-08 16:43:48');

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `session_token` varchar(255) NOT NULL COMMENT 'Token session unik',
  `ip_address` varchar(45) DEFAULT NULL COMMENT 'IP address pengguna',
  `user_agent` text DEFAULT NULL COMMENT 'User agent browser',
  `expires_at` datetime NOT NULL COMMENT 'Waktu kadaluarsa session',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Tabel untuk manajemen session pengguna';

--
-- Dumping data for table `user_sessions`
--

INSERT INTO `user_sessions` (`id`, `user_id`, `session_token`, `ip_address`, `user_agent`, `expires_at`, `created_at`) VALUES
(1, 3, 'Wnv5CJ9Z-1i_NLIznjtL_dSQIn8KVnhxqfys2bnv3cE', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-10-09 16:43:48', '2025-10-08 16:43:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `calculation_insights`
--
ALTER TABLE `calculation_insights`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_insight_type` (`insight_type`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `fuzzy_calculations`
--
ALTER TABLE `fuzzy_calculations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cuaca` (`cuaca_input`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_tingkat_kebutuhan` (`tingkat_kebutuhan`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_token` (`session_token`),
  ADD KEY `idx_session_token` (`session_token`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_expires_at` (`expires_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `calculation_insights`
--
ALTER TABLE `calculation_insights`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fuzzy_calculations`
--
ALTER TABLE `fuzzy_calculations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
