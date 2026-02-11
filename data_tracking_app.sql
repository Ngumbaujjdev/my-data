-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Feb 11, 2026 at 08:59 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `data_tracking_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint UNSIGNED NOT NULL,
  `log_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint UNSIGNED DEFAULT NULL,
  `causer_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `causer_id` bigint UNSIGNED DEFAULT NULL,
  `properties` json DEFAULT NULL,
  `batch_uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `log_name`, `description`, `subject_type`, `event`, `subject_id`, `causer_type`, `causer_id`, `properties`, `batch_uuid`, `created_at`, `updated_at`) VALUES
(1, 'system', 'Created user successfully.', 'App\\Models\\User', 'created', 1, NULL, NULL, '{\"attributes\": {\"id\": 1, \"name\": \"Joshua\", \"email\": \"joshujohn03@gmail.com\", \"password\": \"$2y$12$PZYtezCiSJCE5tvQbhjIqOwB6jW2AS8k37RyHOi1K5D.vDwxk4tAW\", \"created_at\": \"2025-09-17T09:24:27.000000Z\", \"deleted_at\": null, \"updated_at\": \"2025-09-17T09:24:27.000000Z\", \"remember_token\": null, \"email_verified_at\": null, \"welcome_valid_until\": null}}', NULL, '2025-09-17 09:24:27', '2025-09-17 09:24:27'),
(2, 'system', 'Updated user successfully.', 'App\\Models\\User', 'updated', 1, 'App\\Models\\User', 1, '{\"old\": {\"remember_token\": null}, \"attributes\": {\"remember_token\": \"FgmI1TteLNJer1HPfH0BmiTcbR8UleVtx2KYuXoq0os17B3juG3gKdl5gLB9\"}}', NULL, '2025-09-19 13:56:29', '2025-09-19 13:56:29');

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
-- Table structure for table `configs`
--

CREATE TABLE `configs` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `configs`
--

INSERT INTO `configs` (`id`, `name`, `value`, `description`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'welcome_notification_validity_in_seconds', '10800', 'The validity of the link to set initial password in seconds', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_widgets`
--

CREATE TABLE `dashboard_widgets` (
  `id` bigint UNSIGNED NOT NULL,
  `title` json NOT NULL,
  `description` json DEFAULT NULL,
  `columns` int NOT NULL,
  `public` tinyint(1) NOT NULL DEFAULT '0',
  `order_column` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dashboard_widget_indicator`
--

CREATE TABLE `dashboard_widget_indicator` (
  `id` bigint UNSIGNED NOT NULL,
  `dashboard_widget_id` bigint UNSIGNED NOT NULL,
  `indicator_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint UNSIGNED NOT NULL,
  `region_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `region_id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Aderbissinat', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(2, 1, 'Arlit', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(3, 1, 'Bilma', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(4, 1, 'Iférouane', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(5, 1, 'Ingall', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(6, 1, 'Tchirozérine', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(7, 2, 'Bosso', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(8, 2, 'Diffa', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(9, 2, 'Goudoumaria', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(10, 2, 'Maïné-Soroa', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(11, 2, 'N’Gourti', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(12, 2, 'N’Guigmi', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(13, 3, 'Boboye', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(14, 3, 'Dioundiou', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(15, 3, 'Dogondoutchi', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(16, 3, 'Dosso', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(17, 3, 'Falmey', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(18, 3, 'Gaya', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(19, 3, 'Loga', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(20, 3, 'Tibiri', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(21, 4, 'Aguié', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(22, 4, 'Bermo', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(23, 4, 'Dakoro', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(24, 4, 'Gazaoua', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(25, 4, 'Guidan-Roumdji', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(26, 4, 'Madarounfa', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(27, 4, 'Mayahi', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(28, 4, 'Tessaoua', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(29, 4, 'Maradi City', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(30, 5, 'Abalak', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(31, 5, 'Bagaroua', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(32, 5, 'Birni-N\'Konni', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(33, 5, 'Bouza', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(34, 5, 'Illéla', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(35, 5, 'Kéita', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(36, 5, 'Madaoua', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(37, 5, 'Malbaza', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(38, 5, 'Tahoua', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(39, 5, 'Tahoua City', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(40, 5, 'Tassara', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(41, 5, 'Tchintabaraden', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(42, 5, 'Tillia', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(43, 6, 'Abala', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(44, 6, 'Ayérou', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(45, 6, 'Balléyara', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(46, 6, 'Banibangou', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(47, 6, 'Bankilaré', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(48, 6, 'Filingué', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(49, 6, 'Gothèye', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(50, 6, 'Kollo', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(51, 6, 'Ouallam', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(52, 6, 'Say', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(53, 6, 'Téra', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(54, 6, 'Tillabéri', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(55, 6, 'Torodi', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(56, 7, 'Belbédji', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(57, 7, 'Damagaram Takaya', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(58, 7, 'Dungass', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(59, 7, 'Gouré', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(60, 7, 'Kantché', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(61, 7, 'Magaria', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(62, 7, 'Matameye', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(63, 7, 'Mirriah', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(64, 7, 'Takeita', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(65, 7, 'Tanout', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(66, 7, 'Tesker', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(67, 7, 'Zinder City', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `facilities`
--

CREATE TABLE `facilities` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `facility_type_id` bigint UNSIGNED NOT NULL,
  `region_id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `municipality_id` bigint UNSIGNED NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facility_comments`
--

CREATE TABLE `facility_comments` (
  `id` bigint UNSIGNED NOT NULL,
  `facility_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `title` json NOT NULL,
  `content` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facility_indicator_values`
--

CREATE TABLE `facility_indicator_values` (
  `id` bigint UNSIGNED NOT NULL,
  `facility_id` bigint UNSIGNED NOT NULL,
  `indicator_id` bigint UNSIGNED NOT NULL,
  `value` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facility_photos`
--

CREATE TABLE `facility_photos` (
  `id` bigint UNSIGNED NOT NULL,
  `facility_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` bigint UNSIGNED NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `order_column` int UNSIGNED NOT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facility_types`
--

CREATE TABLE `facility_types` (
  `id` bigint UNSIGNED NOT NULL,
  `name` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `facility_type_indicator_category`
--

CREATE TABLE `facility_type_indicator_category` (
  `facility_type_id` bigint UNSIGNED NOT NULL,
  `indicator_category_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_import_rows`
--

CREATE TABLE `failed_import_rows` (
  `id` bigint UNSIGNED NOT NULL,
  `data` json NOT NULL,
  `import_id` bigint UNSIGNED NOT NULL,
  `validation_error` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `general_settings`
--

CREATE TABLE `general_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `site_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_description` text COLLATE utf8mb4_unicode_ci,
  `site_logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_favicon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme_color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `support_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `support_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_analytics_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `posthog_html_snippet` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_keywords` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_metadata` json DEFAULT NULL,
  `email_settings` json DEFAULT NULL,
  `email_from_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_from_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `social_network` json DEFAULT NULL,
  `more_configs` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `site_name`, `site_description`, `site_logo`, `site_favicon`, `theme_color`, `support_email`, `support_phone`, `google_analytics_id`, `posthog_html_snippet`, `seo_title`, `seo_keywords`, `seo_metadata`, `email_settings`, `email_from_address`, `email_from_name`, `social_network`, `more_configs`, `created_at`, `updated_at`) VALUES
(1, 'APHRC SEKURA', 'Lorem ipsum dolor sit amet consectetur adipiscing elit senectus volutpat praesent, accumsan rhoncus porttitor iaculis venenatis tortor etiam nunc facilisis nullam mattis, ornare laoreet pharetra sapien potenti metus integer hac condimentum. Porttitor metus mattis ridiculus senectus eu class nec nisl quis diam tellus rhoncus dignissim, purus nam euismod iaculis suscipit lacus litora curae tristique fusce phasellus. Dui justo aenean convallis sed magnis non mattis primis lobortis integer eleifend per augue, senectus euismod imperdiet praesent posuere scelerisque bibendum tempor phasellus litora arcu.\n', 'assets/site_logo.png', NULL, '#d91919', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '{\"smtp_host\": null, \"smtp_port\": null, \"smtp_timeout\": null, \"smtp_password\": null, \"smtp_username\": null, \"amazon_ses_key\": null, \"mailgun_domain\": null, \"mailgun_secret\": null, \"postmark_token\": null, \"smtp_encryption\": null, \"mailgun_endpoint\": null, \"amazon_ses_region\": null, \"amazon_ses_secret\": null, \"default_email_provider\": \"smtp\"}', NULL, NULL, NULL, '{\"widgets\": \"10\", \"about_organization\": \"Lorem ipsum dolor sit amet consectetur adipiscing elit senectus volutpat praesent, accumsan rhoncus porttitor iaculis venenatis tortor etiam nunc facilisis nullam mattis, ornare laoreet pharetra sapien potenti metus integer hac condimentum. Porttitor metus mattis ridiculus senectus eu class nec nisl quis diam tellus rhoncus dignissim, purus nam euismod iaculis suscipit lacus litora curae tristique fusce phasellus. Dui justo aenean convallis sed magnis non mattis primis lobortis integer eleifend per augue, senectus euismod imperdiet praesent posuere scelerisque bibendum tempor phasellus litora arcu.\\n\\nPharetra conubia mauris ut venenatis libero sapien pellentesque quis duis eleifend, felis laoreet posuere interdum mi ridiculus congue porta dui, turpis nulla morbi rutrum augue integer montes cursus nec. Habitasse dapibus natoque vulputate odio aenean phasellus tristique diam tortor augue, nascetur sapien dictum viverra netus aliquam parturient blandit dui molestie, tincidunt massa facilisi congue vestibulum tellus facilisis cras id. Nullam nec litora cubilia mattis potenti dapibus a rutrum risus ridiculus facilisi, quisque habitasse nibh duis nostra maecenas purus gravida at ad.\"}', '2025-09-20 07:29:08', '2025-09-20 07:34:50');

-- --------------------------------------------------------

--
-- Table structure for table `imports`
--

CREATE TABLE `imports` (
  `id` bigint UNSIGNED NOT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `importer` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `processed_rows` int UNSIGNED NOT NULL DEFAULT '0',
  `total_rows` int UNSIGNED NOT NULL,
  `successful_rows` int UNSIGNED NOT NULL DEFAULT '0',
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `indicators`
--

CREATE TABLE `indicators` (
  `id` bigint UNSIGNED NOT NULL,
  `facility_type_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `name` json NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mandatory` tinyint(1) NOT NULL DEFAULT '1',
  `featured` tinyint(1) NOT NULL DEFAULT '0',
  `public` tinyint(1) NOT NULL DEFAULT '1',
  `filter_by` tinyint(1) NOT NULL DEFAULT '0',
  `order_column` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `indicator_categories`
--

CREATE TABLE `indicator_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` json NOT NULL,
  `description` json DEFAULT NULL,
  `order_column` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `indicator_options`
--

CREATE TABLE `indicator_options` (
  `id` bigint UNSIGNED NOT NULL,
  `indicator_id` bigint UNSIGNED NOT NULL,
  `name` json NOT NULL,
  `description` json DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `min_value` decimal(10,2) DEFAULT NULL,
  `max_value` decimal(10,2) DEFAULT NULL,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_column` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `language_lines`
--

CREATE TABLE `language_lines` (
  `id` bigint UNSIGNED NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` json NOT NULL,
  `metadata` json DEFAULT NULL,
  `namespace` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '*',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `language_lines`
--

INSERT INTO `language_lines` (`id`, `group`, `key`, `text`, `metadata`, `namespace`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '*', 'The welcome link does not have a valid signature.', '{\"en\": \"The welcome link does not have a valid signature.\", \"fr\": \"Le lien de bienvenue n\'a pas de signature valide.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(2, '*', 'Could not find a user.', '{\"en\": \"Could not find a user.\", \"fr\": \"N\'a pas pu trouver un utilisateur.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(3, '*', 'The welcome link has already been used.', '{\"en\": \"The welcome link has already been used.\", \"fr\": \"Le lien de bienvenue a déjà été utilisé.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(4, '*', 'The welcome link has expired.', '{\"en\": \"The welcome link has expired.\", \"fr\": \"Le lien de bienvenue a expiré.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(5, '*', 'filament-panels::pages/auth/welcome.form.password.label', '{\"en\": \"Password\", \"fr\": \"Mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(6, '*', 'filament-panels::pages/auth/welcome.form.password_confirmation.label', '{\"en\": \"Confirm Password\", \"fr\": \"Confirmez le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(7, '*', 'filament-panels::pages/auth/welcome.actions.cancel.label', '{\"en\": \"Cancel\", \"fr\": \"Annuler\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(8, '*', 'filament-panels::pages/auth/welcome.form.actions.save.label', '{\"en\": \"Save\", \"fr\": \"Sauvegarder\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(9, '*', 'filament-panels::pages/auth/welcome.title', '{\"en\": \"Set Password\", \"fr\": \"Définir le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(10, '*', 'filament-panels::pages/auth/welcome.heading', '{\"en\": \"Set Password\", \"fr\": \"Définir le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(11, '*', 'filament-panels::pages/auth/welcome.notifications.saved.title', '{\"en\": \"Password has been set successfully\", \"fr\": \"Le mot de passe a été défini avec succès\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(12, '*', 'filament-panels::resources.user.navigation.label', '{\"en\": \"Users\", \"fr\": \"Utilisateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(13, '*', 'filament-panels::resources.user.label', '{\"en\": \"User\", \"fr\": \"Utilisateur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(14, '*', 'filament-panels::resources.user.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(15, '*', 'Edit', '{\"en\": \"Edit\", \"fr\": \"Modifier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(16, '*', 'filament-actions::group.trigger.label', '{\"en\": \"Actions\", \"fr\": \"Actes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(17, '*', 'filament-actions::export.modal.actions.export.label', '{\"en\": \"Export\", \"fr\": \"Exporter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(18, '*', 'filament-actions::export.modal.form.columns.label', '{\"en\": \"Columns\", \"fr\": \"Colonnes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(19, '*', 'filament-actions::export.notifications.max_rows.title', '{\"en\": \"Export is too large\", \"fr\": \"L\'exportation est trop grande\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(20, '*', 'filament-actions::export.notifications.started.title', '{\"en\": \"Export started\", \"fr\": \"L\'exportation a commencé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(21, '*', 'filament-actions::import.modal.actions.import.label', '{\"en\": \"Import\", \"fr\": \"Importer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(22, '*', 'filament-actions::import.modal.form.file.label', '{\"en\": \"File\", \"fr\": \"Déposer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(23, '*', 'filament-actions::import.modal.form.file.placeholder', '{\"en\": \"Upload a CSV file\", \"fr\": \"Télécharger un fichier CSV\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(24, '*', 'filament-actions::import.modal.form.columns.label', '{\"en\": \"Columns\", \"fr\": \"Colonnes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(25, '*', 'filament-actions::import.notifications.max_rows.title', '{\"en\": \"Uploaded CSV file is too large\", \"fr\": \"Le fichier CSV téléchargé est trop grand\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(26, '*', 'filament-actions::import.modal.actions.download_example.label', '{\"en\": \"Download example CSV file\", \"fr\": \"Télécharger l\'exemple du fichier CSV\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(27, '*', 'filament-actions::import.notifications.started.title', '{\"en\": \"Import started\", \"fr\": \"L\'importation a commencé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(28, '*', 'filament-actions::modal.actions.submit.label', '{\"en\": \"Submit\", \"fr\": \"Soumettre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(29, '*', 'filament-actions::modal.actions.cancel.label', '{\"en\": \"Cancel\", \"fr\": \"Annuler\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(30, '*', 'filament-actions::replicate.single.label', '{\"en\": \"Replicate\", \"fr\": \"Reproduire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(31, '*', 'filament-actions::replicate.single.modal.actions.replicate.label', '{\"en\": \"Replicate\", \"fr\": \"Reproduire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(32, '*', 'filament-actions::replicate.single.notifications.replicated.title', '{\"en\": \"Replicated\", \"fr\": \"Reproduit\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(33, '*', 'filament-actions::modal.confirmation', '{\"en\": \"Are you sure you would like to do this?\", \"fr\": \"Êtes-vous sûr que vous aimeriez faire cela?\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(34, '*', 'filament-actions::modal.actions.confirm.label', '{\"en\": \"Confirm\", \"fr\": \"Confirmer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(35, '*', 'filament-actions::create.single.modal.actions.create.label', '{\"en\": \"Create\", \"fr\": \"Créer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(36, '*', 'filament-actions::create.single.modal.actions.create_another.label', '{\"en\": \"Create & create another\", \"fr\": \"Créez et créez un autre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(37, '*', 'filament-actions::create.single.notifications.created.title', '{\"en\": \"Created\", \"fr\": \"Créé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(38, '*', 'filament-actions::delete.single.label', '{\"en\": \"Delete\", \"fr\": \"Supprimer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(39, '*', 'filament-actions::delete.single.modal.actions.delete.label', '{\"en\": \"Delete\", \"fr\": \"Supprimer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(40, '*', 'filament-actions::delete.single.notifications.deleted.title', '{\"en\": \"Deleted\", \"fr\": \"Supprimé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(41, '*', 'filament-actions::edit.single.label', '{\"en\": \"Edit\", \"fr\": \"Modifier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(42, '*', 'filament-actions::edit.single.modal.actions.save.label', '{\"en\": \"Save changes\", \"fr\": \"Enregistrer les modifications\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(43, '*', 'filament-actions::edit.single.notifications.saved.title', '{\"en\": \"Saved\", \"fr\": \"Sauvé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(44, '*', 'filament-actions::export.notifications.completed.title', '{\"en\": \"Export completed\", \"fr\": \"Exportation terminée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(45, '*', 'filament-actions::force-delete.single.label', '{\"en\": \"Force delete\", \"fr\": \"Forcer la suppression\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(46, '*', 'filament-actions::force-delete.single.modal.actions.delete.label', '{\"en\": \"Delete\", \"fr\": \"Supprimer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(47, '*', 'filament-actions::import.failure_csv.error_header', '{\"en\": \"error\", \"fr\": \"erreur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(48, '*', 'filament-actions::import.failure_csv.system_error', '{\"en\": \"System error, please contact support.\", \"fr\": \"Erreur du système, veuillez contacter l\'assistance.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(49, '*', 'filament-actions::import.modal.form.columns.placeholder', '{\"en\": \"Select a column\", \"fr\": \"Sélectionnez une colonne\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(50, '*', 'filament-actions::import.failure_csv.column_mapping_required_for_new_record', '{\"en\": \"The :attribute column was not mapped to a column in the file, but it is required for creating new records.\", \"fr\": \"La colonne: Attribut n\'a pas été mappée à une colonne dans le fichier, mais elle est nécessaire pour créer de nouveaux enregistrements.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(51, '*', 'filament-actions::import.notifications.completed.title', '{\"en\": \"Import completed\", \"fr\": \"Importation terminée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(52, '*', 'filament-actions::restore.single.label', '{\"en\": \"Restore\", \"fr\": \"Restaurer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(53, '*', 'filament-actions::restore.single.modal.actions.restore.label', '{\"en\": \"Restore\", \"fr\": \"Restaurer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(54, '*', 'filament-actions::restore.single.notifications.restored.title', '{\"en\": \"Restored\", \"fr\": \"Restauré\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(55, '*', 'filament-actions::view.single.label', '{\"en\": \"View\", \"fr\": \"Voir\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(56, '*', 'filament-actions::view.single.modal.actions.close.label', '{\"en\": \"Close\", \"fr\": \"Fermer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(57, '*', 'Custom Page Title', '{\"en\": \"Custom Page Title\", \"fr\": \"Titre de la page personnalisée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(58, '*', 'Custom Navigation Label', '{\"en\": \"Custom Navigation Label\", \"fr\": \"Étiquette de navigation personnalisée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(59, '*', 'Custom Page Heading', '{\"en\": \"Custom Page Heading\", \"fr\": \"En-tête de page personnalisée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(60, '*', 'Custom Page Subheading', '{\"en\": \"Custom Page Subheading\", \"fr\": \"Sous-direction de page personnalisée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(61, '*', 'navigation.settings', '{\"en\": \"Settings\", \"fr\": \"Paramètres\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(62, '*', 'filament-panels::pages/dashboard.title', '{\"en\": \"Dashboard\", \"fr\": \"Tableau de bord\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(63, '*', 'filament-panels::global-search.field.label', '{\"en\": \"Global search\", \"fr\": \"Recherche globale\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(64, '*', 'filament-panels::global-search.field.placeholder', '{\"en\": \"Search\", \"fr\": \"Recherche\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(65, '*', 'filament-panels::global-search.no_results_message', '{\"en\": \"No search results found.\", \"fr\": \"Aucun résultat de recherche trouvé.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(66, '*', 'filament-panels::layout.direction', '{\"en\": \"ltr\", \"fr\": \"LTR\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(67, '*', 'filament-panels::unsaved-changes-alert.body', '{\"en\": \"You have unsaved changes. Are you sure you want to leave this page?\", \"fr\": \"Vous avez des changements non sauvés. Êtes-vous sûr de vouloir quitter cette page?\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(68, '*', 'filament-panels::layout.actions.sidebar.expand.label', '{\"en\": \"Expand sidebar\", \"fr\": \"Développer la barre latérale\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(69, '*', 'filament-panels::layout.actions.sidebar.collapse.label', '{\"en\": \"Collapse sidebar\", \"fr\": \"Barre latérale d\'effondrement\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(70, '*', 'filament-panels::layout.actions.billing.label', '{\"en\": \"Manage subscription\", \"fr\": \"Gérer l\'abonnement\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(71, '*', 'filament-panels::layout.actions.open_database_notifications.label', '{\"en\": \"Open notifications\", \"fr\": \"Notifications ouvertes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(72, '*', 'filament-panels::layout.actions.open_user_menu.label', '{\"en\": \"User menu\", \"fr\": \"Menu utilisateur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(73, '*', 'filament-panels::layout.actions.logout.label', '{\"en\": \"Sign out\", \"fr\": \"se déconnecter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(74, '*', 'filament-panels::pages/auth/email-verification/email-verification-prompt.messages.notification_not_received', '{\"en\": \"Not received the email we sent?\", \"fr\": \"Pas reçu l\'e-mail que nous avons envoyé?\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(75, '*', 'filament-panels::pages/auth/login.actions.register.before', '{\"en\": \"or\", \"fr\": \"ou\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(76, '*', 'filament-panels::pages/auth/register.actions.login.before', '{\"en\": \"or\", \"fr\": \"ou\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(77, '*', 'filament-panels::widgets/account-widget.actions.logout.label', '{\"en\": \"Sign out\", \"fr\": \"se déconnecter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(78, '*', 'filament-panels::widgets/filament-info-widget.actions.open_documentation.label', '{\"en\": \"Documentation\", \"fr\": \"Documentation\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(79, '*', 'filament-panels::widgets/filament-info-widget.actions.open_github.label', '{\"en\": \"GitHub\", \"fr\": \"Girub\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(80, '*', 'filament-panels::pages/auth/edit-profile.label', '{\"en\": \"Profile\", \"fr\": \"Profil\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(81, '*', 'filament-panels::pages/auth/edit-profile.notifications.saved.title', '{\"en\": \"Saved\", \"fr\": \"Sauvé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(82, '*', 'filament-panels::pages/auth/edit-profile.form.name.label', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(83, '*', 'filament-panels::pages/auth/edit-profile.form.email.label', '{\"en\": \"Email address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(84, '*', 'filament-panels::pages/auth/edit-profile.form.password.label', '{\"en\": \"New password\", \"fr\": \"Nouveau mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(85, '*', 'filament-panels::pages/auth/edit-profile.form.password_confirmation.label', '{\"en\": \"Confirm new password\", \"fr\": \"Confirmer un nouveau mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(86, '*', 'filament-panels::pages/auth/edit-profile.form.actions.save.label', '{\"en\": \"Save changes\", \"fr\": \"Enregistrer les modifications\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(87, '*', 'filament-panels::pages/auth/edit-profile.actions.cancel.label', '{\"en\": \"Cancel\", \"fr\": \"Annuler\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(88, '*', 'filament-panels::pages/auth/email-verification/email-verification-prompt.actions.resend_notification.label', '{\"en\": \"Resend it\", \"fr\": \"Renvoyez-le\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(89, '*', 'filament-panels::pages/auth/email-verification/email-verification-prompt.notifications.notification_resent.title', '{\"en\": \"We\'ve resent the email.\", \"fr\": \"Nous en voulons à l\'e-mail.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(90, '*', 'filament-panels::pages/auth/email-verification/email-verification-prompt.title', '{\"en\": \"Verify your email address\", \"fr\": \"Vérifiez votre adresse e-mail\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(91, '*', 'filament-panels::pages/auth/email-verification/email-verification-prompt.heading', '{\"en\": \"Verify your email address\", \"fr\": \"Vérifiez votre adresse e-mail\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(92, '*', 'filament-panels::pages/auth/login.messages.failed', '{\"en\": \"These credentials do not match our records.\", \"fr\": \"Ces informations d\'identification ne correspondent pas à nos enregistrements.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(93, '*', 'filament-panels::pages/auth/login.form.email.label', '{\"en\": \"Email address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(94, '*', 'filament-panels::pages/auth/login.form.password.label', '{\"en\": \"Password\", \"fr\": \"Mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(95, '*', 'filament-panels::pages/auth/login.form.remember.label', '{\"en\": \"Remember me\", \"fr\": \"Souviens-toi de moi\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(96, '*', 'filament-panels::pages/auth/login.actions.register.label', '{\"en\": \"sign up for an account\", \"fr\": \"Inscrivez-vous à un compte\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(97, '*', 'filament-panels::pages/auth/login.title', '{\"en\": \"Login\", \"fr\": \"Se connecter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(98, '*', 'filament-panels::pages/auth/login.heading', '{\"en\": \"Sign in\", \"fr\": \"Se connecter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(99, '*', 'filament-panels::pages/auth/login.form.actions.authenticate.label', '{\"en\": \"Sign in\", \"fr\": \"Se connecter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(100, '*', 'filament-panels::pages/auth/password-reset/request-password-reset.form.email.label', '{\"en\": \"Email address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(101, '*', 'filament-panels::pages/auth/password-reset/request-password-reset.actions.login.label', '{\"en\": \"back to login\", \"fr\": \"Retour à la connexion\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(102, '*', 'filament-panels::pages/auth/password-reset/request-password-reset.title', '{\"en\": \"Reset your password\", \"fr\": \"Réinitialisez votre mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(103, '*', 'filament-panels::pages/auth/password-reset/request-password-reset.heading', '{\"en\": \"Forgot password?\", \"fr\": \"Mot de passe oublié?\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(104, '*', 'filament-panels::pages/auth/password-reset/request-password-reset.form.actions.request.label', '{\"en\": \"Send email\", \"fr\": \"Envoyer un e-mail\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(105, '*', 'filament-panels::pages/auth/password-reset/reset-password.form.email.label', '{\"en\": \"Email address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(106, '*', 'filament-panels::pages/auth/password-reset/reset-password.form.password.label', '{\"en\": \"Password\", \"fr\": \"Mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(107, '*', 'filament-panels::pages/auth/password-reset/reset-password.form.password.validation_attribute', '{\"en\": \"password\", \"fr\": \"mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(108, '*', 'filament-panels::pages/auth/password-reset/reset-password.form.password_confirmation.label', '{\"en\": \"Confirm password\", \"fr\": \"Confirmez le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(109, '*', 'filament-panels::pages/auth/password-reset/reset-password.title', '{\"en\": \"Reset your password\", \"fr\": \"Réinitialisez votre mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(110, '*', 'filament-panels::pages/auth/password-reset/reset-password.heading', '{\"en\": \"Reset your password\", \"fr\": \"Réinitialisez votre mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(111, '*', 'filament-panels::pages/auth/password-reset/reset-password.form.actions.reset.label', '{\"en\": \"Reset password\", \"fr\": \"Réinitialiser le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(112, '*', 'filament-panels::pages/auth/register.form.name.label', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(113, '*', 'filament-panels::pages/auth/register.form.email.label', '{\"en\": \"Email address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(114, '*', 'filament-panels::pages/auth/register.form.password.label', '{\"en\": \"Password\", \"fr\": \"Mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(115, '*', 'filament-panels::pages/auth/register.form.password.validation_attribute', '{\"en\": \"password\", \"fr\": \"mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(116, '*', 'filament-panels::pages/auth/register.form.password_confirmation.label', '{\"en\": \"Confirm password\", \"fr\": \"Confirmez le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(117, '*', 'filament-panels::pages/auth/register.actions.login.label', '{\"en\": \"sign in to your account\", \"fr\": \"Connectez-vous à votre compte\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(118, '*', 'filament-panels::pages/auth/register.title', '{\"en\": \"Register\", \"fr\": \"Registre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(119, '*', 'filament-panels::pages/auth/register.heading', '{\"en\": \"Sign up\", \"fr\": \"S\'inscrire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(120, '*', 'filament-panels::pages/auth/register.form.actions.register.label', '{\"en\": \"Sign up\", \"fr\": \"S\'inscrire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(121, '*', 'filament-panels::pages/dashboard.actions.filter.label', '{\"en\": \"Filter\", \"fr\": \"Filtre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(122, '*', 'filament-panels::pages/dashboard.actions.filter.modal.heading', '{\"en\": \"Filter\", \"fr\": \"Filtre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(123, '*', 'filament-panels::pages/dashboard.actions.filter.modal.actions.apply.label', '{\"en\": \"Apply\", \"fr\": \"Appliquer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(124, '*', 'filament-panels::pages/tenancy/edit-tenant-profile.notifications.saved.title', '{\"en\": \"Saved\", \"fr\": \"Sauvé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(125, '*', 'filament-panels::pages/tenancy/edit-tenant-profile.form.actions.save.label', '{\"en\": \"Save changes\", \"fr\": \"Enregistrer les modifications\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(126, '*', 'filament-panels::resources/pages/create-record.breadcrumb', '{\"en\": \"Create\", \"fr\": \"Créer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(127, '*', 'filament-panels::resources/pages/create-record.notifications.created.title', '{\"en\": \"Created\", \"fr\": \"Créé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(128, '*', 'filament-panels::resources/pages/create-record.form.actions.create.label', '{\"en\": \"Create\", \"fr\": \"Créer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(129, '*', 'filament-panels::resources/pages/create-record.form.actions.create_another.label', '{\"en\": \"Create & create another\", \"fr\": \"Créez et créez un autre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(130, '*', 'filament-panels::resources/pages/create-record.form.actions.cancel.label', '{\"en\": \"Cancel\", \"fr\": \"Annuler\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(131, '*', 'filament-panels::resources/pages/edit-record.breadcrumb', '{\"en\": \"Edit\", \"fr\": \"Modifier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(132, '*', 'filament-panels::resources/pages/edit-record.content.tab.label', '{\"en\": \"Edit\", \"fr\": \"Modifier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(133, '*', 'filament-panels::resources/pages/edit-record.notifications.saved.title', '{\"en\": \"Saved\", \"fr\": \"Sauvé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(134, '*', 'filament-panels::resources/pages/edit-record.form.actions.save.label', '{\"en\": \"Save changes\", \"fr\": \"Enregistrer les modifications\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(135, '*', 'filament-panels::resources/pages/edit-record.form.actions.cancel.label', '{\"en\": \"Cancel\", \"fr\": \"Annuler\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(136, '*', 'filament-panels::resources/pages/list-records.breadcrumb', '{\"en\": \"List\", \"fr\": \"Liste\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(137, '*', 'filament-panels::resources/pages/view-record.breadcrumb', '{\"en\": \"View\", \"fr\": \"Voir\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(138, '*', 'filament-panels::resources/pages/view-record.content.tab.label', '{\"en\": \"View\", \"fr\": \"Voir\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(139, '*', 'fields.name', '{\"en\": \"name\", \"fr\": \"nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(140, '*', 'Name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(141, '*', 'blocks.heading', '{\"en\": \"heading\", \"fr\": \"titre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(142, '*', 'filament-forms::components.file_upload.editor.svg.messages.confirmation', '{\"en\": \"Editing SVG files is not recommended as it can result in quality loss when scaling.\\\\n Are you sure you want to continue?\", \"fr\": \"La modification des fichiers SVG n\'est pas recommandée car elle peut entraîner une perte de qualité lors de la mise à l\'échelle. \\\\ N Êtes-vous sûr de vouloir continuer?\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(143, '*', 'filament-forms::components.file_upload.editor.svg.messages.disabled', '{\"en\": \"Editing SVG files is disabled as it can result in quality loss when scaling.\", \"fr\": \"La modification des fichiers SVG est désactivée car elle peut entraîner une perte de qualité lors de la mise à l\'échelle.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(144, '*', 'filament-forms::components.file_upload.editor.fields.x_position.label', '{\"en\": \"X\", \"fr\": \"X\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(145, '*', 'filament-forms::components.file_upload.editor.fields.x_position.unit', '{\"en\": \"px\", \"fr\": \"px\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(146, '*', 'filament-forms::components.file_upload.editor.fields.y_position.label', '{\"en\": \"Y\", \"fr\": \"Y\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(147, '*', 'filament-forms::components.file_upload.editor.fields.y_position.unit', '{\"en\": \"px\", \"fr\": \"px\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(148, '*', 'filament-forms::components.file_upload.editor.fields.width.label', '{\"en\": \"Width\", \"fr\": \"Largeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(149, '*', 'filament-forms::components.file_upload.editor.fields.width.unit', '{\"en\": \"px\", \"fr\": \"px\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(150, '*', 'filament-forms::components.file_upload.editor.fields.height.label', '{\"en\": \"Height\", \"fr\": \"Hauteur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(151, '*', 'filament-forms::components.file_upload.editor.fields.height.unit', '{\"en\": \"px\", \"fr\": \"px\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(152, '*', 'filament-forms::components.file_upload.editor.fields.rotation.label', '{\"en\": \"Rotation\", \"fr\": \"Rotation\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(153, '*', 'filament-forms::components.file_upload.editor.fields.rotation.unit', '{\"en\": \"deg\", \"fr\": \"degrés\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(154, '*', 'filament-forms::components.file_upload.editor.aspect_ratios.label', '{\"en\": \"Aspect ratios\", \"fr\": \"Ratios d\'aspect\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(155, '*', 'filament-forms::components.file_upload.editor.actions.cancel.label', '{\"en\": \"Cancel\", \"fr\": \"Annuler\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(156, '*', 'filament-forms::components.file_upload.editor.actions.reset.label', '{\"en\": \"Reset\", \"fr\": \"Réinitialiser\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(157, '*', 'filament-forms::components.file_upload.editor.actions.save.label', '{\"en\": \"Save\", \"fr\": \"Sauvegarder\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(158, '*', 'filament-forms::components.rich_editor.toolbar_buttons.bold', '{\"en\": \"Bold\", \"fr\": \"Audacieux\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(159, '*', 'filament-forms::components.rich_editor.toolbar_buttons.italic', '{\"en\": \"Italic\", \"fr\": \"Italique\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(160, '*', 'filament-forms::components.rich_editor.toolbar_buttons.underline', '{\"en\": \"Underline\", \"fr\": \"Souligner\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(161, '*', 'filament-forms::components.rich_editor.toolbar_buttons.strike', '{\"en\": \"Strikethrough\", \"fr\": \"Strikethrough\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(162, '*', 'filament-forms::components.rich_editor.toolbar_buttons.link', '{\"en\": \"Link\", \"fr\": \"Lien\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(163, '*', 'filament-forms::components.rich_editor.toolbar_buttons.h1', '{\"en\": \"Title\", \"fr\": \"Titre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(164, '*', 'filament-forms::components.rich_editor.toolbar_buttons.h2', '{\"en\": \"Heading\", \"fr\": \"Titre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(165, '*', 'filament-forms::components.rich_editor.toolbar_buttons.h3', '{\"en\": \"Subheading\", \"fr\": \"Sous-titrage\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(166, '*', 'filament-forms::components.rich_editor.toolbar_buttons.blockquote', '{\"en\": \"Blockquote\", \"fr\": \"Blocsquote\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(167, '*', 'filament-forms::components.rich_editor.toolbar_buttons.code_block', '{\"en\": \"Code block\", \"fr\": \"Bloc de code\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(168, '*', 'filament-forms::components.rich_editor.toolbar_buttons.bullet_list', '{\"en\": \"Bullet list\", \"fr\": \"Liste de balles\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(169, '*', 'filament-forms::components.rich_editor.toolbar_buttons.ordered_list', '{\"en\": \"Numbered list\", \"fr\": \"Liste numérotée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(170, '*', 'filament-forms::components.rich_editor.toolbar_buttons.attach_files', '{\"en\": \"Attach files\", \"fr\": \"Joindre des fichiers\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(171, '*', 'filament-forms::components.rich_editor.toolbar_buttons.undo', '{\"en\": \"Undo\", \"fr\": \"Défaire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(172, '*', 'filament-forms::components.rich_editor.toolbar_buttons.redo', '{\"en\": \"Redo\", \"fr\": \"Refaire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(173, '*', 'filament-forms::components.rich_editor.dialogs.link.label', '{\"en\": \"URL\", \"fr\": \"URL\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(174, '*', 'filament-forms::components.rich_editor.dialogs.link.placeholder', '{\"en\": \"Enter a URL\", \"fr\": \"Entrez une URL\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(175, '*', 'filament-forms::components.rich_editor.dialogs.link.actions.link', '{\"en\": \"Link\", \"fr\": \"Lien\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(176, '*', 'filament-forms::components.rich_editor.dialogs.link.actions.unlink', '{\"en\": \"Unlink\", \"fr\": \"Déchaîner\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(177, '*', 'filament-forms::components.builder.actions.add.modal.actions.add.label', '{\"en\": \"Add\", \"fr\": \"Ajouter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(178, '*', 'filament-forms::components.builder.actions.add_between.modal.actions.add.label', '{\"en\": \"Add\", \"fr\": \"Ajouter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(179, '*', 'filament-forms::components.builder.actions.clone.label', '{\"en\": \"Clone\", \"fr\": \"Cloner\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(180, '*', 'filament-forms::components.builder.actions.delete.label', '{\"en\": \"Delete\", \"fr\": \"Supprimer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(181, '*', 'filament-forms::components.builder.actions.move_down.label', '{\"en\": \"Move down\", \"fr\": \"Descendre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(182, '*', 'filament-forms::components.builder.actions.move_up.label', '{\"en\": \"Move up\", \"fr\": \"Monter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(183, '*', 'filament-forms::components.builder.actions.reorder.label', '{\"en\": \"Move\", \"fr\": \"Se déplacer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(184, '*', 'filament-forms::components.builder.actions.collapse.label', '{\"en\": \"Collapse\", \"fr\": \"Effondrement\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(185, '*', 'filament-forms::components.builder.actions.expand.label', '{\"en\": \"Expand\", \"fr\": \"Développer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(186, '*', 'filament-forms::components.builder.actions.collapse_all.label', '{\"en\": \"Collapse all\", \"fr\": \"S\'effondrer tout\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(187, '*', 'filament-forms::components.builder.actions.expand_all.label', '{\"en\": \"Expand all\", \"fr\": \"Développer tout\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(188, '*', 'filament-forms::components.builder.actions.edit.label', '{\"en\": \"Edit\", \"fr\": \"Modifier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(189, '*', 'filament-forms::components.builder.actions.edit.modal.heading', '{\"en\": \"Edit block\", \"fr\": \"Modifier le bloc\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(190, '*', 'filament-forms::components.builder.actions.edit.modal.actions.save.label', '{\"en\": \"Save changes\", \"fr\": \"Enregistrer les modifications\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(191, '*', 'filament-forms::components.builder.actions.add_between.label', '{\"en\": \"Insert between blocks\", \"fr\": \"Insérer entre les blocs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(192, '*', 'filament-forms::components.checkbox_list.actions.select_all.label', '{\"en\": \"Select all\", \"fr\": \"Sélectionnez tout\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(193, '*', 'filament-forms::components.checkbox_list.actions.deselect_all.label', '{\"en\": \"Deselect all\", \"fr\": \"Désélectionner tout\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(194, '*', 'filament-forms::components.select.no_search_results_message', '{\"en\": \"No options match your search.\", \"fr\": \"Aucune option ne correspond à votre recherche.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(195, '*', 'filament-forms::components.select.search_prompt', '{\"en\": \"Start typing to search...\", \"fr\": \"Commencez à taper pour rechercher ...\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(196, '*', 'filament-forms::components.select.searching_message', '{\"en\": \"Searching...\", \"fr\": \"Recherche...\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(197, '*', 'filament-forms::components.select.loading_message', '{\"en\": \"Loading...\", \"fr\": \"Chargement...\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(198, '*', 'filament::components/button.messages.uploading_file', '{\"en\": \"Uploading file...\", \"fr\": \"Fichier de téléchargement ...\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(199, '*', 'filament-forms::components.file_upload.editor.aspect_ratios.no_fixed.label', '{\"en\": \"Free\", \"fr\": \"Gratuit\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(200, '*', 'filament-forms::components.file_upload.editor.actions.drag_move.label', '{\"en\": \"Drag mode \\\"move\\\"\", \"fr\": \"Mode glisser \\\"Déplacer\\\"\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(201, '*', 'filament-forms::components.file_upload.editor.actions.drag_crop.label', '{\"en\": \"Drag mode \\\"crop\\\"\", \"fr\": \"Mode de traînée \\\"Crop\\\"\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(202, '*', 'filament-forms::components.file_upload.editor.actions.zoom_in.label', '{\"en\": \"Zoom in\", \"fr\": \"Zoomer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(203, '*', 'filament-forms::components.file_upload.editor.actions.zoom_out.label', '{\"en\": \"Zoom out\", \"fr\": \"Zoom out\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(204, '*', 'filament-forms::components.file_upload.editor.actions.zoom_100.label', '{\"en\": \"Zoom image to 100%\", \"fr\": \"Zoom à 100%\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(205, '*', 'filament-forms::components.file_upload.editor.actions.move_left.label', '{\"en\": \"Move image to left\", \"fr\": \"Déplacer l\'image à gauche\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(206, '*', 'filament-forms::components.file_upload.editor.actions.move_right.label', '{\"en\": \"Move image to right\", \"fr\": \"Déplacer l\'image à droite\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(207, '*', 'filament-forms::components.file_upload.editor.actions.move_up.label', '{\"en\": \"Move image up\", \"fr\": \"Déplacer l\'image vers le haut\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(208, '*', 'filament-forms::components.file_upload.editor.actions.move_down.label', '{\"en\": \"Move image down\", \"fr\": \"Déplacer l\'image vers le bas\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(209, '*', 'filament-forms::components.file_upload.editor.actions.rotate_left.label', '{\"en\": \"Rotate image to left\", \"fr\": \"Image tournante à gauche\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(210, '*', 'filament-forms::components.file_upload.editor.actions.rotate_right.label', '{\"en\": \"Rotate image to right\", \"fr\": \"Image tournante à droite\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(211, '*', 'filament-forms::components.file_upload.editor.actions.flip_horizontal.label', '{\"en\": \"Flip image horizontally\", \"fr\": \"Flip Image horizontalement\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(212, '*', 'filament-forms::components.file_upload.editor.actions.flip_vertical.label', '{\"en\": \"Flip image vertically\", \"fr\": \"Flip Image verticalement\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(213, '*', 'filament-forms::components.key_value.actions.delete.label', '{\"en\": \"Delete row\", \"fr\": \"Supprimer la ligne\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(214, '*', 'filament-forms::components.key_value.actions.reorder.label', '{\"en\": \"Reorder row\", \"fr\": \"Réorganiser la ligne\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(215, '*', 'filament-forms::components.key_value.actions.add.label', '{\"en\": \"Add row\", \"fr\": \"Ajouter une ligne\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(216, '*', 'filament-forms::components.key_value.fields.key.label', '{\"en\": \"Key\", \"fr\": \"Clé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(217, '*', 'filament-forms::components.key_value.fields.value.label', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(218, '*', 'filament-forms::components.radio.boolean.true', '{\"en\": \"Yes\", \"fr\": \"Oui\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(219, '*', 'filament-forms::components.radio.boolean.false', '{\"en\": \"No\", \"fr\": \"Non\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(220, '*', 'filament-forms::components.repeater.actions.add_between.label', '{\"en\": \"Insert between\", \"fr\": \"Insérer entre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(221, '*', 'filament-forms::components.repeater.actions.clone.label', '{\"en\": \"Clone\", \"fr\": \"Cloner\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(222, '*', 'filament-forms::components.repeater.actions.delete.label', '{\"en\": \"Delete\", \"fr\": \"Supprimer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(223, '*', 'filament-forms::components.repeater.actions.move_down.label', '{\"en\": \"Move down\", \"fr\": \"Descendre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(224, '*', 'filament-forms::components.repeater.actions.move_up.label', '{\"en\": \"Move up\", \"fr\": \"Monter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(225, '*', 'filament-forms::components.repeater.actions.reorder.label', '{\"en\": \"Move\", \"fr\": \"Se déplacer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(226, '*', 'filament-forms::components.repeater.actions.collapse.label', '{\"en\": \"Collapse\", \"fr\": \"Effondrement\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(227, '*', 'filament-forms::components.repeater.actions.expand.label', '{\"en\": \"Expand\", \"fr\": \"Développer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(228, '*', 'filament-forms::components.repeater.actions.collapse_all.label', '{\"en\": \"Collapse all\", \"fr\": \"S\'effondrer tout\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(229, '*', 'filament-forms::components.repeater.actions.expand_all.label', '{\"en\": \"Expand all\", \"fr\": \"Développer tout\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(230, '*', 'filament-forms::components.select.placeholder', '{\"en\": \"Select an option\", \"fr\": \"Sélectionnez une option\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(231, '*', 'filament-forms::components.select.boolean.true', '{\"en\": \"Yes\", \"fr\": \"Oui\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(232, '*', 'filament-forms::components.select.boolean.false', '{\"en\": \"No\", \"fr\": \"Non\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(233, '*', 'filament-forms::components.select.actions.create_option.label', '{\"en\": \"Create\", \"fr\": \"Créer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(234, '*', 'filament-forms::components.select.actions.create_option.modal.heading', '{\"en\": \"Create\", \"fr\": \"Créer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(235, '*', 'filament-forms::components.select.actions.create_option.modal.actions.create.label', '{\"en\": \"Create\", \"fr\": \"Créer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(236, '*', 'filament-forms::components.select.actions.create_option.modal.actions.create_another.label', '{\"en\": \"Create & create another\", \"fr\": \"Créez et créez un autre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(237, '*', 'filament-forms::components.select.actions.edit_option.label', '{\"en\": \"Edit\", \"fr\": \"Modifier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(238, '*', 'filament-forms::components.select.actions.edit_option.modal.heading', '{\"en\": \"Edit\", \"fr\": \"Modifier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(239, '*', 'filament-forms::components.select.actions.edit_option.modal.actions.save.label', '{\"en\": \"Save\", \"fr\": \"Sauvegarder\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(240, '*', 'filament-forms::components.tags_input.placeholder', '{\"en\": \"New tag\", \"fr\": \"Nouvelle étiquette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(241, '*', 'filament-forms::components.text_input.actions.hide_password.label', '{\"en\": \"Hide password\", \"fr\": \"Masquer le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(242, '*', 'filament-forms::components.text_input.actions.show_password.label', '{\"en\": \"Show password\", \"fr\": \"Montrer le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(243, '*', 'filament-forms::components.toggle_buttons.boolean.true', '{\"en\": \"Yes\", \"fr\": \"Oui\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(244, '*', 'filament-forms::components.toggle_buttons.boolean.false', '{\"en\": \"No\", \"fr\": \"Non\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(245, '*', 'filament-forms::components.wizard.actions.next_step.label', '{\"en\": \"Next\", \"fr\": \"Suivant\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(246, '*', 'filament-forms::components.wizard.actions.previous_step.label', '{\"en\": \"Back\", \"fr\": \"Dos\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(247, '*', 'Title', '{\"en\": \"Title\", \"fr\": \"Titre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(248, '*', 'filament-infolists::components.entries.key_value.placeholder', '{\"en\": \"No entries\", \"fr\": \"Aucune entrée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(249, '*', 'filament-infolists::components.entries.key_value.columns.key.label', '{\"en\": \"Key\", \"fr\": \"Clé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(250, '*', 'filament-infolists::components.entries.key_value.columns.value.label', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(251, '*', 'filament-notifications::database.modal.actions.mark_all_as_read.label', '{\"en\": \"Mark all as read\", \"fr\": \"Marquez tout comme lu\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(252, '*', 'filament-notifications::database.modal.actions.clear.label', '{\"en\": \"Clear\", \"fr\": \"Clair\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(253, '*', 'filament-notifications::database.modal.heading', '{\"en\": \"Notifications\", \"fr\": \"Notifications\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(254, '*', 'filament-notifications::database.modal.empty.description', '{\"en\": \"Please check again later.\", \"fr\": \"Veuillez vérifier à nouveau plus tard.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(255, '*', 'filament-notifications::database.modal.empty.heading', '{\"en\": \"No notifications\", \"fr\": \"Pas de notifications\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);
INSERT INTO `language_lines` (`id`, `group`, `key`, `text`, `metadata`, `namespace`, `created_at`, `updated_at`, `deleted_at`) VALUES
(256, '*', 'filament-spatie-laravel-translatable-plugin::actions.active_locale.label', '{\"en\": \"Locale\", \"fr\": \"Lieu\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(257, '*', 'filament::components/modal.actions.close.label', '{\"en\": \"Close\", \"fr\": \"Fermer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(258, '*', 'filament::components/pagination.label', '{\"en\": \"Pagination navigation\", \"fr\": \"Navigation de pagination\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(259, '*', 'filament::components/pagination.actions.previous.label', '{\"en\": \"Previous\", \"fr\": \"Précédent\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(260, '*', 'filament::components/pagination.fields.records_per_page.options.all', '{\"en\": \"All\", \"fr\": \"Tous\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(261, '*', 'filament::components/pagination.fields.records_per_page.label', '{\"en\": \"Per page\", \"fr\": \"Par page\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(262, '*', 'filament::components/pagination.actions.next.label', '{\"en\": \"Next\", \"fr\": \"Suivant\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(263, '*', 'filament::components/pagination.actions.first.label', '{\"en\": \"First\", \"fr\": \"D\'abord\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(264, '*', 'filament::components/pagination.actions.last.label', '{\"en\": \"Last\", \"fr\": \"Dernier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(265, '*', 'filament::components/copyable.messages.copied', '{\"en\": \"Copied\", \"fr\": \"Copié\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(266, '*', 'Is featured', '{\"en\": \"Is featured\", \"fr\": \"Est en vedette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(267, '*', 'filament-tables::table.column_toggle.heading', '{\"en\": \"Columns\", \"fr\": \"Colonnes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(268, '*', 'filament-tables::table.filters.heading', '{\"en\": \"Filters\", \"fr\": \"Filtres\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(269, '*', 'filament-tables::table.filters.actions.reset.label', '{\"en\": \"Reset\", \"fr\": \"Réinitialiser\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(270, '*', 'filament-tables::table.filters.indicator', '{\"en\": \"Active filters\", \"fr\": \"Filtres actifs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(271, '*', 'filament-tables::table.filters.actions.remove.label', '{\"en\": \"Remove filter\", \"fr\": \"Retirer le filtre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(272, '*', 'filament-tables::table.filters.actions.remove_all.tooltip', '{\"en\": \"Remove all filters\", \"fr\": \"Supprimer tous les filtres\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(273, '*', 'filament-tables::table.grouping.fields.group.label', '{\"en\": \"Group by\", \"fr\": \"Se regrouper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(274, '*', 'filament-tables::table.grouping.fields.direction.label', '{\"en\": \"Group direction\", \"fr\": \"Direction du groupe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(275, '*', 'filament-tables::table.grouping.fields.direction.options.asc', '{\"en\": \"Ascending\", \"fr\": \"Ascendant\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(276, '*', 'filament-tables::table.grouping.fields.direction.options.desc', '{\"en\": \"Descending\", \"fr\": \"Descendant\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(277, '*', 'filament-tables::table.grouping.fields.group.placeholder', '{\"en\": \"Group by\", \"fr\": \"Se regrouper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(278, '*', 'filament-tables::table.reorder_indicator', '{\"en\": \"Drag and drop the records into order.\", \"fr\": \"Faites glisser et déposez les enregistrements en ordre.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(279, '*', 'filament-tables::table.fields.search.placeholder', '{\"en\": \"Search\", \"fr\": \"Recherche\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(280, '*', 'filament-tables::table.fields.search.label', '{\"en\": \"Search\", \"fr\": \"Recherche\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(281, '*', 'filament-tables::table.selection_indicator.selected_count', '{\"en\": \"1 record selected|:count records selected\", \"fr\": \"1 enregistrement sélectionné |: comptes enregistrés sélectionnés\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(282, '*', 'filament-tables::table.selection_indicator.actions.deselect_all.label', '{\"en\": \"Deselect all\", \"fr\": \"Désélectionner tout\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(283, '*', 'filament-tables::table.fields.bulk_select_page.label', '{\"en\": \"Select/deselect all items for bulk actions.\", \"fr\": \"Sélectionnez / désélectionnez tous les éléments pour les actions en vrac.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(284, '*', 'filament-tables::table.sorting.fields.column.label', '{\"en\": \"Sort by\", \"fr\": \"Trier par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(285, '*', 'filament-tables::table.sorting.fields.direction.label', '{\"en\": \"Sort direction\", \"fr\": \"Trier la direction\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(286, '*', 'filament-tables::table.sorting.fields.direction.options.asc', '{\"en\": \"Ascending\", \"fr\": \"Ascendant\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(287, '*', 'filament-tables::table.sorting.fields.direction.options.desc', '{\"en\": \"Descending\", \"fr\": \"Descendant\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(288, '*', 'filament-actions::associate.single.label', '{\"en\": \"Associate\", \"fr\": \"Associé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(289, '*', 'filament-actions::associate.single.modal.actions.associate.label', '{\"en\": \"Associate\", \"fr\": \"Associé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(290, '*', 'filament-actions::associate.single.modal.actions.associate_another.label', '{\"en\": \"Associate & associate another\", \"fr\": \"Associer et associer un autre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(291, '*', 'filament-actions::associate.single.notifications.associated.title', '{\"en\": \"Associated\", \"fr\": \"Associé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(292, '*', 'filament-actions::associate.single.modal.fields.record_id.label', '{\"en\": \"Record\", \"fr\": \"Enregistrer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(293, '*', 'filament-actions::attach.single.label', '{\"en\": \"Attach\", \"fr\": \"Attacher\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(294, '*', 'filament-actions::attach.single.modal.actions.attach.label', '{\"en\": \"Attach\", \"fr\": \"Attacher\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(295, '*', 'filament-actions::attach.single.modal.actions.attach_another.label', '{\"en\": \"Attach & attach another\", \"fr\": \"Attacher et attacher un autre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(296, '*', 'filament-actions::attach.single.notifications.attached.title', '{\"en\": \"Attached\", \"fr\": \"Ci-joint\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(297, '*', 'filament-actions::attach.single.modal.fields.record_id.label', '{\"en\": \"Record\", \"fr\": \"Enregistrer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(298, '*', 'filament-tables::table.actions.open_bulk_actions.label', '{\"en\": \"Bulk actions\", \"fr\": \"Actions en vrac\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(299, '*', 'filament-actions::delete.multiple.label', '{\"en\": \"Delete selected\", \"fr\": \"Supprimer sélectionné\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(300, '*', 'filament-actions::delete.multiple.modal.actions.delete.label', '{\"en\": \"Delete\", \"fr\": \"Supprimer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(301, '*', 'filament-actions::delete.multiple.notifications.deleted.title', '{\"en\": \"Deleted\", \"fr\": \"Supprimé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(302, '*', 'filament-actions::detach.single.label', '{\"en\": \"Detach\", \"fr\": \"Détails\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(303, '*', 'filament-actions::detach.single.modal.actions.detach.label', '{\"en\": \"Detach\", \"fr\": \"Détails\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(304, '*', 'filament-actions::detach.single.notifications.detached.title', '{\"en\": \"Detached\", \"fr\": \"Détaché\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(305, '*', 'filament-actions::detach.multiple.label', '{\"en\": \"Detach selected\", \"fr\": \"Détacher sélectionné\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(306, '*', 'filament-actions::detach.multiple.modal.actions.detach.label', '{\"en\": \"Detach\", \"fr\": \"Détails\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(307, '*', 'filament-actions::detach.multiple.notifications.detached.title', '{\"en\": \"Detached\", \"fr\": \"Détaché\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(308, '*', 'filament-actions::dissociate.single.label', '{\"en\": \"Dissociate\", \"fr\": \"Dissocier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(309, '*', 'filament-actions::dissociate.single.modal.actions.dissociate.label', '{\"en\": \"Dissociate\", \"fr\": \"Dissocier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(310, '*', 'filament-actions::dissociate.single.notifications.dissociated.title', '{\"en\": \"Dissociated\", \"fr\": \"Dissocié\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(311, '*', 'filament-actions::dissociate.multiple.label', '{\"en\": \"Dissociate selected\", \"fr\": \"Dissocier sélectionné\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(312, '*', 'filament-actions::dissociate.multiple.modal.actions.dissociate.label', '{\"en\": \"Dissociate\", \"fr\": \"Dissocier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(313, '*', 'filament-actions::dissociate.multiple.notifications.dissociated.title', '{\"en\": \"Dissociated\", \"fr\": \"Dissocié\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(314, '*', 'filament-actions::force-delete.single.notifications.deleted.title', '{\"en\": \"Deleted\", \"fr\": \"Supprimé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(315, '*', 'filament-actions::force-delete.multiple.label', '{\"en\": \"Force delete selected\", \"fr\": \"Force Supprimer sélectionné\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(316, '*', 'filament-actions::force-delete.multiple.modal.actions.delete.label', '{\"en\": \"Delete\", \"fr\": \"Supprimer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(317, '*', 'filament-actions::force-delete.multiple.notifications.deleted.title', '{\"en\": \"Deleted\", \"fr\": \"Supprimé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(318, '*', 'filament-actions::restore.multiple.label', '{\"en\": \"Restore selected\", \"fr\": \"Restaurer sélectionné\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(319, '*', 'filament-actions::restore.multiple.modal.actions.restore.label', '{\"en\": \"Restore\", \"fr\": \"Restaurer\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(320, '*', 'filament-actions::restore.multiple.notifications.restored.title', '{\"en\": \"Restored\", \"fr\": \"Restauré\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(321, '*', 'filament-tables::table.summary.summarizers.average.label', '{\"en\": \"Average\", \"fr\": \"Moyenne\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(322, '*', 'filament-tables::table.summary.summarizers.count.label', '{\"en\": \"Count\", \"fr\": \"Compter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(323, '*', 'filament-tables::table.summary.summarizers.sum.label', '{\"en\": \"Sum\", \"fr\": \"Somme\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(324, '*', 'filament-tables::table.fields.search.indicator', '{\"en\": \"Search\", \"fr\": \"Recherche\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(325, '*', 'filament-tables::filters/query-builder.label', '{\"en\": \"Query builder\", \"fr\": \"Créateur de requête\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(326, '*', 'filament-tables::filters/query-builder.form.operator.label', '{\"en\": \"Operator\", \"fr\": \"Opérateur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(327, '*', 'filament-tables::filters/query-builder.operators.date.form.date.label', '{\"en\": \"Date\", \"fr\": \"Date\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(328, '*', 'filament-tables::filters/query-builder.operators.date.form.month.label', '{\"en\": \"Month\", \"fr\": \"Mois\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(329, '*', 'filament-tables::filters/query-builder.operators.date.form.year.label', '{\"en\": \"Year\", \"fr\": \"Année\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(330, '*', 'filament-tables::filters/query-builder.operators.number.form.aggregate.label', '{\"en\": \"Aggregate\", \"fr\": \"Agrégat\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(331, '*', 'filament-tables::filters/query-builder.operators.number.aggregates.sum.label', '{\"en\": \"Sum\", \"fr\": \"Somme\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(332, '*', 'filament-tables::filters/query-builder.operators.number.aggregates.average.label', '{\"en\": \"Average\", \"fr\": \"Moyenne\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(333, '*', 'filament-tables::filters/query-builder.operators.number.aggregates.max.label', '{\"en\": \"Max\", \"fr\": \"Max\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(334, '*', 'filament-tables::filters/query-builder.operators.number.aggregates.min.label', '{\"en\": \"Min\", \"fr\": \"Min\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(335, '*', 'filament-tables::filters/query-builder.operators.number.form.number.label', '{\"en\": \"Number\", \"fr\": \"Nombre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(336, '*', 'filament-tables::filters/query-builder.operators.relationship.form.count.label', '{\"en\": \"Count\", \"fr\": \"Compter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(337, '*', 'filament-tables::filters/query-builder.operators.relationship.is_related_to.summary.values_glue.final', '{\"en\": \" or \", \"fr\": \"ou\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(338, '*', 'filament-tables::filters/query-builder.operators.select.is.summary.values_glue.final', '{\"en\": \" or \", \"fr\": \"ou\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(339, '*', 'filament-tables::filters/query-builder.operators.text.form.text.label', '{\"en\": \"Text\", \"fr\": \"Texte\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(340, '*', 'filament-tables::filters/query-builder.form.or_groups.block.label', '{\"en\": \"Disjunction (OR)\", \"fr\": \"Disjonction (ou)\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(341, '*', 'filament-tables::filters/query-builder.no_rules', '{\"en\": \"(No rules)\", \"fr\": \"(Pas de règles)\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(342, '*', 'filament-tables::filters/query-builder.form.or_groups.block.or', '{\"en\": \"OR\", \"fr\": \"OU\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(343, '*', 'filament-tables::filters/query-builder.form.or_groups.label', '{\"en\": \"Groups\", \"fr\": \"Groupes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(344, '*', 'filament-tables::filters/query-builder.actions.add_rule_group.label', '{\"en\": \"Add rule group\", \"fr\": \"Ajouter un groupe de règles\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(345, '*', 'filament-tables::filters/query-builder.item_separators.or', '{\"en\": \"OR\", \"fr\": \"OU\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(346, '*', 'filament-tables::filters/query-builder.form.rules.item.and', '{\"en\": \"AND\", \"fr\": \"ET\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(347, '*', 'filament-tables::filters/query-builder.actions.add_rule.label', '{\"en\": \"Add rule\", \"fr\": \"Ajouter une règle\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(348, '*', 'filament-tables::filters/query-builder.form.rules.label', '{\"en\": \"Rules\", \"fr\": \"Règles\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(349, '*', 'filament-tables::filters/query-builder.item_separators.and', '{\"en\": \"AND\", \"fr\": \"ET\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(350, '*', 'filament-tables::table.filters.multi_select.placeholder', '{\"en\": \"All\", \"fr\": \"Tous\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(351, '*', 'filament-tables::table.filters.select.placeholder', '{\"en\": \"All\", \"fr\": \"Tous\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(352, '*', 'filament-tables::table.filters.trashed.label', '{\"en\": \"Deleted records\", \"fr\": \"Records supprimés\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(353, '*', 'filament-tables::table.filters.trashed.without_trashed', '{\"en\": \"Without deleted records\", \"fr\": \"Sans enregistrements supprimés\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(354, '*', 'filament-tables::table.filters.trashed.with_trashed', '{\"en\": \"With deleted records\", \"fr\": \"Avec des enregistrements supprimés\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(355, '*', 'filament-tables::table.filters.trashed.only_trashed', '{\"en\": \"Only deleted records\", \"fr\": \"Uniquement des enregistrements supprimés\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(356, '*', 'filament-tables::table.actions.group.label', '{\"en\": \"Group\", \"fr\": \"Groupe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(357, '*', 'filament-tables::table.actions.disable_reordering.label', '{\"en\": \"Finish reordering records\", \"fr\": \"Terminer la réorganisation des records\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(358, '*', 'filament-tables::table.actions.enable_reordering.label', '{\"en\": \"Reorder records\", \"fr\": \"Réorganiser les dossiers\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(359, '*', 'filament-tables::table.actions.toggle_columns.label', '{\"en\": \"Toggle columns\", \"fr\": \"Basculer les colonnes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(360, '*', 'filament-tables::table.actions.filter.label', '{\"en\": \"Filter\", \"fr\": \"Filtre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(361, '*', 'filament-tables::table.filters.actions.apply.label', '{\"en\": \"Apply filters\", \"fr\": \"Appliquer des filtres\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(362, '*', 'Toggle navigation', '{\"en\": \"Toggle navigation\", \"fr\": \"Basculer la navigation\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(363, '*', 'Login', '{\"en\": \"Login\", \"fr\": \"Se connecter\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(364, '*', 'Register', '{\"en\": \"Register\", \"fr\": \"Registre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(365, '*', 'Logout', '{\"en\": \"Logout\", \"fr\": \"Déconnexion\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(366, '*', 'Unauthorized', '{\"en\": \"Unauthorized\", \"fr\": \"Non autorisé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(367, '*', 'Payment Required', '{\"en\": \"Payment Required\", \"fr\": \"Paiement requis\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(368, '*', 'Forbidden', '{\"en\": \"Forbidden\", \"fr\": \"Interdit\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(369, '*', 'Not Found', '{\"en\": \"Not Found\", \"fr\": \"Pas trouvé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(370, '*', 'Page Expired', '{\"en\": \"Page Expired\", \"fr\": \"Page expirée\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(371, '*', 'Too Many Requests', '{\"en\": \"Too Many Requests\", \"fr\": \"Trop de demandes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(372, '*', 'Server Error', '{\"en\": \"Server Error\", \"fr\": \"Erreur de serveur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(373, '*', 'Service Unavailable', '{\"en\": \"Service Unavailable\", \"fr\": \"service non disponible\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(374, '*', 'All rights reserved.', '{\"en\": \"All rights reserved.\", \"fr\": \"Tous droits réservés.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(375, '*', 'pagination.previous', '{\"en\": \"previous\", \"fr\": \"précédent\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(376, '*', 'pagination.next', '{\"en\": \"Next &raquo;\", \"fr\": \"Suivant \\\"\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(377, '*', 'Showing', '{\"en\": \"Showing\", \"fr\": \"Projection\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(378, '*', 'to', '{\"en\": \"to\", \"fr\": \"à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(379, '*', 'of', '{\"en\": \"of\", \"fr\": \"de\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(380, '*', 'results', '{\"en\": \"results\", \"fr\": \"résultats\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(381, '*', 'Pagination Navigation', '{\"en\": \"Pagination Navigation\", \"fr\": \"Navigation de pagination\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(382, '*', 'validation.required', '{\"en\": \"The :attribute field is required.\", \"fr\": \"Le champ: Attribut est requis.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(383, '*', 'Password', '{\"en\": \"Password\", \"fr\": \"Mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(384, '*', 'Confirm Password', '{\"en\": \"Confirm Password\", \"fr\": \"Confirmez le mot de passe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(385, '*', 'Save password and login', '{\"en\": \"Save password and login\", \"fr\": \"Enregistrer le mot de passe et la connexion\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(386, '*', 'Welcome! You are now logged in!', '{\"en\": \"Welcome! You are now logged in!\", \"fr\": \"Accueillir! Vous êtes maintenant connecté!\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(387, '*', 'The welcome link does not have a valid signature or is expired.', '{\"en\": \"The welcome link does not have a valid signature or is expired.\", \"fr\": \"Le lien de bienvenue n\'a pas de signature valide ou est expiré.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(388, '*', 'Could not find a user to be welcomed.', '{\"en\": \"Could not find a user to be welcomed.\", \"fr\": \"Impossible de trouver un utilisateur pour être accueilli.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(389, '*', 'filament-panels::resources.user.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(390, '*', 'filament-panels::resources.user.form.fields.email', '{\"en\": \"Email Address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(391, '*', 'filament-panels::resources.user.form.fields.role', '{\"en\": \"Role\", \"fr\": \"Rôle\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(392, '*', 'filament-panels::resources.user.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(393, '*', 'filament-panels::resources.user.table.columns.email', '{\"en\": \"Email Address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(394, '*', 'filament-panels::resources.user.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(395, '*', 'filament-panels::resources.user.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(396, '*', 'filament-panels::resources.user.table.actions.edit.success', '{\"en\": \"User updated successfully.\", \"fr\": \"L\'utilisateur a mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(397, '*', 'filament-panels::resources.user.table.actions.create.success', '{\"en\": \"User created successfully.\", \"fr\": \"L\'utilisateur a créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(398, '*', 'filament-panels::resources.user.table.actions.delete.success', '{\"en\": \"User deleted successfully.\", \"fr\": \"Utilisateur supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(399, '*', 'filament-panels::resources.user.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(400, '*', 'filament-panels::resources.user.infolist.entries.email', '{\"en\": \"Email Address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(401, '*', 'filament-panels::resources.user.infolist.entries.role', '{\"en\": \"Role\", \"fr\": \"Rôle\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(402, '*', 'filament-panels::resources.user.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(403, '*', 'filament-panels::resources.user.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(404, '*', 'filament-panels::resources.user.relation-manager.permissions.title', '{\"en\": \"Direct Permissions\", \"fr\": \"Autorisation directe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(405, '*', 'filament-panels::resources.user.relation-manager.permissions.heading', '{\"en\": \"Direct Permissions\", \"fr\": \"Autorisation directe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(406, '*', 'filament-panels::resources.user.relation-manager.permissions.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(407, '*', 'filament-panels::resources.user.relation-manager.permissions.table.columns.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(408, '*', 'filament-panels::resources.user.relation-manager.rolePermissions.title', '{\"en\": \"Permissions via Role\", \"fr\": \"Autorisations via le rôle\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(409, '*', 'filament-panels::resources.user.relation-manager.rolePermissions.heading', '{\"en\": \"Permissions via Role\", \"fr\": \"Autorisations via le rôle\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(410, '*', 'filament-panels::resources.user.relation-manager.rolePermissions.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(411, '*', 'filament-panels::resources.user.relation-manager.rolePermissions.table.columns.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(412, '*', 'filament-panels::resources.role.navigation.label', '{\"en\": \"Roles\", \"fr\": \"Rôles\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(413, '*', 'filament-panels::resources.role.label', '{\"en\": \"Role\", \"fr\": \"Rôle\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(414, '*', 'filament-panels::resources.role.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(415, '*', 'filament-panels::resources.role.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(416, '*', 'filament-panels::resources.role.form.fields.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(417, '*', 'filament-panels::resources.role.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(418, '*', 'filament-panels::resources.role.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(419, '*', 'filament-panels::resources.role.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(420, '*', 'filament-panels::resources.role.table.actions.edit.success', '{\"en\": \"Role updated successfully.\", \"fr\": \"Rôle mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(421, '*', 'filament-panels::resources.role.table.actions.create.success', '{\"en\": \"Role created successfully.\", \"fr\": \"Rôle créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(422, '*', 'filament-panels::resources.role.table.actions.delete.success', '{\"en\": \"Role deleted successfully.\", \"fr\": \"Rôle supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(423, '*', 'filament-panels::resources.role.table.actions.delete.error.title', '{\"en\": \"Sorry, you cannot delete this role!\", \"fr\": \"Désolé, vous ne pouvez pas supprimer ce rôle!\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(424, '*', 'filament-panels::resources.role.table.actions.delete.error.body', '{\"en\": \"It is attached to :users user!|It is attached to :users users!\", \"fr\": \"Il est attaché à: utilisateur des utilisateurs! | Il est attaché à: utilisateurs des utilisateurs!\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(425, '*', 'filament-panels::resources.role.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(426, '*', 'filament-panels::resources.role.infolist.entries.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(427, '*', 'filament-panels::resources.role.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(428, '*', 'filament-panels::resources.role.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(429, '*', 'filament-panels::resources.role.relation-manager.permissions.title', '{\"en\": \"Permissions\", \"fr\": \"Autorisation\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(430, '*', 'filament-panels::resources.role.relation-manager.permissions.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(431, '*', 'filament-panels::resources.role.relation-manager.permissions.table.columns.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(432, '*', 'filament-panels::resources.role.relation-manager.permissions.table.actions.attach.success', '{\"en\": \"Permission attached successfully.|Permissions attached successfully.\", \"fr\": \"Permission attachée avec succès. | Autorisations jointes avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(433, '*', 'filament-panels::resources.role.relation-manager.permissions.table.actions.detach.success', '{\"en\": \"Permission detached successfully.\", \"fr\": \"Permission détachée avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(434, '*', 'filament-panels::resources.role.relation-manager.users.title', '{\"en\": \"Users\", \"fr\": \"Utilisateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(435, '*', 'filament-panels::resources.role.relation-manager.users.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(436, '*', 'filament-panels::resources.role.relation-manager.users.table.columns.email', '{\"en\": \"Email Address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(437, '*', 'filament-panels::resources.role.relation-manager.users.table.actions.attach.success', '{\"en\": \"User attached successfully.|Users attached successfully.\", \"fr\": \"L\'utilisateur s\'est attaché avec succès. | Les utilisateurs ont été attachés avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(438, '*', 'filament-panels::resources.role.relation-manager.users.table.actions.detach.success', '{\"en\": \"User detached successfully.\", \"fr\": \"L\'utilisateur s\'est détaché avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(439, '*', 'filament-panels::resources.permission.navigation.label', '{\"en\": \"Permissions\", \"fr\": \"Autorisation\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(440, '*', 'filament-panels::resources.permission.label', '{\"en\": \"Permission\", \"fr\": \"Autorisation\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(441, '*', 'filament-panels::resources.permission.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(442, '*', 'filament-panels::resources.permission.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(443, '*', 'filament-panels::resources.permission.form.fields.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(444, '*', 'filament-panels::resources.permission.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(445, '*', 'filament-panels::resources.permission.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(446, '*', 'filament-panels::resources.permission.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(447, '*', 'filament-panels::resources.permission.table.actions.edit.success', '{\"en\": \"Permission updated successfully.\", \"fr\": \"Autorisation mise à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(448, '*', 'filament-panels::resources.permission.table.actions.create.success', '{\"en\": \"Permission created successfully.\", \"fr\": \"Autorisation créée avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(449, '*', 'filament-panels::resources.permission.table.actions.delete.success', '{\"en\": \"Permission deleted successfully.\", \"fr\": \"Autorisation supprimée avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(450, '*', 'filament-panels::resources.permission.table.actions.delete.error.title', '{\"en\": \"Sorry, you cannot delete this permission!\", \"fr\": \"Désolé, vous ne pouvez pas supprimer cette autorisation!\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(451, '*', 'filament-panels::resources.permission.table.actions.delete.error.body', '{\"en\": \"It is attached to :roles role!|It is attached to :roles roles!\", \"fr\": \"Il est attaché à: Rôles Rôles! | Il est attaché à: Rôles Rôles!\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(452, '*', 'filament-panels::resources.permission.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(453, '*', 'filament-panels::resources.permission.infolist.entries.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(454, '*', 'filament-panels::resources.permission.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(455, '*', 'filament-panels::resources.permission.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(456, '*', 'filament-panels::resources.permission.relation-manager.roles.title', '{\"en\": \"Roles\", \"fr\": \"Rôles\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(457, '*', 'filament-panels::resources.permission.relation-manager.roles.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(458, '*', 'filament-panels::resources.permission.relation-manager.roles.table.columns.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(459, '*', 'filament-panels::resources.permission.relation-manager.roles.table.actions.attach.success', '{\"en\": \"Role attached successfully.|Roles attached successfully.\", \"fr\": \"Rôle attaché avec succès. | Rôles attachés avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(460, '*', 'filament-panels::resources.permission.relation-manager.roles.table.actions.detach.success', '{\"en\": \"Role detached successfully.\", \"fr\": \"Rôle détaché avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(461, '*', 'filament-panels::resources.permission.relation-manager.users.title', '{\"en\": \"Users\", \"fr\": \"Utilisateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(462, '*', 'filament-panels::resources.permission.relation-manager.users.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(463, '*', 'filament-panels::resources.permission.relation-manager.users.table.columns.email', '{\"en\": \"Email Address\", \"fr\": \"Adresse email\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(464, '*', 'filament-panels::resources.permission.relation-manager.users.table.actions.attach.success', '{\"en\": \"User attached successfully.|Users attached successfully.\", \"fr\": \"L\'utilisateur s\'est attaché avec succès. | Les utilisateurs ont été attachés avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(465, '*', 'filament-panels::resources.permission.relation-manager.users.table.actions.detach.success', '{\"en\": \"User detached successfully.\", \"fr\": \"L\'utilisateur s\'est détaché avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(466, '*', 'filament-panels::resources.config.navigation.label', '{\"en\": \"Configurations\", \"fr\": \"Configurations\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(467, '*', 'filament-panels::resources.config.label', '{\"en\": \"Configuration\", \"fr\": \"Configuration\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(468, '*', 'filament-panels::resources.config.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(469, '*', 'filament-panels::resources.config.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(470, '*', 'filament-panels::resources.config.form.fields.value', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(471, '*', 'filament-panels::resources.config.form.fields.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(472, '*', 'filament-panels::resources.config.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(473, '*', 'filament-panels::resources.config.table.columns.value', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(474, '*', 'filament-panels::resources.config.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(475, '*', 'filament-panels::resources.config.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(476, '*', 'filament-panels::resources.config.table.actions.edit.success', '{\"en\": \"Configuration updated successfully.\", \"fr\": \"Configuration mise à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(477, '*', 'filament-panels::resources.config.table.actions.delete.success', '{\"en\": \"Configuration deleted successfully.\", \"fr\": \"Configuration supprimée avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(478, '*', 'filament-panels::resources.config.table.actions.create.success', '{\"en\": \"Configuration created successfully.\", \"fr\": \"Configuration créée avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(479, '*', 'filament-panels::resources.config.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(480, '*', 'filament-panels::resources.config.infolist.entries.value', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(481, '*', 'filament-panels::resources.config.infolist.entries.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(482, '*', 'filament-panels::resources.config.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(483, '*', 'filament-panels::resources.config.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(484, '*', 'horizon.navigation.label', '{\"en\": \"Horizon\", \"fr\": \"Horizon\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(485, '*', 'horizon.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(486, '*', 'filament-panels::clusters.administrative-units.label', '{\"en\": \"Administrative Unit\", \"fr\": \"Unité administrative\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(487, '*', 'filament-panels::clusters.administrative-units.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(488, '*', 'filament-panels::resources.region.label', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(489, '*', 'filament-panels::resources.region.table.actions.delete.success', '{\"en\": \"Region deleted successfully.\", \"fr\": \"Région supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(490, '*', 'filament-panels::resources.region.table.actions.edit.success', '{\"en\": \"Region updated successfully.\", \"fr\": \"Région mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(491, '*', 'filament-panels::resources.region.table.actions.create.success', '{\"en\": \"Region created successfully.\", \"fr\": \"Région créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(492, '*', 'filament-panels::resources.region.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(493, '*', 'filament-panels::resources.region.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(494, '*', 'filament-panels::resources.region.navigation.label', '{\"en\": \"Regions\", \"fr\": \"Régions\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(495, '*', 'filament-panels::pages/dashboard.filters.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(496, '*', 'filament-panels::resources.department.navigation.label', '{\"en\": \"Departments\", \"fr\": \"Départements\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(497, '*', 'filament-panels::resources.department.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(498, '*', 'filament-panels::resources.department.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(499, '*', 'filament-panels::resources.department.table.actions.create.success', '{\"en\": \"Department created successfully.\", \"fr\": \"Département créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(500, '*', 'filament-panels::resources.department.table.actions.edit.success', '{\"en\": \"Department updated successfully.\", \"fr\": \"Département mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(501, '*', 'filament-panels::resources.department.table.actions.delete.success', '{\"en\": \"Department deleted successfully.\", \"fr\": \"Département supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(502, '*', 'filament-panels::resources.department.form.fields.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(503, '*', 'filament-panels::resources.department.table.columns.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(504, '*', 'filament-panels::resources.department.label', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(505, '*', 'filament-panels::pages/dashboard.filters.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(506, '*', 'filament-panels::resources.municipality.navigation.label', '{\"en\": \"Municipalities\", \"fr\": \"Communes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(507, '*', 'filament-panels::resources.municipality.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(508, '*', 'filament-panels::resources.municipality.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(509, '*', 'filament-panels::resources.municipality.table.actions.create.success', '{\"en\": \"Municipality created successfully.\", \"fr\": \"Commune créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(510, '*', 'filament-panels::resources.municipality.table.actions.edit.success', '{\"en\": \"Municipality updated successfully.\", \"fr\": \"Commune mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(511, '*', 'filament-panels::resources.municipality.table.actions.delete.success', '{\"en\": \"Municipality deleted successfully.\", \"fr\": \"Commune supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(512, '*', 'filament-panels::resources.municipality.form.fields.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(513, '*', 'filament-panels::resources.municipality.table.columns.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(514, '*', 'filament-panels::resources.municipality.label', '{\"en\": \"Municipality\", \"fr\": \"Commune\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);
INSERT INTO `language_lines` (`id`, `group`, `key`, `text`, `metadata`, `namespace`, `created_at`, `updated_at`, `deleted_at`) VALUES
(515, '*', 'filament-panels::pages/dashboard.filters.municipality', '{\"en\": \"Municipality\", \"fr\": \"Commune\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(516, '*', 'filament-panels::resources.municipality.form.fields.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(517, '*', 'filament-panels::resources.municipality.table.columns.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(518, '*', 'filament-panels::resources.indicator.navigation.group', '{\"en\": \"Facilities\", \"fr\": \"Facilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(519, '*', 'filament-panels::resources.indicator.label', '{\"en\": \"Indicator\", \"fr\": \"Indicateur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(520, '*', 'filament-panels::resources.indicator.navigation.label', '{\"en\": \"Indicators\", \"fr\": \"Indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(521, '*', 'filament-panels::resources.indicator-category.navigation.label', '{\"en\": \"Categories\", \"fr\": \"Catégories\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(522, '*', 'filament-panels::resources.indicator-category.label', '{\"en\": \"Category\", \"fr\": \"Catégorie\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(523, '*', 'filament-panels::resources.indicator-category.form.fields.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(524, '*', 'filament-panels::resources.indicator-category.table.columns.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(525, '*', 'filament-panels::resources.indicator.form.fields.facility_type', '{\"en\": \"Facility Type\", \"fr\": \"Facilité Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(526, '*', 'filament-panels::resources.indicator.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(527, '*', 'filament-panels::resources.indicator.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(528, '*', 'filament-panels::resources.indicator.table.columns.category', '{\"en\": \"Category\", \"fr\": \"Catégorie\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(529, '*', 'filament-panels::resources.indicator.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(530, '*', 'filament-panels::resources.indicator.form.fields.category', '{\"en\": \"Category\", \"fr\": \"Catégorie\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(531, '*', 'filament-panels::resources.indicator.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(532, '*', 'filament-panels::resources.indicator.table.actions.delete.success', '{\"en\": \"Indicator deleted successfully.\", \"fr\": \"Indicateur supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(533, '*', 'filament-panels::resources.indicator.table.actions.edit.success', '{\"en\": \"Indicator updated successfully.\", \"fr\": \"Indicateur a mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(534, '*', 'filament-panels::resources.indicator.table.actions.create.success', '{\"en\": \"Indicator created successfully.\", \"fr\": \"Indicateur a créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(535, '*', 'filament-panels::resources.indicator.form.fields.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(536, '*', 'filament-panels::resources.indicator.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(537, '*', 'filament-panels::resources.indicator.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(538, '*', 'filament-panels::resources.indicator.infolist.entries.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(539, '*', 'filament-panels::resources.indicator.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(540, '*', 'filament-panels::resources.indicator.infolist.entries.category', '{\"en\": \"Category\", \"fr\": \"Catégorie\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(541, '*', 'filament-panels::resources.indicator.infolist.entries.filter_by', '{\"en\": \"Filter by\", \"fr\": \"Filtrer par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(542, '*', 'filament-panels::resources.indicator-category.table.actions.create.success', '{\"en\": \"Category created successfully.\", \"fr\": \"Catégorie a créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(543, '*', 'filament-panels::resources.indicator-category.table.actions.edit.success', '{\"en\": \"Category updated successfully.\", \"fr\": \"Catégorie a mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(544, '*', 'filament-panels::resources.indicator-category.table.actions.delete.success', '{\"en\": \"Category deleted successfully.\", \"fr\": \"Catégorie supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(545, '*', 'filament-panels::resources.indicator-category.table.columns.types', '{\"en\": \"Facility Types\", \"fr\": \"Types de facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(546, '*', 'filament-panels::resources.indicator-category.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(547, '*', 'filament-panels::resources.indicator-category.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(548, '*', 'filament-panels::resources.indicator-category.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(549, '*', 'filament-panels::resources.indicator-category.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(550, '*', 'filament-panels::resources.indicator-category.form.fields.types', '{\"en\": \"Facility Types\", \"fr\": \"Types de facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(551, '*', 'filament-panels::resources.indicator-category.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(552, '*', 'filament-panels::resources.indicator-category.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(553, '*', 'filament-panels::resources.indicator-category.infolist.entries.types', '{\"en\": \"Facility Types\", \"fr\": \"Types de facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(554, '*', 'filament-panels::resources.indicator-category.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(555, '*', 'filament-panels::resources.indicator-category.relation-manager.indicators.title', '{\"en\": \"Indicators\", \"fr\": \"Indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(556, '*', 'filament-panels::resources.indicator-category.relation-manager.indicators.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(557, '*', 'filament-panels::resources.indicator-category.relation-manager.indicators.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(558, '*', 'filament-panels::resources.indicator-category.relation-manager.indicators.table.actions.create.success', '{\"en\": \"Indicator created successfully.\", \"fr\": \"Indicateur a créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(559, '*', 'filament-panels::resources.indicator-category.relation-manager.indicators.table.actions.edit.success', '{\"en\": \"Indicator updated successfully.\", \"fr\": \"Indicateur a mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(560, '*', 'filament-panels::resources.indicator-category.relation-manager.indicators.table.actions.delete.success', '{\"en\": \"Indicator deleted successfully.\", \"fr\": \"Indicateur supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(561, '*', 'filament-panels::resources.indicator-category.relation-manager.indicators.label', '{\"en\": \"Indicator\", \"fr\": \"Indicateur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(562, '*', 'filament-panels::resources.indicator.infolist.entries.has_photo', '{\"en\": \"Has photo\", \"fr\": \"A une photo\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(563, '*', 'filament-panels::resources.indicator.infolist.entries.has_condition', '{\"en\": \"Has condition\", \"fr\": \"A un état\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(564, '*', 'filament-panels::resources.indicator.form.fields.public', '{\"en\": \"Public\", \"fr\": \"Public\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(565, '*', 'filament-panels::resources.facility.table.actions.delete.success', '{\"en\": \"Facility deleted successfully.\", \"fr\": \"Facilité supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(566, '*', 'filament-panels::resources.facility.table.actions.edit.success', '{\"en\": \"Facility updated successfully.\", \"fr\": \"Facilité a mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(567, '*', 'filament-panels::resources.facility.table.actions.create.success', '{\"en\": \"Facility created successfully.\", \"fr\": \"Facilité a créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(568, '*', 'filament-panels::resources.facility.navigation.label', '{\"en\": \"Facilities\", \"fr\": \"Facilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(569, '*', 'filament-panels::resources.facility.label', '{\"en\": \"Facility\", \"fr\": \"Facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(570, '*', 'filament-panels::resources.facility.form.fields.municipality', '{\"en\": \"Municipality\", \"fr\": \"Commune\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(571, '*', 'filament-panels::resources.facility.form.fields.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(572, '*', 'filament-panels::resources.facility.form.fields.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(573, '*', 'filament-panels::resources.facility.form.fields.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(574, '*', 'filament-panels::resources.facility.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(575, '*', 'filament-panels::resources.facility.form.fields.latitude', '{\"en\": \"Latitude\", \"fr\": \"Latitude\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(576, '*', 'filament-panels::resources.facility.form.fields.longitude', '{\"en\": \"Longitude\", \"fr\": \"Longitude\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(577, '*', 'filament-panels::resources.facility.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(578, '*', 'filament-panels::resources.facility.table.columns.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(579, '*', 'filament-panels::resources.facility.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(580, '*', 'filament-panels::resources.facility.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(581, '*', 'filament-panels::resources.facility.infolist.entries.municipality', '{\"en\": \"Municipality\", \"fr\": \"Commune\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(582, '*', 'filament-panels::resources.facility.infolist.entries.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(583, '*', 'filament-panels::resources.facility.infolist.entries.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(584, '*', 'filament-panels::resources.facility.infolist.entries.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(585, '*', 'filament-panels::resources.facility.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(586, '*', 'filament-panels::resources.facility.infolist.entries.latitude', '{\"en\": \"Latitude\", \"fr\": \"Latitude\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(587, '*', 'filament-panels::resources.facility.infolist.entries.longitude', '{\"en\": \"Longitude\", \"fr\": \"Longitude\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(588, '*', 'filament-panels::resources.facility.relation-manager.comments.label', '{\"en\": \"Comment\", \"fr\": \"Commentaire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(589, '*', 'filament-panels::resources.facility.relation-manager.comments.title', '{\"en\": \"Comments\", \"fr\": \"Commentaires\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(590, '*', 'filament-panels::resources.facility.relation-manager.comments.form.fields.title', '{\"en\": \"Title\", \"fr\": \"Titre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(591, '*', 'filament-panels::resources.facility.relation-manager.comments.form.fields.content', '{\"en\": \"Content\", \"fr\": \"Contenu\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(592, '*', 'filament-panels::resources.facility.relation-manager.comments.table.columns.title', '{\"en\": \"Title\", \"fr\": \"Titre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(593, '*', 'filament-panels::resources.facility.relation-manager.comments.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(594, '*', 'filament-panels::resources.facility.relation-manager.comments.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(595, '*', 'filament-panels::resources.facility.relation-manager.comments.table.actions.create.success', '{\"en\": \"Comment created successfully.\", \"fr\": \"Commentaire créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(596, '*', 'filament-panels::resources.facility.relation-manager.comments.table.actions.edit.success', '{\"en\": \"Comment updated successfully.\", \"fr\": \"Commentaire mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(597, '*', 'filament-panels::resources.facility.relation-manager.comments.table.actions.delete.success', '{\"en\": \"Comment deleted successfully.\", \"fr\": \"Commentaire supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(598, '*', 'filament-panels::resources.facility.relation-manager.comments.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(599, '*', 'filament-panels::resources.facility.relation-manager.comments.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(600, '*', 'filament-panels::resources.facility.relation-manager.comments.infolist.entries.title', '{\"en\": \"Title\", \"fr\": \"Titre\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(601, '*', 'filament-panels::resources.facility.relation-manager.comments.infolist.entries.content', '{\"en\": \"Content\", \"fr\": \"Contenu\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(602, '*', 'filament-panels::resources.facility.relation-manager.comments.table.columns.user', '{\"en\": \"Added by\", \"fr\": \"Ajouté par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(603, '*', 'filament-panels::resources.facility.relation-manager.comments.infolist.entries.user', '{\"en\": \"Added by\", \"fr\": \"Ajouté par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(604, '*', 'filament-panels::resources.facility.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(605, '*', 'filament-panels::resources.facility.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(606, '*', 'filament-panels::resources.facility.relation-manager.photos.title', '{\"en\": \"Photos\", \"fr\": \"Photos\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(607, '*', 'filament-panels::resources.facility.relation-manager.photos.label', '{\"en\": \"Photo\", \"fr\": \"Photo\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(608, '*', 'filament-panels::resources.facility.relation-manager.photos.form.fields.attachment', '{\"en\": \"Upload Photo\", \"fr\": \"Télécharger une photo\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(609, '*', 'filament-panels::resources.facility.relation-manager.photos.form.fields.name', '{\"en\": \"Photo Name\", \"fr\": \"Photo Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(610, '*', 'filament-panels::resources.facility.relation-manager.photos.form.fields.caption', '{\"en\": \"Caption\", \"fr\": \"Légende\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(611, '*', 'filament-panels::resources.facility.relation-manager.photos.table.columns.attachment', '{\"en\": \"Photo\", \"fr\": \"Photo\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(612, '*', 'filament-panels::resources.facility.relation-manager.photos.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(613, '*', 'filament-panels::resources.facility.relation-manager.photos.table.columns.caption', '{\"en\": \"Caption\", \"fr\": \"Légende\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(614, '*', 'filament-panels::resources.facility.relation-manager.photos.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(615, '*', 'filament-panels::resources.facility.relation-manager.photos.table.actions.delete.success', '{\"en\": \"Photo deleted successfully.\", \"fr\": \"Photo supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(616, '*', 'filament-panels::resources.facility.relation-manager.photos.table.actions.edit.success', '{\"en\": \"Photo updated successfully.\", \"fr\": \"Photo mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(617, '*', 'filament-panels::resources.facility.relation-manager.photos.table.actions.create.success', '{\"en\": \"Photo uploaded successfully.\", \"fr\": \"Photo téléchargée avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(618, '*', 'filament-panels::resources.facility.infolist.entries.tabs.health.photos', '{\"en\": \"Photos\", \"fr\": \"Photos\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(619, '*', 'filament-panels::resources.facility.relation-manager.photos.form.fields.featured', '{\"en\": \"Is featured\", \"fr\": \"Est en vedette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(620, '*', 'filament-panels::resources.facility.relation-manager.photos.table.columns.file_name', '{\"en\": \"Preview\", \"fr\": \"Aperçu\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(621, '*', 'filament-panels::resources.facility.relation-manager.photos.infolist.entries.name', '{\"en\": \"Photo Name\", \"fr\": \"Photo Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(622, '*', 'filament-panels::resources.facility.relation-manager.photos.infolist.entries.user', '{\"en\": \"Added By\", \"fr\": \"Ajouté par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(623, '*', 'filament-panels::resources.facility.relation-manager.photos.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(624, '*', 'filament-panels::resources.facility.relation-manager.photos.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(625, '*', 'filament-panels::resources.facility.relation-manager.photos.infolist.entries.featured', '{\"en\": \"Is featured\", \"fr\": \"Est en vedette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(626, '*', 'filament-panels::resources.facility.relation-manager.photos.table.columns.user', '{\"en\": \"Added By\", \"fr\": \"Ajouté par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(627, '*', 'filament-panels::pages/dashboard.widgets.facility-overview.total-facilities', '{\"en\": \"Total Facilities\", \"fr\": \"Installations totales\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(628, '*', 'filament-panels::pages/dashboard.widgets.facility-overview.health-facilities', '{\"en\": \"Health Facilities\", \"fr\": \"Établissements de santé\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(629, '*', 'filament-panels::pages/dashboard.widgets.facility-overview.schools', '{\"en\": \"Schools\", \"fr\": \"Écoles\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(630, '*', 'filament-panels::resources.facility.pages.map.view_more', '{\"en\": \"View More\", \"fr\": \"Voir plus\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(631, '*', 'filament-panels::pages/dashboard.filters.location', '{\"en\": \"Location\", \"fr\": \"Location\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(632, '*', 'filament-panels::pages/dashboard.filters.indicators', '{\"en\": \"Indicators\", \"fr\": \"Indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(633, '*', 'filament-panels::pages/dashboard.filters.type', '{\"en\": \"Facility Type\", \"fr\": \"Facilité Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(634, '*', 'filament-panels::pages/dashboard.widgets.map.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(635, '*', 'filament-panels::pages/dashboard.widgets.facility-types-chart.heading', '{\"en\": \"Facility Types\", \"fr\": \"Types de facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(636, '*', 'filament-panels::resources.facility.navigation.group', '{\"en\": \"Facilities\", \"fr\": \"Facilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(637, '*', 'filament-panels::resources.facility-type.navigation.label', '{\"en\": \"Types\", \"fr\": \"Espèces\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(638, '*', 'filament-panels::resources.facility-type.label', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(639, '*', 'filament-panels::resources.facility-type.navigation.group', '{\"en\": \"Facilities\", \"fr\": \"Facilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(640, '*', 'filament-panels::resources.facility-type.form.fields.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(641, '*', 'filament-panels::resources.facility-type.form.fields.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(642, '*', 'filament-panels::resources.facility-type.table.columns.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(643, '*', 'filament-panels::resources.facility-type.table.columns.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(644, '*', 'filament-panels::resources.facility-type.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(645, '*', 'filament-panels::resources.facility-type.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(646, '*', 'filament-panels::resources.facility-type.table.actions.delete.success', '{\"en\": \"Facility type deleted successfully.\", \"fr\": \"Le type d\'facilité a été supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(647, '*', 'filament-panels::resources.facility-type.table.actions.edit.success', '{\"en\": \"Facility type updated successfully.\", \"fr\": \"Le type d\'facilité a été mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(648, '*', 'filament-panels::resources.facility-type.table.actions.create.success', '{\"en\": \"Facility type created successfully.\", \"fr\": \"Type d\'facilité créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(649, '*', 'filament-panels::resources.facility-type.table.actions.delete.error.title', '{\"en\": \"Sorry, you cannot delete this facility type!\", \"fr\": \"Désolé, vous ne pouvez pas supprimer ce type d\'facilité!\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(650, '*', 'filament-panels::resources.facility-type.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(651, '*', 'filament-panels::resources.facility-type.infolist.entries.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(652, '*', 'filament-panels::resources.facility-type.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(653, '*', 'filament-panels::resources.facility-type.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(654, '*', 'filament-panels::resources.facility-type.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(655, '*', 'filament-panels::resources.facility-type.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(656, '*', 'filament-panels::admin.navigation.facilities', '{\"en\": \"Facilities\", \"fr\": \"Facilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(657, '*', 'filament-panels::admin.navigation.system', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(658, '*', 'filament-panels::admin.navigation.settings', '{\"en\": \"Settings\", \"fr\": \"Paramètres\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(659, '*', 'filament-panels::resources.indicator-category.infolist.entries.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(660, '*', 'filament-panels::resources.indicator-category.table.filters.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(661, '*', 'filament-panels::pages/dashboard.widgets.facility-overview.total-types', '{\"en\": \"Facility Types\", \"fr\": \"Types de facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(662, '*', 'filament-panels::resources.indicator-category.table.filters.types', '{\"en\": \"Facility Types\", \"fr\": \"Types de facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(663, '*', 'filament-panels::resources.indicator.form.fields.options', '{\"en\": \"Options\", \"fr\": \"Possibilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(664, '*', 'filament-panels::resources.indicator.form.fields.options.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(665, '*', 'filament-panels::resources.indicator.form.fields.options.label', '{\"en\": \"Add option\", \"fr\": \"Ajouter une option\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(666, '*', 'filament-panels::resources.indicator.infolist.entries.options.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(667, '*', 'filament-panels::resources.indicator.infolist.entries.options', '{\"en\": \"Options\", \"fr\": \"Possibilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(668, '*', 'filament-panels::resources.indicator.infolist.entries.public', '{\"en\": \"Public\", \"fr\": \"Public\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(669, '*', 'filament-panels::resources.indicator.infolist.entries.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(670, '*', 'filament-panels::resources.indicator.infolist.entries.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(671, '*', 'filament-panels::resources.indicator.infolist.entries.category', '{\"en\": \"Category\", \"fr\": \"Catégorie\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(672, '*', 'filament-panels::resources.indicator.infolist.entries.facility_type', '{\"en\": \"Facility Type\", \"fr\": \"Facilité Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(673, '*', 'filament-panels::pages/dashboard.widgets.facility-overview.total-categories', '{\"en\": \"Indicator Categories\", \"fr\": \"Catégories d’indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(674, '*', 'filament-panels::pages/dashboard.widgets.facility-overview.total-indicators', '{\"en\": \"Total Indicators\", \"fr\": \"Indicateurs totaux\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(675, '*', 'filament-panels::resources.facility-type.table.filters.countries', '{\"en\": \"Countries\", \"fr\": \"Pays\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(676, '*', 'filament-panels::resources.indicator.table.filters.category', '{\"en\": \"Category\", \"fr\": \"Catégorie\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(677, '*', 'filament-panels::resources.facility.infolist.entries.indicators.file', '{\"en\": \"View File\", \"fr\": \"Afficher le fichier\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(678, '*', 'filament-panels::resources.indicator.form.fields.featured', '{\"en\": \"Is featured\", \"fr\": \"Est en vedette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(679, '*', 'filament-panels::resources.indicator.infolist.entries.featured', '{\"en\": \"Is featured\", \"fr\": \"Est en vedette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(680, '*', 'filament-panels::resources.indicator.table.columns.facility_type', '{\"en\": \"Facility Type\", \"fr\": \"Facilité Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(681, '*', 'filament-panels::resources.indicator.table.filters.facility_type', '{\"en\": \"Facility Type\", \"fr\": \"Facilité Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(682, '*', 'filament-panels::clusters.administrative-units.navigation.label', '{\"en\": \"Administrative Units\", \"fr\": \"Unités Administratives\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(683, '*', 'filament-panels::resources.indicator.form.fields.filter_by', '{\"en\": \"Filter By\", \"fr\": \"Filtrer Par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(684, '*', 'filament-panels::resources.indicator.infolist.entries.filter_by', '{\"en\": \"Filter By\", \"fr\": \"Filtrer Par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(685, '*', 'filament-panels::resources.indicator.table.filters.public', '{\"en\": \"Public\", \"fr\": \"Public\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(686, '*', 'filament-panels::resources.indicator.table.filters.featured', '{\"en\": \"Is featured\", \"fr\": \"Est en vedette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(687, '*', 'filament-panels::resources.indicator.table.filters.filter_by', '{\"en\": \"Filter By\", \"fr\": \"Filtrer Par\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(688, '*', 'filament-panels::resources.facility.relation-manager.photos.table.filters.featured', '{\"en\": \"Is featured\", \"fr\": \"Est en vedette\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(689, '*', 'filament-panels::resources.indicator.form.fields.mandatory', '{\"en\": \"Mandatory\", \"fr\": \"Obligatoire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(690, '*', 'filament-panels::resources.indicator.infolist.entries.mandatory', '{\"en\": \"Mandatory\", \"fr\": \"Obligatoire\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(691, '*', 'filament-panels::resources.indicator.form.fields.options.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(692, '*', 'filament-panels::resources.indicator-category.form.fields.description', '{\"en\": \"Description\", \"fr\": null}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(693, '*', 'filament-panels::resources.indicator-category.infolist.entries.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(694, '*', 'filament-panels::pages/dashboard.widgets.map.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(695, '*', 'filament-panels::pages/dashboard.widgets.map.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(696, '*', 'filament-panels::pages/dashboard.loading', '{\"en\": \"Loading facilities\", \"fr\": \"Chargement de facilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(697, '*', 'filament-panels::resources.facility.dashboard.grid.no-result.title', '{\"en\": \"No facility matched your filter criteria.\", \"fr\": \"Aucun établissement ne correspond à vos critères de filtrage.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(698, '*', 'filament-panels::resources.facility.dashboard.grid.no-result.subtitle', '{\"en\": \"Please try again with a different filter criteria.\", \"fr\": \"Veuillez réessayer avec des critères de filtrage différents.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(699, '*', 'filament-panels::resources.facility.dashboard.grid.view_more', '{\"en\": \"View More\", \"fr\": \"Voir Plus\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(700, '*', 'filament-panels::resources.facility.table.filters.municipality', '{\"en\": \"Municipality\", \"fr\": \"Commune\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(701, '*', 'filament-panels::resources.facility.table.filters.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(702, '*', 'filament-panels::resources.facility.table.filters.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(703, '*', 'filament-panels::resources.indicator.relation-manager.values.title', '{\"en\": \"Values\", \"fr\": \"Valeurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(704, '*', 'filament-panels::resources.indicator.relation-manager.values.label', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(705, '*', 'filament-panels::resources.indicator.relation-manager.values.table.columns.facility', '{\"en\": \"Facility\", \"fr\": \"Facilité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(706, '*', 'filament-panels::resources.indicator.relation-manager.values.table.columns.value', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(707, '*', 'filament-panels::resources.indicator.relation-manager.values.table.filters.options', '{\"en\": \"Options\", \"fr\": \"Possibilités\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(708, '*', 'filament-panels::resources.indicator.table.filters.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(709, '*', 'filament-panels::resources.dashboard-widget.navigation.label', '{\"en\": \"Dashboard Widgets\", \"fr\": \"Widgets du tableau de bord\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(710, '*', 'filament-panels::resources.dashboard-widget.form.fields.indicators', '{\"en\": \"Indicators\", \"fr\": \"Indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(711, '*', 'filament-panels::resources.dashboard-widget.form.fields.title', '{\"en\": \"Title\", \"fr\": \"Title\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(712, '*', 'filament-panels::resources.dashboard-widget.table.actions.create.success', '{\"en\": \"Widget created successfully.\", \"fr\": \"Widget créé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(713, '*', 'filament-panels::resources.dashboard-widget.form.fields.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(714, '*', 'filament-panels::resources.dashboard-widget.form.fields.public', '{\"en\": \"Public\", \"fr\": \"Public\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(715, '*', 'filament-panels::resources.dashboard-widget.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(716, '*', 'filament-panels::resources.dashboard-widget.label', '{\"en\": \"Widget\", \"fr\": null}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(717, '*', 'filament-panels::resources.dashboard-widget.table.actions.delete.success', '{\"en\": \"Widget deleted successfully.\", \"fr\": \"Widget supprimé avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(718, '*', 'filament-panels::resources.dashboard-widget.table.actions.edit.success', '{\"en\": \"Widget updated successfully.\", \"fr\": \"Widget mis à jour avec succès.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(719, '*', 'filament-panels::resources.dashboard-widget.table.columns.public', '{\"en\": \"Public\", \"fr\": \"Public\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(720, '*', 'filament-panels::resources.dashboard-widget.table.columns.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(721, '*', 'filament-panels::resources.dashboard-widget.table.columns.title', '{\"en\": \"Title\", \"fr\": \"Title\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(722, '*', 'filament-panels::resources.dashboard-widget.table.columns.indicators', '{\"en\": \"Indicators\", \"fr\": \"Indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(723, '*', 'filament-panels::resources.dashboard-widget.table.columns.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(724, '*', 'filament-panels::resources.dashboard-widget.table.columns.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(725, '*', 'filament-panels::resources.dashboard-widget.infolist.entries.updated_at', '{\"en\": \"Updated At\", \"fr\": \"Mis à jour à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(726, '*', 'filament-panels::resources.dashboard-widget.infolist.entries.created_at', '{\"en\": \"Created At\", \"fr\": \"Créé à\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(727, '*', 'filament-panels::resources.dashboard-widget.infolist.entries.indicators', '{\"en\": \"Indicators\", \"fr\": \"Indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(728, '*', 'filament-panels::resources.dashboard-widget.infolist.entries.title', '{\"en\": \"Title\", \"fr\": \"Title\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(729, '*', 'filament-panels::resources.dashboard-widget.infolist.entries.description', '{\"en\": \"Description\", \"fr\": \"Description\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(730, '*', 'filament-panels::resources.dashboard-widget.infolist.entries.public', '{\"en\": \"Public\", \"fr\": \"Public\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(731, '*', 'filament-panels::resources.dashboard-widget.form.fields.columns', '{\"en\": \"Columns\", \"fr\": \"Colonnes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(732, '*', 'filament-panels::resources.dashboard-widget.infolist.entries.columns', '{\"en\": \"Columns\", \"fr\": \"Colonnes\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(733, '*', 'filament-panels::resources.dashboard-widget.table.filters.public', '{\"en\": \"Public\", \"fr\": \"Public\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(734, '*', 'filament-panels::resources.dashboard-widget.table.filters.indicators', '{\"en\": \"Indicators\", \"fr\": \"Indicateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(735, '*', 'filament-panels::pages/dashboard.actions.download-data.label', '{\"en\": \"Download Data\", \"fr\": \"Télécharger les données\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(736, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.name', '{\"en\": \"Facility Name\", \"fr\": \"Facilité Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(737, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.type', '{\"en\": \"Facility Type\", \"fr\": \"Facilité Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(738, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.latitude', '{\"en\": \"Latitude\", \"fr\": \"Latitude\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(739, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.longitude', '{\"en\": \"Longitude\", \"fr\": \"Longitude\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(740, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.municipality', '{\"en\": \"Municipality\", \"fr\": \"Commune\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(741, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.department', '{\"en\": \"Department\", \"fr\": \"Département\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(742, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.region', '{\"en\": \"Region\", \"fr\": \"Région\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(743, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.indicators.true', '{\"en\": \"True\", \"fr\": \"Vrai\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(744, '*', 'filament-panels::pages/dashboard.actions.download-data.columns.indicators.false', '{\"en\": \"False\", \"fr\": \"Faux\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(745, '*', 'filament-panels::pages/dashboard.actions.download-data.no-data', '{\"en\": \"Sorry, there is no data to export.\", \"fr\": \"Désolé, il n\'y a pas de données à exporter.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(746, '*', 'filament-panels::resources.user.infolist.entries.direct_permissions', '{\"en\": \"Direct Permissions\", \"fr\": \"Autorisation directe\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(747, '*', 'filament-panels::resources.user.infolist.entries.permissions_via_role', '{\"en\": \"Permissions via Role\", \"fr\": \"Autorisations via le rôle\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(748, '*', 'filament-panels::resources.role.table.columns.permissions', '{\"en\": \"Permissions\", \"fr\": \"Autorisation\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(749, '*', 'filament-panels::resources.role.table.columns.users', '{\"en\": \"Users\", \"fr\": \"Utilisateurs\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(750, '*', 'filament-panels::admin.plugins.activity-logs.navigation.group', '{\"en\": \"System\", \"fr\": \"Système\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(751, '*', 'filament-panels::admin.plugins.activity-logs.label', '{\"en\": \"Log\", \"fr\": \"Journal\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(752, '*', 'filament-panels::admin.plugins.activity-logs.label.plural', '{\"en\": \"Activity Logs\", \"fr\": \"Journaux d\'activité\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(753, '*', 'filament-panels::resources.indicator.form.fields.options.type', '{\"en\": \"Type\", \"fr\": \"Taper\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(754, '*', 'filament-panels::resources.facility.infolist.entries.indicators.composite.name', '{\"en\": \"Name\", \"fr\": \"Nom\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(755, '*', 'filament-panels::resources.facility.infolist.entries.indicators.composite.value', '{\"en\": \"Value\", \"fr\": \"Valeur\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(756, '*', 'filament-panels::resources.dashboard-widget.table.actions.create.error', '{\"en\": \"Sorry, this indicator has non-numerical data.\", \"fr\": \"Désolé, cet indicateur contient des données non numériques.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(757, '*', 'filament-panels::resources.dashboard-widget.table.actions.create.error.numbers', '{\"en\": \"Only indicators of number type can be selected when assigning multiple indicators.\", \"fr\": \"Seuls les indicateurs de numéro type peuvent être sélectionnés lors de l\'attribution de plusieurs indicateurs.\"}', NULL, '*', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);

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
(4, '2022_01_25_010712_create_language_lines_table', 1),
(5, '2025_03_03_114159_create_permission_tables', 1),
(6, '2025_03_03_132034_create_activity_log_table', 1),
(7, '2025_03_03_132035_add_event_column_to_activity_log_table', 1),
(8, '2025_03_03_132036_add_batch_uuid_column_to_activity_log_table', 1),
(9, '2025_03_04_013705_add_welcome_valid_until_field_to_users_table', 1),
(10, '2025_03_04_020123_create_configs_table', 1),
(11, '2025_03_05_220039_create_notifications_table', 1),
(12, '2025_03_21_004731_create_regions_table', 1),
(13, '2025_03_21_044057_create_departments_table', 1),
(14, '2025_03_21_060105_create_municipalities_table', 1),
(15, '2025_03_28_005858_create_facility_types_table', 1),
(16, '2025_03_28_041824_create_facilities_table', 1),
(17, '2025_03_30_211840_create_facility_comments_table', 1),
(18, '2025_03_31_042426_create_facility_photos_table', 1),
(19, '2025_04_01_002216_add_coordinates_to_facility_photos_table', 1),
(20, '2025_04_16_032755_create_indicator_categories_table', 1),
(21, '2025_04_16_040041_create_facility_type_indicator_category_table', 1),
(22, '2025_04_17_014240_create_indicators_table', 1),
(23, '2025_04_17_022432_create_indicator_options_table', 1),
(24, '2025_04_19_051125_create_facility_indicator_values_table', 1),
(25, '2025_05_08_200411_create_dashboard_widgets_table', 1),
(26, '2025_05_24_003635_add_type_to_indicator_options_table', 1),
(27, '2025_05_27_180009_drop_indicator_id_from_dashboard_widgets_table', 1),
(28, '2025_05_27_181903_create_dashboard_widget_indicator_table', 1),
(29, '2025_05_28_160049_add_soft_deletes_to_facility_indicator_values_table', 1),
(30, '2025_05_30_224525_create_imports_table', 1),
(31, '2025_05_30_224527_create_failed_import_rows_table', 1),
(32, '2025_06_02_222441_create_general-settings_table', 1),
(33, '2025_06_02_222442_add_logo_favicon_columns_to_general_settings_table', 1),
(34, '2025_07_10_003649_add_range_fields_to_indicator_options_table', 1),
(35, '2025_07_23_225844_change_value_to_json_in_facility_indicator_values_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `municipalities`
--

CREATE TABLE `municipalities` (
  `id` bigint UNSIGNED NOT NULL,
  `region_id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `description`, `guard_name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'View Permissions', 'View Permissions - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(2, 'View A Permission', 'View A Permission - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(3, 'Create A Permission', 'Add Permission - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(4, 'Update A Permission', 'Edit Permission - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(5, 'Delete A Permission', 'Delete Permission - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(6, 'View Roles', 'View Roles - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(7, 'View A Role', 'View A Role - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(8, 'Create A Role', 'Add Role - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(9, 'Update A Role', 'Edit Role - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(10, 'Delete A Role', 'Delete Role - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(11, 'View Configurations', 'View Configurations - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(12, 'View A Configuration', 'View A Configuration - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(13, 'Create A Configuration', 'Add Configuration - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(14, 'Update A Configuration', 'Edit Configuration - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(15, 'Delete A Configuration', 'Delete Configuration - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(16, 'View Administrative Units', 'View Administrative Units - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(17, 'View An Administrative Unit', 'View An Administrative Unit - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(18, 'Create An Administrative Unit', 'Add An Administrative Unit - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(19, 'Update An Administrative Unit', 'Edit An Administrative Unit - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(20, 'Delete An Administrative Unit', 'Delete An Administrative Unit - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(21, 'View Horizon', 'View Horizon - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(22, 'View Translations', 'View Translations - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(23, 'View A Translation', 'View A Translation - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(24, 'Create A Translation', 'Add Translation - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(25, 'Update A Translation', 'Edit Translation - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(26, 'Delete A Translation', 'Delete Translation - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(27, 'View Users', 'View Users - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(28, 'View A User', 'View A User - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(29, 'Create A User', 'Add User - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(30, 'Update A User', 'Edit User - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(31, 'Delete A User', 'Delete User - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(32, 'View Facilities', 'View Facilities', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(33, 'View A Facility', 'View A Facility', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(34, 'Create A Facility', 'Add Facility', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(35, 'Update A Facility', 'Edit Facility', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(36, 'Delete A Facility', 'Delete Facility', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(37, 'View Indicators', 'View Indicators - Facilities', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(38, 'View A Indicator', 'View A Indicator - Facilities', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(39, 'Create A Indicator', 'Add Indicator - Facilities', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(40, 'Update A Indicator', 'Edit Indicator - Facilities', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(41, 'Delete A Indicator', 'Delete Indicator - Facilities', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(42, 'View Dashboard Widgets', 'View Dashboard Widgets - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(43, 'View A Dashboard Widget', 'View A Dashboard Widget - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(44, 'Create A Dashboard Widget', 'Add Dashboard Widget - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(45, 'Update A Dashboard Widget', 'Edit Dashboard Widget - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(46, 'Delete A Dashboard Widget', 'Delete Dashboard Widget - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(47, 'View Activity Logs', 'View Activity Logs - System', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `regions`
--

CREATE TABLE `regions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `regions`
--

INSERT INTO `regions` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Agadez', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(2, 'Diffa', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(3, 'Dosso', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(4, 'Maradi', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(5, 'Tahoua', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(6, 'Tillabéri', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL),
(7, 'Zinder', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `guard_name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Super Admin', 'Super administrator access', 'web', '2025-09-17 09:23:34', '2025-09-17 09:23:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `welcome_valid_until` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `welcome_valid_until`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Joshua', 'joshujohn03@gmail.com', NULL, '$2y$12$PZYtezCiSJCE5tvQbhjIqOwB6jW2AS8k37RyHOi1K5D.vDwxk4tAW', 'FgmI1TteLNJer1HPfH0BmiTcbR8UleVtx2KYuXoq0os17B3juG3gKdl5gLB9', NULL, '2025-09-17 09:24:27', '2025-09-17 09:24:27', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject` (`subject_type`,`subject_id`),
  ADD KEY `causer` (`causer_type`,`causer_id`),
  ADD KEY `activity_log_log_name_index` (`log_name`);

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
-- Indexes for table `configs`
--
ALTER TABLE `configs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dashboard_widgets`
--
ALTER TABLE `dashboard_widgets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dashboard_widget_indicator`
--
ALTER TABLE `dashboard_widget_indicator`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dashboard_widget_indicator_dashboard_widget_id_foreign` (`dashboard_widget_id`),
  ADD KEY `dashboard_widget_indicator_indicator_id_foreign` (`indicator_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `departments_region_id_foreign` (`region_id`);

--
-- Indexes for table `facilities`
--
ALTER TABLE `facilities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `facilities_facility_type_id_foreign` (`facility_type_id`),
  ADD KEY `facilities_region_id_foreign` (`region_id`),
  ADD KEY `facilities_department_id_foreign` (`department_id`),
  ADD KEY `facilities_municipality_id_foreign` (`municipality_id`);

--
-- Indexes for table `facility_comments`
--
ALTER TABLE `facility_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `facility_comments_facility_id_foreign` (`facility_id`),
  ADD KEY `facility_comments_user_id_foreign` (`user_id`);

--
-- Indexes for table `facility_indicator_values`
--
ALTER TABLE `facility_indicator_values`
  ADD PRIMARY KEY (`id`),
  ADD KEY `facility_indicator_values_facility_id_foreign` (`facility_id`),
  ADD KEY `facility_indicator_values_indicator_id_foreign` (`indicator_id`);

--
-- Indexes for table `facility_photos`
--
ALTER TABLE `facility_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `facility_photos_facility_id_foreign` (`facility_id`),
  ADD KEY `facility_photos_user_id_foreign` (`user_id`),
  ADD KEY `facility_photos_order_column_index` (`order_column`);

--
-- Indexes for table `facility_types`
--
ALTER TABLE `facility_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `facility_type_indicator_category`
--
ALTER TABLE `facility_type_indicator_category`
  ADD PRIMARY KEY (`facility_type_id`,`indicator_category_id`),
  ADD KEY `facility_type_indicator_category_indicator_category_id_foreign` (`indicator_category_id`);

--
-- Indexes for table `failed_import_rows`
--
ALTER TABLE `failed_import_rows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `failed_import_rows_import_id_foreign` (`import_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `imports`
--
ALTER TABLE `imports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `imports_user_id_foreign` (`user_id`);

--
-- Indexes for table `indicators`
--
ALTER TABLE `indicators`
  ADD PRIMARY KEY (`id`),
  ADD KEY `indicators_facility_type_id_foreign` (`facility_type_id`),
  ADD KEY `indicators_category_id_foreign` (`category_id`);

--
-- Indexes for table `indicator_categories`
--
ALTER TABLE `indicator_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `indicator_options`
--
ALTER TABLE `indicator_options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `indicator_options_indicator_id_foreign` (`indicator_id`);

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
-- Indexes for table `language_lines`
--
ALTER TABLE `language_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `language_lines_group_index` (`group`),
  ADD KEY `language_lines_namespace_index` (`namespace`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `municipalities`
--
ALTER TABLE `municipalities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `municipalities_region_id_foreign` (`region_id`),
  ADD KEY `municipalities_department_id_foreign` (`department_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_deleted_at_unique` (`name`,`guard_name`,`deleted_at`);

--
-- Indexes for table `regions`
--
ALTER TABLE `regions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_deleted_at_unique` (`name`,`guard_name`,`deleted_at`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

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
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `configs`
--
ALTER TABLE `configs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `dashboard_widgets`
--
ALTER TABLE `dashboard_widgets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dashboard_widget_indicator`
--
ALTER TABLE `dashboard_widget_indicator`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `facilities`
--
ALTER TABLE `facilities`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `facility_comments`
--
ALTER TABLE `facility_comments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `facility_indicator_values`
--
ALTER TABLE `facility_indicator_values`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `facility_photos`
--
ALTER TABLE `facility_photos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `facility_types`
--
ALTER TABLE `facility_types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_import_rows`
--
ALTER TABLE `failed_import_rows`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `imports`
--
ALTER TABLE `imports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `indicators`
--
ALTER TABLE `indicators`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `indicator_categories`
--
ALTER TABLE `indicator_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `indicator_options`
--
ALTER TABLE `indicator_options`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `language_lines`
--
ALTER TABLE `language_lines`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=758;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `municipalities`
--
ALTER TABLE `municipalities`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `regions`
--
ALTER TABLE `regions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dashboard_widget_indicator`
--
ALTER TABLE `dashboard_widget_indicator`
  ADD CONSTRAINT `dashboard_widget_indicator_dashboard_widget_id_foreign` FOREIGN KEY (`dashboard_widget_id`) REFERENCES `dashboard_widgets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dashboard_widget_indicator_indicator_id_foreign` FOREIGN KEY (`indicator_id`) REFERENCES `indicators` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `departments`
--
ALTER TABLE `departments`
  ADD CONSTRAINT `departments_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `facilities`
--
ALTER TABLE `facilities`
  ADD CONSTRAINT `facilities_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `facilities_facility_type_id_foreign` FOREIGN KEY (`facility_type_id`) REFERENCES `facility_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `facilities_municipality_id_foreign` FOREIGN KEY (`municipality_id`) REFERENCES `municipalities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `facilities_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `facility_comments`
--
ALTER TABLE `facility_comments`
  ADD CONSTRAINT `facility_comments_facility_id_foreign` FOREIGN KEY (`facility_id`) REFERENCES `facilities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `facility_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `facility_indicator_values`
--
ALTER TABLE `facility_indicator_values`
  ADD CONSTRAINT `facility_indicator_values_facility_id_foreign` FOREIGN KEY (`facility_id`) REFERENCES `facilities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `facility_indicator_values_indicator_id_foreign` FOREIGN KEY (`indicator_id`) REFERENCES `indicators` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `facility_photos`
--
ALTER TABLE `facility_photos`
  ADD CONSTRAINT `facility_photos_facility_id_foreign` FOREIGN KEY (`facility_id`) REFERENCES `facilities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `facility_photos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `facility_type_indicator_category`
--
ALTER TABLE `facility_type_indicator_category`
  ADD CONSTRAINT `facility_type_indicator_category_facility_type_id_foreign` FOREIGN KEY (`facility_type_id`) REFERENCES `facility_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `facility_type_indicator_category_indicator_category_id_foreign` FOREIGN KEY (`indicator_category_id`) REFERENCES `indicator_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `failed_import_rows`
--
ALTER TABLE `failed_import_rows`
  ADD CONSTRAINT `failed_import_rows_import_id_foreign` FOREIGN KEY (`import_id`) REFERENCES `imports` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `imports`
--
ALTER TABLE `imports`
  ADD CONSTRAINT `imports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `indicators`
--
ALTER TABLE `indicators`
  ADD CONSTRAINT `indicators_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `indicator_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `indicators_facility_type_id_foreign` FOREIGN KEY (`facility_type_id`) REFERENCES `facility_types` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `indicator_options`
--
ALTER TABLE `indicator_options`
  ADD CONSTRAINT `indicator_options_indicator_id_foreign` FOREIGN KEY (`indicator_id`) REFERENCES `indicators` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `municipalities`
--
ALTER TABLE `municipalities`
  ADD CONSTRAINT `municipalities_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `municipalities_region_id_foreign` FOREIGN KEY (`region_id`) REFERENCES `regions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
