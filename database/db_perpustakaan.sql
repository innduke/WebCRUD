-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_perpustakaan
CREATE DATABASE IF NOT EXISTS `db_perpustakaan` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_perpustakaan`;

-- Dumping structure for table db_perpustakaan.bukus
CREATE TABLE IF NOT EXISTS `bukus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `penulis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun_terbit` year NOT NULL,
  `kategori_id` bigint unsigned NOT NULL,
  `stok` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bukus_kategori_id_foreign` (`kategori_id`),
  CONSTRAINT `bukus_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategoris` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_perpustakaan.bukus: ~8 rows (approximately)
INSERT INTO `bukus` (`id`, `judul`, `penulis`, `tahun_terbit`, `kategori_id`, `stok`, `created_at`, `updated_at`) VALUES
	(1, 'Laskar Pelangi', 'Andrea Hirata', '2005', 1, 10, '2026-02-05 16:37:53', '2026-02-05 16:37:53'),
	(2, 'Bumi', 'Tere Liye', '2014', 1, 5, '2026-02-05 16:37:53', '2026-04-29 15:32:30'),
	(3, 'Matematika XII', 'Kemendikbud', '2018', 2, 10, '2026-02-05 16:37:53', '2026-04-29 15:38:21'),
	(7, 'Seporsi Mie Ayam Sebelum Mati', 'Brian Khrisna', '2025', 1, 10, '2026-04-15 16:10:42', '2026-04-29 15:38:40'),
	(8, 'Sang pemimpi', 'Andrea Hirata', '2006', 6, 3, '2026-04-26 16:35:42', '2026-04-26 16:35:42'),
	(9, 'Perahu kertas', 'Dee Lestari', '2009', 6, 7, '2026-04-26 16:37:53', '2026-04-29 15:39:47'),
	(10, 'Dilan', 'Pidi Baiq', '2014', 6, 10, '2026-04-26 16:38:58', '2026-04-29 16:00:08'),
	(11, 'Garis Waktu', 'Fiersa Bersari', '2016', 6, 5, '2026-04-29 15:37:59', '2026-04-29 15:56:15');

-- Dumping structure for table db_perpustakaan.kategoris
CREATE TABLE IF NOT EXISTS `kategoris` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_perpustakaan.kategoris: ~6 rows (approximately)
INSERT INTO `kategoris` (`id`, `nama_kategori`, `keterangan`, `created_at`, `updated_at`) VALUES
	(1, 'Fiksi', 'Buku cerita fiksi, novel, dan cerpen.', '2026-02-05 16:37:53', '2026-02-05 16:37:53'),
	(2, 'Edukasi', 'Buku pelajaran dan ilmu pengetahuan.', '2026-02-05 16:37:53', '2026-02-05 16:37:53'),
	(3, 'Teknologi', 'Buku tentang komputer dan teknologi.', '2026-02-05 16:37:53', '2026-02-05 16:37:53'),
	(4, 'Komik', 'Buku yang disampaikan melalui ilustrasi.', '2026-04-15 16:25:13', '2026-04-15 16:25:27'),
	(5, 'Drama', 'Buku naskah dan cerita drama.', '2026-04-26 16:31:38', '2026-04-26 16:31:38'),
	(6, 'Novel', 'Buku cerita naratif dan fiksi panjang.', '2026-04-26 16:31:38', '2026-04-26 16:31:38'),
	(7, 'dracin', 'drama cina', '2026-04-29 15:55:16', '2026-04-29 15:55:16');

-- Dumping structure for table db_perpustakaan.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_perpustakaan.migrations: ~5 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2026_02_05_235120_create_users_table', 1),
	(2, '2026_02_05_235124_create_siswas_table', 1),
	(3, '2026_02_05_235127_create_kategoris_table', 1),
	(4, '2026_02_05_235136_create_bukus_table', 1),
	(6, '2026_02_05_235138_create_peminjamans_table', 2),
	(7, '2026_04_13_022524_add_tanggal_jatuh_tempo_and_denda_to_peminjamans_table', 3);

-- Dumping structure for table db_perpustakaan.peminjamans
CREATE TABLE IF NOT EXISTS `peminjamans` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `siswa_id` bigint unsigned NOT NULL,
  `buku_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_jatuh_tempo` date DEFAULT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `status` enum('dipinjam','dikembalikan') COLLATE utf8mb4_unicode_ci NOT NULL,
  `denda` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `peminjamans_siswa_id_foreign` (`siswa_id`),
  KEY `peminjamans_buku_id_foreign` (`buku_id`),
  KEY `peminjamans_user_id_foreign` (`user_id`),
  CONSTRAINT `peminjamans_buku_id_foreign` FOREIGN KEY (`buku_id`) REFERENCES `bukus` (`id`) ON DELETE CASCADE,
  CONSTRAINT `peminjamans_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `siswas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `peminjamans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_perpustakaan.peminjamans: ~8 rows (approximately)
INSERT INTO `peminjamans` (`id`, `siswa_id`, `buku_id`, `user_id`, `tanggal_pinjam`, `tanggal_jatuh_tempo`, `tanggal_kembali`, `status`, `denda`, `created_at`, `updated_at`) VALUES
	(5, 6, 2, 8, '2026-04-05', '2026-04-12', '2026-04-13', 'dikembalikan', -10000, '2026-04-12 18:54:27', '2026-04-12 18:54:36'),
	(6, 1, 2, 8, '2019-02-08', '2020-01-28', '2026-04-13', 'dikembalikan', -22670000, '2026-04-12 18:57:59', '2026-04-12 18:58:06'),
	(7, 7, 7, 8, '2026-04-16', '2027-01-03', '2029-01-10', 'dikembalikan', -7380000, '2026-04-15 16:14:42', '2026-04-15 16:15:09'),
	(9, 6, 7, 9, '2026-04-23', '2026-05-18', '2026-06-10', 'dikembalikan', -230000, '2026-04-23 15:56:55', '2026-04-23 15:57:31'),
	(10, 3, 2, 9, '2026-04-24', '2026-05-04', '2026-05-08', 'dikembalikan', -4000, '2026-04-23 16:23:20', '2026-04-23 16:23:33'),
	(12, 9, 10, 9, '2026-09-16', '2026-09-17', '2028-06-18', 'dikembalikan', -6400000, '2026-04-26 16:41:46', '2026-04-26 16:44:11'),
	(13, 5, 11, 9, '2026-09-20', '2026-09-26', '2026-10-22', 'dikembalikan', -260000, '2026-04-29 15:43:24', '2026-04-29 15:56:15'),
	(14, 10, 10, 9, '2026-04-29', '2026-05-05', '2026-04-30', 'dikembalikan', 0, '2026-04-29 15:59:45', '2026-04-29 16:00:08');

-- Dumping structure for table db_perpustakaan.siswas
CREATE TABLE IF NOT EXISTS `siswas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kelas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jurusan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `siswas_nis_unique` (`nis`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_perpustakaan.siswas: ~6 rows (approximately)
INSERT INTO `siswas` (`id`, `nama`, `nis`, `kelas`, `jurusan`, `created_at`, `updated_at`) VALUES
	(1, 'Budi Santoso', '10001', 'XII', 'Teknik Jaringan dan Komputer', '2026-02-05 16:37:53', '2026-04-23 15:55:35'),
	(3, 'Candra Kirana', '10003', 'XI', 'Teknik Jaringan dan Komputer', '2026-02-05 16:37:53', '2026-04-23 15:55:45'),
	(4, 'Dedi Setiawan', '10004', 'XI', 'Desain Komunikasi Visual', '2026-02-05 16:37:53', '2026-04-23 15:55:20'),
	(5, 'Eka Putri', '10005', 'X', 'Bisnis Digital', '2026-02-05 16:37:53', '2026-04-23 15:55:55'),
	(6, 'Indra Purnama P', '1205', 'XI', 'Pengembangan Perangkat Lunak dan Gim', '2026-04-12 16:01:35', '2026-04-23 15:55:10'),
	(7, 'I Made Galih Atmaja', '1208', 'XI', 'Pengembangan Perangkat Lunak dan Gim', '2026-04-15 16:08:58', '2026-04-23 15:54:32'),
	(8, 'nori ahmad', '1121', 'XII', 'Pengembangan Perangkat Lunak dan Gim', '2026-04-23 17:06:03', '2026-04-23 17:06:03'),
	(9, 'Raa', '3333', 'XI', 'Pengembangan Perangkat Lunak dan Gim', '2026-04-26 16:28:29', '2026-04-26 16:28:29'),
	(10, 'wira', '222', 'XII', 'Pengembangan Perangkat Lunak dan Gim', '2026-04-29 15:57:18', '2026-04-29 15:57:18');

-- Dumping structure for table db_perpustakaan.transactions
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `book_id` bigint unsigned NOT NULL,
  `siswa_id` bigint unsigned NOT NULL,
  `borrow_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `due_date` date NOT NULL,
  `status` enum('borrowed','returned','overdue') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'borrowed',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_perpustakaan.transactions: ~0 rows (approximately)

-- Dumping structure for table db_perpustakaan.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','petugas') COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_perpustakaan.users: ~5 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Administrator', 'admin@gmail.com', NULL, '$2y$12$XQN4GrO/r4KxqyFa4GtnL.71iHiTQHzBddAed8O1kFRk/xq3Nfyeq', 'admin', NULL, '2026-02-05 16:37:53', '2026-02-05 16:37:53'),
	(3, 'Abdii Jaya Narputra', 'rfa26372@gmail.com', NULL, '$2y$12$dHOffLUC8y.DrY0cFeGH7epDdwKu6JmuCTW80cSmKgBRkUL1ZLzTK', 'petugas', NULL, '2026-03-01 17:00:03', '2026-04-23 16:05:52'),
	(6, 'Indra', 'indrakapaltongkang@gmail.com', NULL, '$2y$12$D3hxPR1xoThYdaTjjd0EsetXylMSUVEVskjf/Dwf6KhEtLEMcxI9S', 'petugas', NULL, '2026-03-04 05:13:44', '2026-03-04 05:13:44'),
	(8, 'galih colay', 'colay12312@gmail.com', NULL, '$2y$12$i0RHMj9cODHfSNqeCwuXiuun8YX80NxkVVjHiaKbsJMoxgPjK0Pjy', 'petugas', '2qpMDWW4HXs24gwe9xrdRJnzeOTxnpPfZQsTDZUaoS2n1LL432TbUWAcz9Qg', '2026-04-12 15:56:37', '2026-04-12 15:56:37'),
	(9, 'Kaizee', 'kaizeein@gmail.com', NULL, '$2y$12$MXjkF2Uq5HCBiALKIVwPq.APHLDaKzNPxXuzsE6wgNhh/nYwojYkq', 'petugas', 'nUId3HmZScPAnvcEXhHU8Z7wwwow7Tf2iuAZ6jGeH3sILATDKEijmwkX64VA', '2026-04-23 15:49:00', '2026-04-23 15:49:00');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
