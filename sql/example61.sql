-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 26 Haz 2026, 13:57:27
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `example6`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `colors`
--

INSERT INTO `colors` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Kırmızı', 'kirmizi', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(2, 'Mavi', 'mavi', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(3, 'Yeşil', 'yesil', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(4, 'Siyah', 'siyah', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(5, 'Beyaz', 'beyaz', '2026-06-26 08:59:23', '2026-06-26 08:59:23');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `color_product`
--

CREATE TABLE `color_product` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `color_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `color_product`
--

INSERT INTO `color_product` (`id`, `color_id`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(2, 2, 1, NULL, NULL),
(3, 5, 1, NULL, NULL),
(4, 1, 2, NULL, NULL),
(5, 2, 2, NULL, NULL),
(6, 1, 3, NULL, NULL),
(7, 3, 3, NULL, NULL),
(8, 2, 4, NULL, NULL),
(9, 5, 4, NULL, NULL),
(10, 4, 5, NULL, NULL),
(11, 5, 5, NULL, NULL),
(12, 4, 6, NULL, NULL),
(13, 1, 7, NULL, NULL),
(14, 2, 7, NULL, NULL),
(15, 5, 7, NULL, NULL),
(16, 4, 8, NULL, NULL),
(17, 3, 9, NULL, NULL),
(18, 5, 10, NULL, NULL),
(19, 3, 11, NULL, NULL),
(20, 3, 12, NULL, NULL),
(21, 4, 12, NULL, NULL),
(22, 1, 13, NULL, NULL),
(23, 2, 13, NULL, NULL),
(24, 5, 13, NULL, NULL),
(25, 1, 14, NULL, NULL),
(26, 1, 15, NULL, NULL),
(27, 2, 16, NULL, NULL),
(28, 5, 16, NULL, NULL),
(29, 4, 17, NULL, NULL),
(30, 2, 18, NULL, NULL),
(31, 4, 18, NULL, NULL),
(32, 1, 19, NULL, NULL),
(33, 4, 19, NULL, NULL),
(34, 5, 19, NULL, NULL),
(35, 4, 20, NULL, NULL),
(36, 5, 20, NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `job_batches`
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
-- Tablo için tablo yapısı `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_06_24_054234_create_roles_table', 1),
(5, '2026_06_24_054242_create_role_users_table', 1),
(6, '2026_06_24_063512_create_colors_table', 1),
(7, '2026_06_24_081513_create_products_table', 1),
(8, '2026_06_24_083108_create_color_product_table', 1),
(9, '2026_06_24_120808_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `desc` text NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `products`
--

INSERT INTO `products` (`id`, `name`, `desc`, `thumbnail`, `created_at`, `updated_at`) VALUES
(1, 'iste', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(2, 'exercitationem', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(3, 'aut', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(4, 'soluta', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(5, 'nam', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(6, 'cum', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(7, 'aut', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(8, 'enim', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(9, 'iste', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(10, 'magnam', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(11, 'iure', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(12, 'facere', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(13, 'aut', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(14, 'et', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(15, 'molestiae', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(16, 'rem', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(17, 'autem', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(18, 'quod', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(19, 'ea', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23'),
(20, 'itaque', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.', 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg', '2026-06-26 08:59:23', '2026-06-26 08:59:23');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `role_user`
--

CREATE TABLE `role_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Cindy Weber', 'admin@email.com', NULL, '$2y$12$KpId82yzumGjFE3Lu6pNHOXeb.UxSwv732D7LN7LGCuqmsEvqg/pm', 'jCtShCPkev', '2026-06-26 08:59:23', '2026-06-26 08:59:23');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Tablo için indeksler `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Tablo için indeksler `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `color_product`
--
ALTER TABLE `color_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `color_product_color_id_foreign` (`color_id`),
  ADD KEY `color_product_product_id_foreign` (`product_id`);

--
-- Tablo için indeksler `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Tablo için indeksler `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Tablo için indeksler `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Tablo için indeksler `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Tablo için indeksler `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `role_user`
--
ALTER TABLE `role_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_user_role_id_foreign` (`role_id`),
  ADD KEY `role_user_user_id_foreign` (`user_id`);

--
-- Tablo için indeksler `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Tablo için indeksler `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Tablo için AUTO_INCREMENT değeri `color_product`
--
ALTER TABLE `color_product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- Tablo için AUTO_INCREMENT değeri `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Tablo için AUTO_INCREMENT değeri `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `color_product`
--
ALTER TABLE `color_product`
  ADD CONSTRAINT `color_product_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `color_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
