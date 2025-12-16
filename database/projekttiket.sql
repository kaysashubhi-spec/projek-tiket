-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2025 at 05:48 PM
-- Server version: 8.0.30
-- PHP Version: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `projekttiket`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Music', '2025-12-15 20:02:29', '2025-12-15 20:02:29'),
(2, 'Education', '2025-12-15 20:20:47', '2025-12-15 20:53:01'),
(4, 'Sports', '2025-12-16 06:50:47', '2025-12-16 06:50:47');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` datetime NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `category_id`, `title`, `description`, `location`, `date`, `price`, `image_url`, `created_at`, `updated_at`) VALUES
(1, 1, 'Konser Sheila On 7', 'Konser musik terbesar tahun ini', 'Jakarta', '2025-12-20 19:00:00', '250000.00', 'https://example.com/konser.jpg', '2025-12-15 20:22:52', '2025-12-15 20:22:52'),
(2, 2, 'Rakit AI Bersama', 'Mempelajari dasar IoT', 'Semarang', '2025-12-19 07:00:00', '200000.00', 'https://example.com/olahraga.jpg', '2025-12-15 21:35:10', '2025-12-16 07:27:20'),
(4, 1, 'Papandayan Jazz Festival', 'Festival jazz tahunan', 'Bandung', '2025-10-07 18:00:00', '250000.00', 'https://example.com/jazzfest.jpg', '2025-12-16 06:40:37', '2025-12-16 07:47:07'),
(5, 4, 'Stop Rebahan Mulu', 'Aktivitas fisik', 'Bandung', '2025-10-07 08:00:00', '120000.00', 'https://example.com/sports.jpg', '2025-12-16 08:13:27', '2025-12-16 08:13:27');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_16_013649_create_personal_access_tokens_table', 1),
(5, '2025_12_16_013926_create_categories_table', 1),
(6, '2025_12_16_014028_create_events_table', 1),
(7, '2025_12_16_014146_create_transactions_table', 1),
(8, '2025_12_16_120732_add_last_login_at_to_users_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 3, 'api', '76cac10dbd3af2b5bb0da9bad573053b21cae29ea4049ad7ab1ee3c2056f4cfb', '[\"*\"]', NULL, NULL, '2025-12-15 19:03:13', '2025-12-15 19:03:13'),
(3, 'App\\Models\\User', 3, 'api', '9af82bc26e4929c6ddb55e01609337b4058e3af3efb10a59d6a82d0bce8c4081', '[\"*\"]', NULL, NULL, '2025-12-15 19:33:41', '2025-12-15 19:33:41'),
(4, 'App\\Models\\User', 3, 'api', '9d236742f53fdf9c7f6a8a447ff2611b65e430e74e191699b0046be91a8d263b', '[\"*\"]', '2025-12-15 21:33:23', NULL, '2025-12-15 20:19:46', '2025-12-15 21:33:23'),
(5, 'App\\Models\\User', 4, 'api', '7bdb8fef78005e35e78f633b212d8e377efcdea3f439e5171df2df50c5549b1d', '[\"*\"]', NULL, NULL, '2025-12-15 21:32:53', '2025-12-15 21:32:53'),
(7, 'App\\Models\\User', 5, 'api', 'ad61d198ab4644cf9ecdb1d1d7bb6f9649cb9546ed53a07dce48ed0cc18b231d', '[\"*\"]', '2025-12-15 21:55:01', NULL, '2025-12-15 21:49:39', '2025-12-15 21:55:01'),
(11, 'App\\Models\\User', 7, 'api', '6a7c1b68d99dbe38a99e7a49d29668c7bd0f819bf180ef5227504abf5fc8b1cd', '[\"*\"]', NULL, NULL, '2025-12-16 05:19:05', '2025-12-16 05:19:05'),
(14, 'App\\Models\\User', 9, 'api', '335fa2498a6d79af4cad542207cb5f8e8133cf37c7a88321eeeb13ae96707b7d', '[\"*\"]', NULL, NULL, '2025-12-16 08:27:32', '2025-12-16 08:27:32');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','success') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `transaction_date` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `event_id`, `quantity`, `total_price`, `status`, `transaction_date`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 2, '500000.00', 'pending', '2025-12-16 03:29:47', '2025-12-15 20:29:47', '2025-12-15 20:29:47'),
(2, 5, 2, 4, '480000.00', 'pending', '2025-12-16 04:51:45', '2025-12-15 21:51:45', '2025-12-15 21:51:45'),
(3, 5, 2, 4, '480000.00', 'pending', '2025-12-16 04:55:01', '2025-12-15 21:55:01', '2025-12-15 21:55:01'),
(4, 4, 2, 3, '360000.00', 'success', '2025-12-16 11:58:22', '2025-12-16 04:58:22', '2025-12-16 05:01:46'),
(5, 8, 1, 2, '500000.00', 'pending', '2025-12-16 13:17:52', '2025-12-16 06:17:52', '2025-12-16 06:17:52'),
(6, 8, 1, 5, '1250000.00', 'pending', '2025-12-16 13:20:35', '2025-12-16 06:20:35', '2025-12-16 06:20:35');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`, `last_login_at`) VALUES
(1, 'User Test', 'user@test.com', NULL, '$2y$12$NEJJpoJj1VuJtFvIYm7uL.Xqmvuz0dtUYn6e8Gb3UsTbP78rpe3JC', 'user', NULL, '2025-12-15 18:59:27', '2025-12-15 18:59:27', NULL),
(2, 'Kila', 'kylaa@test.com', NULL, '$2y$12$25KQLAnfKIWBkaiuZLJ5AusPg2noST9x6ivLwgfzzS5dMllW7Y1KS', 'user', NULL, '2025-12-15 19:01:39', '2025-12-15 19:01:39', NULL),
(3, 'Kila', 'kilasy@test.com', NULL, '$2y$12$xkZXXnvMnJj6YDzxNlp.n.mEpxlEyca2aHm4U8PR7M6AqO4LSzIBO', 'user', NULL, '2025-12-15 19:03:13', '2025-12-15 19:03:13', NULL),
(4, 'Admin', 'admin@example.com', NULL, '$2y$12$yi3cv8svSkKAdUe3uoSj6eq8p5jWfXuhk8Yxg2RcsUNUZixEeKUiu', 'admin', NULL, '2025-12-15 21:32:15', '2025-12-16 06:39:30', '2025-12-16 06:39:30'),
(5, 'Nadia', 'nanad@test.com', NULL, '$2y$12$/DIjGmZMAMbeXKMU24ImseDedWhdK0cVW9COyoVv48568vXmjbZmq', 'user', NULL, '2025-12-15 21:49:39', '2025-12-15 21:49:39', NULL),
(6, 'Farah', 'farah@test.com', NULL, '$2y$12$SJLe9eCIIq.debXib4b.Cu1qojFp3W9kcM9mVuusa//NExFMnvuTO', 'user', NULL, '2025-12-16 04:48:36', '2025-12-16 04:48:36', NULL),
(7, 'Fixed', 'fixed@example.com', NULL, '$2y$12$s9AS2VZhnD0dputWBlX99O8sPkey1IrhYOKCh5Wpo/nglY7ChaqZu', 'user', NULL, '2025-12-16 05:19:04', '2025-12-16 05:19:04', NULL),
(8, 'Fixed', 'udahini@mail.com', NULL, '$2y$12$CWcW.NyMfOiS03enifP5UevaSZ3j.Rvux8RluRMyNpIv/TKzHaH3W', 'user', NULL, '2025-12-16 05:19:43', '2025-12-16 05:19:43', NULL),
(9, 'Kayys', 'kaaay@mail.com', NULL, '$2y$12$MXA78zalj.bVKsABlZeaQ.Uzj/UanQ3tSX4/JMPvIDvQd6zFEIjgy', 'user', NULL, '2025-12-16 08:27:32', '2025-12-16 08:27:32', NULL);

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `events_category_id_foreign` (`category_id`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_user_id_foreign` (`user_id`),
  ADD KEY `transactions_event_id_foreign` (`event_id`);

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
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
