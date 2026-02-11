-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Feb 11, 2026 at 09:01 AM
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
-- Database: `makueni_west_diocese_dev`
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
(1, 'default', 'created', 'module_group', 'created', 1, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-dashboard-line\", \"name\": \"Overview\", \"slug\": \"diocese-overview\", \"order\": 1, \"is_active\": true, \"description\": null, \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(2, 'default', 'created', 'module_group', 'created', 2, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-building-line\", \"name\": \"Churches\", \"slug\": \"diocese-churches\", \"order\": 2, \"is_active\": true, \"description\": null, \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(3, 'default', 'created', 'module_group', 'created', 3, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-money-dollar-circle-line\", \"name\": \"Finance\", \"slug\": \"diocese-finance\", \"order\": 3, \"is_active\": true, \"description\": null, \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(4, 'default', 'created', 'module_group', 'created', 4, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-calendar-event-line\", \"name\": \"Programs\", \"slug\": \"diocese-programs\", \"order\": 4, \"is_active\": true, \"description\": null, \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(5, 'default', 'created', 'module_group', 'created', 5, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-settings-3-line\", \"name\": \"Settings\", \"slug\": \"diocese-settings\", \"order\": 5, \"is_active\": true, \"description\": null, \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(6, 'default', 'created', 'module_group', 'created', 6, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-dashboard-line\", \"name\": \"Overview\", \"slug\": \"region-overview\", \"order\": 1, \"is_active\": true, \"description\": null, \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(7, 'default', 'created', 'module_group', 'created', 7, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-building-line\", \"name\": \"Churches\", \"slug\": \"region-churches\", \"order\": 2, \"is_active\": true, \"description\": null, \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(8, 'default', 'created', 'module_group', 'created', 8, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-money-dollar-circle-line\", \"name\": \"Finance\", \"slug\": \"region-finance\", \"order\": 3, \"is_active\": true, \"description\": null, \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(9, 'default', 'created', 'module_group', 'created', 9, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-calendar-event-line\", \"name\": \"Programs\", \"slug\": \"region-programs\", \"order\": 4, \"is_active\": true, \"description\": null, \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(10, 'default', 'created', 'module_group', 'created', 10, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-settings-3-line\", \"name\": \"Settings\", \"slug\": \"region-settings\", \"order\": 5, \"is_active\": true, \"description\": null, \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(11, 'default', 'created', 'module_group', 'created', 11, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-dashboard-line\", \"name\": \"Overview\", \"slug\": \"church-overview\", \"order\": 1, \"is_active\": true, \"description\": null, \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(12, 'default', 'created', 'module_group', 'created', 12, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-group-line\", \"name\": \"Members\", \"slug\": \"church-members\", \"order\": 2, \"is_active\": true, \"description\": null, \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(13, 'default', 'created', 'module_group', 'created', 13, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-money-dollar-circle-line\", \"name\": \"Finance\", \"slug\": \"church-finance\", \"order\": 3, \"is_active\": true, \"description\": null, \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(14, 'default', 'created', 'module_group', 'created', 14, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-calendar-event-line\", \"name\": \"Programs\", \"slug\": \"church-programs\", \"order\": 4, \"is_active\": true, \"description\": null, \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(15, 'default', 'created', 'module_group', 'created', 15, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-settings-3-line\", \"name\": \"Settings\", \"slug\": \"church-settings\", \"order\": 5, \"is_active\": true, \"description\": null, \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:24', '2026-01-22 16:42:24'),
(16, 'default', 'created', 'super_admin_config', 'created', 1, NULL, NULL, '{\"attributes\": {\"user_id\": 1, \"global_access\": true, \"primary_territory_id\": 2, \"default_territory_type\": \"diocese\"}}', NULL, '2026-01-22 16:42:41', '2026-01-22 16:42:41'),
(17, 'default', 'created', 'module_group', 'created', 16, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-dashboard-line\", \"name\": \"Overview\", \"slug\": \"diocese-overview\", \"order\": 1, \"is_active\": true, \"description\": \"Dashboard, reports, and analytics\", \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(18, 'default', 'created', 'module_group', 'created', 17, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-building-line\", \"name\": \"Churches\", \"slug\": \"diocese-churches\", \"order\": 2, \"is_active\": true, \"description\": \"Manage churches across the diocese\", \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(19, 'default', 'created', 'module_group', 'created', 18, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-money-dollar-circle-line\", \"name\": \"Finance\", \"slug\": \"diocese-finance\", \"order\": 3, \"is_active\": true, \"description\": \"Financial operations and reporting\", \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(20, 'default', 'created', 'module_group', 'created', 19, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-calendar-event-line\", \"name\": \"Programs\", \"slug\": \"diocese-programs\", \"order\": 4, \"is_active\": true, \"description\": \"Initiatives, events, and activities\", \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(21, 'default', 'created', 'module_group', 'created', 20, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-settings-3-line\", \"name\": \"Settings\", \"slug\": \"diocese-settings\", \"order\": 5, \"is_active\": true, \"description\": \"Communications and system settings\", \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(22, 'default', 'created', 'module_group', 'created', 21, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-dashboard-line\", \"name\": \"Overview\", \"slug\": \"region-overview\", \"order\": 1, \"is_active\": true, \"description\": \"Regional dashboard and analytics\", \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(23, 'default', 'created', 'module_group', 'created', 22, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-building-line\", \"name\": \"Churches\", \"slug\": \"region-churches\", \"order\": 2, \"is_active\": true, \"description\": \"Monitor churches in the region\", \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(24, 'default', 'created', 'module_group', 'created', 23, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-money-dollar-circle-line\", \"name\": \"Finance\", \"slug\": \"region-finance\", \"order\": 3, \"is_active\": true, \"description\": \"Regional financial operations\", \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(25, 'default', 'created', 'module_group', 'created', 24, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-calendar-event-line\", \"name\": \"Programs\", \"slug\": \"region-programs\", \"order\": 4, \"is_active\": true, \"description\": \"Regional programs and events\", \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(26, 'default', 'created', 'module_group', 'created', 25, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-settings-3-line\", \"name\": \"Settings\", \"slug\": \"region-settings\", \"order\": 5, \"is_active\": true, \"description\": \"Regional communications and settings\", \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(27, 'default', 'created', 'module_group', 'created', 26, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-dashboard-line\", \"name\": \"Overview\", \"slug\": \"subregion-overview\", \"order\": 1, \"is_active\": true, \"description\": \"Subregional dashboard and analytics\", \"territory_scope\": \"subregion\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(28, 'default', 'created', 'module_group', 'created', 27, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-building-line\", \"name\": \"Churches\", \"slug\": \"subregion-churches\", \"order\": 2, \"is_active\": true, \"description\": \"Monitor churches in the subregion\", \"territory_scope\": \"subregion\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(29, 'default', 'created', 'module_group', 'created', 28, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-money-dollar-circle-line\", \"name\": \"Finance\", \"slug\": \"subregion-finance\", \"order\": 3, \"is_active\": true, \"description\": \"Subregional financial operations\", \"territory_scope\": \"subregion\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(30, 'default', 'created', 'module_group', 'created', 29, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-calendar-event-line\", \"name\": \"Programs\", \"slug\": \"subregion-programs\", \"order\": 4, \"is_active\": true, \"description\": \"Subregional programs and events\", \"territory_scope\": \"subregion\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(31, 'default', 'created', 'module_group', 'created', 30, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-settings-3-line\", \"name\": \"Settings\", \"slug\": \"subregion-settings\", \"order\": 5, \"is_active\": true, \"description\": \"Subregional communications and settings\", \"territory_scope\": \"subregion\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(32, 'default', 'created', 'module_group', 'created', 31, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-dashboard-line\", \"name\": \"Overview\", \"slug\": \"church-overview\", \"order\": 1, \"is_active\": true, \"description\": \"Church dashboard and analytics\", \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(33, 'default', 'created', 'module_group', 'created', 32, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-user-line\", \"name\": \"Members\", \"slug\": \"church-members\", \"order\": 2, \"is_active\": true, \"description\": \"Manage church members\", \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(34, 'default', 'created', 'module_group', 'created', 33, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-money-dollar-circle-line\", \"name\": \"Finance\", \"slug\": \"church-finance\", \"order\": 3, \"is_active\": true, \"description\": \"Church financial operations\", \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(35, 'default', 'created', 'module_group', 'created', 34, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-calendar-event-line\", \"name\": \"Programs\", \"slug\": \"church-programs\", \"order\": 4, \"is_active\": true, \"description\": \"Church programs and events\", \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(36, 'default', 'created', 'module_group', 'created', 35, NULL, NULL, '{\"attributes\": {\"icon\": \"ri-settings-3-line\", \"name\": \"Settings\", \"slug\": \"church-settings\", \"order\": 5, \"is_active\": true, \"description\": \"Church communications and settings\", \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(37, 'default', 'created', 'module_group', 'created', 36, NULL, NULL, '{\"attributes\": {\"icon\": \"shield-user\", \"name\": \"Administration\", \"slug\": \"diocese-administration\", \"order\": 6, \"is_active\": true, \"description\": \"User management, roles, and access control for diocese\", \"territory_scope\": \"diocese\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(38, 'default', 'created', 'module_group', 'created', 37, NULL, NULL, '{\"attributes\": {\"icon\": \"shield-user\", \"name\": \"Administration\", \"slug\": \"region-administration\", \"order\": 6, \"is_active\": true, \"description\": \"User management, roles, and access control for region\", \"territory_scope\": \"region\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(39, 'default', 'created', 'module_group', 'created', 38, NULL, NULL, '{\"attributes\": {\"icon\": \"shield-user\", \"name\": \"Administration\", \"slug\": \"church-administration\", \"order\": 6, \"is_active\": true, \"description\": \"User management, roles, and access control for church\", \"territory_scope\": \"church\"}}', NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47');

-- --------------------------------------------------------

--
-- Table structure for table `audits`
--

CREATE TABLE `audits` (
  `id` bigint UNSIGNED NOT NULL,
  `user_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `event` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `auditable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `auditable_id` bigint UNSIGNED NOT NULL,
  `old_values` text COLLATE utf8mb4_unicode_ci,
  `new_values` text COLLATE utf8mb4_unicode_ci,
  `url` text COLLATE utf8mb4_unicode_ci,
  `app_version` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(1023) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tags` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audits`
--

INSERT INTO `audits` (`id`, `user_type`, `user_id`, `event`, `auditable_type`, `auditable_id`, `old_values`, `new_values`, `url`, `app_version`, `ip_address`, `user_agent`, `tags`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, 'updated', 'user', 1, '{\"last_login_at\":null}', '{\"last_login_at\":\"2026-01-22 20:05:26\"}', 'http://127.0.0.1:8000/api/auth/login-code', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'user,authentication,000001', '2026-01-22 17:05:26', '2026-01-22 17:05:26'),
(2, 'App\\Models\\User', 1, 'user_login', 'user', 1, '[]', '{\"last_login_at\":\"2026-01-22 20:05:26\",\"login_success\":true,\"login_method\":\"employee_code\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-22 17:05:26', '2026-01-22 17:05:26'),
(3, 'user', 1, 'created', 'subsubmodule', 100, '[]', '{\"submodule_id\":82,\"title\":\"module groups\",\"path\":\"\\/diocese\\/settings\\/admin\\/module-groups\",\"description\":\"new\",\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,module groups', '2026-01-22 17:29:47', '2026-01-22 17:29:47'),
(4, 'user', 1, 'created', 'permission', 1027, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.module_groups.create\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":100,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:29:48', '2026-01-22 17:29:48'),
(5, 'user', 1, 'created', 'permission', 1028, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.module_groups.read\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":100,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:29:48', '2026-01-22 17:29:48'),
(6, 'user', 1, 'created', 'permission', 1029, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.module_groups.update\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":100,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:29:49', '2026-01-22 17:29:49'),
(7, 'user', 1, 'created', 'permission', 1030, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.module_groups.delete\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":100,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:29:50', '2026-01-22 17:29:50'),
(8, 'user', 1, 'created', 'subsubmodule', 101, '[]', '{\"submodule_id\":82,\"title\":\"modules\",\"path\":\"\\/diocese\\/settings\\/admin\\/modules\",\"description\":\"modules\",\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,modules', '2026-01-22 17:30:13', '2026-01-22 17:30:13'),
(9, 'user', 1, 'created', 'permission', 1031, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.modules.create\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":101,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:30:13', '2026-01-22 17:30:13'),
(10, 'user', 1, 'created', 'permission', 1032, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.modules.read\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":101,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:30:14', '2026-01-22 17:30:14'),
(11, 'user', 1, 'created', 'permission', 1033, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.modules.update\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":101,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:30:15', '2026-01-22 17:30:15'),
(12, 'user', 1, 'created', 'permission', 1034, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.modules.delete\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":101,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:30:15', '2026-01-22 17:30:15'),
(13, 'user', 1, 'created', 'subsubmodule', 102, '[]', '{\"submodule_id\":82,\"title\":\"Role management\",\"path\":\"\\/diocese\\/settings\\/admin\\/role-management\",\"description\":\"Role management\",\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Role management', '2026-01-22 17:30:48', '2026-01-22 17:30:48'),
(14, 'user', 1, 'created', 'permission', 1035, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.role_management.create\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":102,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:30:48', '2026-01-22 17:30:48'),
(15, 'user', 1, 'created', 'permission', 1036, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.role_management.read\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":102,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:30:49', '2026-01-22 17:30:49'),
(16, 'user', 1, 'created', 'permission', 1037, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.role_management.update\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":102,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:30:49', '2026-01-22 17:30:49'),
(17, 'user', 1, 'created', 'permission', 1038, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.role_management.delete\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":102,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:30:50', '2026-01-22 17:30:50'),
(18, 'user', 1, 'created', 'subsubmodule', 103, '[]', '{\"submodule_id\":82,\"title\":\"Permissions\",\"path\":\"\\/diocese\\/settings\\/admin\\/permissions\",\"description\":null,\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Permissions', '2026-01-22 17:31:30', '2026-01-22 17:31:30'),
(19, 'user', 1, 'created', 'permission', 1039, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.permissions.create\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":103,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:31:31', '2026-01-22 17:31:31'),
(20, 'user', 1, 'created', 'permission', 1040, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.permissions.read\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":103,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:31:32', '2026-01-22 17:31:32'),
(21, 'user', 1, 'created', 'permission', 1041, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.permissions.update\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":103,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:31:32', '2026-01-22 17:31:32'),
(22, 'user', 1, 'created', 'permission', 1042, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.system_administration.permissions.delete\",\"module_id\":17,\"submodule_id\":82,\"sub_submodule_id\":103,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/82/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:31:33', '2026-01-22 17:31:33'),
(23, 'user', 1, 'created', 'submodule', 180, '[]', '{\"module_id\":17,\"title\":\"Budget settings\",\"path\":\"\\/settings\\/budget-settings\",\"description\":\"Budget settings\",\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget settings', '2026-01-22 17:33:26', '2026-01-22 17:33:26'),
(24, 'user', 1, 'created', 'permission', 1043, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.create\",\"module_id\":17,\"submodule_id\":180,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:33:27', '2026-01-22 17:33:27'),
(25, 'user', 1, 'created', 'permission', 1044, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.read\",\"module_id\":17,\"submodule_id\":180,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:33:27', '2026-01-22 17:33:27'),
(26, 'user', 1, 'created', 'permission', 1045, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.update\",\"module_id\":17,\"submodule_id\":180,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:33:28', '2026-01-22 17:33:28'),
(27, 'user', 1, 'created', 'permission', 1046, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.delete\",\"module_id\":17,\"submodule_id\":180,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:33:28', '2026-01-22 17:33:28'),
(28, 'user', 1, 'created', 'subsubmodule', 104, '[]', '{\"submodule_id\":180,\"title\":\"Budget Category\",\"path\":\"\\/settings\\/budget-settings\\/budget-category\",\"description\":\"Budget Category\",\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Category', '2026-01-22 17:36:25', '2026-01-22 17:36:25'),
(29, 'user', 1, 'created', 'permission', 1047, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_category.create\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":104,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:36:25', '2026-01-22 17:36:25'),
(30, 'user', 1, 'created', 'permission', 1048, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_category.read\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":104,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:36:26', '2026-01-22 17:36:26'),
(31, 'user', 1, 'created', 'permission', 1049, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_category.update\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":104,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:36:26', '2026-01-22 17:36:26'),
(32, 'user', 1, 'created', 'permission', 1050, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_category.delete\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":104,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:36:27', '2026-01-22 17:36:27'),
(33, 'user', 1, 'created', 'subsubmodule', 105, '[]', '{\"submodule_id\":180,\"title\":\"Budget line\",\"path\":\"\\/settings\\/budget-settings\\/budget-line\",\"description\":\"Budget line\",\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget line', '2026-01-22 17:37:09', '2026-01-22 17:37:09'),
(34, 'user', 1, 'created', 'permission', 1051, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_line.create\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":105,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:37:09', '2026-01-22 17:37:09'),
(35, 'user', 1, 'created', 'permission', 1052, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_line.read\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":105,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:37:10', '2026-01-22 17:37:10'),
(36, 'user', 1, 'created', 'permission', 1053, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_line.update\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":105,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:37:10', '2026-01-22 17:37:10'),
(37, 'user', 1, 'created', 'permission', 1054, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_line.delete\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":105,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:37:11', '2026-01-22 17:37:11'),
(38, 'user', 1, 'created', 'subsubmodule', 106, '[]', '{\"submodule_id\":180,\"title\":\"Budget Type\",\"path\":\"\\/settings\\/budget-settings\\/budget-type\",\"description\":\"budget type\",\"is_active\":true}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Type', '2026-01-22 17:37:49', '2026-01-22 17:37:49'),
(39, 'user', 1, 'created', 'permission', 1055, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_type.create\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":106,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 17:37:50', '2026-01-22 17:37:50'),
(40, 'user', 1, 'created', 'permission', 1056, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_type.read\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":106,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 17:37:50', '2026-01-22 17:37:50'),
(41, 'user', 1, 'created', 'permission', 1057, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_type.update\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":106,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 17:37:51', '2026-01-22 17:37:51'),
(42, 'user', 1, 'created', 'permission', 1058, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.settings.budget_settings.budget_type.delete\",\"module_id\":17,\"submodule_id\":180,\"sub_submodule_id\":106,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 17:37:52', '2026-01-22 17:37:52'),
(43, 'user', 1, 'submodule_path_changed', 'submodule', 180, '{\"path\":\"\\/settings\\/budget-settings\"}', '{\"path\":\"\\/diocese\\/settings\\/budget-settings\"}', 'http://localhost:8000/api/modules/17/submodules/180', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget settings', '2026-01-22 17:38:12', '2026-01-22 17:38:12'),
(44, 'user', 1, 'sub_submodule_path_changed', 'subsubmodule', 104, '{\"path\":\"\\/settings\\/budget-settings\\/budget-category\"}', '{\"path\":\"\\/diocese\\/settings\\/budget-settings\\/budget-category\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules/104', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Category', '2026-01-22 17:38:43', '2026-01-22 17:38:43'),
(45, 'user', 1, 'sub_submodule_path_changed', 'subsubmodule', 105, '{\"path\":\"\\/settings\\/budget-settings\\/budget-line\"}', '{\"path\":\"\\/diocese\\/settings\\/budget-settings\\/budget-line\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules/105', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget line', '2026-01-22 17:39:07', '2026-01-22 17:39:07'),
(46, 'user', 1, 'sub_submodule_path_changed', 'subsubmodule', 106, '{\"path\":\"\\/settings\\/budget-settings\\/budget-type\"}', '{\"path\":\"\\/diocese\\/settings\\/budget-settings\\/budget-type\"}', 'http://localhost:8000/api/modules/17/submodules/180/sub-submodules/106', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Type', '2026-01-22 17:39:34', '2026-01-22 17:39:34'),
(47, 'user', 1, 'deleted', 'subsubmodule', 18, '{\"submodule_id\":40,\"title\":\"Budget Adjustments\",\"path\":\"\\/diocese\\/financial\\/budget\\/monitoring\\/adjustments\",\"is_active\":1,\"description\":\"Budget Adjustments\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/40', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Adjustments', '2026-01-22 17:40:32', '2026-01-22 17:40:32'),
(48, 'user', 1, 'deleted', 'subsubmodule', 16, '{\"submodule_id\":40,\"title\":\"Budget Tracking\",\"path\":\"\\/diocese\\/financial\\/budget\\/monitoring\\/tracking\",\"is_active\":1,\"description\":\"Budget Tracking\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/40', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Tracking', '2026-01-22 17:40:32', '2026-01-22 17:40:32'),
(49, 'user', 1, 'deleted', 'subsubmodule', 17, '{\"submodule_id\":40,\"title\":\"Variance Analysis\",\"path\":\"\\/diocese\\/financial\\/budget\\/monitoring\\/variance\",\"is_active\":1,\"description\":\"Variance Analysis\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/40', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Variance Analysis', '2026-01-22 17:40:32', '2026-01-22 17:40:32'),
(50, 'user', 1, 'deleted', 'submodule', 40, '{\"module_id\":8,\"title\":\"Budget Monitoring\",\"path\":\"\\/diocese\\/financial\\/budget\\/monitoring\",\"is_active\":1,\"description\":\"Budget Monitoring\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/40', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Monitoring', '2026-01-22 17:40:32', '2026-01-22 17:40:32'),
(51, 'user', 1, 'deleted', 'subsubmodule', 13, '{\"submodule_id\":39,\"title\":\"Annual Budget Creation\",\"path\":\"\\/diocese\\/financial\\/budget\\/planning\\/annual\",\"is_active\":1,\"description\":\"Annual Budget Creation\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/39', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Annual Budget Creation', '2026-01-22 17:40:48', '2026-01-22 17:40:48'),
(52, 'user', 1, 'deleted', 'subsubmodule', 15, '{\"submodule_id\":39,\"title\":\"Budget Approval Workflow\",\"path\":\"\\/diocese\\/financial\\/budget\\/planning\\/approval\",\"is_active\":1,\"description\":\"Budget Approval Workflow\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/39', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Approval Workflow', '2026-01-22 17:40:48', '2026-01-22 17:40:48'),
(53, 'user', 1, 'deleted', 'subsubmodule', 14, '{\"submodule_id\":39,\"title\":\"Budget Categories Setup\",\"path\":\"\\/diocese\\/financial\\/budget\\/planning\\/categories\",\"is_active\":1,\"description\":\"Budget Categories Setup\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/39', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Categories Setup', '2026-01-22 17:40:48', '2026-01-22 17:40:48'),
(54, 'user', 1, 'deleted', 'submodule', 39, '{\"module_id\":8,\"title\":\"Budget Planning\",\"path\":\"\\/diocese\\/financial\\/budget\\/planning\",\"is_active\":1,\"description\":\"Budget Planning\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/39', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Planning', '2026-01-22 17:40:48', '2026-01-22 17:40:48'),
(55, 'user', 1, 'created', 'submodule', 181, '[]', '{\"module_id\":8,\"title\":\"Budget approvals\",\"path\":\"\\/diocese\\/budget-management\\/budget-approvals\",\"description\":\"budget approvals\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget approvals', '2026-01-22 18:00:39', '2026-01-22 18:00:39'),
(56, 'user', 1, 'created', 'permission', 1059, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.create\",\"module_id\":8,\"submodule_id\":181,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:00:40', '2026-01-22 18:00:40'),
(57, 'user', 1, 'created', 'permission', 1060, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.read\",\"module_id\":8,\"submodule_id\":181,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:00:40', '2026-01-22 18:00:40'),
(58, 'user', 1, 'created', 'permission', 1061, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.update\",\"module_id\":8,\"submodule_id\":181,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:00:41', '2026-01-22 18:00:41'),
(59, 'user', 1, 'created', 'permission', 1062, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.delete\",\"module_id\":8,\"submodule_id\":181,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:00:42', '2026-01-22 18:00:42'),
(60, 'user', 1, 'created', 'submodule', 182, '[]', '{\"module_id\":8,\"title\":\"Budget Monitoring\",\"path\":\"\\/diocese\\/budget-management\\/budget-monitoring\",\"description\":\"Budget Monitoring\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Monitoring', '2026-01-22 18:01:09', '2026-01-22 18:01:09'),
(61, 'user', 1, 'created', 'permission', 1063, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.create\",\"module_id\":8,\"submodule_id\":182,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:01:09', '2026-01-22 18:01:09'),
(62, 'user', 1, 'created', 'permission', 1064, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.read\",\"module_id\":8,\"submodule_id\":182,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:01:10', '2026-01-22 18:01:10'),
(63, 'user', 1, 'created', 'permission', 1065, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.update\",\"module_id\":8,\"submodule_id\":182,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:01:11', '2026-01-22 18:01:11'),
(64, 'user', 1, 'created', 'permission', 1066, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.delete\",\"module_id\":8,\"submodule_id\":182,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:01:11', '2026-01-22 18:01:11'),
(65, 'user', 1, 'created', 'submodule', 183, '[]', '{\"module_id\":8,\"title\":\"Budget Overview\",\"path\":\"\\/diocese\\/budget-management\\/budget-overview\",\"description\":\"Budget Overview\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Overview', '2026-01-22 18:01:36', '2026-01-22 18:01:36'),
(66, 'user', 1, 'created', 'permission', 1067, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.create\",\"module_id\":8,\"submodule_id\":183,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:01:36', '2026-01-22 18:01:36'),
(67, 'user', 1, 'created', 'permission', 1068, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.read\",\"module_id\":8,\"submodule_id\":183,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:01:37', '2026-01-22 18:01:37'),
(68, 'user', 1, 'created', 'permission', 1069, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.update\",\"module_id\":8,\"submodule_id\":183,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:01:37', '2026-01-22 18:01:37'),
(69, 'user', 1, 'created', 'permission', 1070, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.delete\",\"module_id\":8,\"submodule_id\":183,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:01:37', '2026-01-22 18:01:37'),
(70, 'user', 1, 'created', 'submodule', 184, '[]', '{\"module_id\":8,\"title\":\"Budget Planning\",\"path\":\"\\/diocese\\/budget-management\\/budget-planning\",\"description\":null,\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Planning', '2026-01-22 18:01:56', '2026-01-22 18:01:56'),
(71, 'user', 1, 'created', 'permission', 1071, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_planning.create\",\"module_id\":8,\"submodule_id\":184,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:01:57', '2026-01-22 18:01:57'),
(72, 'user', 1, 'created', 'permission', 1072, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_planning.read\",\"module_id\":8,\"submodule_id\":184,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:01:58', '2026-01-22 18:01:58'),
(73, 'user', 1, 'created', 'permission', 1073, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_planning.update\",\"module_id\":8,\"submodule_id\":184,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:01:58', '2026-01-22 18:01:58'),
(74, 'user', 1, 'created', 'permission', 1074, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_planning.delete\",\"module_id\":8,\"submodule_id\":184,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:01:59', '2026-01-22 18:01:59'),
(75, 'user', 1, 'deleted', 'submodule', 41, '{\"module_id\":8,\"title\":\"Budget Reports\",\"path\":\"\\/diocese\\/financial\\/budget\\/reports\",\"is_active\":1,\"description\":\"Budget reports and comparisons\"}', '[]', 'http://localhost:8000/api/modules/8/submodules/41', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Reports', '2026-01-22 18:02:37', '2026-01-22 18:02:37'),
(76, 'user', 1, 'created', 'submodule', 185, '[]', '{\"module_id\":8,\"title\":\"Budget Reports\",\"path\":\"\\/diocese\\/budget-management\\/budget-reports\",\"description\":null,\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Reports', '2026-01-22 18:02:56', '2026-01-22 18:02:56'),
(77, 'user', 1, 'created', 'permission', 1075, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.create\",\"module_id\":8,\"submodule_id\":185,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:02:56', '2026-01-22 18:02:56'),
(78, 'user', 1, 'created', 'permission', 1076, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.read\",\"module_id\":8,\"submodule_id\":185,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:02:57', '2026-01-22 18:02:57'),
(79, 'user', 1, 'created', 'permission', 1077, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.update\",\"module_id\":8,\"submodule_id\":185,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:02:58', '2026-01-22 18:02:58'),
(80, 'user', 1, 'created', 'permission', 1078, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.delete\",\"module_id\":8,\"submodule_id\":185,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:02:59', '2026-01-22 18:02:59'),
(81, 'user', 1, 'created', 'subsubmodule', 107, '[]', '{\"submodule_id\":181,\"title\":\"Approval history\",\"path\":\"\\/diocese\\/budget-management\\/budget-approvals\\/approval-history\",\"description\":\"approval history\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Approval history', '2026-01-22 18:03:35', '2026-01-22 18:03:35'),
(82, 'user', 1, 'created', 'permission', 1079, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_history.create\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":107,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:03:36', '2026-01-22 18:03:36'),
(83, 'user', 1, 'created', 'permission', 1080, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_history.read\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":107,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:03:37', '2026-01-22 18:03:37'),
(84, 'user', 1, 'created', 'permission', 1081, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_history.update\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":107,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:03:38', '2026-01-22 18:03:38'),
(85, 'user', 1, 'created', 'permission', 1082, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_history.delete\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":107,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:03:38', '2026-01-22 18:03:38'),
(86, 'user', 1, 'created', 'subsubmodule', 108, '[]', '{\"submodule_id\":181,\"title\":\"Approval workflow\",\"path\":\"\\/diocese\\/budget-management\\/budget-approvals\\/approval-workflow\",\"description\":null,\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Approval workflow', '2026-01-22 18:04:07', '2026-01-22 18:04:07'),
(87, 'user', 1, 'created', 'permission', 1083, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_workflow.create\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":108,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:04:08', '2026-01-22 18:04:08'),
(88, 'user', 1, 'created', 'permission', 1084, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_workflow.read\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":108,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:04:08', '2026-01-22 18:04:08'),
(89, 'user', 1, 'created', 'permission', 1085, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_workflow.update\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":108,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:04:09', '2026-01-22 18:04:09'),
(90, 'user', 1, 'created', 'permission', 1086, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.approval_workflow.delete\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":108,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:04:10', '2026-01-22 18:04:10'),
(91, 'user', 1, 'created', 'subsubmodule', 109, '[]', '{\"submodule_id\":181,\"title\":\"Pending Approval\",\"path\":\"\\/diocese\\/budget-management\\/budget-approvals\\/pending-approval\",\"description\":null,\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Pending Approval', '2026-01-22 18:04:30', '2026-01-22 18:04:30'),
(92, 'user', 1, 'created', 'permission', 1087, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.pending_approval.create\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":109,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:04:31', '2026-01-22 18:04:31'),
(93, 'user', 1, 'created', 'permission', 1088, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.pending_approval.read\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":109,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:04:32', '2026-01-22 18:04:32');
INSERT INTO `audits` (`id`, `user_type`, `user_id`, `event`, `auditable_type`, `auditable_id`, `old_values`, `new_values`, `url`, `app_version`, `ip_address`, `user_agent`, `tags`, `created_at`, `updated_at`) VALUES
(94, 'user', 1, 'created', 'permission', 1089, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.pending_approval.update\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":109,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:04:32', '2026-01-22 18:04:32'),
(95, 'user', 1, 'created', 'permission', 1090, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_approvals.pending_approval.delete\",\"module_id\":8,\"submodule_id\":181,\"sub_submodule_id\":109,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/181/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:04:32', '2026-01-22 18:04:32'),
(96, 'user', 1, 'created', 'subsubmodule', 110, '[]', '{\"submodule_id\":182,\"title\":\"Budget Adjustments\",\"path\":\"\\/diocese\\/budget-management\\/budget-monitoring\\/budget-adjustments\",\"description\":\"Budget Adjustments\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget Adjustments', '2026-01-22 18:04:54', '2026-01-22 18:04:54'),
(97, 'user', 1, 'created', 'permission', 1091, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.budget_adjustments.create\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":110,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:04:55', '2026-01-22 18:04:55'),
(98, 'user', 1, 'created', 'permission', 1092, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.budget_adjustments.read\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":110,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:04:55', '2026-01-22 18:04:55'),
(99, 'user', 1, 'created', 'permission', 1093, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.budget_adjustments.update\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":110,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:04:56', '2026-01-22 18:04:56'),
(100, 'user', 1, 'created', 'permission', 1094, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.budget_adjustments.delete\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":110,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:04:57', '2026-01-22 18:04:57'),
(101, 'user', 1, 'created', 'subsubmodule', 111, '[]', '{\"submodule_id\":182,\"title\":\"Variance tracking\",\"path\":\"\\/diocese\\/budget-management\\/budget-monitoring\\/variance-tracking\",\"description\":\"Variance tracking\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Variance tracking', '2026-01-22 18:05:15', '2026-01-22 18:05:15'),
(102, 'user', 1, 'created', 'permission', 1095, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_tracking.create\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":111,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:05:16', '2026-01-22 18:05:16'),
(103, 'user', 1, 'created', 'permission', 1096, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_tracking.read\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":111,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:05:17', '2026-01-22 18:05:17'),
(104, 'user', 1, 'created', 'permission', 1097, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_tracking.update\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":111,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:05:17', '2026-01-22 18:05:17'),
(105, 'user', 1, 'created', 'permission', 1098, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_tracking.delete\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":111,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:05:17', '2026-01-22 18:05:17'),
(106, 'user', 1, 'created', 'subsubmodule', 112, '[]', '{\"submodule_id\":182,\"title\":\"Variance Analysis\",\"path\":\"\\/diocese\\/budget-management\\/budget-monitoring\\/variance-analysis\",\"description\":null,\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Variance Analysis', '2026-01-22 18:05:38', '2026-01-22 18:05:38'),
(107, 'user', 1, 'created', 'permission', 1099, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_analysis.create\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":112,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:05:38', '2026-01-22 18:05:38'),
(108, 'user', 1, 'created', 'permission', 1100, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_analysis.read\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":112,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:05:39', '2026-01-22 18:05:39'),
(109, 'user', 1, 'created', 'permission', 1101, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_analysis.update\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":112,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:05:40', '2026-01-22 18:05:40'),
(110, 'user', 1, 'created', 'permission', 1102, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_monitoring.variance_analysis.delete\",\"module_id\":8,\"submodule_id\":182,\"sub_submodule_id\":112,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/182/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:05:41', '2026-01-22 18:05:41'),
(111, 'user', 1, 'created', 'subsubmodule', 113, '[]', '{\"submodule_id\":183,\"title\":\"All budgets\",\"path\":\"\\/diocese\\/budget-management\\/budget-overview\\/all-budgets\",\"description\":\"all budgets\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,All budgets', '2026-01-22 18:06:01', '2026-01-22 18:06:01'),
(112, 'user', 1, 'created', 'permission', 1103, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.all_budgets.create\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":113,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:06:02', '2026-01-22 18:06:02'),
(113, 'user', 1, 'created', 'permission', 1104, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.all_budgets.read\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":113,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:06:03', '2026-01-22 18:06:03'),
(114, 'user', 1, 'created', 'permission', 1105, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.all_budgets.update\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":113,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:06:04', '2026-01-22 18:06:04'),
(115, 'user', 1, 'created', 'permission', 1106, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.all_budgets.delete\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":113,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:06:05', '2026-01-22 18:06:05'),
(116, 'user', 1, 'created', 'subsubmodule', 114, '[]', '{\"submodule_id\":183,\"title\":\"Create budget\",\"path\":\"\\/diocese\\/budget-management\\/budget-overview\\/create-budget\",\"description\":\"creaing budgets\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Create budget', '2026-01-22 18:06:30', '2026-01-22 18:06:30'),
(117, 'user', 1, 'created', 'permission', 1107, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.create_budget.create\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":114,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:06:31', '2026-01-22 18:06:31'),
(118, 'user', 1, 'created', 'permission', 1108, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.create_budget.read\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":114,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:06:32', '2026-01-22 18:06:32'),
(119, 'user', 1, 'created', 'permission', 1109, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.create_budget.update\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":114,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:06:32', '2026-01-22 18:06:32'),
(120, 'user', 1, 'created', 'permission', 1110, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_overview.create_budget.delete\",\"module_id\":8,\"submodule_id\":183,\"sub_submodule_id\":114,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/183/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:06:33', '2026-01-22 18:06:33'),
(121, 'user', 1, 'deleted', 'submodule', 184, '{\"module_id\":8,\"title\":\"Budget Planning\",\"path\":\"\\/diocese\\/budget-management\\/budget-planning\",\"is_active\":1,\"description\":null}', '[]', 'http://localhost:8000/api/modules/8/submodules/184', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'submodule,navigation,Budget Planning', '2026-01-22 18:07:16', '2026-01-22 18:07:16'),
(122, 'user', 1, 'created', 'subsubmodule', 115, '[]', '{\"submodule_id\":185,\"title\":\"Budget summary\",\"path\":\"\\/diocese\\/budget-management\\/budget-reports\\/budget-summary\",\"description\":\"budget summary\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Budget summary', '2026-01-22 18:07:47', '2026-01-22 18:07:47'),
(123, 'user', 1, 'created', 'permission', 1111, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.budget_summary.create\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":115,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:07:48', '2026-01-22 18:07:48'),
(124, 'user', 1, 'created', 'permission', 1112, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.budget_summary.read\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":115,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:07:49', '2026-01-22 18:07:49'),
(125, 'user', 1, 'created', 'permission', 1113, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.budget_summary.update\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":115,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:07:49', '2026-01-22 18:07:49'),
(126, 'user', 1, 'created', 'permission', 1114, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.budget_summary.delete\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":115,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:07:50', '2026-01-22 18:07:50'),
(127, 'user', 1, 'created', 'subsubmodule', 116, '[]', '{\"submodule_id\":185,\"title\":\"Export reports\",\"path\":\"\\/diocese\\/budget-management\\/budget-reports\\/export-reports\",\"description\":\"export repots\",\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Export reports', '2026-01-22 18:08:18', '2026-01-22 18:08:18'),
(128, 'user', 1, 'created', 'permission', 1115, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.export_reports.create\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":116,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:08:18', '2026-01-22 18:08:18'),
(129, 'user', 1, 'created', 'permission', 1116, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.export_reports.read\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":116,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:08:19', '2026-01-22 18:08:19'),
(130, 'user', 1, 'created', 'permission', 1117, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.export_reports.update\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":116,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:08:20', '2026-01-22 18:08:20'),
(131, 'user', 1, 'created', 'permission', 1118, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.export_reports.delete\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":116,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:08:20', '2026-01-22 18:08:20'),
(132, 'user', 1, 'created', 'subsubmodule', 117, '[]', '{\"submodule_id\":185,\"title\":\"Performance report\",\"path\":\"\\/diocese\\/budget-management\\/budget-reports\\/performance-report\",\"description\":null,\"is_active\":true}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'sub_submodule,navigation,Performance report', '2026-01-22 18:08:36', '2026-01-22 18:08:36'),
(133, 'user', 1, 'created', 'permission', 1119, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.performance_report.create\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":117,\"action\":\"create\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,create', '2026-01-22 18:08:37', '2026-01-22 18:08:37'),
(134, 'user', 1, 'created', 'permission', 1120, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.performance_report.read\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":117,\"action\":\"read\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,read', '2026-01-22 18:08:38', '2026-01-22 18:08:38'),
(135, 'user', 1, 'created', 'permission', 1121, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.performance_report.update\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":117,\"action\":\"update\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,update', '2026-01-22 18:08:38', '2026-01-22 18:08:38'),
(136, 'user', 1, 'created', 'permission', 1122, '[]', '{\"guard_name\":\"web\",\"name\":\"diocese.budget_management.budget_reports.performance_report.delete\",\"module_id\":8,\"submodule_id\":185,\"sub_submodule_id\":117,\"action\":\"delete\",\"territory_scope\":\"diocese\"}', 'http://localhost:8000/api/modules/8/submodules/185/sub-submodules', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', 'permission,access_control,diocese,delete', '2026-01-22 18:08:39', '2026-01-22 18:08:39'),
(137, 'user', 1, 'created', 'budget', 25, '[]', '{\"budget_type_id\":3,\"territory_type\":\"diocese\",\"territory_id\":1,\"name\":\"budget for this year\",\"description\":\"yess\",\"fiscal_year\":2026,\"start_date\":\"2026-07-01 00:00:00\",\"end_date\":\"2026-12-31 00:00:00\",\"slug\":\"budget-for-this-year\",\"created_by\":1,\"status\":\"draft\",\"id\":25}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-22 19:01:47', '2026-01-22 19:01:47'),
(138, NULL, NULL, 'updated', 'user', 1, '{\"last_login_at\":\"2026-01-22 20:05:26\"}', '{\"last_login_at\":\"2026-01-23 07:53:50\"}', 'http://127.0.0.1:8000/api/auth/login-code', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'user,authentication,000001', '2026-01-23 04:53:50', '2026-01-23 04:53:50'),
(139, 'App\\Models\\User', 1, 'user_login', 'user', 1, '[]', '{\"last_login_at\":\"2026-01-23 07:53:50\",\"login_success\":true,\"login_method\":\"employee_code\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', NULL, '2026-01-23 04:53:50', '2026-01-23 04:53:50'),
(140, 'user', 1, 'created', 'budget', 26, '[]', '{\"budget_type_id\":4,\"territory_type\":\"diocese\",\"territory_id\":1,\"name\":\"Testing\",\"description\":\"Testing money if its added\",\"fiscal_year\":2026,\"start_date\":\"2026-01-01 00:00:00\",\"end_date\":\"2026-12-31 00:00:00\",\"slug\":\"testing\",\"created_by\":1,\"status\":\"draft\",\"id\":26}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-23 05:18:22', '2026-01-23 05:18:22'),
(141, 'user', 1, 'created', 'budget', 27, '[]', '{\"budget_type_id\":4,\"territory_type\":\"diocese\",\"territory_id\":1,\"name\":\"new test\",\"description\":\"testing\",\"fiscal_year\":2026,\"start_date\":\"2026-01-01 00:00:00\",\"end_date\":\"2026-12-31 00:00:00\",\"slug\":\"new-test\",\"created_by\":1,\"status\":\"draft\",\"id\":27}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-23 05:21:13', '2026-01-23 05:21:13'),
(142, NULL, NULL, 'updated', 'user', 1, '{\"last_login_at\":\"2026-01-23 07:53:50\"}', '{\"last_login_at\":\"2026-01-23 08:23:55\"}', 'http://127.0.0.1:8000/api/auth/login-code', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'user,authentication,000001', '2026-01-23 05:23:55', '2026-01-23 05:23:55'),
(143, 'App\\Models\\User', 1, 'user_login', 'user', 1, '[]', '{\"last_login_at\":\"2026-01-23 08:23:55\",\"login_success\":true,\"login_method\":\"employee_code\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', NULL, '2026-01-23 05:23:55', '2026-01-23 05:23:55'),
(144, 'user', 1, 'created', 'budget', 28, '[]', '{\"budget_type_id\":3,\"territory_type\":\"diocese\",\"territory_id\":1,\"name\":\"test\",\"description\":\"new test for semi annual\",\"fiscal_year\":2026,\"start_date\":\"2026-07-01 00:00:00\",\"end_date\":\"2026-12-31 00:00:00\",\"slug\":\"test\",\"created_by\":1,\"status\":\"draft\",\"id\":28}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-23 05:35:25', '2026-01-23 05:35:25'),
(145, 'user', 1, 'created', 'budget', 29, '[]', '{\"budget_type_id\":3,\"territory_type\":\"diocese\",\"territory_id\":1,\"name\":\"semi budget\",\"description\":\"new\",\"fiscal_year\":2026,\"start_date\":\"2026-07-01 00:00:00\",\"end_date\":\"2026-12-31 00:00:00\",\"budget_period_id\":56,\"slug\":\"semi-budget\",\"created_by\":1,\"status\":\"draft\",\"id\":29}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-23 05:47:30', '2026-01-23 05:47:30'),
(146, 'user', 1, 'created', 'budget', 31, '[]', '{\"budget_type_id\":3,\"territory_type\":\"diocese\",\"territory_id\":1,\"name\":\"semi budget\",\"description\":\"new\",\"fiscal_year\":2026,\"start_date\":\"2026-07-01 00:00:00\",\"end_date\":\"2026-12-31 00:00:00\",\"budget_period_id\":56,\"slug\":\"semi-budget-1\",\"created_by\":1,\"status\":\"draft\",\"id\":31}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-23 05:50:47', '2026-01-23 05:50:47'),
(147, 'user', 1, 'created', 'budget_item', 313, '[]', '{\"budget_line_id\":13,\"budget_category_id\":2,\"budgeted_amount\":20000,\"actual_amount\":0,\"notes\":null,\"created_by\":1,\"budget_id\":31,\"id\":313}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-23 05:50:47', '2026-01-23 05:50:47'),
(148, 'user', 1, 'updated', 'budget', 31, '{\"total_expense_budgeted\":\"0.00\"}', '{\"total_expense_budgeted\":\"20000.00\"}', 'http://127.0.0.1:8000/api/budgets', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, '2026-01-23 05:50:47', '2026-01-23 05:50:47'),
(149, NULL, NULL, 'updated', 'user', 1, '{\"last_login_at\":\"2026-01-23 08:23:55\"}', '{\"last_login_at\":\"2026-01-23 10:21:46\"}', 'http://127.0.0.1:8000/api/auth/login-code', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'user,authentication,000001', '2026-01-23 07:21:49', '2026-01-23 07:21:49'),
(150, 'App\\Models\\User', 1, 'user_login', 'user', 1, '[]', '{\"last_login_at\":\"2026-01-23 10:21:49\",\"login_success\":true,\"login_method\":\"employee_code\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', NULL, '2026-01-23 07:21:49', '2026-01-23 07:21:49'),
(151, NULL, NULL, 'updated', 'user', 1, '{\"last_login_at\":\"2026-01-23 10:21:46\"}', '{\"last_login_at\":\"2026-01-23 10:21:58\"}', 'http://127.0.0.1:8000/api/auth/login-code', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'user,authentication,000001', '2026-01-23 07:21:58', '2026-01-23 07:21:58'),
(152, 'App\\Models\\User', 1, 'user_login', 'user', 1, '[]', '{\"last_login_at\":\"2026-01-23 10:21:58\",\"login_success\":true,\"login_method\":\"employee_code\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', NULL, '2026-01-23 07:21:58', '2026-01-23 07:21:58'),
(153, NULL, NULL, 'updated', 'user', 1, '{\"last_login_at\":\"2026-01-23 10:21:58\"}', '{\"last_login_at\":\"2026-01-23 11:44:53\"}', 'http://127.0.0.1:8000/api/auth/login-code', '1.0.0', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'user,authentication,000001', '2026-01-23 08:44:53', '2026-01-23 08:44:53'),
(154, 'App\\Models\\User', 1, 'user_login', 'user', 1, '[]', '{\"last_login_at\":\"2026-01-23 11:44:53\",\"login_success\":true,\"login_method\":\"employee_code\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', NULL, '2026-01-23 08:44:53', '2026-01-23 08:44:53');

-- --------------------------------------------------------

--
-- Table structure for table `budgets`
--

CREATE TABLE `budgets` (
  `id` bigint UNSIGNED NOT NULL,
  `budget_type_id` bigint UNSIGNED NOT NULL,
  `budget_period_id` bigint UNSIGNED DEFAULT NULL,
  `territory_type` enum('diocese','region','subregion','church') COLLATE utf8mb4_unicode_ci NOT NULL,
  `territory_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `fiscal_year` year NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('draft','submitted','under_review','approved','rejected','active','closed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `status_id` bigint UNSIGNED DEFAULT NULL,
  `total_income_budgeted` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_expense_budgeted` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_income_actual` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_expense_actual` decimal(15,2) NOT NULL DEFAULT '0.00',
  `total_deductions` decimal(15,2) NOT NULL DEFAULT '0.00',
  `net_income_budgeted` decimal(15,2) NOT NULL DEFAULT '0.00',
  `net_income_actual` decimal(15,2) NOT NULL DEFAULT '0.00',
  `submitted_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `approved_by` bigint UNSIGNED DEFAULT NULL,
  `approval_notes` text COLLATE utf8mb4_unicode_ci,
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budgets`
--

INSERT INTO `budgets` (`id`, `budget_type_id`, `budget_period_id`, `territory_type`, `territory_id`, `name`, `slug`, `description`, `fiscal_year`, `start_date`, `end_date`, `status`, `status_id`, `total_income_budgeted`, `total_expense_budgeted`, `total_income_actual`, `total_expense_actual`, `total_deductions`, `net_income_budgeted`, `net_income_actual`, `submitted_at`, `approved_at`, `approved_by`, `approval_notes`, `rejection_reason`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 4, 19, 'diocese', 2, 'Diocese Annual Budget 2024', 'diocese-annual-budget-2024', NULL, '2024', '2024-01-01', '2024-12-31', 'draft', 6, 2607501.00, 535016.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:45', '2026-01-22 16:46:46', NULL),
(2, 2, 13, 'diocese', 2, 'Diocese Q1 2024 Budget', 'diocese-q1-2024-budget', NULL, '2024', '2024-01-01', '2024-03-31', 'draft', 6, 2521539.00, 575219.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:47', NULL),
(3, 2, 14, 'diocese', 2, 'Diocese Q2 2024 Budget', 'diocese-q2-2024-budget', NULL, '2024', '2024-04-01', '2024-06-30', 'draft', 6, 2623330.00, 524530.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(4, 2, 15, 'diocese', 2, 'Diocese Q3 2024 Budget', 'diocese-q3-2024-budget', NULL, '2024', '2024-07-01', '2024-09-30', 'draft', 6, 2603264.00, 561889.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:48', NULL),
(5, 2, 16, 'diocese', 2, 'Diocese Q4 2024 Budget', 'diocese-q4-2024-budget', NULL, '2024', '2024-10-01', '2024-12-31', 'draft', 6, 2675965.00, 567306.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:49', NULL),
(6, 4, 38, 'diocese', 2, 'Diocese Annual Budget 2025', 'diocese-annual-budget-2025', NULL, '2025', '2025-01-01', '2025-12-31', 'draft', 6, 2674837.00, 405330.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:50', NULL),
(7, 2, 32, 'diocese', 2, 'Diocese Q1 2025 Budget', 'diocese-q1-2025-budget', NULL, '2025', '2025-01-01', '2025-03-31', 'draft', 6, 2606265.00, 584886.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:51', NULL),
(8, 2, 33, 'diocese', 2, 'Diocese Q2 2025 Budget', 'diocese-q2-2025-budget', NULL, '2025', '2025-04-01', '2025-06-30', 'draft', 6, 2716943.00, 564535.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(9, 2, 34, 'diocese', 2, 'Diocese Q3 2025 Budget', 'diocese-q3-2025-budget', NULL, '2025', '2025-07-01', '2025-09-30', 'draft', 6, 2611242.00, 597958.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:52', NULL),
(10, 2, 35, 'diocese', 2, 'Diocese Q4 2025 Budget', 'diocese-q4-2025-budget', NULL, '2025', '2025-10-01', '2025-12-31', 'draft', 6, 2567474.00, 482872.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:53', NULL),
(11, 4, 57, 'diocese', 2, 'Diocese Annual Budget 2026', 'diocese-annual-budget-2026', NULL, '2026', '2026-01-01', '2026-12-31', 'draft', 1, 2648687.00, 432251.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:54', NULL),
(12, 2, 51, 'diocese', 2, 'Diocese Q1 2026 Budget', 'diocese-q1-2026-budget', NULL, '2026', '2026-01-01', '2026-03-31', 'draft', 1, 2733424.00, 508108.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(13, 2, 52, 'diocese', 2, 'Diocese Q2 2026 Budget', 'diocese-q2-2026-budget', NULL, '2026', '2026-04-01', '2026-06-30', 'draft', 1, 2644273.00, 537664.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:55', NULL),
(14, 2, 53, 'diocese', 2, 'Diocese Q3 2026 Budget', 'diocese-q3-2026-budget', NULL, '2026', '2026-07-01', '2026-09-30', 'draft', 1, 2644298.00, 492429.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:56', NULL),
(15, 2, 54, 'diocese', 2, 'Diocese Q4 2026 Budget', 'diocese-q4-2026-budget', NULL, '2026', '2026-10-01', '2026-12-31', 'draft', 1, 2634633.00, 556956.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:57', NULL),
(16, 1, 39, 'church', 13, 'CCI SULTAN HAMUD January 2026 Budget', 'cci-sultan-hamud-january-2026-budget', NULL, '2026', '2026-01-01', '2026-01-31', 'draft', 1, 252615.40, 40061.90, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(17, 1, 40, 'church', 13, 'CCI SULTAN HAMUD February 2026 Budget', 'cci-sultan-hamud-february-2026-budget', NULL, '2026', '2026-02-01', '2026-02-28', 'draft', 1, 266564.50, 50680.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(18, 1, 41, 'church', 13, 'CCI SULTAN HAMUD March 2026 Budget', 'cci-sultan-hamud-march-2026-budget', NULL, '2026', '2026-03-01', '2026-03-31', 'draft', 1, 256509.10, 37836.10, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:59', NULL),
(19, 1, 39, 'church', 14, 'CCI UPETE January 2026 Budget', 'cci-upete-january-2026-budget', NULL, '2026', '2026-01-01', '2026-01-31', 'draft', 1, 262987.20, 52761.70, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:47:00', NULL),
(20, 1, 40, 'church', 14, 'CCI UPETE February 2026 Budget', 'cci-upete-february-2026-budget', NULL, '2026', '2026-02-01', '2026-02-28', 'draft', 1, 249831.00, 61731.30, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:01', NULL),
(21, 1, 41, 'church', 14, 'CCI UPETE March 2026 Budget', 'cci-upete-march-2026-budget', NULL, '2026', '2026-03-01', '2026-03-31', 'draft', 1, 254687.00, 41921.10, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(22, 1, 39, 'church', 15, 'CCI MALILI January 2026 Budget', 'cci-malili-january-2026-budget', NULL, '2026', '2026-01-01', '2026-01-31', 'draft', 1, 265694.20, 46596.40, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:02', NULL),
(23, 1, 40, 'church', 15, 'CCI MALILI February 2026 Budget', 'cci-malili-february-2026-budget', NULL, '2026', '2026-02-01', '2026-02-28', 'draft', 1, 271115.20, 51202.80, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:03', NULL),
(24, 1, 41, 'church', 15, 'CCI MALILI March 2026 Budget', 'cci-malili-march-2026-budget', NULL, '2026', '2026-03-01', '2026-03-31', 'draft', 1, 256595.20, 50004.20, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:04', NULL),
(25, 3, NULL, 'diocese', 1, 'budget for this year', 'budget-for-this-year', 'yess', '2026', '2026-07-01', '2026-12-31', 'draft', NULL, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-22 19:01:47', '2026-01-22 19:01:47', NULL),
(26, 4, NULL, 'diocese', 1, 'Testing', 'testing', 'Testing money if its added', '2026', '2026-01-01', '2026-12-31', 'draft', NULL, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-23 05:18:22', '2026-01-23 05:18:22', NULL),
(27, 4, NULL, 'diocese', 1, 'new test', 'new-test', 'testing', '2026', '2026-01-01', '2026-12-31', 'draft', NULL, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-23 05:21:13', '2026-01-23 05:21:13', NULL),
(28, 3, NULL, 'diocese', 1, 'test', 'test', 'new test for semi annual', '2026', '2026-07-01', '2026-12-31', 'draft', NULL, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-23 05:35:25', '2026-01-23 05:35:25', NULL),
(29, 3, 56, 'diocese', 1, 'semi budget', 'semi-budget', 'new', '2026', '2026-07-01', '2026-12-31', 'draft', NULL, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-23 05:47:30', '2026-01-23 05:47:30', NULL),
(31, 3, 56, 'diocese', 1, 'semi budget', 'semi-budget-1', 'new', '2026', '2026-07-01', '2026-12-31', 'draft', NULL, 0.00, 20000.00, 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 1, NULL, '2026-01-23 05:50:47', '2026-01-23 05:50:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `budget_categories`
--

CREATE TABLE `budget_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget_categories`
--

INSERT INTO `budget_categories` (`id`, `name`, `slug`, `description`, `is_active`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Income', 'income', 'All income and revenue sources', 1, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(2, 'Expense', 'expense', 'All expenses and expenditures', 1, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `budget_deductions`
--

CREATE TABLE `budget_deductions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `deduction_type` enum('percentage','fixed_amount') COLLATE utf8mb4_unicode_ci NOT NULL,
  `deduction_value` decimal(15,2) NOT NULL,
  `applies_to` enum('income','expense','both') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'income',
  `territory_scope` enum('diocese','region','subregion','church','all') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `is_mandatory` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `display_order` int NOT NULL DEFAULT '0',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `budget_deduction_items`
--

CREATE TABLE `budget_deduction_items` (
  `id` bigint UNSIGNED NOT NULL,
  `budget_id` bigint UNSIGNED NOT NULL,
  `budget_deduction_id` bigint UNSIGNED NOT NULL,
  `deduction_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `is_applied` tinyint(1) NOT NULL DEFAULT '0',
  `applied_at` timestamp NULL DEFAULT NULL,
  `is_reversed` tinyint(1) NOT NULL DEFAULT '0',
  `reversed_at` timestamp NULL DEFAULT NULL,
  `reversed_by` bigint UNSIGNED DEFAULT NULL,
  `reversal_reason` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `budget_lines`
--

CREATE TABLE `budget_lines` (
  `id` bigint UNSIGNED NOT NULL,
  `budget_category_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `territory_scope` enum('diocese','region','subregion','church','all') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_system_default` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `display_order` int NOT NULL DEFAULT '0',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget_lines`
--

INSERT INTO `budget_lines` (`id`, `budget_category_id`, `name`, `slug`, `territory_scope`, `description`, `is_system_default`, `is_active`, `display_order`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Tithes', 'tithes', 'all', 'Member tithes and offerings', 1, 1, 1, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(2, 1, 'Offerings', 'offerings', 'all', 'General offerings', 1, 1, 2, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(3, 1, 'Donations', 'donations', 'all', 'Donations from individuals or organizations', 1, 1, 3, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(4, 1, 'Fundraising Events', 'fundraising-events', 'all', 'Income from fundraising activities', 1, 1, 4, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(5, 1, 'Diocesan Allocations', 'diocesan-allocations', 'church', 'Funds received from diocese', 1, 1, 5, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(6, 1, 'Regional Allocations', 'regional-allocations', 'church', 'Funds received from region', 1, 1, 6, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(7, 1, 'Investment Income', 'investment-income', 'all', 'Returns from investments', 1, 1, 7, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(8, 1, 'Rental Income', 'rental-income', 'all', 'Income from property rentals', 1, 1, 8, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(9, 1, 'Special Collections', 'special-collections', 'all', 'Special purpose collections', 1, 1, 9, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(10, 1, 'Church Contributions', 'church-contributions', 'diocese', 'Contributions from churches', 1, 1, 10, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(11, 1, 'Grants', 'grants', 'all', 'Grants from external organizations', 1, 1, 11, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(12, 1, 'Other Income', 'other-income', 'all', 'Miscellaneous income', 1, 1, 99, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(13, 2, 'Salaries & Wages', 'salaries-wages', 'all', 'Staff salaries and wages', 1, 1, 1, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(14, 2, 'Pastoral Support', 'pastoral-support', 'church', 'Pastor salary and support', 1, 1, 2, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(15, 2, 'Staff Housing', 'staff-housing', 'all', 'Housing allowances for staff', 1, 1, 3, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(16, 2, 'Equipment', 'equipment', 'all', 'Purchase and maintenance of equipment', 1, 1, 4, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(17, 2, 'Retreats', 'retreats', 'all', 'Retreat expenses', 1, 1, 5, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(18, 2, 'Utilities - Electricity', 'utilities-electricity', 'all', 'Electricity bills', 1, 1, 6, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(19, 2, 'Utilities - Water', 'utilities-water', 'all', 'Water bills', 1, 1, 7, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(20, 2, 'Utilities - Internet', 'utilities-internet', 'all', 'Internet and communication services', 1, 1, 8, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(21, 2, 'Building Maintenance', 'building-maintenance', 'all', 'Building repairs and maintenance', 1, 1, 9, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(22, 2, 'Ministry Programs', 'ministry-programs', 'all', 'Various ministry program expenses', 1, 1, 10, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(23, 2, 'Youth Ministry', 'youth-ministry', 'all', 'Youth ministry activities', 1, 1, 11, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(24, 2, 'Women Ministry', 'women-ministry', 'all', 'Women ministry activities', 1, 1, 12, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(25, 2, 'Men Ministry', 'men-ministry', 'all', 'Men ministry activities', 1, 1, 13, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(26, 2, 'Children Ministry', 'children-ministry', 'all', 'Children ministry activities', 1, 1, 14, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(27, 2, 'Travel & Transportation', 'travel-transportation', 'all', 'Travel and transportation costs', 1, 1, 15, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(28, 2, 'Communications', 'communications', 'all', 'Communication expenses', 1, 1, 16, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(29, 2, 'Office Supplies', 'office-supplies', 'all', 'Office supplies and stationery', 1, 1, 17, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(30, 2, 'Insurance', 'insurance', 'all', 'Insurance premiums', 1, 1, 18, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(31, 2, 'Charitable Activities', 'charitable-activities', 'all', 'Charitable giving and community support', 1, 1, 19, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(32, 2, 'Events & Conferences', 'events-conferences', 'all', 'Special events and conferences', 1, 1, 20, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(33, 2, 'Training & Development', 'training-development', 'all', 'Staff training and development', 1, 1, 21, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(34, 2, 'Music & Worship', 'music-worship', 'all', 'Music equipment and worship materials', 1, 1, 22, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(35, 2, 'Security Services', 'security-services', 'all', 'Security services and systems', 1, 1, 23, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(36, 2, 'Cleaning Services', 'cleaning-services', 'all', 'Cleaning and janitorial services', 1, 1, 24, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(37, 2, 'Legal & Professional Fees', 'legal-professional-fees', 'all', 'Legal and professional service fees', 1, 1, 25, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(38, 2, 'Bank Charges', 'bank-charges', 'all', 'Bank fees and charges', 1, 1, 26, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(39, 2, 'Diocesan Tithe', 'diocesan-tithe', 'church', 'Tithe remittance to diocese', 1, 1, 27, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(40, 2, 'Regional Levy', 'regional-levy', 'church', 'Contribution to regional operations', 1, 1, 28, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(41, 2, 'Emergency Fund', 'emergency-fund', 'all', 'Emergency fund contributions', 1, 1, 29, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL),
(42, 2, 'Other Expenses', 'other-expenses', 'all', 'Miscellaneous expenses', 1, 1, 99, NULL, NULL, '2026-01-22 16:43:27', '2026-01-22 16:43:27', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `budget_line_items`
--

CREATE TABLE `budget_line_items` (
  `id` bigint UNSIGNED NOT NULL,
  `budget_id` bigint UNSIGNED NOT NULL,
  `budget_line_id` bigint UNSIGNED NOT NULL,
  `budget_category_id` bigint UNSIGNED NOT NULL,
  `budgeted_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `actual_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `is_locked` tinyint(1) NOT NULL DEFAULT '0',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget_line_items`
--

INSERT INTO `budget_line_items` (`id`, `budget_id`, `budget_line_id`, `budget_category_id`, `budgeted_amount`, `actual_amount`, `notes`, `is_locked`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:45', '2026-01-22 16:46:45', NULL),
(2, 1, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:45', '2026-01-22 16:46:45', NULL),
(3, 1, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(4, 1, 4, 1, 116259.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(5, 1, 5, 1, 123242.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(6, 1, 13, 2, 99971.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(7, 1, 14, 2, 87951.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(8, 1, 15, 2, 56367.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(9, 1, 16, 2, 45085.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(10, 1, 17, 2, 46448.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(11, 1, 18, 2, 32846.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(12, 1, 19, 2, 83861.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(13, 1, 20, 2, 82487.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(14, 2, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(15, 2, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(16, 2, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(17, 2, 4, 1, 78421.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(18, 2, 5, 1, 75118.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(19, 2, 13, 2, 72536.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(20, 2, 14, 2, 65305.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(21, 2, 15, 2, 65116.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(22, 2, 16, 2, 96905.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(23, 2, 17, 2, 82294.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46', NULL),
(24, 2, 18, 2, 79696.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(25, 2, 19, 2, 45124.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(26, 2, 20, 2, 68243.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(27, 3, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(28, 3, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(29, 3, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(30, 3, 4, 1, 67735.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(31, 3, 5, 1, 187595.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(32, 3, 13, 2, 42950.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(33, 3, 14, 2, 49469.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(34, 3, 15, 2, 99577.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(35, 3, 16, 2, 81758.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(36, 3, 17, 2, 36896.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(37, 3, 18, 2, 70967.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(38, 3, 19, 2, 43427.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(39, 3, 20, 2, 99486.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(40, 4, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(41, 4, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47', NULL),
(42, 4, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(43, 4, 4, 1, 70861.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(44, 4, 5, 1, 164403.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(45, 4, 13, 2, 55692.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(46, 4, 14, 2, 61230.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(47, 4, 15, 2, 89541.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(48, 4, 16, 2, 81722.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(49, 4, 17, 2, 99348.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(50, 4, 18, 2, 41134.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(51, 4, 19, 2, 97497.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(52, 4, 20, 2, 35725.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(53, 5, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(54, 5, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(55, 5, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(56, 5, 4, 1, 173684.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(57, 5, 5, 1, 134281.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48', NULL),
(58, 5, 13, 2, 95842.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(59, 5, 14, 2, 96286.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(60, 5, 15, 2, 96990.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(61, 5, 16, 2, 56279.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(62, 5, 17, 2, 68451.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(63, 5, 18, 2, 32771.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(64, 5, 19, 2, 91652.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(65, 5, 20, 2, 29035.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(66, 6, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(67, 6, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(68, 6, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(69, 6, 4, 1, 162357.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(70, 6, 5, 1, 144480.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(71, 6, 13, 2, 62022.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(72, 6, 14, 2, 31889.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(73, 6, 15, 2, 24604.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(74, 6, 16, 2, 89823.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49', NULL),
(75, 6, 17, 2, 22589.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(76, 6, 18, 2, 38692.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(77, 6, 19, 2, 39420.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(78, 6, 20, 2, 96291.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(79, 7, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(80, 7, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(81, 7, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(82, 7, 4, 1, 103380.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(83, 7, 5, 1, 134885.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(84, 7, 13, 2, 87434.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(85, 7, 14, 2, 56047.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(86, 7, 15, 2, 86867.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(87, 7, 16, 2, 45777.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(88, 7, 17, 2, 70249.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(89, 7, 18, 2, 48330.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(90, 7, 19, 2, 92426.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50', NULL),
(91, 7, 20, 2, 97756.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(92, 8, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(93, 8, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(94, 8, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(95, 8, 4, 1, 186052.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(96, 8, 5, 1, 162891.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(97, 8, 13, 2, 81543.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(98, 8, 14, 2, 50176.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(99, 8, 15, 2, 94602.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(100, 8, 16, 2, 88187.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(101, 8, 17, 2, 59004.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(102, 8, 18, 2, 58574.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(103, 8, 19, 2, 95152.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(104, 8, 20, 2, 37297.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(105, 9, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(106, 9, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(107, 9, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(108, 9, 4, 1, 117200.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51', NULL),
(109, 9, 5, 1, 126042.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(110, 9, 13, 2, 94639.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(111, 9, 14, 2, 56577.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(112, 9, 15, 2, 96226.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(113, 9, 16, 2, 87793.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(114, 9, 17, 2, 62749.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(115, 9, 18, 2, 44869.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(116, 9, 19, 2, 98553.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(117, 9, 20, 2, 56552.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(118, 10, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(119, 10, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(120, 10, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(121, 10, 4, 1, 122338.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(122, 10, 5, 1, 77136.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(123, 10, 13, 2, 47870.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(124, 10, 14, 2, 96643.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(125, 10, 15, 2, 54057.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52', NULL),
(126, 10, 16, 2, 72549.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(127, 10, 17, 2, 20399.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(128, 10, 18, 2, 68709.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(129, 10, 19, 2, 28271.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(130, 10, 20, 2, 94374.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(131, 11, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(132, 11, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(133, 11, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(134, 11, 4, 1, 134577.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(135, 11, 5, 1, 146110.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(136, 11, 13, 2, 71104.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(137, 11, 14, 2, 57856.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(138, 11, 15, 2, 30189.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(139, 11, 16, 2, 60793.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(140, 11, 17, 2, 31986.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(141, 11, 18, 2, 34928.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(142, 11, 19, 2, 97867.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(143, 11, 20, 2, 47528.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53', NULL),
(144, 12, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(145, 12, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(146, 12, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(147, 12, 4, 1, 192572.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(148, 12, 5, 1, 172852.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(149, 12, 13, 2, 89004.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(150, 12, 14, 2, 86895.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(151, 12, 15, 2, 31814.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(152, 12, 16, 2, 53567.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(153, 12, 17, 2, 48040.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(154, 12, 18, 2, 52557.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(155, 12, 19, 2, 92061.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(156, 12, 20, 2, 54170.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(157, 13, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54', NULL),
(158, 13, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(159, 13, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(160, 13, 4, 1, 105166.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(161, 13, 5, 1, 171107.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(162, 13, 13, 2, 65171.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(163, 13, 14, 2, 95420.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(164, 13, 15, 2, 98464.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(165, 13, 16, 2, 42238.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(166, 13, 17, 2, 88401.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(167, 13, 18, 2, 65768.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(168, 13, 19, 2, 53201.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(169, 13, 20, 2, 29001.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(170, 14, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(171, 14, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(172, 14, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(173, 14, 4, 1, 183175.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55', NULL),
(174, 14, 5, 1, 93123.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(175, 14, 13, 2, 30623.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(176, 14, 14, 2, 96293.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(177, 14, 15, 2, 59404.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(178, 14, 16, 2, 85135.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(179, 14, 17, 2, 65182.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(180, 14, 18, 2, 51298.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(181, 14, 19, 2, 28404.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(182, 14, 20, 2, 76090.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(183, 15, 1, 1, 1300000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(184, 15, 2, 1, 840000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(185, 15, 3, 1, 228000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(186, 15, 4, 1, 182714.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(187, 15, 5, 1, 83919.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(188, 15, 13, 2, 70059.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(189, 15, 14, 2, 88633.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(190, 15, 15, 2, 73394.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(191, 15, 16, 2, 75109.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(192, 15, 17, 2, 32695.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56', NULL),
(193, 15, 18, 2, 81961.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(194, 15, 19, 2, 91938.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(195, 15, 20, 2, 43167.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(196, 16, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(197, 16, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(198, 16, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(199, 16, 4, 1, 5988.10, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(200, 16, 5, 1, 9827.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(201, 16, 13, 2, 6886.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(202, 16, 14, 2, 4614.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(203, 16, 15, 2, 6469.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(204, 16, 16, 2, 4426.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(205, 16, 17, 2, 4504.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(206, 16, 18, 2, 7007.20, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(207, 16, 19, 2, 2828.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(208, 16, 20, 2, 3324.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57', NULL),
(209, 17, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(210, 17, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(211, 17, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(212, 17, 4, 1, 18599.20, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(213, 17, 5, 1, 11165.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(214, 17, 13, 2, 5925.10, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(215, 17, 14, 2, 9607.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(216, 17, 15, 2, 5054.20, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(217, 17, 16, 2, 4458.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(218, 17, 17, 2, 8062.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(219, 17, 18, 2, 5174.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(220, 17, 19, 2, 7695.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(221, 17, 20, 2, 4700.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(222, 18, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(223, 18, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(224, 18, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(225, 18, 4, 1, 10080.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58', NULL),
(226, 18, 5, 1, 9628.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(227, 18, 13, 2, 3007.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(228, 18, 14, 2, 4353.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(229, 18, 15, 2, 7313.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(230, 18, 16, 2, 8143.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(231, 18, 17, 2, 2120.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(232, 18, 18, 2, 4252.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(233, 18, 19, 2, 5886.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(234, 18, 20, 2, 2757.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(235, 19, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(236, 19, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(237, 19, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(238, 19, 4, 1, 9567.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(239, 19, 5, 1, 16619.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(240, 19, 13, 2, 5852.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(241, 19, 14, 2, 7849.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(242, 19, 15, 2, 4278.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59', NULL),
(243, 19, 16, 2, 7376.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(244, 19, 17, 2, 6719.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(245, 19, 18, 2, 9080.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(246, 19, 19, 2, 5483.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(247, 19, 20, 2, 6120.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(248, 20, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(249, 20, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(250, 20, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(251, 20, 4, 1, 6168.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(252, 20, 5, 1, 6862.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(253, 20, 13, 2, 5342.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(254, 20, 14, 2, 8231.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(255, 20, 15, 2, 9785.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(256, 20, 16, 2, 9079.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(257, 20, 17, 2, 4339.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00', NULL),
(258, 20, 18, 2, 9837.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(259, 20, 19, 2, 5125.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(260, 20, 20, 2, 9989.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(261, 21, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(262, 21, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(263, 21, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(264, 21, 4, 1, 7507.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(265, 21, 5, 1, 10379.10, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(266, 21, 13, 2, 3615.20, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(267, 21, 14, 2, 7232.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(268, 21, 15, 2, 5656.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(269, 21, 16, 2, 4615.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(270, 21, 17, 2, 9637.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(271, 21, 18, 2, 3574.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(272, 21, 19, 2, 2508.20, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(273, 21, 20, 2, 5081.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(274, 22, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(275, 22, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(276, 22, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01', NULL),
(277, 22, 4, 1, 9196.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(278, 22, 5, 1, 19697.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(279, 22, 13, 2, 8106.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(280, 22, 14, 2, 4265.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(281, 22, 15, 2, 7394.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(282, 22, 16, 2, 2332.20, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(283, 22, 17, 2, 8138.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(284, 22, 18, 2, 5643.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(285, 22, 19, 2, 6880.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(286, 22, 20, 2, 3835.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(287, 23, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(288, 23, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(289, 23, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(290, 23, 4, 1, 19026.50, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(291, 23, 5, 1, 15288.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(292, 23, 13, 2, 5851.10, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(293, 23, 14, 2, 9699.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02', NULL),
(294, 23, 15, 2, 6205.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(295, 23, 16, 2, 2473.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(296, 23, 17, 2, 4647.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(297, 23, 18, 2, 8940.60, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(298, 23, 19, 2, 6527.80, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(299, 23, 20, 2, 6857.30, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(300, 24, 1, 1, 130000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(301, 24, 2, 1, 84000.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(302, 24, 3, 1, 22800.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(303, 24, 4, 1, 8643.10, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(304, 24, 5, 1, 11152.10, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(305, 24, 13, 2, 6772.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(306, 24, 14, 2, 3373.20, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(307, 24, 15, 2, 4404.40, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(308, 24, 16, 2, 9053.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(309, 24, 17, 2, 5040.10, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(310, 24, 18, 2, 6205.00, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(311, 24, 19, 2, 7381.90, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(312, 24, 20, 2, 7773.70, 0.00, NULL, 0, 1, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03', NULL),
(313, 31, 13, 2, 20000.00, 0.00, NULL, 0, 1, NULL, '2026-01-23 05:50:47', '2026-01-23 05:50:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `budget_logs`
--

CREATE TABLE `budget_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `budget_id` bigint UNSIGNED NOT NULL,
  `action` enum('created','updated','deleted','status_changed','deduction_applied','deduction_reversed','line_item_added','line_item_updated','line_item_deleted','submitted','approved','rejected','activated','closed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `affected_model` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `affected_model_id` bigint UNSIGNED DEFAULT NULL,
  `amount_change` decimal(15,2) DEFAULT NULL,
  `performed_by` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `is_reversal` tinyint(1) NOT NULL DEFAULT '0',
  `reversal_of_log_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget_logs`
--

INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'created', 'Budget created: Diocese Annual Budget 2024', NULL, '{\"name\": \"Diocese Annual Budget 2024\", \"territory\": \"diocese\", \"fiscal_year\": 2024}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:45', '2026-01-22 16:46:45'),
(2, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:45.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:45', '2026-01-22 16:46:45'),
(3, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:45.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(4, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:45.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(5, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2484259.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(6, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2484259.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2607501.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(7, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"99971.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(8, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"99971.00\"}', '{\"total_expense_budgeted\": \"187922.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(9, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"187922.00\"}', '{\"total_expense_budgeted\": \"244289.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(10, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"244289.00\"}', '{\"total_expense_budgeted\": \"289374.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(11, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"289374.00\"}', '{\"total_expense_budgeted\": \"335822.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(12, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"335822.00\"}', '{\"total_expense_budgeted\": \"368668.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(13, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"368668.00\"}', '{\"total_expense_budgeted\": \"452529.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(14, 1, 'updated', 'Budget updated: Diocese Annual Budget 2024', '{\"id\": 1, \"name\": \"Diocese Annual Budget 2024\", \"slug\": \"diocese-annual-budget-2024\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:45.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 19, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2607501.00\", \"total_expense_budgeted\": \"452529.00\"}', '{\"total_expense_budgeted\": \"535016.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(15, 2, 'created', 'Budget created: Diocese Q1 2024 Budget', NULL, '{\"name\": \"Diocese Q1 2024 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2024}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(16, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(17, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(18, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(19, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2446421.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(20, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2446421.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2521539.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(21, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"72536.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(22, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"72536.00\"}', '{\"total_expense_budgeted\": \"137841.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(23, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"137841.00\"}', '{\"total_expense_budgeted\": \"202957.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(24, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"202957.00\"}', '{\"total_expense_budgeted\": \"299862.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:46', '2026-01-22 16:46:46'),
(25, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:46.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"299862.00\"}', '{\"total_expense_budgeted\": \"382156.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(26, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"382156.00\"}', '{\"total_expense_budgeted\": \"461852.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(27, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"461852.00\"}', '{\"total_expense_budgeted\": \"506976.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(28, 2, 'updated', 'Budget updated: Diocese Q1 2024 Budget', '{\"id\": 2, \"name\": \"Diocese Q1 2024 Budget\", \"slug\": \"diocese-q1-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:46.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 13, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2521539.00\", \"total_expense_budgeted\": \"506976.00\"}', '{\"total_expense_budgeted\": \"575219.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(29, 3, 'created', 'Budget created: Diocese Q2 2024 Budget', NULL, '{\"name\": \"Diocese Q2 2024 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2024}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(30, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(31, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(32, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(33, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2435735.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(34, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2435735.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2623330.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(35, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"42950.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(36, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"42950.00\"}', '{\"total_expense_budgeted\": \"92419.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(37, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"92419.00\"}', '{\"total_expense_budgeted\": \"191996.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(38, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"191996.00\"}', '{\"total_expense_budgeted\": \"273754.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(39, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"273754.00\"}', '{\"total_expense_budgeted\": \"310650.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(40, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"310650.00\"}', '{\"total_expense_budgeted\": \"381617.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(41, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"381617.00\"}', '{\"total_expense_budgeted\": \"425044.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(42, 3, 'updated', 'Budget updated: Diocese Q2 2024 Budget', '{\"id\": 3, \"name\": \"Diocese Q2 2024 Budget\", \"slug\": \"diocese-q2-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 14, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2623330.00\", \"total_expense_budgeted\": \"425044.00\"}', '{\"total_expense_budgeted\": \"524530.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(43, 4, 'created', 'Budget created: Diocese Q3 2024 Budget', NULL, '{\"name\": \"Diocese Q3 2024 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2024}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(44, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:47', '2026-01-22 16:46:47'),
(45, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(46, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48');
INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(47, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2438861.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(48, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2438861.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2603264.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(49, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"55692.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(50, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"55692.00\"}', '{\"total_expense_budgeted\": \"116922.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(51, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"116922.00\"}', '{\"total_expense_budgeted\": \"206463.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(52, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"206463.00\"}', '{\"total_expense_budgeted\": \"288185.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(53, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"288185.00\"}', '{\"total_expense_budgeted\": \"387533.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(54, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"387533.00\"}', '{\"total_expense_budgeted\": \"428667.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(55, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"428667.00\"}', '{\"total_expense_budgeted\": \"526164.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(56, 4, 'updated', 'Budget updated: Diocese Q3 2024 Budget', '{\"id\": 4, \"name\": \"Diocese Q3 2024 Budget\", \"slug\": \"diocese-q3-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 15, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2603264.00\", \"total_expense_budgeted\": \"526164.00\"}', '{\"total_expense_budgeted\": \"561889.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(57, 5, 'created', 'Budget created: Diocese Q4 2024 Budget', NULL, '{\"name\": \"Diocese Q4 2024 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2024}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(58, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(59, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(60, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(61, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2541684.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:48', '2026-01-22 16:46:48'),
(62, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:48.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2541684.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2675965.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(63, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"95842.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(64, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"95842.00\"}', '{\"total_expense_budgeted\": \"192128.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(65, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"192128.00\"}', '{\"total_expense_budgeted\": \"289118.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(66, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"289118.00\"}', '{\"total_expense_budgeted\": \"345397.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(67, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"345397.00\"}', '{\"total_expense_budgeted\": \"413848.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(68, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"413848.00\"}', '{\"total_expense_budgeted\": \"446619.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(69, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"446619.00\"}', '{\"total_expense_budgeted\": \"538271.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(70, 5, 'updated', 'Budget updated: Diocese Q4 2024 Budget', '{\"id\": 5, \"name\": \"Diocese Q4 2024 Budget\", \"slug\": \"diocese-q4-2024-budget\", \"status\": \"draft\", \"end_date\": \"2024-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:48.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2024-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2024, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 16, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2675965.00\", \"total_expense_budgeted\": \"538271.00\"}', '{\"total_expense_budgeted\": \"567306.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(71, 6, 'created', 'Budget created: Diocese Annual Budget 2025', NULL, '{\"name\": \"Diocese Annual Budget 2025\", \"territory\": \"diocese\", \"fiscal_year\": 2025}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(72, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(73, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(74, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(75, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2530357.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(76, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2530357.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2674837.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(77, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"62022.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(78, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"62022.00\"}', '{\"total_expense_budgeted\": \"93911.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(79, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"93911.00\"}', '{\"total_expense_budgeted\": \"118515.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:49', '2026-01-22 16:46:49'),
(80, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:49.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"118515.00\"}', '{\"total_expense_budgeted\": \"208338.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(81, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"208338.00\"}', '{\"total_expense_budgeted\": \"230927.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(82, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"230927.00\"}', '{\"total_expense_budgeted\": \"269619.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(83, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"269619.00\"}', '{\"total_expense_budgeted\": \"309039.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(84, 6, 'updated', 'Budget updated: Diocese Annual Budget 2025', '{\"id\": 6, \"name\": \"Diocese Annual Budget 2025\", \"slug\": \"diocese-annual-budget-2025\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:49.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 38, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2674837.00\", \"total_expense_budgeted\": \"309039.00\"}', '{\"total_expense_budgeted\": \"405330.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(85, 7, 'created', 'Budget created: Diocese Q1 2025 Budget', NULL, '{\"name\": \"Diocese Q1 2025 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2025}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(86, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(87, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(88, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(89, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2471380.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(90, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2471380.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2606265.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(91, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"87434.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(92, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"87434.00\"}', '{\"total_expense_budgeted\": \"143481.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50');
INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(93, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"143481.00\"}', '{\"total_expense_budgeted\": \"230348.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(94, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"230348.00\"}', '{\"total_expense_budgeted\": \"276125.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(95, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"276125.00\"}', '{\"total_expense_budgeted\": \"346374.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(96, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"346374.00\"}', '{\"total_expense_budgeted\": \"394704.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:50', '2026-01-22 16:46:50'),
(97, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"394704.00\"}', '{\"total_expense_budgeted\": \"487130.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(98, 7, 'updated', 'Budget updated: Diocese Q1 2025 Budget', '{\"id\": 7, \"name\": \"Diocese Q1 2025 Budget\", \"slug\": \"diocese-q1-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-03-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:50.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:50.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 32, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2606265.00\", \"total_expense_budgeted\": \"487130.00\"}', '{\"total_expense_budgeted\": \"584886.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(99, 8, 'created', 'Budget created: Diocese Q2 2025 Budget', NULL, '{\"name\": \"Diocese Q2 2025 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2025}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(100, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(101, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(102, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(103, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2554052.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(104, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2554052.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2716943.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(105, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"81543.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(106, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"81543.00\"}', '{\"total_expense_budgeted\": \"131719.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(107, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"131719.00\"}', '{\"total_expense_budgeted\": \"226321.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(108, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"226321.00\"}', '{\"total_expense_budgeted\": \"314508.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(109, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"314508.00\"}', '{\"total_expense_budgeted\": \"373512.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(110, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"373512.00\"}', '{\"total_expense_budgeted\": \"432086.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(111, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"432086.00\"}', '{\"total_expense_budgeted\": \"527238.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(112, 8, 'updated', 'Budget updated: Diocese Q2 2025 Budget', '{\"id\": 8, \"name\": \"Diocese Q2 2025 Budget\", \"slug\": \"diocese-q2-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-06-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 33, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2716943.00\", \"total_expense_budgeted\": \"527238.00\"}', '{\"total_expense_budgeted\": \"564535.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(113, 9, 'created', 'Budget created: Diocese Q3 2025 Budget', NULL, '{\"name\": \"Diocese Q3 2025 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2025}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(114, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(115, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(116, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(117, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2485200.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:51', '2026-01-22 16:46:51'),
(118, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:51.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2485200.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2611242.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(119, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"94639.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(120, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"94639.00\"}', '{\"total_expense_budgeted\": \"151216.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(121, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"151216.00\"}', '{\"total_expense_budgeted\": \"247442.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(122, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"247442.00\"}', '{\"total_expense_budgeted\": \"335235.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(123, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"335235.00\"}', '{\"total_expense_budgeted\": \"397984.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(124, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"397984.00\"}', '{\"total_expense_budgeted\": \"442853.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(125, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"442853.00\"}', '{\"total_expense_budgeted\": \"541406.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(126, 9, 'updated', 'Budget updated: Diocese Q3 2025 Budget', '{\"id\": 9, \"name\": \"Diocese Q3 2025 Budget\", \"slug\": \"diocese-q3-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-09-30T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:51.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 34, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2611242.00\", \"total_expense_budgeted\": \"541406.00\"}', '{\"total_expense_budgeted\": \"597958.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(127, 10, 'created', 'Budget created: Diocese Q4 2025 Budget', NULL, '{\"name\": \"Diocese Q4 2025 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2025}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(128, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(129, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(130, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(131, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2490338.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(132, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2490338.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2567474.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(133, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"47870.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(134, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"47870.00\"}', '{\"total_expense_budgeted\": \"144513.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:52', '2026-01-22 16:46:52'),
(135, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:52.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"144513.00\"}', '{\"total_expense_budgeted\": \"198570.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(136, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"198570.00\"}', '{\"total_expense_budgeted\": \"271119.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(137, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"271119.00\"}', '{\"total_expense_budgeted\": \"291518.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(138, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"291518.00\"}', '{\"total_expense_budgeted\": \"360227.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53');
INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(139, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"360227.00\"}', '{\"total_expense_budgeted\": \"388498.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(140, 10, 'updated', 'Budget updated: Diocese Q4 2025 Budget', '{\"id\": 10, \"name\": \"Diocese Q4 2025 Budget\", \"slug\": \"diocese-q4-2025-budget\", \"status\": \"draft\", \"end_date\": \"2025-12-31T00:00:00.000000Z\", \"status_id\": 6, \"created_at\": \"2026-01-22T19:46:52.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2025-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2025, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 35, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2567474.00\", \"total_expense_budgeted\": \"388498.00\"}', '{\"total_expense_budgeted\": \"482872.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(141, 11, 'created', 'Budget created: Diocese Annual Budget 2026', NULL, '{\"name\": \"Diocese Annual Budget 2026\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(142, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(143, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(144, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(145, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2502577.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(146, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2502577.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2648687.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(147, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"71104.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(148, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"71104.00\"}', '{\"total_expense_budgeted\": \"128960.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(149, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"128960.00\"}', '{\"total_expense_budgeted\": \"159149.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(150, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"159149.00\"}', '{\"total_expense_budgeted\": \"219942.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(151, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"219942.00\"}', '{\"total_expense_budgeted\": \"251928.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(152, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"251928.00\"}', '{\"total_expense_budgeted\": \"286856.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(153, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"286856.00\"}', '{\"total_expense_budgeted\": \"384723.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:53', '2026-01-22 16:46:53'),
(154, 11, 'updated', 'Budget updated: Diocese Annual Budget 2026', '{\"id\": 11, \"name\": \"Diocese Annual Budget 2026\", \"slug\": \"diocese-annual-budget-2026\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:53.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:53.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 4, \"territory_type\": \"diocese\", \"budget_period_id\": 57, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2648687.00\", \"total_expense_budgeted\": \"384723.00\"}', '{\"total_expense_budgeted\": \"432251.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(155, 12, 'created', 'Budget created: Diocese Q1 2026 Budget', NULL, '{\"name\": \"Diocese Q1 2026 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(156, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(157, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(158, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(159, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2560572.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(160, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2560572.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2733424.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(161, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"89004.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(162, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"89004.00\"}', '{\"total_expense_budgeted\": \"175899.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(163, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"175899.00\"}', '{\"total_expense_budgeted\": \"207713.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(164, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"207713.00\"}', '{\"total_expense_budgeted\": \"261280.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(165, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"261280.00\"}', '{\"total_expense_budgeted\": \"309320.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(166, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"309320.00\"}', '{\"total_expense_budgeted\": \"361877.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(167, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"361877.00\"}', '{\"total_expense_budgeted\": \"453938.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(168, 12, 'updated', 'Budget updated: Diocese Q1 2026 Budget', '{\"id\": 12, \"name\": \"Diocese Q1 2026 Budget\", \"slug\": \"diocese-q1-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 51, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2733424.00\", \"total_expense_budgeted\": \"453938.00\"}', '{\"total_expense_budgeted\": \"508108.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(169, 13, 'created', 'Budget created: Diocese Q2 2026 Budget', NULL, '{\"name\": \"Diocese Q2 2026 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(170, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:54', '2026-01-22 16:46:54'),
(171, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:54.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(172, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(173, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2473166.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(174, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2473166.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2644273.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(175, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"65171.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(176, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"65171.00\"}', '{\"total_expense_budgeted\": \"160591.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(177, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"160591.00\"}', '{\"total_expense_budgeted\": \"259055.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(178, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"259055.00\"}', '{\"total_expense_budgeted\": \"301293.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(179, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"301293.00\"}', '{\"total_expense_budgeted\": \"389694.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(180, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"389694.00\"}', '{\"total_expense_budgeted\": \"455462.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(181, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"455462.00\"}', '{\"total_expense_budgeted\": \"508663.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(182, 13, 'updated', 'Budget updated: Diocese Q2 2026 Budget', '{\"id\": 13, \"name\": \"Diocese Q2 2026 Budget\", \"slug\": \"diocese-q2-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-06-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:54.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-04-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 52, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644273.00\", \"total_expense_budgeted\": \"508663.00\"}', '{\"total_expense_budgeted\": \"537664.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(183, 14, 'created', 'Budget created: Diocese Q3 2026 Budget', NULL, '{\"name\": \"Diocese Q3 2026 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(184, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55');
INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(185, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(186, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:55', '2026-01-22 16:46:55'),
(187, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2551175.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(188, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:55.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2551175.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2644298.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(189, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"30623.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(190, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"30623.00\"}', '{\"total_expense_budgeted\": \"126916.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(191, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"126916.00\"}', '{\"total_expense_budgeted\": \"186320.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(192, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"186320.00\"}', '{\"total_expense_budgeted\": \"271455.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(193, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"271455.00\"}', '{\"total_expense_budgeted\": \"336637.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(194, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"336637.00\"}', '{\"total_expense_budgeted\": \"387935.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(195, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"387935.00\"}', '{\"total_expense_budgeted\": \"416339.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(196, 14, 'updated', 'Budget updated: Diocese Q3 2026 Budget', '{\"id\": 14, \"name\": \"Diocese Q3 2026 Budget\", \"slug\": \"diocese-q3-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-09-30T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:55.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 53, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2644298.00\", \"total_expense_budgeted\": \"416339.00\"}', '{\"total_expense_budgeted\": \"492429.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(197, 15, 'created', 'Budget created: Diocese Q4 2026 Budget', NULL, '{\"name\": \"Diocese Q4 2026 Budget\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(198, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"1300000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(199, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"1300000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2140000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(200, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2140000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2368000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(201, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2368000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2550714.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(202, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2550714.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"2634633.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(203, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"70059.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(204, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"70059.00\"}', '{\"total_expense_budgeted\": \"158692.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(205, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"158692.00\"}', '{\"total_expense_budgeted\": \"232086.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(206, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"232086.00\"}', '{\"total_expense_budgeted\": \"307195.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(207, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"307195.00\"}', '{\"total_expense_budgeted\": \"339890.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:56', '2026-01-22 16:46:56'),
(208, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:56.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"339890.00\"}', '{\"total_expense_budgeted\": \"421851.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(209, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"421851.00\"}', '{\"total_expense_budgeted\": \"513789.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(210, 15, 'updated', 'Budget updated: Diocese Q4 2026 Budget', '{\"id\": 15, \"name\": \"Diocese Q4 2026 Budget\", \"slug\": \"diocese-q4-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:56.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-10-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 2, \"approval_notes\": null, \"budget_type_id\": 2, \"territory_type\": \"diocese\", \"budget_period_id\": 54, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"2634633.00\", \"total_expense_budgeted\": \"513789.00\"}', '{\"total_expense_budgeted\": \"556956.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(211, 16, 'created', 'Budget created: CCI SULTAN HAMUD January 2026 Budget', NULL, '{\"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(212, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(213, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(214, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(215, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"242788.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(216, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"242788.10\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"252615.40\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(217, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"6886.30\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(218, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"6886.30\"}', '{\"total_expense_budgeted\": \"11501.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(219, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"11501.20\"}', '{\"total_expense_budgeted\": \"17970.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(220, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"17970.60\"}', '{\"total_expense_budgeted\": \"22397.40\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(221, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"22397.40\"}', '{\"total_expense_budgeted\": \"26901.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(222, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"26901.90\"}', '{\"total_expense_budgeted\": \"33909.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(223, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"33909.10\"}', '{\"total_expense_budgeted\": \"36737.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(224, 16, 'updated', 'Budget updated: CCI SULTAN HAMUD January 2026 Budget', '{\"id\": 16, \"name\": \"CCI SULTAN HAMUD January 2026 Budget\", \"slug\": \"cci-sultan-hamud-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:57.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:57.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"252615.40\", \"total_expense_budgeted\": \"36737.50\"}', '{\"total_expense_budgeted\": \"40061.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:57', '2026-01-22 16:46:57'),
(225, 17, 'created', 'Budget created: CCI SULTAN HAMUD February 2026 Budget', NULL, '{\"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(226, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(227, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(228, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(229, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"255399.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58');
INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(230, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"255399.20\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"266564.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(231, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"5925.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(232, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"5925.10\"}', '{\"total_expense_budgeted\": \"15532.80\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(233, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"15532.80\"}', '{\"total_expense_budgeted\": \"20587.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(234, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"20587.00\"}', '{\"total_expense_budgeted\": \"25045.80\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(235, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"25045.80\"}', '{\"total_expense_budgeted\": \"33108.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(236, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"33108.60\"}', '{\"total_expense_budgeted\": \"38283.40\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(237, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"38283.40\"}', '{\"total_expense_budgeted\": \"45979.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(238, 17, 'updated', 'Budget updated: CCI SULTAN HAMUD February 2026 Budget', '{\"id\": 17, \"name\": \"CCI SULTAN HAMUD February 2026 Budget\", \"slug\": \"cci-sultan-hamud-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"266564.50\", \"total_expense_budgeted\": \"45979.10\"}', '{\"total_expense_budgeted\": \"50680.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(239, 18, 'created', 'Budget created: CCI SULTAN HAMUD March 2026 Budget', NULL, '{\"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(240, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(241, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(242, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:58', '2026-01-22 16:46:58'),
(243, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:58.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"246880.40\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(244, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"246880.40\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"256509.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(245, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"3007.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(246, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"3007.90\"}', '{\"total_expense_budgeted\": \"7361.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(247, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"7361.60\"}', '{\"total_expense_budgeted\": \"14674.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(248, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"14674.60\"}', '{\"total_expense_budgeted\": \"22818.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(249, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"22818.20\"}', '{\"total_expense_budgeted\": \"24939.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(250, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"24939.10\"}', '{\"total_expense_budgeted\": \"29191.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(251, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"29191.90\"}', '{\"total_expense_budgeted\": \"35078.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(252, 18, 'updated', 'Budget updated: CCI SULTAN HAMUD March 2026 Budget', '{\"id\": 18, \"name\": \"CCI SULTAN HAMUD March 2026 Budget\", \"slug\": \"cci-sultan-hamud-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:58.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 13, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256509.10\", \"total_expense_budgeted\": \"35078.50\"}', '{\"total_expense_budgeted\": \"37836.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(253, 19, 'created', 'Budget created: CCI UPETE January 2026 Budget', NULL, '{\"name\": \"CCI UPETE January 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(254, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(255, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(256, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(257, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"246367.70\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(258, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"246367.70\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"262987.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(259, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"5852.70\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(260, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"5852.70\"}', '{\"total_expense_budgeted\": \"13702.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:46:59', '2026-01-22 16:46:59'),
(261, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:46:59.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"13702.20\"}', '{\"total_expense_budgeted\": \"17980.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(262, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"17980.90\"}', '{\"total_expense_budgeted\": \"25357.30\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(263, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"25357.30\"}', '{\"total_expense_budgeted\": \"32077.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(264, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"32077.20\"}', '{\"total_expense_budgeted\": \"41157.80\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(265, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"41157.80\"}', '{\"total_expense_budgeted\": \"46641.40\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(266, 19, 'updated', 'Budget updated: CCI UPETE January 2026 Budget', '{\"id\": 19, \"name\": \"CCI UPETE January 2026 Budget\", \"slug\": \"cci-upete-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:46:59.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"262987.20\", \"total_expense_budgeted\": \"46641.40\"}', '{\"total_expense_budgeted\": \"52761.70\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(267, 20, 'created', 'Budget created: CCI UPETE February 2026 Budget', NULL, '{\"name\": \"CCI UPETE February 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(268, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(269, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(270, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(271, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"242968.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(272, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"242968.50\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"249831.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(273, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"5342.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00');
INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(274, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"5342.60\"}', '{\"total_expense_budgeted\": \"13574.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(275, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"13574.20\"}', '{\"total_expense_budgeted\": \"23359.70\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(276, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"23359.70\"}', '{\"total_expense_budgeted\": \"32439.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(277, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"32439.00\"}', '{\"total_expense_budgeted\": \"36778.30\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:00', '2026-01-22 16:47:00'),
(278, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:00.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"36778.30\"}', '{\"total_expense_budgeted\": \"46616.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(279, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"46616.10\"}', '{\"total_expense_budgeted\": \"51741.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(280, 20, 'updated', 'Budget updated: CCI UPETE February 2026 Budget', '{\"id\": 20, \"name\": \"CCI UPETE February 2026 Budget\", \"slug\": \"cci-upete-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:00.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"249831.00\", \"total_expense_budgeted\": \"51741.90\"}', '{\"total_expense_budgeted\": \"61731.30\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(281, 21, 'created', 'Budget created: CCI UPETE March 2026 Budget', NULL, '{\"name\": \"CCI UPETE March 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(282, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(283, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(284, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(285, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"244307.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(286, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"244307.90\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"254687.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(287, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"3615.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(288, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"3615.20\"}', '{\"total_expense_budgeted\": \"10848.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(289, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"10848.00\"}', '{\"total_expense_budgeted\": \"16504.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(290, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"16504.50\"}', '{\"total_expense_budgeted\": \"21120.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(291, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"21120.00\"}', '{\"total_expense_budgeted\": \"30757.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(292, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"30757.00\"}', '{\"total_expense_budgeted\": \"34331.90\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(293, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"34331.90\"}', '{\"total_expense_budgeted\": \"36840.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(294, 21, 'updated', 'Budget updated: CCI UPETE March 2026 Budget', '{\"id\": 21, \"name\": \"CCI UPETE March 2026 Budget\", \"slug\": \"cci-upete-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 14, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"254687.00\", \"total_expense_budgeted\": \"36840.10\"}', '{\"total_expense_budgeted\": \"41921.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(295, 22, 'created', 'Budget created: CCI MALILI January 2026 Budget', NULL, '{\"name\": \"CCI MALILI January 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(296, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(297, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:01', '2026-01-22 16:47:01'),
(298, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:01.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(299, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"245996.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(300, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"245996.50\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"265694.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(301, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"8106.80\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(302, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"8106.80\"}', '{\"total_expense_budgeted\": \"12372.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(303, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"12372.10\"}', '{\"total_expense_budgeted\": \"19766.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(304, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"19766.10\"}', '{\"total_expense_budgeted\": \"22098.30\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(305, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"22098.30\"}', '{\"total_expense_budgeted\": \"30236.30\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(306, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"30236.30\"}', '{\"total_expense_budgeted\": \"35879.70\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(307, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"35879.70\"}', '{\"total_expense_budgeted\": \"42760.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(308, 22, 'updated', 'Budget updated: CCI MALILI January 2026 Budget', '{\"id\": 22, \"name\": \"CCI MALILI January 2026 Budget\", \"slug\": \"cci-malili-january-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-01-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:01.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-01-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 39, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"265694.20\", \"total_expense_budgeted\": \"42760.60\"}', '{\"total_expense_budgeted\": \"46596.40\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(309, 23, 'created', 'Budget created: CCI MALILI February 2026 Budget', NULL, '{\"name\": \"CCI MALILI February 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(310, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(311, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(312, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(313, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"255826.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(314, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"255826.50\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"271115.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(315, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"5851.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:02', '2026-01-22 16:47:02'),
(316, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"5851.10\"}', '{\"total_expense_budgeted\": \"15550.40\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(317, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:02.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"15550.40\"}', '{\"total_expense_budgeted\": \"21756.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(318, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"21756.00\"}', '{\"total_expense_budgeted\": \"24229.30\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03');
INSERT INTO `budget_logs` (`id`, `budget_id`, `action`, `description`, `old_values`, `new_values`, `affected_model`, `affected_model_id`, `amount_change`, `performed_by`, `ip_address`, `user_agent`, `notes`, `is_reversal`, `reversal_of_log_id`, `created_at`, `updated_at`) VALUES
(319, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"24229.30\"}', '{\"total_expense_budgeted\": \"28877.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(320, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"28877.10\"}', '{\"total_expense_budgeted\": \"37817.70\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(321, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"37817.70\"}', '{\"total_expense_budgeted\": \"44345.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(322, 23, 'updated', 'Budget updated: CCI MALILI February 2026 Budget', '{\"id\": 23, \"name\": \"CCI MALILI February 2026 Budget\", \"slug\": \"cci-malili-february-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-02-28T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:02.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-02-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 40, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"271115.20\", \"total_expense_budgeted\": \"44345.50\"}', '{\"total_expense_budgeted\": \"51202.80\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(323, 24, 'created', 'Budget created: CCI MALILI March 2026 Budget', NULL, '{\"name\": \"CCI MALILI March 2026 Budget\", \"territory\": \"church\", \"fiscal_year\": 2026}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(324, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"130000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(325, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"130000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"214000.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(326, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"214000.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"236800.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(327, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"236800.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"245443.10\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(328, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"245443.10\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_income_budgeted\": \"256595.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(329, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"6772.00\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(330, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"6772.00\"}', '{\"total_expense_budgeted\": \"10145.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(331, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"10145.20\"}', '{\"total_expense_budgeted\": \"14549.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(332, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"14549.60\"}', '{\"total_expense_budgeted\": \"23603.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(333, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"23603.50\"}', '{\"total_expense_budgeted\": \"28643.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(334, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"28643.60\"}', '{\"total_expense_budgeted\": \"34848.60\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(335, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"34848.60\"}', '{\"total_expense_budgeted\": \"42230.50\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:03', '2026-01-22 16:47:03'),
(336, 24, 'updated', 'Budget updated: CCI MALILI March 2026 Budget', '{\"id\": 24, \"name\": \"CCI MALILI March 2026 Budget\", \"slug\": \"cci-malili-march-2026-budget\", \"status\": \"draft\", \"end_date\": \"2026-03-31T00:00:00.000000Z\", \"status_id\": 1, \"created_at\": \"2026-01-22T19:47:03.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-03-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-22T19:47:03.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": null, \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 15, \"approval_notes\": null, \"budget_type_id\": 1, \"territory_type\": \"church\", \"budget_period_id\": 41, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"256595.20\", \"total_expense_budgeted\": \"42230.50\"}', '{\"total_expense_budgeted\": \"50004.20\"}', NULL, NULL, NULL, NULL, '127.0.0.1', 'Symfony', NULL, 0, NULL, '2026-01-22 16:47:04', '2026-01-22 16:47:04'),
(337, 25, 'created', 'Budget created: budget for this year', NULL, '{\"name\": \"budget for this year\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, 0, NULL, '2026-01-22 19:01:47', '2026-01-22 19:01:47'),
(338, 26, 'created', 'Budget created: Testing', NULL, '{\"name\": \"Testing\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, 0, NULL, '2026-01-23 05:18:22', '2026-01-23 05:18:22'),
(339, 27, 'created', 'Budget created: new test', NULL, '{\"name\": \"new test\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, 0, NULL, '2026-01-23 05:21:13', '2026-01-23 05:21:13'),
(340, 28, 'created', 'Budget created: test', NULL, '{\"name\": \"test\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, 0, NULL, '2026-01-23 05:35:25', '2026-01-23 05:35:25'),
(341, 29, 'created', 'Budget created: semi budget', NULL, '{\"name\": \"semi budget\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, 0, NULL, '2026-01-23 05:47:30', '2026-01-23 05:47:30'),
(342, 31, 'created', 'Budget created: semi budget', NULL, '{\"name\": \"semi budget\", \"territory\": \"diocese\", \"fiscal_year\": 2026}', NULL, NULL, NULL, 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, 0, NULL, '2026-01-23 05:50:47', '2026-01-23 05:50:47'),
(343, 31, 'updated', 'Budget updated: semi budget', '{\"id\": 31, \"name\": \"semi budget\", \"slug\": \"semi-budget-1\", \"status\": \"draft\", \"end_date\": \"2026-12-31T00:00:00.000000Z\", \"status_id\": null, \"created_at\": \"2026-01-23T08:50:47.000000Z\", \"created_by\": 1, \"deleted_at\": null, \"start_date\": \"2026-07-01T00:00:00.000000Z\", \"updated_at\": \"2026-01-23T08:50:47.000000Z\", \"updated_by\": null, \"approved_at\": null, \"approved_by\": null, \"description\": \"new\", \"fiscal_year\": 2026, \"submitted_at\": null, \"territory_id\": 1, \"approval_notes\": null, \"budget_type_id\": 3, \"territory_type\": \"diocese\", \"budget_period_id\": 56, \"rejection_reason\": null, \"total_deductions\": \"0.00\", \"net_income_actual\": \"0.00\", \"net_income_budgeted\": \"0.00\", \"total_income_actual\": \"0.00\", \"total_expense_actual\": \"0.00\", \"total_income_budgeted\": \"0.00\", \"total_expense_budgeted\": \"0.00\"}', '{\"total_expense_budgeted\": \"20000.00\"}', NULL, NULL, NULL, 1, '127.0.0.1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', NULL, 0, NULL, '2026-01-23 05:50:47', '2026-01-23 05:50:47');

-- --------------------------------------------------------

--
-- Table structure for table `budget_periods`
--

CREATE TABLE `budget_periods` (
  `id` bigint UNSIGNED NOT NULL,
  `budget_type_id` bigint UNSIGNED NOT NULL,
  `fiscal_year_id` bigint UNSIGNED NOT NULL,
  `fiscal_month_id` bigint UNSIGNED DEFAULT NULL,
  `fiscal_quarter_id` bigint UNSIGNED DEFAULT NULL,
  `fiscal_semi_annual_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget_periods`
--

INSERT INTO `budget_periods` (`id`, `budget_type_id`, `fiscal_year_id`, `fiscal_month_id`, `fiscal_quarter_id`, `fiscal_semi_annual_id`, `name`, `start_date`, `end_date`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, NULL, NULL, 'January 2024', '2024-01-01', '2024-01-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(2, 1, 1, 2, NULL, NULL, 'February 2024', '2024-02-01', '2024-02-29', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(3, 1, 1, 3, NULL, NULL, 'March 2024', '2024-03-01', '2024-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(4, 1, 1, 4, NULL, NULL, 'April 2024', '2024-04-01', '2024-04-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(5, 1, 1, 5, NULL, NULL, 'May 2024', '2024-05-01', '2024-05-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(6, 1, 1, 6, NULL, NULL, 'June 2024', '2024-06-01', '2024-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(7, 1, 1, 7, NULL, NULL, 'July 2024', '2024-07-01', '2024-07-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(8, 1, 1, 8, NULL, NULL, 'August 2024', '2024-08-01', '2024-08-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(9, 1, 1, 9, NULL, NULL, 'September 2024', '2024-09-01', '2024-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(10, 1, 1, 10, NULL, NULL, 'October 2024', '2024-10-01', '2024-10-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(11, 1, 1, 11, NULL, NULL, 'November 2024', '2024-11-01', '2024-11-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(12, 1, 1, 12, NULL, NULL, 'December 2024', '2024-12-01', '2024-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(13, 2, 1, NULL, 1, NULL, 'Q1 2024', '2024-01-01', '2024-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(14, 2, 1, NULL, 2, NULL, 'Q2 2024', '2024-04-01', '2024-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(15, 2, 1, NULL, 3, NULL, 'Q3 2024', '2024-07-01', '2024-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(16, 2, 1, NULL, 4, NULL, 'Q4 2024', '2024-10-01', '2024-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(17, 3, 1, NULL, NULL, 1, 'H1 2024', '2024-01-01', '2024-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(18, 3, 1, NULL, NULL, 2, 'H2 2024', '2024-07-01', '2024-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(19, 4, 1, NULL, NULL, NULL, 'Year 2024', '2024-01-01', '2024-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(20, 1, 2, 1, NULL, NULL, 'January 2025', '2025-01-01', '2025-01-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(21, 1, 2, 2, NULL, NULL, 'February 2025', '2025-02-01', '2025-02-28', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(22, 1, 2, 3, NULL, NULL, 'March 2025', '2025-03-01', '2025-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(23, 1, 2, 4, NULL, NULL, 'April 2025', '2025-04-01', '2025-04-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(24, 1, 2, 5, NULL, NULL, 'May 2025', '2025-05-01', '2025-05-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(25, 1, 2, 6, NULL, NULL, 'June 2025', '2025-06-01', '2025-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(26, 1, 2, 7, NULL, NULL, 'July 2025', '2025-07-01', '2025-07-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(27, 1, 2, 8, NULL, NULL, 'August 2025', '2025-08-01', '2025-08-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(28, 1, 2, 9, NULL, NULL, 'September 2025', '2025-09-01', '2025-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(29, 1, 2, 10, NULL, NULL, 'October 2025', '2025-10-01', '2025-10-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(30, 1, 2, 11, NULL, NULL, 'November 2025', '2025-11-01', '2025-11-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(31, 1, 2, 12, NULL, NULL, 'December 2025', '2025-12-01', '2025-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(32, 2, 2, NULL, 5, NULL, 'Q1 2025', '2025-01-01', '2025-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(33, 2, 2, NULL, 6, NULL, 'Q2 2025', '2025-04-01', '2025-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(34, 2, 2, NULL, 7, NULL, 'Q3 2025', '2025-07-01', '2025-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(35, 2, 2, NULL, 8, NULL, 'Q4 2025', '2025-10-01', '2025-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(36, 3, 2, NULL, NULL, 3, 'H1 2025', '2025-01-01', '2025-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(37, 3, 2, NULL, NULL, 4, 'H2 2025', '2025-07-01', '2025-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(38, 4, 2, NULL, NULL, NULL, 'Year 2025', '2025-01-01', '2025-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(39, 1, 3, 1, NULL, NULL, 'January 2026', '2026-01-01', '2026-01-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(40, 1, 3, 2, NULL, NULL, 'February 2026', '2026-02-01', '2026-02-28', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(41, 1, 3, 3, NULL, NULL, 'March 2026', '2026-03-01', '2026-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(42, 1, 3, 4, NULL, NULL, 'April 2026', '2026-04-01', '2026-04-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(43, 1, 3, 5, NULL, NULL, 'May 2026', '2026-05-01', '2026-05-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(44, 1, 3, 6, NULL, NULL, 'June 2026', '2026-06-01', '2026-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(45, 1, 3, 7, NULL, NULL, 'July 2026', '2026-07-01', '2026-07-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(46, 1, 3, 8, NULL, NULL, 'August 2026', '2026-08-01', '2026-08-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(47, 1, 3, 9, NULL, NULL, 'September 2026', '2026-09-01', '2026-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(48, 1, 3, 10, NULL, NULL, 'October 2026', '2026-10-01', '2026-10-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(49, 1, 3, 11, NULL, NULL, 'November 2026', '2026-11-01', '2026-11-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(50, 1, 3, 12, NULL, NULL, 'December 2026', '2026-12-01', '2026-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(51, 2, 3, NULL, 9, NULL, 'Q1 2026', '2026-01-01', '2026-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(52, 2, 3, NULL, 10, NULL, 'Q2 2026', '2026-04-01', '2026-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(53, 2, 3, NULL, 11, NULL, 'Q3 2026', '2026-07-01', '2026-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(54, 2, 3, NULL, 12, NULL, 'Q4 2026', '2026-10-01', '2026-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(55, 3, 3, NULL, NULL, 5, 'H1 2026', '2026-01-01', '2026-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(56, 3, 3, NULL, NULL, 6, 'H2 2026', '2026-07-01', '2026-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(57, 4, 3, NULL, NULL, NULL, 'Year 2026', '2026-01-01', '2026-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(58, 1, 4, 1, NULL, NULL, 'January 2027', '2027-01-01', '2027-01-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(59, 1, 4, 2, NULL, NULL, 'February 2027', '2027-02-01', '2027-02-28', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(60, 1, 4, 3, NULL, NULL, 'March 2027', '2027-03-01', '2027-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(61, 1, 4, 4, NULL, NULL, 'April 2027', '2027-04-01', '2027-04-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(62, 1, 4, 5, NULL, NULL, 'May 2027', '2027-05-01', '2027-05-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(63, 1, 4, 6, NULL, NULL, 'June 2027', '2027-06-01', '2027-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(64, 1, 4, 7, NULL, NULL, 'July 2027', '2027-07-01', '2027-07-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(65, 1, 4, 8, NULL, NULL, 'August 2027', '2027-08-01', '2027-08-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(66, 1, 4, 9, NULL, NULL, 'September 2027', '2027-09-01', '2027-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(67, 1, 4, 10, NULL, NULL, 'October 2027', '2027-10-01', '2027-10-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(68, 1, 4, 11, NULL, NULL, 'November 2027', '2027-11-01', '2027-11-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(69, 1, 4, 12, NULL, NULL, 'December 2027', '2027-12-01', '2027-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(70, 2, 4, NULL, 13, NULL, 'Q1 2027', '2027-01-01', '2027-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(71, 2, 4, NULL, 14, NULL, 'Q2 2027', '2027-04-01', '2027-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(72, 2, 4, NULL, 15, NULL, 'Q3 2027', '2027-07-01', '2027-09-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(73, 2, 4, NULL, 16, NULL, 'Q4 2027', '2027-10-01', '2027-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(74, 3, 4, NULL, NULL, 7, 'H1 2027', '2027-01-01', '2027-06-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(75, 3, 4, NULL, NULL, 8, 'H2 2027', '2027-07-01', '2027-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(76, 4, 4, NULL, NULL, NULL, 'Year 2027', '2027-01-01', '2027-12-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(77, 1, 5, 1, NULL, NULL, 'January 2028', '2028-01-01', '2028-01-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(78, 1, 5, 2, NULL, NULL, 'February 2028', '2028-02-01', '2028-02-29', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(79, 1, 5, 3, NULL, NULL, 'March 2028', '2028-03-01', '2028-03-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(80, 1, 5, 4, NULL, NULL, 'April 2028', '2028-04-01', '2028-04-30', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(81, 1, 5, 5, NULL, NULL, 'May 2028', '2028-05-01', '2028-05-31', 1, '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(82, 1, 5, 6, NULL, NULL, 'June 2028', '2028-06-01', '2028-06-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(83, 1, 5, 7, NULL, NULL, 'July 2028', '2028-07-01', '2028-07-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(84, 1, 5, 8, NULL, NULL, 'August 2028', '2028-08-01', '2028-08-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(85, 1, 5, 9, NULL, NULL, 'September 2028', '2028-09-01', '2028-09-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(86, 1, 5, 10, NULL, NULL, 'October 2028', '2028-10-01', '2028-10-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(87, 1, 5, 11, NULL, NULL, 'November 2028', '2028-11-01', '2028-11-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(88, 1, 5, 12, NULL, NULL, 'December 2028', '2028-12-01', '2028-12-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(89, 2, 5, NULL, 17, NULL, 'Q1 2028', '2028-01-01', '2028-03-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(90, 2, 5, NULL, 18, NULL, 'Q2 2028', '2028-04-01', '2028-06-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(91, 2, 5, NULL, 19, NULL, 'Q3 2028', '2028-07-01', '2028-09-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(92, 2, 5, NULL, 20, NULL, 'Q4 2028', '2028-10-01', '2028-12-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(93, 3, 5, NULL, NULL, 9, 'H1 2028', '2028-01-01', '2028-06-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(94, 3, 5, NULL, NULL, 10, 'H2 2028', '2028-07-01', '2028-12-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(95, 4, 5, NULL, NULL, NULL, 'Year 2028', '2028-01-01', '2028-12-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(96, 1, 6, 1, NULL, NULL, 'January 2029', '2029-01-01', '2029-01-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(97, 1, 6, 2, NULL, NULL, 'February 2029', '2029-02-01', '2029-02-28', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(98, 1, 6, 3, NULL, NULL, 'March 2029', '2029-03-01', '2029-03-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(99, 1, 6, 4, NULL, NULL, 'April 2029', '2029-04-01', '2029-04-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(100, 1, 6, 5, NULL, NULL, 'May 2029', '2029-05-01', '2029-05-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(101, 1, 6, 6, NULL, NULL, 'June 2029', '2029-06-01', '2029-06-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(102, 1, 6, 7, NULL, NULL, 'July 2029', '2029-07-01', '2029-07-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(103, 1, 6, 8, NULL, NULL, 'August 2029', '2029-08-01', '2029-08-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(104, 1, 6, 9, NULL, NULL, 'September 2029', '2029-09-01', '2029-09-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(105, 1, 6, 10, NULL, NULL, 'October 2029', '2029-10-01', '2029-10-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(106, 1, 6, 11, NULL, NULL, 'November 2029', '2029-11-01', '2029-11-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(107, 1, 6, 12, NULL, NULL, 'December 2029', '2029-12-01', '2029-12-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(108, 2, 6, NULL, 21, NULL, 'Q1 2029', '2029-01-01', '2029-03-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(109, 2, 6, NULL, 22, NULL, 'Q2 2029', '2029-04-01', '2029-06-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(110, 2, 6, NULL, 23, NULL, 'Q3 2029', '2029-07-01', '2029-09-30', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(111, 2, 6, NULL, 24, NULL, 'Q4 2029', '2029-10-01', '2029-12-31', 1, '2026-01-22 16:43:29', '2026-01-22 16:43:29'),
(112, 3, 6, NULL, NULL, 11, 'H1 2029', '2029-01-01', '2029-06-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(113, 3, 6, NULL, NULL, 12, 'H2 2029', '2029-07-01', '2029-12-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(114, 4, 6, NULL, NULL, NULL, 'Year 2029', '2029-01-01', '2029-12-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(115, 1, 7, 1, NULL, NULL, 'January 2030', '2030-01-01', '2030-01-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(116, 1, 7, 2, NULL, NULL, 'February 2030', '2030-02-01', '2030-02-28', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(117, 1, 7, 3, NULL, NULL, 'March 2030', '2030-03-01', '2030-03-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(118, 1, 7, 4, NULL, NULL, 'April 2030', '2030-04-01', '2030-04-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(119, 1, 7, 5, NULL, NULL, 'May 2030', '2030-05-01', '2030-05-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(120, 1, 7, 6, NULL, NULL, 'June 2030', '2030-06-01', '2030-06-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(121, 1, 7, 7, NULL, NULL, 'July 2030', '2030-07-01', '2030-07-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(122, 1, 7, 8, NULL, NULL, 'August 2030', '2030-08-01', '2030-08-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(123, 1, 7, 9, NULL, NULL, 'September 2030', '2030-09-01', '2030-09-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(124, 1, 7, 10, NULL, NULL, 'October 2030', '2030-10-01', '2030-10-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(125, 1, 7, 11, NULL, NULL, 'November 2030', '2030-11-01', '2030-11-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(126, 1, 7, 12, NULL, NULL, 'December 2030', '2030-12-01', '2030-12-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(127, 2, 7, NULL, 25, NULL, 'Q1 2030', '2030-01-01', '2030-03-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(128, 2, 7, NULL, 26, NULL, 'Q2 2030', '2030-04-01', '2030-06-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(129, 2, 7, NULL, 27, NULL, 'Q3 2030', '2030-07-01', '2030-09-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(130, 2, 7, NULL, 28, NULL, 'Q4 2030', '2030-10-01', '2030-12-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(131, 3, 7, NULL, NULL, 13, 'H1 2030', '2030-01-01', '2030-06-30', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(132, 3, 7, NULL, NULL, 14, 'H2 2030', '2030-07-01', '2030-12-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37'),
(133, 4, 7, NULL, NULL, NULL, 'Year 2030', '2030-01-01', '2030-12-31', 1, '2026-01-22 16:44:37', '2026-01-22 16:44:37');

-- --------------------------------------------------------

--
-- Table structure for table `budget_types`
--

CREATE TABLE `budget_types` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration_months` int DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget_types`
--

INSERT INTO `budget_types` (`id`, `name`, `slug`, `duration_months`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Monthly', 'monthly', 1, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26'),
(2, 'Quarterly', 'quarterly', 3, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26'),
(3, 'Semi-Annual', 'semi-annual', 6, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26'),
(4, 'Yearly', 'yearly', 12, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26');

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
-- Table structure for table `fiscal_months`
--

CREATE TABLE `fiscal_months` (
  `id` bigint UNSIGNED NOT NULL,
  `number` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_name` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fiscal_months`
--

INSERT INTO `fiscal_months` (`id`, `number`, `name`, `short_name`, `created_at`, `updated_at`) VALUES
(1, 1, 'January', 'Jan', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(2, 2, 'February', 'Feb', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(3, 3, 'March', 'Mar', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(4, 4, 'April', 'Apr', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(5, 5, 'May', 'May', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(6, 6, 'June', 'Jun', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(7, 7, 'July', 'Jul', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(8, 8, 'August', 'Aug', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(9, 9, 'September', 'Sep', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(10, 10, 'October', 'Oct', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(11, 11, 'November', 'Nov', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(12, 12, 'December', 'Dec', '2026-01-22 16:43:27', '2026-01-22 16:43:27');

-- --------------------------------------------------------

--
-- Table structure for table `fiscal_quarters`
--

CREATE TABLE `fiscal_quarters` (
  `id` bigint UNSIGNED NOT NULL,
  `fiscal_year_id` bigint UNSIGNED NOT NULL,
  `number` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fiscal_quarters`
--

INSERT INTO `fiscal_quarters` (`id`, `fiscal_year_id`, `number`, `name`, `start_date`, `end_date`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Q1 2024', '2024-01-01', '2024-03-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(2, 1, 2, 'Q2 2024', '2024-04-01', '2024-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(3, 1, 3, 'Q3 2024', '2024-07-01', '2024-09-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(4, 1, 4, 'Q4 2024', '2024-10-01', '2024-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(5, 2, 1, 'Q1 2025', '2025-01-01', '2025-03-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(6, 2, 2, 'Q2 2025', '2025-04-01', '2025-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(7, 2, 3, 'Q3 2025', '2025-07-01', '2025-09-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(8, 2, 4, 'Q4 2025', '2025-10-01', '2025-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(9, 3, 1, 'Q1 2026', '2026-01-01', '2026-03-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(10, 3, 2, 'Q2 2026', '2026-04-01', '2026-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(11, 3, 3, 'Q3 2026', '2026-07-01', '2026-09-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(12, 3, 4, 'Q4 2026', '2026-10-01', '2026-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(13, 4, 1, 'Q1 2027', '2027-01-01', '2027-03-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(14, 4, 2, 'Q2 2027', '2027-04-01', '2027-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(15, 4, 3, 'Q3 2027', '2027-07-01', '2027-09-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(16, 4, 4, 'Q4 2027', '2027-10-01', '2027-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(17, 5, 1, 'Q1 2028', '2028-01-01', '2028-03-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(18, 5, 2, 'Q2 2028', '2028-04-01', '2028-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(19, 5, 3, 'Q3 2028', '2028-07-01', '2028-09-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(20, 5, 4, 'Q4 2028', '2028-10-01', '2028-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(21, 6, 1, 'Q1 2029', '2029-01-01', '2029-03-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(22, 6, 2, 'Q2 2029', '2029-04-01', '2029-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(23, 6, 3, 'Q3 2029', '2029-07-01', '2029-09-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(24, 6, 4, 'Q4 2029', '2029-10-01', '2029-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(25, 7, 1, 'Q1 2030', '2030-01-01', '2030-03-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(26, 7, 2, 'Q2 2030', '2030-04-01', '2030-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(27, 7, 3, 'Q3 2030', '2030-07-01', '2030-09-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(28, 7, 4, 'Q4 2030', '2030-10-01', '2030-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27');

-- --------------------------------------------------------

--
-- Table structure for table `fiscal_semi_annuals`
--

CREATE TABLE `fiscal_semi_annuals` (
  `id` bigint UNSIGNED NOT NULL,
  `fiscal_year_id` bigint UNSIGNED NOT NULL,
  `number` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fiscal_semi_annuals`
--

INSERT INTO `fiscal_semi_annuals` (`id`, `fiscal_year_id`, `number`, `name`, `start_date`, `end_date`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'H1 2024', '2024-01-01', '2024-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(2, 1, 2, 'H2 2024', '2024-07-01', '2024-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(3, 2, 1, 'H1 2025', '2025-01-01', '2025-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(4, 2, 2, 'H2 2025', '2025-07-01', '2025-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(5, 3, 1, 'H1 2026', '2026-01-01', '2026-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(6, 3, 2, 'H2 2026', '2026-07-01', '2026-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(7, 4, 1, 'H1 2027', '2027-01-01', '2027-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(8, 4, 2, 'H2 2027', '2027-07-01', '2027-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(9, 5, 1, 'H1 2028', '2028-01-01', '2028-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(10, 5, 2, 'H2 2028', '2028-07-01', '2028-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(11, 6, 1, 'H1 2029', '2029-01-01', '2029-06-30', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(12, 6, 2, 'H2 2029', '2029-07-01', '2029-12-31', '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(13, 7, 1, 'H1 2030', '2030-01-01', '2030-06-30', '2026-01-22 16:43:28', '2026-01-22 16:43:28'),
(14, 7, 2, 'H2 2030', '2030-07-01', '2030-12-31', '2026-01-22 16:43:28', '2026-01-22 16:43:28');

-- --------------------------------------------------------

--
-- Table structure for table `fiscal_years`
--

CREATE TABLE `fiscal_years` (
  `id` bigint UNSIGNED NOT NULL,
  `year` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fiscal_years`
--

INSERT INTO `fiscal_years` (`id`, `year`, `start_date`, `end_date`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 2024, '2024-01-01', '2024-12-31', 1, '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(2, 2025, '2025-01-01', '2025-12-31', 1, '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(3, 2026, '2026-01-01', '2026-12-31', 1, '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(4, 2027, '2027-01-01', '2027-12-31', 1, '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(5, 2028, '2028-01-01', '2028-12-31', 1, '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(6, 2029, '2029-01-01', '2029-12-31', 1, '2026-01-22 16:43:27', '2026-01-22 16:43:27'),
(7, 2030, '2030-01-01', '2030-12-31', 1, '2026-01-22 16:43:27', '2026-01-22 16:43:27');

-- --------------------------------------------------------

--
-- Table structure for table `health_check_result_history_items`
--

CREATE TABLE `health_check_result_history_items` (
  `id` bigint UNSIGNED NOT NULL,
  `check_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `check_label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notification_message` text COLLATE utf8mb4_unicode_ci,
  `short_summary` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta` json NOT NULL,
  `ended_at` timestamp NOT NULL,
  `batch` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `impersonation_sessions`
--

CREATE TABLE `impersonation_sessions` (
  `id` bigint UNSIGNED NOT NULL,
  `impersonator_id` bigint UNSIGNED NOT NULL,
  `impersonated_user_id` bigint UNSIGNED NOT NULL,
  `territory_context_id` bigint UNSIGNED DEFAULT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `started_at` timestamp NOT NULL DEFAULT '2026-01-22 16:42:15',
  `expires_at` timestamp NOT NULL,
  `ended_at` timestamp NULL DEFAULT NULL,
  `ended_by` bigint UNSIGNED DEFAULT NULL,
  `end_reason` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `collection_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversions_disk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint UNSIGNED NOT NULL,
  `manipulations` json NOT NULL,
  `custom_properties` json NOT NULL,
  `generated_conversions` json NOT NULL,
  `responsive_images` json NOT NULL,
  `order_column` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(4, '2025_11_19_075320_create_audits_table', 1),
(5, '2025_11_19_075320_create_permission_tables', 1),
(6, '2025_11_19_075321_create_activity_log_table', 1),
(7, '2025_11_19_075321_create_health_tables', 1),
(8, '2025_11_19_075321_create_media_table', 1),
(9, '2025_11_19_075321_create_schedule_monitor_tables', 1),
(10, '2025_11_19_075322_add_event_column_to_activity_log_table', 1),
(11, '2025_11_19_075322_add_two_factor_columns_to_users_table', 1),
(12, '2025_11_19_075323_add_batch_uuid_column_to_activity_log_table', 1),
(13, '2025_11_19_075323_create_personal_access_tokens_table', 1),
(14, '2025_11_19_075324_create_telescope_entries_table', 1),
(15, '2025_11_19_085823_create_territories_table', 1),
(16, '2025_11_19_085853_create_user_territory_assignments_table', 1),
(17, '2025_11_19_085923_create_super_admin_configs_table', 1),
(18, '2025_11_19_085940_create_impersonation_sessions_table', 1),
(19, '2025_11_19_093758_add_multi_auth_fields_to_users_table', 1),
(20, '2025_11_19_101923_increase_territories_code_length', 1),
(21, '2025_11_19_122424_add_missing_user_columns_to_users_table', 1),
(22, '2025_11_19_122548_add_role_id_to_users_table', 1),
(23, '2025_11_19_122948_remove_name_column_from_users_table', 1),
(24, '2025_11_19_124000_create_modules_table', 1),
(25, '2025_11_19_124100_create_sub_submodules_table', 1),
(26, '2025_11_19_124304_create_missing_submodules_and_enhance_permissions', 1),
(27, '2025_11_26_124002_create_module_groups_table', 1),
(28, '2025_11_26_124112_add_module_group_id_to_modules_table', 1),
(32, '2025_12_02_110652_update_diocese_level_roles_territory_level', 1),
(33, '2025_12_02_111159_update_region_and_church_level_roles_territory_level', 1),
(34, '2025_12_02_112731_fix_committee_member_role_assignments', 1),
(35, '2025_12_02_115435_add_app_version_to_audits_table', 1),
(36, '2025_12_09_111035_create_support_tickets_table', 1),
(37, '2026_01_08_142411_create_budget_types_table', 1),
(38, '2026_01_08_142507_create_budget_categories_table', 1),
(39, '2026_01_08_143014_create_budget_lines_table', 1),
(40, '2026_01_15_091000_create_budgets_table', 1),
(41, '2026_01_15_091100_create_budget_line_items_table', 1),
(42, '2026_01_15_091428_create_budget_logs_table', 1),
(43, '2026_01_15_091525_create_budget_deductions_table', 1),
(44, '2026_01_15_091528_create_budget_deduction_items_table', 1),
(45, '2026_01_15_105000_create_status_categories_table', 1),
(46, '2026_01_15_110000_create_statuses_table', 1),
(47, '2026_01_15_120000_add_status_and_deductions_to_budgets_table', 1),
(48, '2026_01_22_181041_create_fiscal_years_table', 1),
(49, '2026_01_22_181058_create_fiscal_months_table', 1),
(50, '2026_01_22_181101_create_fiscal_quarters_table', 1),
(51, '2026_01_22_181103_create_fiscal_semi_annuals_table', 1),
(52, '2026_01_22_181105_create_budget_periods_table', 1),
(53, '2026_01_22_181108_add_budget_period_id_to_budgets_table', 1),
(54, '2025_11_26_125710_update_diocese_modules_with_groups_and_rename', 2),
(55, '2025_11_26_125822_update_region_modules_with_groups_and_rename', 3),
(56, '2025_11_26_130431_update_church_modules_with_groups_and_rename', 4);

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
(1, 'user', 1),
(2, 'user', 2),
(7, 'user', 3),
(7, 'user', 4),
(10, 'user', 5),
(10, 'user', 6),
(10, 'user', 7),
(10, 'user', 8),
(10, 'user', 9),
(11, 'user', 10),
(3, 'user', 11),
(7, 'user', 11),
(3, 'user', 12),
(7, 'user', 12),
(3, 'user', 13),
(7, 'user', 13),
(3, 'user', 14),
(7, 'user', 14),
(3, 'user', 15),
(7, 'user', 15),
(10, 'user', 16),
(10, 'user', 17),
(10, 'user', 18),
(10, 'user', 19),
(10, 'user', 20),
(10, 'user', 21),
(10, 'user', 22),
(10, 'user', 23),
(10, 'user', 24),
(10, 'user', 25),
(10, 'user', 26),
(10, 'user', 27),
(10, 'user', 28);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint UNSIGNED NOT NULL,
  `module_group_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `module_group_id`, `name`, `icon`, `number`, `is_active`, `description`, `created_at`, `updated_at`) VALUES
(1, 16, 'Dashboard', 'dashboard', 19, 1, 'Comprehensive overview of entire diocese operations', '2026-01-22 16:42:47', '2026-01-22 17:16:14'),
(2, 16, 'Demographics', 'users-chart', 20, 1, 'Diocese-wide demographic analysis and insights', '2026-01-22 16:42:48', '2026-01-22 17:16:14'),
(3, 16, 'Reports', 'chart-line', 21, 1, 'Comprehensive reporting and data analytics for strategic decisions', '2026-01-22 16:42:48', '2026-01-22 17:16:14'),
(4, 17, 'All Churches', 'church-building', 22, 1, 'View and analyze all churches in diocese', '2026-01-22 16:42:49', '2026-01-22 17:16:14'),
(5, 17, 'Church Details', 'church-detail', 23, 1, 'Detailed view of specific church (Read-Only for Diocese)', '2026-01-22 16:42:49', '2026-01-22 17:16:14'),
(6, 17, 'Compliance Monitoring', 'shield-check', 24, 1, 'Monitor church compliance with reporting and financial requirements', '2026-01-22 16:42:49', '2026-01-22 17:16:14'),
(7, 18, 'Tithe Management', 'hand-holding-dollar', 25, 1, 'Monitor and manage tithe collections from all churches', '2026-01-22 16:42:50', '2026-01-22 17:16:14'),
(8, 18, 'Budget Management', 'calculator', 26, 1, 'Manage diocese master budget and allocations', '2026-01-22 16:42:51', '2026-01-22 17:16:14'),
(9, 18, 'Resource Allocation', 'share-alt', 27, 1, 'Manage distribution of funds from diocese to lower levels', '2026-01-22 16:42:51', '2026-01-22 17:16:14'),
(10, 18, 'Income Tracking', 'coins', 28, 1, 'Track all income sources for diocese operations', '2026-01-22 16:42:52', '2026-01-22 17:16:14'),
(11, 18, 'Expense Tracking', 'receipt', 29, 1, 'Record and monitor all diocese operational expenses', '2026-01-22 16:42:52', '2026-01-22 17:16:14'),
(12, 18, 'Financial Reports', 'file-invoice-dollar', 30, 1, 'Generate comprehensive financial reports for diocese', '2026-01-22 16:42:53', '2026-01-22 17:16:14'),
(13, 19, 'Initiatives', 'graduation-cap', 31, 1, 'Create and manage diocese-wide training, seminars, and programs', '2026-01-22 16:42:53', '2026-01-22 17:16:14'),
(14, 19, 'Events', 'calendar-star', 32, 1, 'Create and manage diocese-wide events, conferences, and gatherings', '2026-01-22 16:42:54', '2026-01-22 17:16:14'),
(15, 19, 'Calendar', 'calendar-alt', 33, 1, 'Unified calendar view of all diocese activities and deadlines', '2026-01-22 16:42:55', '2026-01-22 17:16:14'),
(16, 20, 'Communications', 'megaphone', 34, 1, 'Centralized communication management for entire diocese', '2026-01-22 16:42:55', '2026-01-22 17:16:14'),
(17, 20, 'Settings', 'cogs', 35, 1, 'Configure diocese-level system settings and preferences', '2026-01-22 16:42:56', '2026-01-22 17:16:14'),
(20, 22, 'Pastoral Development', 'graduation-cap', 13, 1, 'Training, mentoring, and development of regional pastors', '2026-01-22 16:42:58', '2026-01-22 17:24:32'),
(21, 23, 'Resources', 'package', 14, 1, 'Distribution and management of regional resources', '2026-01-22 16:42:59', '2026-01-22 17:24:32'),
(22, 24, 'Programs', 'calendar', 15, 1, 'Regional-wide programs, events, and initiatives', '2026-01-22 16:42:59', '2026-01-22 17:24:32'),
(23, 25, 'Conflict Resolution', 'scale', 16, 1, 'Mediation and resolution of church and leadership conflicts', '2026-01-22 16:43:00', '2026-01-22 17:24:32'),
(24, 23, 'Finances', 'coins', 17, 1, 'Regional financial management and church contributions', '2026-01-22 16:43:00', '2026-01-22 17:24:32'),
(25, 21, 'Reporting', 'file-bar-chart', 18, 1, 'Regional reports and statistics for diocese submission', '2026-01-22 16:43:01', '2026-01-22 17:24:32'),
(26, 32, 'Members', 'users', 1, 1, 'Church member registration, directory, and management', '2026-01-22 16:43:01', '2026-01-22 17:24:46'),
(27, 31, 'Growth', 'chart-line', 2, 1, 'Track church demographics, spiritual activities, and growth metrics', '2026-01-22 16:43:02', '2026-01-22 17:24:46'),
(28, 32, 'Attendance', 'calendar-check', 3, 1, 'Track attendance for services, ministries, and events', '2026-01-22 16:43:02', '2026-01-22 17:24:46'),
(29, 33, 'Finance', 'dollar-sign', 4, 1, 'Church finances, tithe, offerings, and expense management', '2026-01-22 16:43:03', '2026-01-22 17:24:46'),
(30, 33, 'Diocesan Contributions', 'hand-holding-dollar', 5, 1, 'Manage diocesan tithe remittance and compliance tracking', '2026-01-22 16:43:04', '2026-01-22 17:24:46'),
(31, 34, 'Ministries', 'heart', 6, 1, 'Coordinate various church ministries and programs', '2026-01-22 16:43:05', '2026-01-22 17:24:46'),
(32, 34, 'Service Management', 'church', 7, 1, 'Worship planning, sermons, and special services', '2026-01-22 16:43:06', '2026-01-22 17:24:46'),
(33, 34, 'Facility Management', 'building', 8, 1, 'Church building, maintenance, and equipment management', '2026-01-22 16:43:06', '2026-01-22 17:24:46'),
(34, 35, 'Communication', 'megaphone', 9, 1, 'Church announcements, bulletins, and member communication', '2026-01-22 16:43:07', '2026-01-22 17:24:46'),
(35, 32, 'Visitors', 'user-plus', 10, 1, 'Visitor registration, follow-up, and conversion tracking', '2026-01-22 16:43:07', '2026-01-22 17:24:46'),
(36, 32, 'Pastoral Care', 'heart-handshake', 11, 1, 'Counseling, visits, prayer requests, and member care', '2026-01-22 16:43:07', '2026-01-22 17:24:46'),
(37, 31, 'Church Reporting', 'file-text', 12, 1, 'Monthly reports, statistics, and summaries for regional submission', '2026-01-22 16:43:08', '2026-01-22 17:24:46'),
(38, NULL, 'Region Dashboard', 'dashboard', 36, 1, 'Comprehensive overview of regional operations', '2026-01-22 16:43:08', '2026-01-22 16:43:08');

-- --------------------------------------------------------

--
-- Table structure for table `module_groups`
--

CREATE TABLE `module_groups` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int NOT NULL DEFAULT '0',
  `territory_scope` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `module_groups`
--

INSERT INTO `module_groups` (`id`, `name`, `slug`, `icon`, `order`, `territory_scope`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(16, 'Overview', 'diocese-overview', 'ri-dashboard-line', 1, 'diocese', 'Dashboard, reports, and analytics', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(17, 'Churches', 'diocese-churches', 'ri-building-line', 2, 'diocese', 'Manage churches across the diocese', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(18, 'Finance', 'diocese-finance', 'ri-money-dollar-circle-line', 3, 'diocese', 'Financial operations and reporting', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(19, 'Programs', 'diocese-programs', 'ri-calendar-event-line', 4, 'diocese', 'Initiatives, events, and activities', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(20, 'Settings', 'diocese-settings', 'ri-settings-3-line', 5, 'diocese', 'Communications and system settings', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(21, 'Overview', 'region-overview', 'ri-dashboard-line', 1, 'region', 'Regional dashboard and analytics', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(22, 'Churches', 'region-churches', 'ri-building-line', 2, 'region', 'Monitor churches in the region', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(23, 'Finance', 'region-finance', 'ri-money-dollar-circle-line', 3, 'region', 'Regional financial operations', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(24, 'Programs', 'region-programs', 'ri-calendar-event-line', 4, 'region', 'Regional programs and events', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(25, 'Settings', 'region-settings', 'ri-settings-3-line', 5, 'region', 'Regional communications and settings', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(26, 'Overview', 'subregion-overview', 'ri-dashboard-line', 1, 'subregion', 'Subregional dashboard and analytics', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(27, 'Churches', 'subregion-churches', 'ri-building-line', 2, 'subregion', 'Monitor churches in the subregion', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(28, 'Finance', 'subregion-finance', 'ri-money-dollar-circle-line', 3, 'subregion', 'Subregional financial operations', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(29, 'Programs', 'subregion-programs', 'ri-calendar-event-line', 4, 'subregion', 'Subregional programs and events', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(30, 'Settings', 'subregion-settings', 'ri-settings-3-line', 5, 'subregion', 'Subregional communications and settings', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(31, 'Overview', 'church-overview', 'ri-dashboard-line', 1, 'church', 'Church dashboard and analytics', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(32, 'Members', 'church-members', 'ri-user-line', 2, 'church', 'Manage church members', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(33, 'Finance', 'church-finance', 'ri-money-dollar-circle-line', 3, 'church', 'Church financial operations', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(34, 'Programs', 'church-programs', 'ri-calendar-event-line', 4, 'church', 'Church programs and events', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(35, 'Settings', 'church-settings', 'ri-settings-3-line', 5, 'church', 'Church communications and settings', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(36, 'Administration', 'diocese-administration', 'shield-user', 6, 'diocese', 'User management, roles, and access control for diocese', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(37, 'Administration', 'region-administration', 'shield-user', 6, 'region', 'User management, roles, and access control for region', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(38, 'Administration', 'church-administration', 'shield-user', 6, 'church', 'User management, roles, and access control for church', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47');

-- --------------------------------------------------------

--
-- Table structure for table `monitored_scheduled_tasks`
--

CREATE TABLE `monitored_scheduled_tasks` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cron_expression` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `timezone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ping_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_started_at` datetime DEFAULT NULL,
  `last_finished_at` datetime DEFAULT NULL,
  `last_failed_at` datetime DEFAULT NULL,
  `last_skipped_at` datetime DEFAULT NULL,
  `registered_on_oh_dear_at` datetime DEFAULT NULL,
  `last_pinged_at` datetime DEFAULT NULL,
  `grace_time_in_minutes` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `monitored_scheduled_task_log_items`
--

CREATE TABLE `monitored_scheduled_task_log_items` (
  `id` bigint UNSIGNED NOT NULL,
  `monitored_scheduled_task_id` bigint UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta` json DEFAULT NULL,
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
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `module_id` bigint UNSIGNED DEFAULT NULL,
  `submodule_id` bigint UNSIGNED DEFAULT NULL,
  `sub_submodule_id` bigint UNSIGNED DEFAULT NULL,
  `action` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `territory_scope` enum('diocese','region','subregion','church') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `module_id`, `submodule_id`, `sub_submodule_id`, `action`, `territory_scope`, `created_at`, `updated_at`) VALUES
(1, 'diocesedashboard.keymetricscards.read', 'web', 1, 1, NULL, 'read', 'diocese', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(2, 'diocesedashboard.keymetricscards.export', 'web', 1, 1, NULL, 'export', 'diocese', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(3, 'diocesedashboard.diocesetrendscharts.read', 'web', 1, 2, NULL, 'read', 'diocese', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(4, 'diocesedashboard.diocesetrendscharts.export', 'web', 1, 2, NULL, 'export', 'diocese', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(5, 'diocesedashboard.regionalcomparison.read', 'web', 1, 3, NULL, 'read', 'diocese', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(6, 'diocesedashboard.regionalcomparison.export', 'web', 1, 3, NULL, 'export', 'diocese', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(7, 'diocesedashboard.compliancedashboard.read', 'web', 1, 4, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(8, 'diocesedashboard.compliancedashboard.export', 'web', 1, 4, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(9, 'diocesedashboard.financialsummary.read', 'web', 1, 5, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(10, 'diocesedashboard.financialsummary.export', 'web', 1, 5, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(11, 'diocesedashboard.mapview.read', 'web', 1, 6, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(12, 'diocesedashboard.mapview.export', 'web', 1, 6, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(13, 'demographicsanalytics.demographicssummary.read', 'web', 2, 7, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(14, 'demographicsanalytics.demographicssummary.export', 'web', 2, 7, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(15, 'demographicsanalytics.growthanalysis.read', 'web', 2, 8, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(16, 'demographicsanalytics.growthanalysis.export', 'web', 2, 8, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(17, 'demographicsanalytics.comparativeanalysis.read', 'web', 2, 9, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(18, 'demographicsanalytics.comparativeanalysis.export', 'web', 2, 9, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(19, 'demographicsanalytics.demographicforecasting.read', 'web', 2, 10, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(20, 'demographicsanalytics.demographicforecasting.export', 'web', 2, 10, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(21, 'demographicsanalytics.demographicheatmap.read', 'web', 2, 11, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(22, 'demographicsanalytics.demographicheatmap.export', 'web', 2, 11, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(23, 'diocesereportsanalytics.preconfiguredreports.monthlydiocesesummary.read', 'web', 3, 12, 1, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(24, 'diocesereportsanalytics.preconfiguredreports.monthlydiocesesummary.create', 'web', 3, 12, 1, 'create', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(25, 'diocesereportsanalytics.preconfiguredreports.monthlydiocesesummary.export', 'web', 3, 12, 1, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(26, 'diocesereportsanalytics.preconfiguredreports.monthlydiocesesummary.approve', 'web', 3, 12, 1, 'approve', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(27, 'diocesereportsanalytics.preconfiguredreports.quarterlyperformance.read', 'web', 3, 12, 2, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(28, 'diocesereportsanalytics.preconfiguredreports.quarterlyperformance.create', 'web', 3, 12, 2, 'create', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(29, 'diocesereportsanalytics.preconfiguredreports.quarterlyperformance.export', 'web', 3, 12, 2, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(30, 'diocesereportsanalytics.preconfiguredreports.quarterlyperformance.approve', 'web', 3, 12, 2, 'approve', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(31, 'diocesereportsanalytics.preconfiguredreports.annualcomprehensive.read', 'web', 3, 12, 3, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(32, 'diocesereportsanalytics.preconfiguredreports.annualcomprehensive.create', 'web', 3, 12, 3, 'create', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(33, 'diocesereportsanalytics.preconfiguredreports.annualcomprehensive.export', 'web', 3, 12, 3, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(34, 'diocesereportsanalytics.preconfiguredreports.annualcomprehensive.approve', 'web', 3, 12, 3, 'approve', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(35, 'diocesereportsanalytics.customreportbuilder.reportwizard.read', 'web', 3, 13, 4, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(36, 'diocesereportsanalytics.customreportbuilder.reportwizard.create', 'web', 3, 13, 4, 'create', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(37, 'diocesereportsanalytics.customreportbuilder.reportwizard.export', 'web', 3, 13, 4, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(38, 'diocesereportsanalytics.customreportbuilder.reportwizard.approve', 'web', 3, 13, 4, 'approve', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(39, 'diocesereportsanalytics.customreportbuilder.datafieldsselection.read', 'web', 3, 13, 5, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(40, 'diocesereportsanalytics.customreportbuilder.datafieldsselection.create', 'web', 3, 13, 5, 'create', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(41, 'diocesereportsanalytics.customreportbuilder.datafieldsselection.export', 'web', 3, 13, 5, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(42, 'diocesereportsanalytics.customreportbuilder.datafieldsselection.approve', 'web', 3, 13, 5, 'approve', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(43, 'diocesereportsanalytics.customreportbuilder.visualizationoptions.read', 'web', 3, 13, 6, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(44, 'diocesereportsanalytics.customreportbuilder.visualizationoptions.create', 'web', 3, 13, 6, 'create', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(45, 'diocesereportsanalytics.customreportbuilder.visualizationoptions.export', 'web', 3, 13, 6, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(46, 'diocesereportsanalytics.customreportbuilder.visualizationoptions.approve', 'web', 3, 13, 6, 'approve', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(47, 'diocesereportsanalytics.reportsarchive.read', 'web', 3, 14, NULL, 'read', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(48, 'diocesereportsanalytics.reportsarchive.create', 'web', 3, 14, NULL, 'create', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(49, 'diocesereportsanalytics.reportsarchive.export', 'web', 3, 14, NULL, 'export', 'diocese', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(50, 'diocesereportsanalytics.scheduledreports.read', 'web', 3, 15, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(51, 'diocesereportsanalytics.scheduledreports.create', 'web', 3, 15, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(52, 'diocesereportsanalytics.scheduledreports.export', 'web', 3, 15, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(53, 'diocesereportsanalytics.realtimeanalytics.read', 'web', 3, 16, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(54, 'diocesereportsanalytics.realtimeanalytics.create', 'web', 3, 16, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(55, 'diocesereportsanalytics.realtimeanalytics.export', 'web', 3, 16, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(56, 'allchurchesoverview.churchessummarystatistics.read', 'web', 4, 17, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(57, 'allchurchesoverview.churchessummarystatistics.export', 'web', 4, 17, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(58, 'allchurchesoverview.churchessummarystatistics.create', 'web', 4, 17, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(59, 'allchurchesoverview.churchlistmanagement.read', 'web', 4, 18, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(60, 'allchurchesoverview.churchlistmanagement.export', 'web', 4, 18, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(61, 'allchurchesoverview.churchlistmanagement.create', 'web', 4, 18, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(62, 'allchurchesoverview.churchsearchfilter.read', 'web', 4, 19, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(63, 'allchurchesoverview.churchsearchfilter.export', 'web', 4, 19, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(64, 'allchurchesoverview.churchsearchfilter.create', 'web', 4, 19, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(65, 'allchurchesoverview.churchcomparisontool.read', 'web', 4, 20, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(66, 'allchurchesoverview.churchcomparisontool.export', 'web', 4, 20, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(67, 'allchurchesoverview.churchcomparisontool.create', 'web', 4, 20, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(68, 'allchurchesoverview.churchesmapview.read', 'web', 4, 21, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(69, 'allchurchesoverview.churchesmapview.export', 'web', 4, 21, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(70, 'allchurchesoverview.churchesmapview.create', 'web', 4, 21, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(71, 'allchurchesoverview.bulkactions.read', 'web', 4, 22, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(72, 'allchurchesoverview.bulkactions.export', 'web', 4, 22, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(73, 'allchurchesoverview.bulkactions.create', 'web', 4, 22, NULL, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(74, 'individualchurchdetails.churchbasicinformation.read', 'web', 5, 23, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(75, 'individualchurchdetails.churchbasicinformation.export', 'web', 5, 23, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(76, 'individualchurchdetails.demographicsdashboard.read', 'web', 5, 24, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(77, 'individualchurchdetails.demographicsdashboard.export', 'web', 5, 24, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(78, 'individualchurchdetails.financialsummary.read', 'web', 5, 25, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(79, 'individualchurchdetails.financialsummary.export', 'web', 5, 25, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(80, 'individualchurchdetails.initiativesparticipation.read', 'web', 5, 26, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(81, 'individualchurchdetails.initiativesparticipation.export', 'web', 5, 26, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(82, 'individualchurchdetails.eventsattendance.read', 'web', 5, 27, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(83, 'individualchurchdetails.eventsattendance.export', 'web', 5, 27, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(84, 'individualchurchdetails.churchperformancescore.read', 'web', 5, 28, NULL, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(85, 'individualchurchdetails.churchperformancescore.export', 'web', 5, 28, NULL, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(86, 'diocesecompliancemonitoring.complianceoverview.compliancedashboard.read', 'web', 6, 29, 7, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(87, 'diocesecompliancemonitoring.complianceoverview.compliancedashboard.create', 'web', 6, 29, 7, 'create', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(88, 'diocesecompliancemonitoring.complianceoverview.compliancedashboard.update', 'web', 6, 29, 7, 'update', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(89, 'diocesecompliancemonitoring.complianceoverview.compliancedashboard.approve', 'web', 6, 29, 7, 'approve', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(90, 'diocesecompliancemonitoring.complianceoverview.compliancedashboard.export', 'web', 6, 29, 7, 'export', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(91, 'diocesecompliancemonitoring.complianceoverview.churchcompliancelist.read', 'web', 6, 29, 8, 'read', 'diocese', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(92, 'diocesecompliancemonitoring.complianceoverview.churchcompliancelist.create', 'web', 6, 29, 8, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(93, 'diocesecompliancemonitoring.complianceoverview.churchcompliancelist.update', 'web', 6, 29, 8, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(94, 'diocesecompliancemonitoring.complianceoverview.churchcompliancelist.approve', 'web', 6, 29, 8, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(95, 'diocesecompliancemonitoring.complianceoverview.churchcompliancelist.export', 'web', 6, 29, 8, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(96, 'diocesecompliancemonitoring.complianceoverview.compliancecategories.read', 'web', 6, 29, 9, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(97, 'diocesecompliancemonitoring.complianceoverview.compliancecategories.create', 'web', 6, 29, 9, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(98, 'diocesecompliancemonitoring.complianceoverview.compliancecategories.update', 'web', 6, 29, 9, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(99, 'diocesecompliancemonitoring.complianceoverview.compliancecategories.approve', 'web', 6, 29, 9, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(100, 'diocesecompliancemonitoring.complianceoverview.compliancecategories.export', 'web', 6, 29, 9, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(101, 'diocesecompliancemonitoring.compliancemanagement.compliancealerts.read', 'web', 6, 30, 10, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(102, 'diocesecompliancemonitoring.compliancemanagement.compliancealerts.create', 'web', 6, 30, 10, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(103, 'diocesecompliancemonitoring.compliancemanagement.compliancealerts.update', 'web', 6, 30, 10, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(104, 'diocesecompliancemonitoring.compliancemanagement.compliancealerts.approve', 'web', 6, 30, 10, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(105, 'diocesecompliancemonitoring.compliancemanagement.compliancealerts.export', 'web', 6, 30, 10, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(106, 'diocesecompliancemonitoring.compliancemanagement.compliancereminders.read', 'web', 6, 30, 11, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(107, 'diocesecompliancemonitoring.compliancemanagement.compliancereminders.create', 'web', 6, 30, 11, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(108, 'diocesecompliancemonitoring.compliancemanagement.compliancereminders.update', 'web', 6, 30, 11, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(109, 'diocesecompliancemonitoring.compliancemanagement.compliancereminders.approve', 'web', 6, 30, 11, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(110, 'diocesecompliancemonitoring.compliancemanagement.compliancereminders.export', 'web', 6, 30, 11, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(111, 'diocesecompliancemonitoring.compliancemanagement.complianceexceptions.read', 'web', 6, 30, 12, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(112, 'diocesecompliancemonitoring.compliancemanagement.complianceexceptions.create', 'web', 6, 30, 12, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(113, 'diocesecompliancemonitoring.compliancemanagement.complianceexceptions.update', 'web', 6, 30, 12, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(114, 'diocesecompliancemonitoring.compliancemanagement.complianceexceptions.approve', 'web', 6, 30, 12, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(115, 'diocesecompliancemonitoring.compliancemanagement.complianceexceptions.export', 'web', 6, 30, 12, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(116, 'diocesecompliancemonitoring.complianceanalytics.read', 'web', 6, 31, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(117, 'diocesecompliancemonitoring.complianceanalytics.export', 'web', 6, 31, NULL, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(118, 'diocesecompliancemonitoring.compliancereports.read', 'web', 6, 32, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(119, 'diocesecompliancemonitoring.compliancereports.export', 'web', 6, 32, NULL, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(120, 'tithemanagement.titheoverviewdashboard.create', 'web', 7, 33, NULL, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(121, 'tithemanagement.titheoverviewdashboard.read', 'web', 7, 33, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(122, 'tithemanagement.titheoverviewdashboard.update', 'web', 7, 33, NULL, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(123, 'tithemanagement.titheoverviewdashboard.approve', 'web', 7, 33, NULL, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(124, 'tithemanagement.titheoverviewdashboard.export', 'web', 7, 33, NULL, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(125, 'tithemanagement.tithecollectionbyregion.create', 'web', 7, 34, NULL, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(126, 'tithemanagement.tithecollectionbyregion.read', 'web', 7, 34, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(127, 'tithemanagement.tithecollectionbyregion.update', 'web', 7, 34, NULL, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(128, 'tithemanagement.tithecollectionbyregion.approve', 'web', 7, 34, NULL, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(129, 'tithemanagement.tithecollectionbyregion.export', 'web', 7, 34, NULL, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(130, 'tithemanagement.churchtithecompliance.create', 'web', 7, 35, NULL, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(131, 'tithemanagement.churchtithecompliance.read', 'web', 7, 35, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(132, 'tithemanagement.churchtithecompliance.update', 'web', 7, 35, NULL, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(133, 'tithemanagement.churchtithecompliance.approve', 'web', 7, 35, NULL, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(134, 'tithemanagement.churchtithecompliance.export', 'web', 7, 35, NULL, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(135, 'tithemanagement.tithepaymentrecording.create', 'web', 7, 36, NULL, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(136, 'tithemanagement.tithepaymentrecording.read', 'web', 7, 36, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(137, 'tithemanagement.tithepaymentrecording.update', 'web', 7, 36, NULL, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(138, 'tithemanagement.tithepaymentrecording.approve', 'web', 7, 36, NULL, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(139, 'tithemanagement.tithepaymentrecording.export', 'web', 7, 36, NULL, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(140, 'tithemanagement.tithereminders.create', 'web', 7, 37, NULL, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(141, 'tithemanagement.tithereminders.read', 'web', 7, 37, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(142, 'tithemanagement.tithereminders.update', 'web', 7, 37, NULL, 'update', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(143, 'tithemanagement.tithereminders.approve', 'web', 7, 37, NULL, 'approve', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(144, 'tithemanagement.tithereminders.export', 'web', 7, 37, NULL, 'export', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(145, 'tithemanagement.titheanalytics.create', 'web', 7, 38, NULL, 'create', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(146, 'tithemanagement.titheanalytics.read', 'web', 7, 38, NULL, 'read', 'diocese', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(147, 'tithemanagement.titheanalytics.update', 'web', 7, 38, NULL, 'update', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(148, 'tithemanagement.titheanalytics.approve', 'web', 7, 38, NULL, 'approve', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(149, 'tithemanagement.titheanalytics.export', 'web', 7, 38, NULL, 'export', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(183, 'resourceallocationmanagement.allocationprograms.createallocationprogram.create', 'web', 9, 42, 19, 'create', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(184, 'resourceallocationmanagement.allocationprograms.createallocationprogram.read', 'web', 9, 42, 19, 'read', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(185, 'resourceallocationmanagement.allocationprograms.createallocationprogram.update', 'web', 9, 42, 19, 'update', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(186, 'resourceallocationmanagement.allocationprograms.createallocationprogram.approve', 'web', 9, 42, 19, 'approve', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(187, 'resourceallocationmanagement.allocationprograms.createallocationprogram.export', 'web', 9, 42, 19, 'export', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(188, 'resourceallocationmanagement.allocationprograms.allocationformulasetup.create', 'web', 9, 42, 20, 'create', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(189, 'resourceallocationmanagement.allocationprograms.allocationformulasetup.read', 'web', 9, 42, 20, 'read', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(190, 'resourceallocationmanagement.allocationprograms.allocationformulasetup.update', 'web', 9, 42, 20, 'update', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(191, 'resourceallocationmanagement.allocationprograms.allocationformulasetup.approve', 'web', 9, 42, 20, 'approve', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(192, 'resourceallocationmanagement.allocationprograms.allocationformulasetup.export', 'web', 9, 42, 20, 'export', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(193, 'resourceallocationmanagement.allocationprograms.programapproval.create', 'web', 9, 42, 21, 'create', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(194, 'resourceallocationmanagement.allocationprograms.programapproval.read', 'web', 9, 42, 21, 'read', 'diocese', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(195, 'resourceallocationmanagement.allocationprograms.programapproval.update', 'web', 9, 42, 21, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(196, 'resourceallocationmanagement.allocationprograms.programapproval.approve', 'web', 9, 42, 21, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(197, 'resourceallocationmanagement.allocationprograms.programapproval.export', 'web', 9, 42, 21, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(198, 'resourceallocationmanagement.disbursementmanagement.disbursementprocessing.create', 'web', 9, 43, 22, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(199, 'resourceallocationmanagement.disbursementmanagement.disbursementprocessing.read', 'web', 9, 43, 22, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(200, 'resourceallocationmanagement.disbursementmanagement.disbursementprocessing.update', 'web', 9, 43, 22, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(201, 'resourceallocationmanagement.disbursementmanagement.disbursementprocessing.approve', 'web', 9, 43, 22, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(202, 'resourceallocationmanagement.disbursementmanagement.disbursementprocessing.export', 'web', 9, 43, 22, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(203, 'resourceallocationmanagement.disbursementmanagement.paymenttracking.create', 'web', 9, 43, 23, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(204, 'resourceallocationmanagement.disbursementmanagement.paymenttracking.read', 'web', 9, 43, 23, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(205, 'resourceallocationmanagement.disbursementmanagement.paymenttracking.update', 'web', 9, 43, 23, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(206, 'resourceallocationmanagement.disbursementmanagement.paymenttracking.approve', 'web', 9, 43, 23, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(207, 'resourceallocationmanagement.disbursementmanagement.paymenttracking.export', 'web', 9, 43, 23, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(208, 'resourceallocationmanagement.disbursementmanagement.utilizationmonitoring.create', 'web', 9, 43, 24, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(209, 'resourceallocationmanagement.disbursementmanagement.utilizationmonitoring.read', 'web', 9, 43, 24, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(210, 'resourceallocationmanagement.disbursementmanagement.utilizationmonitoring.update', 'web', 9, 43, 24, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(211, 'resourceallocationmanagement.disbursementmanagement.utilizationmonitoring.approve', 'web', 9, 43, 24, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(212, 'resourceallocationmanagement.disbursementmanagement.utilizationmonitoring.export', 'web', 9, 43, 24, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(213, 'resourceallocationmanagement.allocationrequests.create', 'web', 9, 44, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(214, 'resourceallocationmanagement.allocationrequests.read', 'web', 9, 44, NULL, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(215, 'resourceallocationmanagement.allocationrequests.update', 'web', 9, 44, NULL, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(216, 'resourceallocationmanagement.allocationrequests.approve', 'web', 9, 44, NULL, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(217, 'resourceallocationmanagement.allocationrequests.export', 'web', 9, 44, NULL, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(218, 'resourceallocationmanagement.allocationanalytics.create', 'web', 9, 45, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(219, 'resourceallocationmanagement.allocationanalytics.read', 'web', 9, 45, NULL, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(220, 'resourceallocationmanagement.allocationanalytics.update', 'web', 9, 45, NULL, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(221, 'resourceallocationmanagement.allocationanalytics.approve', 'web', 9, 45, NULL, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(222, 'resourceallocationmanagement.allocationanalytics.export', 'web', 9, 45, NULL, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(223, 'dioceseincometracking.incomedashboard.create', 'web', 10, 46, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(224, 'dioceseincometracking.incomedashboard.read', 'web', 10, 46, NULL, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(225, 'dioceseincometracking.incomedashboard.update', 'web', 10, 46, NULL, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(226, 'dioceseincometracking.incomedashboard.approve', 'web', 10, 46, NULL, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(227, 'dioceseincometracking.incomedashboard.export', 'web', 10, 46, NULL, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(228, 'dioceseincometracking.incomesourcesmanagement.create', 'web', 10, 47, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(229, 'dioceseincometracking.incomesourcesmanagement.read', 'web', 10, 47, NULL, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(230, 'dioceseincometracking.incomesourcesmanagement.update', 'web', 10, 47, NULL, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(231, 'dioceseincometracking.incomesourcesmanagement.approve', 'web', 10, 47, NULL, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(232, 'dioceseincometracking.incomesourcesmanagement.export', 'web', 10, 47, NULL, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(233, 'dioceseincometracking.incomerecording.create', 'web', 10, 48, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(234, 'dioceseincometracking.incomerecording.read', 'web', 10, 48, NULL, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(235, 'dioceseincometracking.incomerecording.update', 'web', 10, 48, NULL, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(236, 'dioceseincometracking.incomerecording.approve', 'web', 10, 48, NULL, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(237, 'dioceseincometracking.incomerecording.export', 'web', 10, 48, NULL, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(238, 'dioceseincometracking.incomeanalytics.create', 'web', 10, 49, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(239, 'dioceseincometracking.incomeanalytics.read', 'web', 10, 49, NULL, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(240, 'dioceseincometracking.incomeanalytics.update', 'web', 10, 49, NULL, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(241, 'dioceseincometracking.incomeanalytics.approve', 'web', 10, 49, NULL, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(242, 'dioceseincometracking.incomeanalytics.export', 'web', 10, 49, NULL, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(243, 'dioceseincometracking.incomereports.create', 'web', 10, 50, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(244, 'dioceseincometracking.incomereports.read', 'web', 10, 50, NULL, 'read', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(245, 'dioceseincometracking.incomereports.update', 'web', 10, 50, NULL, 'update', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(246, 'dioceseincometracking.incomereports.approve', 'web', 10, 50, NULL, 'approve', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(247, 'dioceseincometracking.incomereports.export', 'web', 10, 50, NULL, 'export', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(248, 'dioceseexpensetracking.expensedashboard.create', 'web', 11, 51, NULL, 'create', 'diocese', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(249, 'dioceseexpensetracking.expensedashboard.read', 'web', 11, 51, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(250, 'dioceseexpensetracking.expensedashboard.update', 'web', 11, 51, NULL, 'update', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(251, 'dioceseexpensetracking.expensedashboard.approve', 'web', 11, 51, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(252, 'dioceseexpensetracking.expensedashboard.export', 'web', 11, 51, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(253, 'dioceseexpensetracking.expensecategories.create', 'web', 11, 52, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(254, 'dioceseexpensetracking.expensecategories.read', 'web', 11, 52, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(255, 'dioceseexpensetracking.expensecategories.update', 'web', 11, 52, NULL, 'update', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(256, 'dioceseexpensetracking.expensecategories.approve', 'web', 11, 52, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(257, 'dioceseexpensetracking.expensecategories.export', 'web', 11, 52, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(258, 'dioceseexpensetracking.expenserecording.create', 'web', 11, 53, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(259, 'dioceseexpensetracking.expenserecording.read', 'web', 11, 53, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(260, 'dioceseexpensetracking.expenserecording.update', 'web', 11, 53, NULL, 'update', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(261, 'dioceseexpensetracking.expenserecording.approve', 'web', 11, 53, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(262, 'dioceseexpensetracking.expenserecording.export', 'web', 11, 53, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(263, 'dioceseexpensetracking.expenseapproval.create', 'web', 11, 54, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(264, 'dioceseexpensetracking.expenseapproval.read', 'web', 11, 54, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(265, 'dioceseexpensetracking.expenseapproval.update', 'web', 11, 54, NULL, 'update', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(266, 'dioceseexpensetracking.expenseapproval.approve', 'web', 11, 54, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(267, 'dioceseexpensetracking.expenseapproval.export', 'web', 11, 54, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(268, 'dioceseexpensetracking.expenseanalytics.create', 'web', 11, 55, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(269, 'dioceseexpensetracking.expenseanalytics.read', 'web', 11, 55, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(270, 'dioceseexpensetracking.expenseanalytics.update', 'web', 11, 55, NULL, 'update', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(271, 'dioceseexpensetracking.expenseanalytics.approve', 'web', 11, 55, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(272, 'dioceseexpensetracking.expenseanalytics.export', 'web', 11, 55, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(273, 'financialreports.reporttemplates.create', 'web', 12, 56, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(274, 'financialreports.reporttemplates.read', 'web', 12, 56, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(275, 'financialreports.reporttemplates.export', 'web', 12, 56, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(276, 'financialreports.reporttemplates.approve', 'web', 12, 56, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(277, 'financialreports.generatereports.create', 'web', 12, 57, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(278, 'financialreports.generatereports.read', 'web', 12, 57, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(279, 'financialreports.generatereports.export', 'web', 12, 57, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(280, 'financialreports.generatereports.approve', 'web', 12, 57, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(281, 'financialreports.customreportbuilder.create', 'web', 12, 58, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(282, 'financialreports.customreportbuilder.read', 'web', 12, 58, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(283, 'financialreports.customreportbuilder.export', 'web', 12, 58, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(284, 'financialreports.customreportbuilder.approve', 'web', 12, 58, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(285, 'financialreports.reportsarchive.create', 'web', 12, 59, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(286, 'financialreports.reportsarchive.read', 'web', 12, 59, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(287, 'financialreports.reportsarchive.export', 'web', 12, 59, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(288, 'financialreports.reportsarchive.approve', 'web', 12, 59, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(289, 'financialreports.scheduledreports.create', 'web', 12, 60, NULL, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(290, 'financialreports.scheduledreports.read', 'web', 12, 60, NULL, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(291, 'financialreports.scheduledreports.export', 'web', 12, 60, NULL, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(292, 'financialreports.scheduledreports.approve', 'web', 12, 60, NULL, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(293, 'dioceseinitiativesmanagement.initiativeplanning.createinitiative.create', 'web', 13, 61, 25, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(294, 'dioceseinitiativesmanagement.initiativeplanning.createinitiative.read', 'web', 13, 61, 25, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(295, 'dioceseinitiativesmanagement.initiativeplanning.createinitiative.update', 'web', 13, 61, 25, 'update', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(296, 'dioceseinitiativesmanagement.initiativeplanning.createinitiative.approve', 'web', 13, 61, 25, 'approve', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(297, 'dioceseinitiativesmanagement.initiativeplanning.createinitiative.export', 'web', 13, 61, 25, 'export', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(298, 'dioceseinitiativesmanagement.initiativeplanning.initiativetypes.create', 'web', 13, 61, 26, 'create', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(299, 'dioceseinitiativesmanagement.initiativeplanning.initiativetypes.read', 'web', 13, 61, 26, 'read', 'diocese', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(300, 'dioceseinitiativesmanagement.initiativeplanning.initiativetypes.update', 'web', 13, 61, 26, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(301, 'dioceseinitiativesmanagement.initiativeplanning.initiativetypes.approve', 'web', 13, 61, 26, 'approve', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(302, 'dioceseinitiativesmanagement.initiativeplanning.initiativetypes.export', 'web', 13, 61, 26, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(303, 'dioceseinitiativesmanagement.initiativeplanning.targetaudience.create', 'web', 13, 61, 27, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(304, 'dioceseinitiativesmanagement.initiativeplanning.targetaudience.read', 'web', 13, 61, 27, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(305, 'dioceseinitiativesmanagement.initiativeplanning.targetaudience.update', 'web', 13, 61, 27, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(306, 'dioceseinitiativesmanagement.initiativeplanning.targetaudience.approve', 'web', 13, 61, 27, 'approve', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(307, 'dioceseinitiativesmanagement.initiativeplanning.targetaudience.export', 'web', 13, 61, 27, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(308, 'dioceseinitiativesmanagement.initiativemanagement.registrationmanagement.create', 'web', 13, 62, 28, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(309, 'dioceseinitiativesmanagement.initiativemanagement.registrationmanagement.read', 'web', 13, 62, 28, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(310, 'dioceseinitiativesmanagement.initiativemanagement.registrationmanagement.update', 'web', 13, 62, 28, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(311, 'dioceseinitiativesmanagement.initiativemanagement.registrationmanagement.approve', 'web', 13, 62, 28, 'approve', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(312, 'dioceseinitiativesmanagement.initiativemanagement.registrationmanagement.export', 'web', 13, 62, 28, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(313, 'dioceseinitiativesmanagement.initiativemanagement.participationtracking.create', 'web', 13, 62, 29, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(314, 'dioceseinitiativesmanagement.initiativemanagement.participationtracking.read', 'web', 13, 62, 29, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(315, 'dioceseinitiativesmanagement.initiativemanagement.participationtracking.update', 'web', 13, 62, 29, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(316, 'dioceseinitiativesmanagement.initiativemanagement.participationtracking.approve', 'web', 13, 62, 29, 'approve', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(317, 'dioceseinitiativesmanagement.initiativemanagement.participationtracking.export', 'web', 13, 62, 29, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(318, 'dioceseinitiativesmanagement.initiativemanagement.communication.create', 'web', 13, 62, 30, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(319, 'dioceseinitiativesmanagement.initiativemanagement.communication.read', 'web', 13, 62, 30, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(320, 'dioceseinitiativesmanagement.initiativemanagement.communication.update', 'web', 13, 62, 30, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(321, 'dioceseinitiativesmanagement.initiativemanagement.communication.approve', 'web', 13, 62, 30, 'approve', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(322, 'dioceseinitiativesmanagement.initiativemanagement.communication.export', 'web', 13, 62, 30, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(323, 'dioceseinitiativesmanagement.initiativesanalytics.create', 'web', 13, 63, NULL, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(324, 'dioceseinitiativesmanagement.initiativesanalytics.read', 'web', 13, 63, NULL, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(325, 'dioceseinitiativesmanagement.initiativesanalytics.update', 'web', 13, 63, NULL, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(326, 'dioceseinitiativesmanagement.initiativesanalytics.export', 'web', 13, 63, NULL, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(327, 'dioceseinitiativesmanagement.initiativescalendar.create', 'web', 13, 64, NULL, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(328, 'dioceseinitiativesmanagement.initiativescalendar.read', 'web', 13, 64, NULL, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(329, 'dioceseinitiativesmanagement.initiativescalendar.update', 'web', 13, 64, NULL, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(330, 'dioceseinitiativesmanagement.initiativescalendar.export', 'web', 13, 64, NULL, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(331, 'dioceseinitiativesmanagement.lowerlevelinitiatives.create', 'web', 13, 65, NULL, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(332, 'dioceseinitiativesmanagement.lowerlevelinitiatives.read', 'web', 13, 65, NULL, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(333, 'dioceseinitiativesmanagement.lowerlevelinitiatives.update', 'web', 13, 65, NULL, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(334, 'dioceseinitiativesmanagement.lowerlevelinitiatives.export', 'web', 13, 65, NULL, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(335, 'dioceseeventsmanagement.eventplanning.createevent.create', 'web', 14, 66, 31, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(336, 'dioceseeventsmanagement.eventplanning.createevent.read', 'web', 14, 66, 31, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(337, 'dioceseeventsmanagement.eventplanning.createevent.update', 'web', 14, 66, 31, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(338, 'dioceseeventsmanagement.eventplanning.createevent.approve', 'web', 14, 66, 31, 'approve', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(339, 'dioceseeventsmanagement.eventplanning.createevent.export', 'web', 14, 66, 31, 'export', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(340, 'dioceseeventsmanagement.eventplanning.eventtypes.create', 'web', 14, 66, 32, 'create', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(341, 'dioceseeventsmanagement.eventplanning.eventtypes.read', 'web', 14, 66, 32, 'read', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(342, 'dioceseeventsmanagement.eventplanning.eventtypes.update', 'web', 14, 66, 32, 'update', 'diocese', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(343, 'dioceseeventsmanagement.eventplanning.eventtypes.approve', 'web', 14, 66, 32, 'approve', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(344, 'dioceseeventsmanagement.eventplanning.eventtypes.export', 'web', 14, 66, 32, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(345, 'dioceseeventsmanagement.eventplanning.venuemanagement.create', 'web', 14, 66, 33, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(346, 'dioceseeventsmanagement.eventplanning.venuemanagement.read', 'web', 14, 66, 33, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(347, 'dioceseeventsmanagement.eventplanning.venuemanagement.update', 'web', 14, 66, 33, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(348, 'dioceseeventsmanagement.eventplanning.venuemanagement.approve', 'web', 14, 66, 33, 'approve', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(349, 'dioceseeventsmanagement.eventplanning.venuemanagement.export', 'web', 14, 66, 33, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(350, 'dioceseeventsmanagement.eventexecution.registrationmanagement.create', 'web', 14, 67, 34, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(351, 'dioceseeventsmanagement.eventexecution.registrationmanagement.read', 'web', 14, 67, 34, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(352, 'dioceseeventsmanagement.eventexecution.registrationmanagement.update', 'web', 14, 67, 34, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(353, 'dioceseeventsmanagement.eventexecution.registrationmanagement.approve', 'web', 14, 67, 34, 'approve', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(354, 'dioceseeventsmanagement.eventexecution.registrationmanagement.export', 'web', 14, 67, 34, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(355, 'dioceseeventsmanagement.eventexecution.attendancetracking.create', 'web', 14, 67, 35, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(356, 'dioceseeventsmanagement.eventexecution.attendancetracking.read', 'web', 14, 67, 35, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(357, 'dioceseeventsmanagement.eventexecution.attendancetracking.update', 'web', 14, 67, 35, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(358, 'dioceseeventsmanagement.eventexecution.attendancetracking.approve', 'web', 14, 67, 35, 'approve', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(359, 'dioceseeventsmanagement.eventexecution.attendancetracking.export', 'web', 14, 67, 35, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(360, 'dioceseeventsmanagement.eventexecution.eventcommunication.create', 'web', 14, 67, 36, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(361, 'dioceseeventsmanagement.eventexecution.eventcommunication.read', 'web', 14, 67, 36, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(362, 'dioceseeventsmanagement.eventexecution.eventcommunication.update', 'web', 14, 67, 36, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55');
INSERT INTO `permissions` (`id`, `name`, `guard_name`, `module_id`, `submodule_id`, `sub_submodule_id`, `action`, `territory_scope`, `created_at`, `updated_at`) VALUES
(363, 'dioceseeventsmanagement.eventexecution.eventcommunication.approve', 'web', 14, 67, 36, 'approve', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(364, 'dioceseeventsmanagement.eventexecution.eventcommunication.export', 'web', 14, 67, 36, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(365, 'dioceseeventsmanagement.eventfinancials.create', 'web', 14, 68, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(366, 'dioceseeventsmanagement.eventfinancials.read', 'web', 14, 68, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(367, 'dioceseeventsmanagement.eventfinancials.update', 'web', 14, 68, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(368, 'dioceseeventsmanagement.eventfinancials.export', 'web', 14, 68, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(369, 'dioceseeventsmanagement.eventfeedback.create', 'web', 14, 69, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(370, 'dioceseeventsmanagement.eventfeedback.read', 'web', 14, 69, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(371, 'dioceseeventsmanagement.eventfeedback.update', 'web', 14, 69, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(372, 'dioceseeventsmanagement.eventfeedback.export', 'web', 14, 69, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(373, 'dioceseeventsmanagement.eventscalendar.create', 'web', 14, 70, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(374, 'dioceseeventsmanagement.eventscalendar.read', 'web', 14, 70, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(375, 'dioceseeventsmanagement.eventscalendar.update', 'web', 14, 70, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(376, 'dioceseeventsmanagement.eventscalendar.export', 'web', 14, 70, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(377, 'diocesecalendar.calendarviews.create', 'web', 15, 71, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(378, 'diocesecalendar.calendarviews.read', 'web', 15, 71, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(379, 'diocesecalendar.calendarviews.update', 'web', 15, 71, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(380, 'diocesecalendar.calendarviews.export', 'web', 15, 71, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(381, 'diocesecalendar.calendarmanagement.create', 'web', 15, 72, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(382, 'diocesecalendar.calendarmanagement.read', 'web', 15, 72, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(383, 'diocesecalendar.calendarmanagement.update', 'web', 15, 72, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(384, 'diocesecalendar.calendarmanagement.export', 'web', 15, 72, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(385, 'diocesecalendar.calendarsynchronization.create', 'web', 15, 73, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(386, 'diocesecalendar.calendarsynchronization.read', 'web', 15, 73, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(387, 'diocesecalendar.calendarsynchronization.update', 'web', 15, 73, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(388, 'diocesecalendar.calendarsynchronization.export', 'web', 15, 73, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(389, 'diocesecalendar.meetingscheduler.create', 'web', 15, 74, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(390, 'diocesecalendar.meetingscheduler.read', 'web', 15, 74, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(391, 'diocesecalendar.meetingscheduler.update', 'web', 15, 74, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(392, 'diocesecalendar.meetingscheduler.export', 'web', 15, 74, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(393, 'diocesecalendar.calendarreports.create', 'web', 15, 75, NULL, 'create', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(394, 'diocesecalendar.calendarreports.read', 'web', 15, 75, NULL, 'read', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(395, 'diocesecalendar.calendarreports.update', 'web', 15, 75, NULL, 'update', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(396, 'diocesecalendar.calendarreports.export', 'web', 15, 75, NULL, 'export', 'diocese', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(397, 'diocesecommunicationshub.messagemanagement.composemessages.create', 'web', 16, 76, 37, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(398, 'diocesecommunicationshub.messagemanagement.composemessages.read', 'web', 16, 76, 37, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(399, 'diocesecommunicationshub.messagemanagement.composemessages.update', 'web', 16, 76, 37, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(400, 'diocesecommunicationshub.messagemanagement.composemessages.approve', 'web', 16, 76, 37, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(401, 'diocesecommunicationshub.messagemanagement.composemessages.export', 'web', 16, 76, 37, 'export', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(402, 'diocesecommunicationshub.messagemanagement.messagetemplates.create', 'web', 16, 76, 38, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(403, 'diocesecommunicationshub.messagemanagement.messagetemplates.read', 'web', 16, 76, 38, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(404, 'diocesecommunicationshub.messagemanagement.messagetemplates.update', 'web', 16, 76, 38, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(405, 'diocesecommunicationshub.messagemanagement.messagetemplates.approve', 'web', 16, 76, 38, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(406, 'diocesecommunicationshub.messagemanagement.messagetemplates.export', 'web', 16, 76, 38, 'export', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(407, 'diocesecommunicationshub.messagemanagement.broadcastmessages.create', 'web', 16, 76, 39, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(408, 'diocesecommunicationshub.messagemanagement.broadcastmessages.read', 'web', 16, 76, 39, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(409, 'diocesecommunicationshub.messagemanagement.broadcastmessages.update', 'web', 16, 76, 39, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(410, 'diocesecommunicationshub.messagemanagement.broadcastmessages.approve', 'web', 16, 76, 39, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(411, 'diocesecommunicationshub.messagemanagement.broadcastmessages.export', 'web', 16, 76, 39, 'export', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(412, 'diocesecommunicationshub.communicationtracking.messagedelivery.create', 'web', 16, 77, 40, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(413, 'diocesecommunicationshub.communicationtracking.messagedelivery.read', 'web', 16, 77, 40, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(414, 'diocesecommunicationshub.communicationtracking.messagedelivery.update', 'web', 16, 77, 40, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(415, 'diocesecommunicationshub.communicationtracking.messagedelivery.approve', 'web', 16, 77, 40, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(416, 'diocesecommunicationshub.communicationtracking.messagedelivery.export', 'web', 16, 77, 40, 'export', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(417, 'diocesecommunicationshub.communicationtracking.communicationshistory.create', 'web', 16, 77, 41, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(418, 'diocesecommunicationshub.communicationtracking.communicationshistory.read', 'web', 16, 77, 41, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(419, 'diocesecommunicationshub.communicationtracking.communicationshistory.update', 'web', 16, 77, 41, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(420, 'diocesecommunicationshub.communicationtracking.communicationshistory.approve', 'web', 16, 77, 41, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(421, 'diocesecommunicationshub.communicationtracking.communicationshistory.export', 'web', 16, 77, 41, 'export', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(422, 'diocesecommunicationshub.communicationtracking.analytics.create', 'web', 16, 77, 42, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(423, 'diocesecommunicationshub.communicationtracking.analytics.read', 'web', 16, 77, 42, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(424, 'diocesecommunicationshub.communicationtracking.analytics.update', 'web', 16, 77, 42, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(425, 'diocesecommunicationshub.communicationtracking.analytics.approve', 'web', 16, 77, 42, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(426, 'diocesecommunicationshub.communicationtracking.analytics.export', 'web', 16, 77, 42, 'export', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(427, 'diocesecommunicationshub.hierarchicalmessaging.create', 'web', 16, 78, NULL, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(428, 'diocesecommunicationshub.hierarchicalmessaging.read', 'web', 16, 78, NULL, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(429, 'diocesecommunicationshub.hierarchicalmessaging.update', 'web', 16, 78, NULL, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(430, 'diocesecommunicationshub.hierarchicalmessaging.approve', 'web', 16, 78, NULL, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(431, 'diocesecommunicationshub.messagescheduling.create', 'web', 16, 79, NULL, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(432, 'diocesecommunicationshub.messagescheduling.read', 'web', 16, 79, NULL, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(433, 'diocesecommunicationshub.messagescheduling.update', 'web', 16, 79, NULL, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(434, 'diocesecommunicationshub.messagescheduling.approve', 'web', 16, 79, NULL, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(435, 'diocesecommunicationshub.inboxmanagement.create', 'web', 16, 80, NULL, 'create', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(436, 'diocesecommunicationshub.inboxmanagement.read', 'web', 16, 80, NULL, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(437, 'diocesecommunicationshub.inboxmanagement.update', 'web', 16, 80, NULL, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(438, 'diocesecommunicationshub.inboxmanagement.approve', 'web', 16, 80, NULL, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(439, 'diocesesettings.generalconfiguration.dioceseinformation.read', 'web', 17, 81, 43, 'read', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(440, 'diocesesettings.generalconfiguration.dioceseinformation.update', 'web', 17, 81, 43, 'update', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(441, 'diocesesettings.generalconfiguration.dioceseinformation.approve', 'web', 17, 81, 43, 'approve', 'diocese', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(442, 'diocesesettings.generalconfiguration.communicationsettings.read', 'web', 17, 81, 44, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(443, 'diocesesettings.generalconfiguration.communicationsettings.update', 'web', 17, 81, 44, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(444, 'diocesesettings.generalconfiguration.communicationsettings.approve', 'web', 17, 81, 44, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(445, 'diocesesettings.generalconfiguration.financialsettings.read', 'web', 17, 81, 45, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(446, 'diocesesettings.generalconfiguration.financialsettings.update', 'web', 17, 81, 45, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(447, 'diocesesettings.generalconfiguration.financialsettings.approve', 'web', 17, 81, 45, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(448, 'diocesesettings.systemadministration.usermanagement.read', 'web', 17, 82, 46, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(449, 'diocesesettings.systemadministration.usermanagement.update', 'web', 17, 82, 46, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(450, 'diocesesettings.systemadministration.usermanagement.approve', 'web', 17, 82, 46, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(451, 'diocesesettings.systemadministration.securitysettings.read', 'web', 17, 82, 47, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(452, 'diocesesettings.systemadministration.securitysettings.update', 'web', 17, 82, 47, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(453, 'diocesesettings.systemadministration.securitysettings.approve', 'web', 17, 82, 47, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(454, 'diocesesettings.systemadministration.systemmaintenance.read', 'web', 17, 82, 48, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(455, 'diocesesettings.systemadministration.systemmaintenance.update', 'web', 17, 82, 48, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(456, 'diocesesettings.systemadministration.systemmaintenance.approve', 'web', 17, 82, 48, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(457, 'diocesesettings.compliancesettings.read', 'web', 17, 83, NULL, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(458, 'diocesesettings.compliancesettings.update', 'web', 17, 83, NULL, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(459, 'diocesesettings.compliancesettings.approve', 'web', 17, 83, NULL, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(460, 'diocesesettings.notificationpreferences.read', 'web', 17, 84, NULL, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(461, 'diocesesettings.notificationpreferences.update', 'web', 17, 84, NULL, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(462, 'diocesesettings.notificationpreferences.approve', 'web', 17, 84, NULL, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(463, 'diocesesettings.helpandsupport.read', 'web', 17, 85, NULL, 'read', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(464, 'diocesesettings.helpandsupport.update', 'web', 17, 85, NULL, 'update', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(465, 'diocesesettings.helpandsupport.approve', 'web', 17, 85, NULL, 'approve', 'diocese', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(518, 'pastoraldevelopment.trainingprograms.create', 'web', 20, 94, NULL, 'create', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(519, 'pastoraldevelopment.trainingprograms.read', 'web', 20, 94, NULL, 'read', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(520, 'pastoraldevelopment.trainingprograms.update', 'web', 20, 94, NULL, 'update', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(521, 'pastoraldevelopment.trainingprograms.approve', 'web', 20, 94, NULL, 'approve', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(522, 'pastoraldevelopment.trainingprograms.export', 'web', 20, 94, NULL, 'export', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(523, 'pastoraldevelopment.mentorshipcoordination.create', 'web', 20, 95, NULL, 'create', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(524, 'pastoraldevelopment.mentorshipcoordination.read', 'web', 20, 95, NULL, 'read', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(525, 'pastoraldevelopment.mentorshipcoordination.update', 'web', 20, 95, NULL, 'update', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(526, 'pastoraldevelopment.mentorshipcoordination.approve', 'web', 20, 95, NULL, 'approve', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(527, 'pastoraldevelopment.mentorshipcoordination.export', 'web', 20, 95, NULL, 'export', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(528, 'pastoraldevelopment.performanceevaluation.create', 'web', 20, 96, NULL, 'create', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(529, 'pastoraldevelopment.performanceevaluation.read', 'web', 20, 96, NULL, 'read', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(530, 'pastoraldevelopment.performanceevaluation.update', 'web', 20, 96, NULL, 'update', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(531, 'pastoraldevelopment.performanceevaluation.approve', 'web', 20, 96, NULL, 'approve', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(532, 'pastoraldevelopment.performanceevaluation.export', 'web', 20, 96, NULL, 'export', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(533, 'pastoraldevelopment.continuingeducation.create', 'web', 20, 97, NULL, 'create', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(534, 'pastoraldevelopment.continuingeducation.read', 'web', 20, 97, NULL, 'read', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(535, 'pastoraldevelopment.continuingeducation.update', 'web', 20, 97, NULL, 'update', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(536, 'pastoraldevelopment.continuingeducation.approve', 'web', 20, 97, NULL, 'approve', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(537, 'pastoraldevelopment.continuingeducation.export', 'web', 20, 97, NULL, 'export', 'region', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(538, 'pastoraldevelopment.pastoraltransfers.create', 'web', 20, 98, NULL, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(539, 'pastoraldevelopment.pastoraltransfers.read', 'web', 20, 98, NULL, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(540, 'pastoraldevelopment.pastoraltransfers.update', 'web', 20, 98, NULL, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(541, 'pastoraldevelopment.pastoraltransfers.approve', 'web', 20, 98, NULL, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(542, 'pastoraldevelopment.pastoraltransfers.export', 'web', 20, 98, NULL, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(543, 'resourcemanagement.materialdistribution.literaturedistribution.create', 'web', 21, 99, 55, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(544, 'resourcemanagement.materialdistribution.literaturedistribution.read', 'web', 21, 99, 55, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(545, 'resourcemanagement.materialdistribution.literaturedistribution.update', 'web', 21, 99, 55, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(546, 'resourcemanagement.materialdistribution.literaturedistribution.approve', 'web', 21, 99, 55, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(547, 'resourcemanagement.materialdistribution.literaturedistribution.export', 'web', 21, 99, 55, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(548, 'resourcemanagement.materialdistribution.equipmentallocation.create', 'web', 21, 99, 56, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(549, 'resourcemanagement.materialdistribution.equipmentallocation.read', 'web', 21, 99, 56, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(550, 'resourcemanagement.materialdistribution.equipmentallocation.update', 'web', 21, 99, 56, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(551, 'resourcemanagement.materialdistribution.equipmentallocation.approve', 'web', 21, 99, 56, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(552, 'resourcemanagement.materialdistribution.equipmentallocation.export', 'web', 21, 99, 56, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(553, 'resourcemanagement.materialdistribution.supplymanagement.create', 'web', 21, 99, 57, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(554, 'resourcemanagement.materialdistribution.supplymanagement.read', 'web', 21, 99, 57, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(555, 'resourcemanagement.materialdistribution.supplymanagement.update', 'web', 21, 99, 57, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(556, 'resourcemanagement.materialdistribution.supplymanagement.approve', 'web', 21, 99, 57, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(557, 'resourcemanagement.materialdistribution.supplymanagement.export', 'web', 21, 99, 57, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(558, 'resourcemanagement.financialresources.churchgrants.create', 'web', 21, 100, 58, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(559, 'resourcemanagement.financialresources.churchgrants.read', 'web', 21, 100, 58, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(560, 'resourcemanagement.financialresources.churchgrants.update', 'web', 21, 100, 58, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(561, 'resourcemanagement.financialresources.churchgrants.approve', 'web', 21, 100, 58, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(562, 'resourcemanagement.financialresources.churchgrants.export', 'web', 21, 100, 58, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(563, 'resourcemanagement.financialresources.emergencyfunds.create', 'web', 21, 100, 59, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(564, 'resourcemanagement.financialresources.emergencyfunds.read', 'web', 21, 100, 59, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(565, 'resourcemanagement.financialresources.emergencyfunds.update', 'web', 21, 100, 59, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(566, 'resourcemanagement.financialresources.emergencyfunds.approve', 'web', 21, 100, 59, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(567, 'resourcemanagement.financialresources.emergencyfunds.export', 'web', 21, 100, 59, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(568, 'resourcemanagement.financialresources.developmentfunds.create', 'web', 21, 100, 60, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(569, 'resourcemanagement.financialresources.developmentfunds.read', 'web', 21, 100, 60, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(570, 'resourcemanagement.financialresources.developmentfunds.update', 'web', 21, 100, 60, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(571, 'resourcemanagement.financialresources.developmentfunds.approve', 'web', 21, 100, 60, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(572, 'resourcemanagement.financialresources.developmentfunds.export', 'web', 21, 100, 60, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(573, 'regionalprograms.regionalconferences.create', 'web', 22, 101, NULL, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(574, 'regionalprograms.regionalconferences.read', 'web', 22, 101, NULL, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(575, 'regionalprograms.regionalconferences.update', 'web', 22, 101, NULL, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(576, 'regionalprograms.regionalconferences.approve', 'web', 22, 101, NULL, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(577, 'regionalprograms.regionalconferences.export', 'web', 22, 101, NULL, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(578, 'regionalprograms.youthrallies.create', 'web', 22, 102, NULL, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(579, 'regionalprograms.youthrallies.read', 'web', 22, 102, NULL, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(580, 'regionalprograms.youthrallies.update', 'web', 22, 102, NULL, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(581, 'regionalprograms.youthrallies.approve', 'web', 22, 102, NULL, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(582, 'regionalprograms.youthrallies.export', 'web', 22, 102, NULL, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(583, 'regionalprograms.womensconventions.create', 'web', 22, 103, NULL, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(584, 'regionalprograms.womensconventions.read', 'web', 22, 103, NULL, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(585, 'regionalprograms.womensconventions.update', 'web', 22, 103, NULL, 'update', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(586, 'regionalprograms.womensconventions.approve', 'web', 22, 103, NULL, 'approve', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(587, 'regionalprograms.womensconventions.export', 'web', 22, 103, NULL, 'export', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(588, 'regionalprograms.mensretreats.create', 'web', 22, 104, NULL, 'create', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(589, 'regionalprograms.mensretreats.read', 'web', 22, 104, NULL, 'read', 'region', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(590, 'regionalprograms.mensretreats.update', 'web', 22, 104, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(591, 'regionalprograms.mensretreats.approve', 'web', 22, 104, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(592, 'regionalprograms.mensretreats.export', 'web', 22, 104, NULL, 'export', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(593, 'regionalprograms.evangelismcampaigns.create', 'web', 22, 105, NULL, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(594, 'regionalprograms.evangelismcampaigns.read', 'web', 22, 105, NULL, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(595, 'regionalprograms.evangelismcampaigns.update', 'web', 22, 105, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(596, 'regionalprograms.evangelismcampaigns.approve', 'web', 22, 105, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(597, 'regionalprograms.evangelismcampaigns.export', 'web', 22, 105, NULL, 'export', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(598, 'regionalprograms.leadershipseminars.create', 'web', 22, 106, NULL, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(599, 'regionalprograms.leadershipseminars.read', 'web', 22, 106, NULL, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(600, 'regionalprograms.leadershipseminars.update', 'web', 22, 106, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(601, 'regionalprograms.leadershipseminars.approve', 'web', 22, 106, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(602, 'regionalprograms.leadershipseminars.export', 'web', 22, 106, NULL, 'export', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(603, 'conflictresolution.churchdisputes.create', 'web', 23, 107, NULL, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(604, 'conflictresolution.churchdisputes.read', 'web', 23, 107, NULL, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(605, 'conflictresolution.churchdisputes.update', 'web', 23, 107, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(606, 'conflictresolution.churchdisputes.approve', 'web', 23, 107, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(607, 'conflictresolution.leadershipconflicts.create', 'web', 23, 108, NULL, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(608, 'conflictresolution.leadershipconflicts.read', 'web', 23, 108, NULL, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(609, 'conflictresolution.leadershipconflicts.update', 'web', 23, 108, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(610, 'conflictresolution.leadershipconflicts.approve', 'web', 23, 108, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(611, 'conflictresolution.membergrievances.create', 'web', 23, 109, NULL, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(612, 'conflictresolution.membergrievances.read', 'web', 23, 109, NULL, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(613, 'conflictresolution.membergrievances.update', 'web', 23, 109, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(614, 'conflictresolution.membergrievances.approve', 'web', 23, 109, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(615, 'conflictresolution.disciplinaryactions.create', 'web', 23, 110, NULL, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(616, 'conflictresolution.disciplinaryactions.read', 'web', 23, 110, NULL, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(617, 'conflictresolution.disciplinaryactions.update', 'web', 23, 110, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(618, 'conflictresolution.disciplinaryactions.approve', 'web', 23, 110, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(619, 'conflictresolution.mediationsessions.create', 'web', 23, 111, NULL, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(620, 'conflictresolution.mediationsessions.read', 'web', 23, 111, NULL, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(621, 'conflictresolution.mediationsessions.update', 'web', 23, 111, NULL, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(622, 'conflictresolution.mediationsessions.approve', 'web', 23, 111, NULL, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(623, 'regionalfinances.churchcontributions.monthlyassessments.create', 'web', 24, 112, 61, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(624, 'regionalfinances.churchcontributions.monthlyassessments.read', 'web', 24, 112, 61, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(625, 'regionalfinances.churchcontributions.monthlyassessments.update', 'web', 24, 112, 61, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(626, 'regionalfinances.churchcontributions.monthlyassessments.approve', 'web', 24, 112, 61, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(627, 'regionalfinances.churchcontributions.monthlyassessments.export', 'web', 24, 112, 61, 'export', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(628, 'regionalfinances.churchcontributions.specialofferings.create', 'web', 24, 112, 62, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(629, 'regionalfinances.churchcontributions.specialofferings.read', 'web', 24, 112, 62, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(630, 'regionalfinances.churchcontributions.specialofferings.update', 'web', 24, 112, 62, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(631, 'regionalfinances.churchcontributions.specialofferings.approve', 'web', 24, 112, 62, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(632, 'regionalfinances.churchcontributions.specialofferings.export', 'web', 24, 112, 62, 'export', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(633, 'regionalfinances.churchcontributions.projectcontributions.create', 'web', 24, 112, 63, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(634, 'regionalfinances.churchcontributions.projectcontributions.read', 'web', 24, 112, 63, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(635, 'regionalfinances.churchcontributions.projectcontributions.update', 'web', 24, 112, 63, 'update', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(636, 'regionalfinances.churchcontributions.projectcontributions.approve', 'web', 24, 112, 63, 'approve', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(637, 'regionalfinances.churchcontributions.projectcontributions.export', 'web', 24, 112, 63, 'export', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(638, 'regionalfinances.regionalexpenses.administrativecosts.create', 'web', 24, 113, 64, 'create', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(639, 'regionalfinances.regionalexpenses.administrativecosts.read', 'web', 24, 113, 64, 'read', 'region', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(640, 'regionalfinances.regionalexpenses.administrativecosts.update', 'web', 24, 113, 64, 'update', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(641, 'regionalfinances.regionalexpenses.administrativecosts.approve', 'web', 24, 113, 64, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(642, 'regionalfinances.regionalexpenses.administrativecosts.export', 'web', 24, 113, 64, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(643, 'regionalfinances.regionalexpenses.programexpenses.create', 'web', 24, 113, 65, 'create', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(644, 'regionalfinances.regionalexpenses.programexpenses.read', 'web', 24, 113, 65, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(645, 'regionalfinances.regionalexpenses.programexpenses.update', 'web', 24, 113, 65, 'update', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(646, 'regionalfinances.regionalexpenses.programexpenses.approve', 'web', 24, 113, 65, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(647, 'regionalfinances.regionalexpenses.programexpenses.export', 'web', 24, 113, 65, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(648, 'regionalfinances.regionalexpenses.infrastructurecosts.create', 'web', 24, 113, 66, 'create', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(649, 'regionalfinances.regionalexpenses.infrastructurecosts.read', 'web', 24, 113, 66, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(650, 'regionalfinances.regionalexpenses.infrastructurecosts.update', 'web', 24, 113, 66, 'update', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(651, 'regionalfinances.regionalexpenses.infrastructurecosts.approve', 'web', 24, 113, 66, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(652, 'regionalfinances.regionalexpenses.infrastructurecosts.export', 'web', 24, 113, 66, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(653, 'regionalfinances.regionalfinancialreports.read', 'web', 24, 114, NULL, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(654, 'regionalfinances.regionalfinancialreports.export', 'web', 24, 114, NULL, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(655, 'regionalfinances.regionalfinancialreports.approve', 'web', 24, 114, NULL, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(656, 'regionalreporting.churchstatistics.read', 'web', 25, 115, NULL, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(657, 'regionalreporting.churchstatistics.export', 'web', 25, 115, NULL, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(658, 'regionalreporting.churchstatistics.approve', 'web', 25, 115, NULL, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(659, 'regionalreporting.regionalperformance.read', 'web', 25, 116, NULL, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(660, 'regionalreporting.regionalperformance.export', 'web', 25, 116, NULL, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(661, 'regionalreporting.regionalperformance.approve', 'web', 25, 116, NULL, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(662, 'regionalreporting.diocesesubmissions.read', 'web', 25, 117, NULL, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(663, 'regionalreporting.diocesesubmissions.export', 'web', 25, 117, NULL, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(664, 'regionalreporting.diocesesubmissions.approve', 'web', 25, 117, NULL, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(665, 'regionalreporting.annualreports.read', 'web', 25, 118, NULL, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(666, 'regionalreporting.annualreports.export', 'web', 25, 118, NULL, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(667, 'regionalreporting.annualreports.approve', 'web', 25, 118, NULL, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(668, 'regionalreporting.dashboardanalytics.read', 'web', 25, 119, NULL, 'read', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(669, 'regionalreporting.dashboardanalytics.export', 'web', 25, 119, NULL, 'export', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(670, 'regionalreporting.dashboardanalytics.approve', 'web', 25, 119, NULL, 'approve', 'region', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(671, 'membermanagement.memberregistration.create', 'web', 26, 120, NULL, 'create', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(672, 'membermanagement.memberregistration.read', 'web', 26, 120, NULL, 'read', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(673, 'membermanagement.memberregistration.update', 'web', 26, 120, NULL, 'update', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(674, 'membermanagement.memberregistration.delete', 'web', 26, 120, NULL, 'delete', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(675, 'membermanagement.memberregistration.export', 'web', 26, 120, NULL, 'export', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(676, 'membermanagement.memberdirectory.create', 'web', 26, 121, NULL, 'create', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(677, 'membermanagement.memberdirectory.read', 'web', 26, 121, NULL, 'read', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(678, 'membermanagement.memberdirectory.update', 'web', 26, 121, NULL, 'update', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(679, 'membermanagement.memberdirectory.delete', 'web', 26, 121, NULL, 'delete', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(680, 'membermanagement.memberdirectory.export', 'web', 26, 121, NULL, 'export', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(681, 'membermanagement.memberprofiles.create', 'web', 26, 122, NULL, 'create', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(682, 'membermanagement.memberprofiles.read', 'web', 26, 122, NULL, 'read', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(683, 'membermanagement.memberprofiles.update', 'web', 26, 122, NULL, 'update', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(684, 'membermanagement.memberprofiles.delete', 'web', 26, 122, NULL, 'delete', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(685, 'membermanagement.memberprofiles.export', 'web', 26, 122, NULL, 'export', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(686, 'membermanagement.membertransfer.create', 'web', 26, 123, NULL, 'create', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(687, 'membermanagement.membertransfer.read', 'web', 26, 123, NULL, 'read', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(688, 'membermanagement.membertransfer.update', 'web', 26, 123, NULL, 'update', 'church', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(689, 'membermanagement.membertransfer.delete', 'web', 26, 123, NULL, 'delete', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(690, 'membermanagement.membertransfer.export', 'web', 26, 123, NULL, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(691, 'membermanagement.memberreports.create', 'web', 26, 124, NULL, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(692, 'membermanagement.memberreports.read', 'web', 26, 124, NULL, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(693, 'membermanagement.memberreports.update', 'web', 26, 124, NULL, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(694, 'membermanagement.memberreports.delete', 'web', 26, 124, NULL, 'delete', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(695, 'membermanagement.memberreports.export', 'web', 26, 124, NULL, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(696, 'churchdemographicsgrowth.demographicstracking.sundayschoolenrollment.create', 'web', 27, 125, 67, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(697, 'churchdemographicsgrowth.demographicstracking.sundayschoolenrollment.read', 'web', 27, 125, 67, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(698, 'churchdemographicsgrowth.demographicstracking.sundayschoolenrollment.update', 'web', 27, 125, 67, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(699, 'churchdemographicsgrowth.demographicstracking.sundayschoolenrollment.export', 'web', 27, 125, 67, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(700, 'churchdemographicsgrowth.demographicstracking.youthministrytracking.create', 'web', 27, 125, 68, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(701, 'churchdemographicsgrowth.demographicstracking.youthministrytracking.read', 'web', 27, 125, 68, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(702, 'churchdemographicsgrowth.demographicstracking.youthministrytracking.update', 'web', 27, 125, 68, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(703, 'churchdemographicsgrowth.demographicstracking.youthministrytracking.export', 'web', 27, 125, 68, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(704, 'churchdemographicsgrowth.demographicstracking.mensfellowship.create', 'web', 27, 125, 69, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(705, 'churchdemographicsgrowth.demographicstracking.mensfellowship.read', 'web', 27, 125, 69, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(706, 'churchdemographicsgrowth.demographicstracking.mensfellowship.update', 'web', 27, 125, 69, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(707, 'churchdemographicsgrowth.demographicstracking.mensfellowship.export', 'web', 27, 125, 69, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(708, 'churchdemographicsgrowth.demographicstracking.womensministry.create', 'web', 27, 125, 70, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(709, 'churchdemographicsgrowth.demographicstracking.womensministry.read', 'web', 27, 125, 70, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(710, 'churchdemographicsgrowth.demographicstracking.womensministry.update', 'web', 27, 125, 70, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(711, 'churchdemographicsgrowth.demographicstracking.womensministry.export', 'web', 27, 125, 70, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(712, 'churchdemographicsgrowth.demographicstracking.agegroupdistribution.create', 'web', 27, 125, 71, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(713, 'churchdemographicsgrowth.demographicstracking.agegroupdistribution.read', 'web', 27, 125, 71, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(714, 'churchdemographicsgrowth.demographicstracking.agegroupdistribution.update', 'web', 27, 125, 71, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(715, 'churchdemographicsgrowth.demographicstracking.agegroupdistribution.export', 'web', 27, 125, 71, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(716, 'churchdemographicsgrowth.spiritualactivities.baptismrecords.create', 'web', 27, 126, 72, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(717, 'churchdemographicsgrowth.spiritualactivities.baptismrecords.read', 'web', 27, 126, 72, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(718, 'churchdemographicsgrowth.spiritualactivities.baptismrecords.update', 'web', 27, 126, 72, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(719, 'churchdemographicsgrowth.spiritualactivities.baptismrecords.export', 'web', 27, 126, 72, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(720, 'churchdemographicsgrowth.spiritualactivities.communionparticipation.create', 'web', 27, 126, 73, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(721, 'churchdemographicsgrowth.spiritualactivities.communionparticipation.read', 'web', 27, 126, 73, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(722, 'churchdemographicsgrowth.spiritualactivities.communionparticipation.update', 'web', 27, 126, 73, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(723, 'churchdemographicsgrowth.spiritualactivities.communionparticipation.export', 'web', 27, 126, 73, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(724, 'churchdemographicsgrowth.spiritualactivities.newconvertstracking.create', 'web', 27, 126, 74, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(725, 'churchdemographicsgrowth.spiritualactivities.newconvertstracking.read', 'web', 27, 126, 74, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(726, 'churchdemographicsgrowth.spiritualactivities.newconvertstracking.update', 'web', 27, 126, 74, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(727, 'churchdemographicsgrowth.spiritualactivities.newconvertstracking.export', 'web', 27, 126, 74, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(728, 'churchdemographicsgrowth.spiritualactivities.memberdepartures.create', 'web', 27, 126, 75, 'create', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(729, 'churchdemographicsgrowth.spiritualactivities.memberdepartures.read', 'web', 27, 126, 75, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(730, 'churchdemographicsgrowth.spiritualactivities.memberdepartures.update', 'web', 27, 126, 75, 'update', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(731, 'churchdemographicsgrowth.spiritualactivities.memberdepartures.export', 'web', 27, 126, 75, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(732, 'churchdemographicsgrowth.growthanalytics.read', 'web', 27, 127, NULL, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(733, 'churchdemographicsgrowth.growthanalytics.export', 'web', 27, 127, NULL, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(734, 'churchdemographicsgrowth.monthlystatistics.read', 'web', 27, 128, NULL, 'read', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(735, 'churchdemographicsgrowth.monthlystatistics.export', 'web', 27, 128, NULL, 'export', 'church', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(736, 'attendancemanagement.serviceattendance.create', 'web', 28, 129, NULL, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(737, 'attendancemanagement.serviceattendance.read', 'web', 28, 129, NULL, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(738, 'attendancemanagement.serviceattendance.update', 'web', 28, 129, NULL, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(739, 'attendancemanagement.serviceattendance.export', 'web', 28, 129, NULL, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(740, 'attendancemanagement.ministryattendance.create', 'web', 28, 130, NULL, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(741, 'attendancemanagement.ministryattendance.read', 'web', 28, 130, NULL, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(742, 'attendancemanagement.ministryattendance.update', 'web', 28, 130, NULL, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(743, 'attendancemanagement.ministryattendance.export', 'web', 28, 130, NULL, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(744, 'attendancemanagement.specialeventsattendance.create', 'web', 28, 131, NULL, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(745, 'attendancemanagement.specialeventsattendance.read', 'web', 28, 131, NULL, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(746, 'attendancemanagement.specialeventsattendance.update', 'web', 28, 131, NULL, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(747, 'attendancemanagement.specialeventsattendance.export', 'web', 28, 131, NULL, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(748, 'attendancemanagement.attendancereports.create', 'web', 28, 132, NULL, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(749, 'attendancemanagement.attendancereports.read', 'web', 28, 132, NULL, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(750, 'attendancemanagement.attendancereports.update', 'web', 28, 132, NULL, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(751, 'attendancemanagement.attendancereports.export', 'web', 28, 132, NULL, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03');
INSERT INTO `permissions` (`id`, `name`, `guard_name`, `module_id`, `submodule_id`, `sub_submodule_id`, `action`, `territory_scope`, `created_at`, `updated_at`) VALUES
(752, 'financialmanagement.incomemanagement.tithecollection.create', 'web', 29, 133, 76, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(753, 'financialmanagement.incomemanagement.tithecollection.read', 'web', 29, 133, 76, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(754, 'financialmanagement.incomemanagement.tithecollection.update', 'web', 29, 133, 76, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(755, 'financialmanagement.incomemanagement.tithecollection.delete', 'web', 29, 133, 76, 'delete', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(756, 'financialmanagement.incomemanagement.tithecollection.approve', 'web', 29, 133, 76, 'approve', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(757, 'financialmanagement.incomemanagement.tithecollection.export', 'web', 29, 133, 76, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(758, 'financialmanagement.incomemanagement.offerings.create', 'web', 29, 133, 77, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(759, 'financialmanagement.incomemanagement.offerings.read', 'web', 29, 133, 77, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(760, 'financialmanagement.incomemanagement.offerings.update', 'web', 29, 133, 77, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(761, 'financialmanagement.incomemanagement.offerings.delete', 'web', 29, 133, 77, 'delete', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(762, 'financialmanagement.incomemanagement.offerings.approve', 'web', 29, 133, 77, 'approve', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(763, 'financialmanagement.incomemanagement.offerings.export', 'web', 29, 133, 77, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(764, 'financialmanagement.incomemanagement.specialcollections.create', 'web', 29, 133, 78, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(765, 'financialmanagement.incomemanagement.specialcollections.read', 'web', 29, 133, 78, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(766, 'financialmanagement.incomemanagement.specialcollections.update', 'web', 29, 133, 78, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(767, 'financialmanagement.incomemanagement.specialcollections.delete', 'web', 29, 133, 78, 'delete', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(768, 'financialmanagement.incomemanagement.specialcollections.approve', 'web', 29, 133, 78, 'approve', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(769, 'financialmanagement.incomemanagement.specialcollections.export', 'web', 29, 133, 78, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(770, 'financialmanagement.incomemanagement.otherincome.create', 'web', 29, 133, 79, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(771, 'financialmanagement.incomemanagement.otherincome.read', 'web', 29, 133, 79, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(772, 'financialmanagement.incomemanagement.otherincome.update', 'web', 29, 133, 79, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(773, 'financialmanagement.incomemanagement.otherincome.delete', 'web', 29, 133, 79, 'delete', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(774, 'financialmanagement.incomemanagement.otherincome.approve', 'web', 29, 133, 79, 'approve', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(775, 'financialmanagement.incomemanagement.otherincome.export', 'web', 29, 133, 79, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(776, 'financialmanagement.expensemanagement.utilitybills.create', 'web', 29, 134, 80, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(777, 'financialmanagement.expensemanagement.utilitybills.read', 'web', 29, 134, 80, 'read', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(778, 'financialmanagement.expensemanagement.utilitybills.update', 'web', 29, 134, 80, 'update', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(779, 'financialmanagement.expensemanagement.utilitybills.delete', 'web', 29, 134, 80, 'delete', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(780, 'financialmanagement.expensemanagement.utilitybills.approve', 'web', 29, 134, 80, 'approve', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(781, 'financialmanagement.expensemanagement.utilitybills.export', 'web', 29, 134, 80, 'export', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(782, 'financialmanagement.expensemanagement.ministryexpenses.create', 'web', 29, 134, 81, 'create', 'church', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(783, 'financialmanagement.expensemanagement.ministryexpenses.read', 'web', 29, 134, 81, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(784, 'financialmanagement.expensemanagement.ministryexpenses.update', 'web', 29, 134, 81, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(785, 'financialmanagement.expensemanagement.ministryexpenses.delete', 'web', 29, 134, 81, 'delete', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(786, 'financialmanagement.expensemanagement.ministryexpenses.approve', 'web', 29, 134, 81, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(787, 'financialmanagement.expensemanagement.ministryexpenses.export', 'web', 29, 134, 81, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(788, 'financialmanagement.expensemanagement.maintenancecosts.create', 'web', 29, 134, 82, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(789, 'financialmanagement.expensemanagement.maintenancecosts.read', 'web', 29, 134, 82, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(790, 'financialmanagement.expensemanagement.maintenancecosts.update', 'web', 29, 134, 82, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(791, 'financialmanagement.expensemanagement.maintenancecosts.delete', 'web', 29, 134, 82, 'delete', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(792, 'financialmanagement.expensemanagement.maintenancecosts.approve', 'web', 29, 134, 82, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(793, 'financialmanagement.expensemanagement.maintenancecosts.export', 'web', 29, 134, 82, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(794, 'financialmanagement.expensemanagement.pastoralsupport.create', 'web', 29, 134, 83, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(795, 'financialmanagement.expensemanagement.pastoralsupport.read', 'web', 29, 134, 83, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(796, 'financialmanagement.expensemanagement.pastoralsupport.update', 'web', 29, 134, 83, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(797, 'financialmanagement.expensemanagement.pastoralsupport.delete', 'web', 29, 134, 83, 'delete', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(798, 'financialmanagement.expensemanagement.pastoralsupport.approve', 'web', 29, 134, 83, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(799, 'financialmanagement.expensemanagement.pastoralsupport.export', 'web', 29, 134, 83, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(800, 'financialmanagement.budgetmanagement.budgetplanning.create', 'web', 29, 135, 84, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(801, 'financialmanagement.budgetmanagement.budgetplanning.read', 'web', 29, 135, 84, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(802, 'financialmanagement.budgetmanagement.budgetplanning.update', 'web', 29, 135, 84, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(803, 'financialmanagement.budgetmanagement.budgetplanning.delete', 'web', 29, 135, 84, 'delete', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(804, 'financialmanagement.budgetmanagement.budgetplanning.approve', 'web', 29, 135, 84, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(805, 'financialmanagement.budgetmanagement.budgetplanning.export', 'web', 29, 135, 84, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(806, 'financialmanagement.budgetmanagement.budgettracking.create', 'web', 29, 135, 85, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(807, 'financialmanagement.budgetmanagement.budgettracking.read', 'web', 29, 135, 85, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(808, 'financialmanagement.budgetmanagement.budgettracking.update', 'web', 29, 135, 85, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(809, 'financialmanagement.budgetmanagement.budgettracking.delete', 'web', 29, 135, 85, 'delete', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(810, 'financialmanagement.budgetmanagement.budgettracking.approve', 'web', 29, 135, 85, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(811, 'financialmanagement.budgetmanagement.budgettracking.export', 'web', 29, 135, 85, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(812, 'financialmanagement.budgetmanagement.budgetreports.create', 'web', 29, 135, 86, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(813, 'financialmanagement.budgetmanagement.budgetreports.read', 'web', 29, 135, 86, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(814, 'financialmanagement.budgetmanagement.budgetreports.update', 'web', 29, 135, 86, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(815, 'financialmanagement.budgetmanagement.budgetreports.delete', 'web', 29, 135, 86, 'delete', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(816, 'financialmanagement.budgetmanagement.budgetreports.approve', 'web', 29, 135, 86, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(817, 'financialmanagement.budgetmanagement.budgetreports.export', 'web', 29, 135, 86, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(818, 'financialmanagement.financialreports.read', 'web', 29, 136, NULL, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(819, 'financialmanagement.financialreports.export', 'web', 29, 136, NULL, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(820, 'financialmanagement.financialreports.approve', 'web', 29, 136, NULL, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(821, 'diocesancontributions.tithecalculation.monthlyincomesummary.create', 'web', 30, 137, 87, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(822, 'diocesancontributions.tithecalculation.monthlyincomesummary.read', 'web', 30, 137, 87, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(823, 'diocesancontributions.tithecalculation.monthlyincomesummary.update', 'web', 30, 137, 87, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(824, 'diocesancontributions.tithecalculation.monthlyincomesummary.approve', 'web', 30, 137, 87, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(825, 'diocesancontributions.tithecalculation.monthlyincomesummary.export', 'web', 30, 137, 87, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(826, 'diocesancontributions.tithecalculation.tithepercentagesetup.create', 'web', 30, 137, 88, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(827, 'diocesancontributions.tithecalculation.tithepercentagesetup.read', 'web', 30, 137, 88, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(828, 'diocesancontributions.tithecalculation.tithepercentagesetup.update', 'web', 30, 137, 88, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(829, 'diocesancontributions.tithecalculation.tithepercentagesetup.approve', 'web', 30, 137, 88, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(830, 'diocesancontributions.tithecalculation.tithepercentagesetup.export', 'web', 30, 137, 88, 'export', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(831, 'diocesancontributions.tithecalculation.autocalculation.create', 'web', 30, 137, 89, 'create', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(832, 'diocesancontributions.tithecalculation.autocalculation.read', 'web', 30, 137, 89, 'read', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(833, 'diocesancontributions.tithecalculation.autocalculation.update', 'web', 30, 137, 89, 'update', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(834, 'diocesancontributions.tithecalculation.autocalculation.approve', 'web', 30, 137, 89, 'approve', 'church', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(835, 'diocesancontributions.tithecalculation.autocalculation.export', 'web', 30, 137, 89, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(836, 'diocesancontributions.titheremittance.paymentrecording.create', 'web', 30, 138, 90, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(837, 'diocesancontributions.titheremittance.paymentrecording.read', 'web', 30, 138, 90, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(838, 'diocesancontributions.titheremittance.paymentrecording.update', 'web', 30, 138, 90, 'update', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(839, 'diocesancontributions.titheremittance.paymentrecording.approve', 'web', 30, 138, 90, 'approve', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(840, 'diocesancontributions.titheremittance.paymentrecording.export', 'web', 30, 138, 90, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(841, 'diocesancontributions.titheremittance.paymenthistory.create', 'web', 30, 138, 91, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(842, 'diocesancontributions.titheremittance.paymenthistory.read', 'web', 30, 138, 91, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(843, 'diocesancontributions.titheremittance.paymenthistory.update', 'web', 30, 138, 91, 'update', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(844, 'diocesancontributions.titheremittance.paymenthistory.approve', 'web', 30, 138, 91, 'approve', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(845, 'diocesancontributions.titheremittance.paymenthistory.export', 'web', 30, 138, 91, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(846, 'diocesancontributions.titheremittance.paymentreceipts.create', 'web', 30, 138, 92, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(847, 'diocesancontributions.titheremittance.paymentreceipts.read', 'web', 30, 138, 92, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(848, 'diocesancontributions.titheremittance.paymentreceipts.update', 'web', 30, 138, 92, 'update', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(849, 'diocesancontributions.titheremittance.paymentreceipts.approve', 'web', 30, 138, 92, 'approve', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(850, 'diocesancontributions.titheremittance.paymentreceipts.export', 'web', 30, 138, 92, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(851, 'diocesancontributions.compliancestatus.read', 'web', 30, 139, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(852, 'diocesancontributions.compliancestatus.export', 'web', 30, 139, NULL, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(853, 'diocesancontributions.compliancestatus.approve', 'web', 30, 139, NULL, 'approve', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(854, 'diocesancontributions.latepaymentalerts.read', 'web', 30, 140, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(855, 'diocesancontributions.latepaymentalerts.export', 'web', 30, 140, NULL, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(856, 'diocesancontributions.latepaymentalerts.approve', 'web', 30, 140, NULL, 'approve', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(857, 'diocesancontributions.tithereports.read', 'web', 30, 141, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(858, 'diocesancontributions.tithereports.export', 'web', 30, 141, NULL, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(859, 'diocesancontributions.tithereports.approve', 'web', 30, 141, NULL, 'approve', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(860, 'ministrycoordination.youthministry.create', 'web', 31, 142, NULL, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(861, 'ministrycoordination.youthministry.read', 'web', 31, 142, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(862, 'ministrycoordination.youthministry.update', 'web', 31, 142, NULL, 'update', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(863, 'ministrycoordination.youthministry.delete', 'web', 31, 142, NULL, 'delete', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(864, 'ministrycoordination.youthministry.export', 'web', 31, 142, NULL, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(865, 'ministrycoordination.womensministry.create', 'web', 31, 143, NULL, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(866, 'ministrycoordination.womensministry.read', 'web', 31, 143, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(867, 'ministrycoordination.womensministry.update', 'web', 31, 143, NULL, 'update', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(868, 'ministrycoordination.womensministry.delete', 'web', 31, 143, NULL, 'delete', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(869, 'ministrycoordination.womensministry.export', 'web', 31, 143, NULL, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(870, 'ministrycoordination.mensministry.create', 'web', 31, 144, NULL, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(871, 'ministrycoordination.mensministry.read', 'web', 31, 144, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(872, 'ministrycoordination.mensministry.update', 'web', 31, 144, NULL, 'update', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(873, 'ministrycoordination.mensministry.delete', 'web', 31, 144, NULL, 'delete', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(874, 'ministrycoordination.mensministry.export', 'web', 31, 144, NULL, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(875, 'ministrycoordination.childrensministry.create', 'web', 31, 145, NULL, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(876, 'ministrycoordination.childrensministry.read', 'web', 31, 145, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(877, 'ministrycoordination.childrensministry.update', 'web', 31, 145, NULL, 'update', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(878, 'ministrycoordination.childrensministry.delete', 'web', 31, 145, NULL, 'delete', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(879, 'ministrycoordination.childrensministry.export', 'web', 31, 145, NULL, 'export', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(880, 'ministrycoordination.musicministry.create', 'web', 31, 146, NULL, 'create', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(881, 'ministrycoordination.musicministry.read', 'web', 31, 146, NULL, 'read', 'church', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(882, 'ministrycoordination.musicministry.update', 'web', 31, 146, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(883, 'ministrycoordination.musicministry.delete', 'web', 31, 146, NULL, 'delete', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(884, 'ministrycoordination.musicministry.export', 'web', 31, 146, NULL, 'export', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(885, 'ministrycoordination.prayergroups.create', 'web', 31, 147, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(886, 'ministrycoordination.prayergroups.read', 'web', 31, 147, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(887, 'ministrycoordination.prayergroups.update', 'web', 31, 147, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(888, 'ministrycoordination.prayergroups.delete', 'web', 31, 147, NULL, 'delete', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(889, 'ministrycoordination.prayergroups.export', 'web', 31, 147, NULL, 'export', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(890, 'ministrycoordination.ministryreports.create', 'web', 31, 148, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(891, 'ministrycoordination.ministryreports.read', 'web', 31, 148, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(892, 'ministrycoordination.ministryreports.update', 'web', 31, 148, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(893, 'ministrycoordination.ministryreports.delete', 'web', 31, 148, NULL, 'delete', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(894, 'ministrycoordination.ministryreports.export', 'web', 31, 148, NULL, 'export', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(895, 'servicemanagement.worshipplanning.create', 'web', 32, 149, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(896, 'servicemanagement.worshipplanning.read', 'web', 32, 149, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(897, 'servicemanagement.worshipplanning.update', 'web', 32, 149, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(898, 'servicemanagement.worshipplanning.approve', 'web', 32, 149, NULL, 'approve', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(899, 'servicemanagement.sermonscheduling.create', 'web', 32, 150, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(900, 'servicemanagement.sermonscheduling.read', 'web', 32, 150, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(901, 'servicemanagement.sermonscheduling.update', 'web', 32, 150, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(902, 'servicemanagement.sermonscheduling.approve', 'web', 32, 150, NULL, 'approve', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(903, 'servicemanagement.musiccoordination.create', 'web', 32, 151, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(904, 'servicemanagement.musiccoordination.read', 'web', 32, 151, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(905, 'servicemanagement.musiccoordination.update', 'web', 32, 151, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(906, 'servicemanagement.musiccoordination.approve', 'web', 32, 151, NULL, 'approve', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(907, 'servicemanagement.specialservices.create', 'web', 32, 152, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(908, 'servicemanagement.specialservices.read', 'web', 32, 152, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(909, 'servicemanagement.specialservices.update', 'web', 32, 152, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(910, 'servicemanagement.specialservices.approve', 'web', 32, 152, NULL, 'approve', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(911, 'servicemanagement.servicecalendar.create', 'web', 32, 153, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(912, 'servicemanagement.servicecalendar.read', 'web', 32, 153, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(913, 'servicemanagement.servicecalendar.update', 'web', 32, 153, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(914, 'servicemanagement.servicecalendar.approve', 'web', 32, 153, NULL, 'approve', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(915, 'facilitymanagement.buildingmaintenance.create', 'web', 33, 154, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(916, 'facilitymanagement.buildingmaintenance.read', 'web', 33, 154, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(917, 'facilitymanagement.buildingmaintenance.update', 'web', 33, 154, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(918, 'facilitymanagement.buildingmaintenance.delete', 'web', 33, 154, NULL, 'delete', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(919, 'facilitymanagement.equipmentmanagement.create', 'web', 33, 155, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(920, 'facilitymanagement.equipmentmanagement.read', 'web', 33, 155, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(921, 'facilitymanagement.equipmentmanagement.update', 'web', 33, 155, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(922, 'facilitymanagement.equipmentmanagement.delete', 'web', 33, 155, NULL, 'delete', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(923, 'facilitymanagement.cleaningschedule.create', 'web', 33, 156, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(924, 'facilitymanagement.cleaningschedule.read', 'web', 33, 156, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(925, 'facilitymanagement.cleaningschedule.update', 'web', 33, 156, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(926, 'facilitymanagement.cleaningschedule.delete', 'web', 33, 156, NULL, 'delete', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(927, 'facilitymanagement.securitymanagement.create', 'web', 33, 157, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(928, 'facilitymanagement.securitymanagement.read', 'web', 33, 157, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(929, 'facilitymanagement.securitymanagement.update', 'web', 33, 157, NULL, 'update', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(930, 'facilitymanagement.securitymanagement.delete', 'web', 33, 157, NULL, 'delete', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(931, 'facilitymanagement.facilitybooking.create', 'web', 33, 158, NULL, 'create', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(932, 'facilitymanagement.facilitybooking.read', 'web', 33, 158, NULL, 'read', 'church', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(933, 'facilitymanagement.facilitybooking.update', 'web', 33, 158, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(934, 'facilitymanagement.facilitybooking.delete', 'web', 33, 158, NULL, 'delete', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(935, 'communication.churchannouncements.create', 'web', 34, 159, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(936, 'communication.churchannouncements.read', 'web', 34, 159, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(937, 'communication.churchannouncements.update', 'web', 34, 159, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(938, 'communication.churchannouncements.approve', 'web', 34, 159, NULL, 'approve', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(939, 'communication.membercommunication.create', 'web', 34, 160, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(940, 'communication.membercommunication.read', 'web', 34, 160, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(941, 'communication.membercommunication.update', 'web', 34, 160, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(942, 'communication.membercommunication.approve', 'web', 34, 160, NULL, 'approve', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(943, 'communication.bulletinmanagement.create', 'web', 34, 161, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(944, 'communication.bulletinmanagement.read', 'web', 34, 161, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(945, 'communication.bulletinmanagement.update', 'web', 34, 161, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(946, 'communication.bulletinmanagement.approve', 'web', 34, 161, NULL, 'approve', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(947, 'communication.eventnotifications.create', 'web', 34, 162, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(948, 'communication.eventnotifications.read', 'web', 34, 162, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(949, 'communication.eventnotifications.update', 'web', 34, 162, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(950, 'communication.eventnotifications.approve', 'web', 34, 162, NULL, 'approve', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(951, 'communication.smsemailtemplates.create', 'web', 34, 163, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(952, 'communication.smsemailtemplates.read', 'web', 34, 163, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(953, 'communication.smsemailtemplates.update', 'web', 34, 163, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(954, 'communication.smsemailtemplates.approve', 'web', 34, 163, NULL, 'approve', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(955, 'visitormanagement.visitorregistration.create', 'web', 35, 164, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(956, 'visitormanagement.visitorregistration.read', 'web', 35, 164, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(957, 'visitormanagement.visitorregistration.update', 'web', 35, 164, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(958, 'visitormanagement.visitorregistration.export', 'web', 35, 164, NULL, 'export', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(959, 'visitormanagement.followuptracking.create', 'web', 35, 165, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(960, 'visitormanagement.followuptracking.read', 'web', 35, 165, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(961, 'visitormanagement.followuptracking.update', 'web', 35, 165, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(962, 'visitormanagement.followuptracking.export', 'web', 35, 165, NULL, 'export', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(963, 'visitormanagement.visitorreports.create', 'web', 35, 166, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(964, 'visitormanagement.visitorreports.read', 'web', 35, 166, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(965, 'visitormanagement.visitorreports.update', 'web', 35, 166, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(966, 'visitormanagement.visitorreports.export', 'web', 35, 166, NULL, 'export', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(967, 'visitormanagement.conversiontracking.create', 'web', 35, 167, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(968, 'visitormanagement.conversiontracking.read', 'web', 35, 167, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(969, 'visitormanagement.conversiontracking.update', 'web', 35, 167, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(970, 'visitormanagement.conversiontracking.export', 'web', 35, 167, NULL, 'export', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(971, 'pastoralcare.counselingrecords.create', 'web', 36, 168, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(972, 'pastoralcare.counselingrecords.read', 'web', 36, 168, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(973, 'pastoralcare.counselingrecords.update', 'web', 36, 168, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(974, 'pastoralcare.sickshutinvisits.create', 'web', 36, 169, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(975, 'pastoralcare.sickshutinvisits.read', 'web', 36, 169, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(976, 'pastoralcare.sickshutinvisits.update', 'web', 36, 169, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(977, 'pastoralcare.prayerrequests.create', 'web', 36, 170, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(978, 'pastoralcare.prayerrequests.read', 'web', 36, 170, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(979, 'pastoralcare.prayerrequests.update', 'web', 36, 170, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(980, 'pastoralcare.memberconcerns.create', 'web', 36, 171, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(981, 'pastoralcare.memberconcerns.read', 'web', 36, 171, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(982, 'pastoralcare.memberconcerns.update', 'web', 36, 171, NULL, 'update', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(983, 'pastoralcare.hospitalvisits.create', 'web', 36, 172, NULL, 'create', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(984, 'pastoralcare.hospitalvisits.read', 'web', 36, 172, NULL, 'read', 'church', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(985, 'pastoralcare.hospitalvisits.update', 'web', 36, 172, NULL, 'update', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(986, 'churchreports.monthlyreporting.statisticalreport.create', 'web', 37, 173, 93, 'create', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(987, 'churchreports.monthlyreporting.statisticalreport.read', 'web', 37, 173, 93, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(988, 'churchreports.monthlyreporting.statisticalreport.export', 'web', 37, 173, 93, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(989, 'churchreports.monthlyreporting.statisticalreport.approve', 'web', 37, 173, 93, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(990, 'churchreports.monthlyreporting.financialsummary.create', 'web', 37, 173, 94, 'create', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(991, 'churchreports.monthlyreporting.financialsummary.read', 'web', 37, 173, 94, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(992, 'churchreports.monthlyreporting.financialsummary.export', 'web', 37, 173, 94, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(993, 'churchreports.monthlyreporting.financialsummary.approve', 'web', 37, 173, 94, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(994, 'churchreports.monthlyreporting.activitiesreport.create', 'web', 37, 173, 95, 'create', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(995, 'churchreports.monthlyreporting.activitiesreport.read', 'web', 37, 173, 95, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(996, 'churchreports.monthlyreporting.activitiesreport.export', 'web', 37, 173, 95, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(997, 'churchreports.monthlyreporting.activitiesreport.approve', 'web', 37, 173, 95, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(998, 'churchreports.monthlyreporting.demographicssummary.create', 'web', 37, 173, 96, 'create', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(999, 'churchreports.monthlyreporting.demographicssummary.read', 'web', 37, 173, 96, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1000, 'churchreports.monthlyreporting.demographicssummary.export', 'web', 37, 173, 96, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1001, 'churchreports.monthlyreporting.demographicssummary.approve', 'web', 37, 173, 96, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1002, 'churchreports.compliancereporting.tithecompliance.create', 'web', 37, 174, 97, 'create', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1003, 'churchreports.compliancereporting.tithecompliance.read', 'web', 37, 174, 97, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1004, 'churchreports.compliancereporting.tithecompliance.export', 'web', 37, 174, 97, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1005, 'churchreports.compliancereporting.tithecompliance.approve', 'web', 37, 174, 97, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1006, 'churchreports.compliancereporting.reportingcompliance.create', 'web', 37, 174, 98, 'create', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1007, 'churchreports.compliancereporting.reportingcompliance.read', 'web', 37, 174, 98, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1008, 'churchreports.compliancereporting.reportingcompliance.export', 'web', 37, 174, 98, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1009, 'churchreports.compliancereporting.reportingcompliance.approve', 'web', 37, 174, 98, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1010, 'churchreports.compliancereporting.activitycompliance.create', 'web', 37, 174, 99, 'create', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1011, 'churchreports.compliancereporting.activitycompliance.read', 'web', 37, 174, 99, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1012, 'churchreports.compliancereporting.activitycompliance.export', 'web', 37, 174, 99, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1013, 'churchreports.compliancereporting.activitycompliance.approve', 'web', 37, 174, 99, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1014, 'churchreports.annualreports.read', 'web', 37, 175, NULL, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1015, 'churchreports.annualreports.export', 'web', 37, 175, NULL, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1016, 'churchreports.annualreports.approve', 'web', 37, 175, NULL, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1017, 'churchreports.customreports.read', 'web', 37, 176, NULL, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1018, 'churchreports.customreports.export', 'web', 37, 176, NULL, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1019, 'churchreports.customreports.approve', 'web', 37, 176, NULL, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1020, 'churchreports.reportsarchive.read', 'web', 37, 177, NULL, 'read', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1021, 'churchreports.reportsarchive.export', 'web', 37, 177, NULL, 'export', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1022, 'churchreports.reportsarchive.approve', 'web', 37, 177, NULL, 'approve', 'church', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(1023, 'region.regiondashboard.dashboardoverview.read', 'web', 38, 178, NULL, 'read', 'region', '2026-01-22 16:43:09', '2026-01-22 16:43:09'),
(1024, 'region.regiondashboard.dashboardoverview.export', 'web', 38, 178, NULL, 'export', 'region', '2026-01-22 16:43:09', '2026-01-22 16:43:09'),
(1025, 'church.churchdashboard.dashboardoverview.read', 'web', 20, 179, NULL, 'read', 'church', '2026-01-22 16:43:10', '2026-01-22 16:43:10'),
(1026, 'church.churchdashboard.dashboardoverview.export', 'web', 20, 179, NULL, 'export', 'church', '2026-01-22 16:43:10', '2026-01-22 16:43:10'),
(1027, 'diocese.settings.system_administration.module_groups.create', 'web', 17, 82, 100, 'create', 'diocese', '2026-01-22 17:29:48', '2026-01-22 17:29:48'),
(1028, 'diocese.settings.system_administration.module_groups.read', 'web', 17, 82, 100, 'read', 'diocese', '2026-01-22 17:29:48', '2026-01-22 17:29:48'),
(1029, 'diocese.settings.system_administration.module_groups.update', 'web', 17, 82, 100, 'update', 'diocese', '2026-01-22 17:29:49', '2026-01-22 17:29:49'),
(1030, 'diocese.settings.system_administration.module_groups.delete', 'web', 17, 82, 100, 'delete', 'diocese', '2026-01-22 17:29:50', '2026-01-22 17:29:50'),
(1031, 'diocese.settings.system_administration.modules.create', 'web', 17, 82, 101, 'create', 'diocese', '2026-01-22 17:30:13', '2026-01-22 17:30:13'),
(1032, 'diocese.settings.system_administration.modules.read', 'web', 17, 82, 101, 'read', 'diocese', '2026-01-22 17:30:14', '2026-01-22 17:30:14'),
(1033, 'diocese.settings.system_administration.modules.update', 'web', 17, 82, 101, 'update', 'diocese', '2026-01-22 17:30:15', '2026-01-22 17:30:15'),
(1034, 'diocese.settings.system_administration.modules.delete', 'web', 17, 82, 101, 'delete', 'diocese', '2026-01-22 17:30:15', '2026-01-22 17:30:15'),
(1035, 'diocese.settings.system_administration.role_management.create', 'web', 17, 82, 102, 'create', 'diocese', '2026-01-22 17:30:48', '2026-01-22 17:30:48'),
(1036, 'diocese.settings.system_administration.role_management.read', 'web', 17, 82, 102, 'read', 'diocese', '2026-01-22 17:30:49', '2026-01-22 17:30:49'),
(1037, 'diocese.settings.system_administration.role_management.update', 'web', 17, 82, 102, 'update', 'diocese', '2026-01-22 17:30:49', '2026-01-22 17:30:49'),
(1038, 'diocese.settings.system_administration.role_management.delete', 'web', 17, 82, 102, 'delete', 'diocese', '2026-01-22 17:30:50', '2026-01-22 17:30:50'),
(1039, 'diocese.settings.system_administration.permissions.create', 'web', 17, 82, 103, 'create', 'diocese', '2026-01-22 17:31:31', '2026-01-22 17:31:31'),
(1040, 'diocese.settings.system_administration.permissions.read', 'web', 17, 82, 103, 'read', 'diocese', '2026-01-22 17:31:32', '2026-01-22 17:31:32'),
(1041, 'diocese.settings.system_administration.permissions.update', 'web', 17, 82, 103, 'update', 'diocese', '2026-01-22 17:31:32', '2026-01-22 17:31:32'),
(1042, 'diocese.settings.system_administration.permissions.delete', 'web', 17, 82, 103, 'delete', 'diocese', '2026-01-22 17:31:33', '2026-01-22 17:31:33'),
(1043, 'diocese.settings.budget_settings.create', 'web', 17, 180, NULL, 'create', 'diocese', '2026-01-22 17:33:27', '2026-01-22 17:33:27'),
(1044, 'diocese.settings.budget_settings.read', 'web', 17, 180, NULL, 'read', 'diocese', '2026-01-22 17:33:27', '2026-01-22 17:33:27'),
(1045, 'diocese.settings.budget_settings.update', 'web', 17, 180, NULL, 'update', 'diocese', '2026-01-22 17:33:28', '2026-01-22 17:33:28'),
(1046, 'diocese.settings.budget_settings.delete', 'web', 17, 180, NULL, 'delete', 'diocese', '2026-01-22 17:33:28', '2026-01-22 17:33:28'),
(1047, 'diocese.settings.budget_settings.budget_category.create', 'web', 17, 180, 104, 'create', 'diocese', '2026-01-22 17:36:25', '2026-01-22 17:36:25'),
(1048, 'diocese.settings.budget_settings.budget_category.read', 'web', 17, 180, 104, 'read', 'diocese', '2026-01-22 17:36:26', '2026-01-22 17:36:26'),
(1049, 'diocese.settings.budget_settings.budget_category.update', 'web', 17, 180, 104, 'update', 'diocese', '2026-01-22 17:36:26', '2026-01-22 17:36:26'),
(1050, 'diocese.settings.budget_settings.budget_category.delete', 'web', 17, 180, 104, 'delete', 'diocese', '2026-01-22 17:36:27', '2026-01-22 17:36:27'),
(1051, 'diocese.settings.budget_settings.budget_line.create', 'web', 17, 180, 105, 'create', 'diocese', '2026-01-22 17:37:09', '2026-01-22 17:37:09'),
(1052, 'diocese.settings.budget_settings.budget_line.read', 'web', 17, 180, 105, 'read', 'diocese', '2026-01-22 17:37:10', '2026-01-22 17:37:10'),
(1053, 'diocese.settings.budget_settings.budget_line.update', 'web', 17, 180, 105, 'update', 'diocese', '2026-01-22 17:37:10', '2026-01-22 17:37:10'),
(1054, 'diocese.settings.budget_settings.budget_line.delete', 'web', 17, 180, 105, 'delete', 'diocese', '2026-01-22 17:37:11', '2026-01-22 17:37:11'),
(1055, 'diocese.settings.budget_settings.budget_type.create', 'web', 17, 180, 106, 'create', 'diocese', '2026-01-22 17:37:50', '2026-01-22 17:37:50'),
(1056, 'diocese.settings.budget_settings.budget_type.read', 'web', 17, 180, 106, 'read', 'diocese', '2026-01-22 17:37:50', '2026-01-22 17:37:50'),
(1057, 'diocese.settings.budget_settings.budget_type.update', 'web', 17, 180, 106, 'update', 'diocese', '2026-01-22 17:37:51', '2026-01-22 17:37:51'),
(1058, 'diocese.settings.budget_settings.budget_type.delete', 'web', 17, 180, 106, 'delete', 'diocese', '2026-01-22 17:37:52', '2026-01-22 17:37:52'),
(1059, 'diocese.budget_management.budget_approvals.create', 'web', 8, 181, NULL, 'create', 'diocese', '2026-01-22 18:00:39', '2026-01-22 18:00:39'),
(1060, 'diocese.budget_management.budget_approvals.read', 'web', 8, 181, NULL, 'read', 'diocese', '2026-01-22 18:00:40', '2026-01-22 18:00:40'),
(1061, 'diocese.budget_management.budget_approvals.update', 'web', 8, 181, NULL, 'update', 'diocese', '2026-01-22 18:00:41', '2026-01-22 18:00:41'),
(1062, 'diocese.budget_management.budget_approvals.delete', 'web', 8, 181, NULL, 'delete', 'diocese', '2026-01-22 18:00:42', '2026-01-22 18:00:42'),
(1063, 'diocese.budget_management.budget_monitoring.create', 'web', 8, 182, NULL, 'create', 'diocese', '2026-01-22 18:01:09', '2026-01-22 18:01:09'),
(1064, 'diocese.budget_management.budget_monitoring.read', 'web', 8, 182, NULL, 'read', 'diocese', '2026-01-22 18:01:10', '2026-01-22 18:01:10'),
(1065, 'diocese.budget_management.budget_monitoring.update', 'web', 8, 182, NULL, 'update', 'diocese', '2026-01-22 18:01:11', '2026-01-22 18:01:11'),
(1066, 'diocese.budget_management.budget_monitoring.delete', 'web', 8, 182, NULL, 'delete', 'diocese', '2026-01-22 18:01:11', '2026-01-22 18:01:11'),
(1067, 'diocese.budget_management.budget_overview.create', 'web', 8, 183, NULL, 'create', 'diocese', '2026-01-22 18:01:36', '2026-01-22 18:01:36'),
(1068, 'diocese.budget_management.budget_overview.read', 'web', 8, 183, NULL, 'read', 'diocese', '2026-01-22 18:01:37', '2026-01-22 18:01:37'),
(1069, 'diocese.budget_management.budget_overview.update', 'web', 8, 183, NULL, 'update', 'diocese', '2026-01-22 18:01:37', '2026-01-22 18:01:37'),
(1070, 'diocese.budget_management.budget_overview.delete', 'web', 8, 183, NULL, 'delete', 'diocese', '2026-01-22 18:01:37', '2026-01-22 18:01:37'),
(1075, 'diocese.budget_management.budget_reports.create', 'web', 8, 185, NULL, 'create', 'diocese', '2026-01-22 18:02:56', '2026-01-22 18:02:56'),
(1076, 'diocese.budget_management.budget_reports.read', 'web', 8, 185, NULL, 'read', 'diocese', '2026-01-22 18:02:57', '2026-01-22 18:02:57'),
(1077, 'diocese.budget_management.budget_reports.update', 'web', 8, 185, NULL, 'update', 'diocese', '2026-01-22 18:02:58', '2026-01-22 18:02:58'),
(1078, 'diocese.budget_management.budget_reports.delete', 'web', 8, 185, NULL, 'delete', 'diocese', '2026-01-22 18:02:59', '2026-01-22 18:02:59'),
(1079, 'diocese.budget_management.budget_approvals.approval_history.create', 'web', 8, 181, 107, 'create', 'diocese', '2026-01-22 18:03:36', '2026-01-22 18:03:36'),
(1080, 'diocese.budget_management.budget_approvals.approval_history.read', 'web', 8, 181, 107, 'read', 'diocese', '2026-01-22 18:03:37', '2026-01-22 18:03:37'),
(1081, 'diocese.budget_management.budget_approvals.approval_history.update', 'web', 8, 181, 107, 'update', 'diocese', '2026-01-22 18:03:38', '2026-01-22 18:03:38'),
(1082, 'diocese.budget_management.budget_approvals.approval_history.delete', 'web', 8, 181, 107, 'delete', 'diocese', '2026-01-22 18:03:38', '2026-01-22 18:03:38'),
(1083, 'diocese.budget_management.budget_approvals.approval_workflow.create', 'web', 8, 181, 108, 'create', 'diocese', '2026-01-22 18:04:08', '2026-01-22 18:04:08'),
(1084, 'diocese.budget_management.budget_approvals.approval_workflow.read', 'web', 8, 181, 108, 'read', 'diocese', '2026-01-22 18:04:08', '2026-01-22 18:04:08'),
(1085, 'diocese.budget_management.budget_approvals.approval_workflow.update', 'web', 8, 181, 108, 'update', 'diocese', '2026-01-22 18:04:09', '2026-01-22 18:04:09'),
(1086, 'diocese.budget_management.budget_approvals.approval_workflow.delete', 'web', 8, 181, 108, 'delete', 'diocese', '2026-01-22 18:04:10', '2026-01-22 18:04:10'),
(1087, 'diocese.budget_management.budget_approvals.pending_approval.create', 'web', 8, 181, 109, 'create', 'diocese', '2026-01-22 18:04:31', '2026-01-22 18:04:31'),
(1088, 'diocese.budget_management.budget_approvals.pending_approval.read', 'web', 8, 181, 109, 'read', 'diocese', '2026-01-22 18:04:32', '2026-01-22 18:04:32'),
(1089, 'diocese.budget_management.budget_approvals.pending_approval.update', 'web', 8, 181, 109, 'update', 'diocese', '2026-01-22 18:04:32', '2026-01-22 18:04:32'),
(1090, 'diocese.budget_management.budget_approvals.pending_approval.delete', 'web', 8, 181, 109, 'delete', 'diocese', '2026-01-22 18:04:32', '2026-01-22 18:04:32'),
(1091, 'diocese.budget_management.budget_monitoring.budget_adjustments.create', 'web', 8, 182, 110, 'create', 'diocese', '2026-01-22 18:04:54', '2026-01-22 18:04:54'),
(1092, 'diocese.budget_management.budget_monitoring.budget_adjustments.read', 'web', 8, 182, 110, 'read', 'diocese', '2026-01-22 18:04:55', '2026-01-22 18:04:55'),
(1093, 'diocese.budget_management.budget_monitoring.budget_adjustments.update', 'web', 8, 182, 110, 'update', 'diocese', '2026-01-22 18:04:56', '2026-01-22 18:04:56'),
(1094, 'diocese.budget_management.budget_monitoring.budget_adjustments.delete', 'web', 8, 182, 110, 'delete', 'diocese', '2026-01-22 18:04:56', '2026-01-22 18:04:56'),
(1095, 'diocese.budget_management.budget_monitoring.variance_tracking.create', 'web', 8, 182, 111, 'create', 'diocese', '2026-01-22 18:05:16', '2026-01-22 18:05:16'),
(1096, 'diocese.budget_management.budget_monitoring.variance_tracking.read', 'web', 8, 182, 111, 'read', 'diocese', '2026-01-22 18:05:17', '2026-01-22 18:05:17');
INSERT INTO `permissions` (`id`, `name`, `guard_name`, `module_id`, `submodule_id`, `sub_submodule_id`, `action`, `territory_scope`, `created_at`, `updated_at`) VALUES
(1097, 'diocese.budget_management.budget_monitoring.variance_tracking.update', 'web', 8, 182, 111, 'update', 'diocese', '2026-01-22 18:05:17', '2026-01-22 18:05:17'),
(1098, 'diocese.budget_management.budget_monitoring.variance_tracking.delete', 'web', 8, 182, 111, 'delete', 'diocese', '2026-01-22 18:05:17', '2026-01-22 18:05:17'),
(1099, 'diocese.budget_management.budget_monitoring.variance_analysis.create', 'web', 8, 182, 112, 'create', 'diocese', '2026-01-22 18:05:38', '2026-01-22 18:05:38'),
(1100, 'diocese.budget_management.budget_monitoring.variance_analysis.read', 'web', 8, 182, 112, 'read', 'diocese', '2026-01-22 18:05:39', '2026-01-22 18:05:39'),
(1101, 'diocese.budget_management.budget_monitoring.variance_analysis.update', 'web', 8, 182, 112, 'update', 'diocese', '2026-01-22 18:05:40', '2026-01-22 18:05:40'),
(1102, 'diocese.budget_management.budget_monitoring.variance_analysis.delete', 'web', 8, 182, 112, 'delete', 'diocese', '2026-01-22 18:05:41', '2026-01-22 18:05:41'),
(1103, 'diocese.budget_management.budget_overview.all_budgets.create', 'web', 8, 183, 113, 'create', 'diocese', '2026-01-22 18:06:02', '2026-01-22 18:06:02'),
(1104, 'diocese.budget_management.budget_overview.all_budgets.read', 'web', 8, 183, 113, 'read', 'diocese', '2026-01-22 18:06:03', '2026-01-22 18:06:03'),
(1105, 'diocese.budget_management.budget_overview.all_budgets.update', 'web', 8, 183, 113, 'update', 'diocese', '2026-01-22 18:06:04', '2026-01-22 18:06:04'),
(1106, 'diocese.budget_management.budget_overview.all_budgets.delete', 'web', 8, 183, 113, 'delete', 'diocese', '2026-01-22 18:06:05', '2026-01-22 18:06:05'),
(1107, 'diocese.budget_management.budget_overview.create_budget.create', 'web', 8, 183, 114, 'create', 'diocese', '2026-01-22 18:06:31', '2026-01-22 18:06:31'),
(1108, 'diocese.budget_management.budget_overview.create_budget.read', 'web', 8, 183, 114, 'read', 'diocese', '2026-01-22 18:06:32', '2026-01-22 18:06:32'),
(1109, 'diocese.budget_management.budget_overview.create_budget.update', 'web', 8, 183, 114, 'update', 'diocese', '2026-01-22 18:06:32', '2026-01-22 18:06:32'),
(1110, 'diocese.budget_management.budget_overview.create_budget.delete', 'web', 8, 183, 114, 'delete', 'diocese', '2026-01-22 18:06:33', '2026-01-22 18:06:33'),
(1111, 'diocese.budget_management.budget_reports.budget_summary.create', 'web', 8, 185, 115, 'create', 'diocese', '2026-01-22 18:07:48', '2026-01-22 18:07:48'),
(1112, 'diocese.budget_management.budget_reports.budget_summary.read', 'web', 8, 185, 115, 'read', 'diocese', '2026-01-22 18:07:49', '2026-01-22 18:07:49'),
(1113, 'diocese.budget_management.budget_reports.budget_summary.update', 'web', 8, 185, 115, 'update', 'diocese', '2026-01-22 18:07:49', '2026-01-22 18:07:49'),
(1114, 'diocese.budget_management.budget_reports.budget_summary.delete', 'web', 8, 185, 115, 'delete', 'diocese', '2026-01-22 18:07:50', '2026-01-22 18:07:50'),
(1115, 'diocese.budget_management.budget_reports.export_reports.create', 'web', 8, 185, 116, 'create', 'diocese', '2026-01-22 18:08:18', '2026-01-22 18:08:18'),
(1116, 'diocese.budget_management.budget_reports.export_reports.read', 'web', 8, 185, 116, 'read', 'diocese', '2026-01-22 18:08:19', '2026-01-22 18:08:19'),
(1117, 'diocese.budget_management.budget_reports.export_reports.update', 'web', 8, 185, 116, 'update', 'diocese', '2026-01-22 18:08:20', '2026-01-22 18:08:20'),
(1118, 'diocese.budget_management.budget_reports.export_reports.delete', 'web', 8, 185, 116, 'delete', 'diocese', '2026-01-22 18:08:20', '2026-01-22 18:08:20'),
(1119, 'diocese.budget_management.budget_reports.performance_report.create', 'web', 8, 185, 117, 'create', 'diocese', '2026-01-22 18:08:37', '2026-01-22 18:08:37'),
(1120, 'diocese.budget_management.budget_reports.performance_report.read', 'web', 8, 185, 117, 'read', 'diocese', '2026-01-22 18:08:38', '2026-01-22 18:08:38'),
(1121, 'diocese.budget_management.budget_reports.performance_report.update', 'web', 8, 185, 117, 'update', 'diocese', '2026-01-22 18:08:38', '2026-01-22 18:08:38'),
(1122, 'diocese.budget_management.budget_reports.performance_report.delete', 'web', 8, 185, 117, 'delete', 'diocese', '2026-01-22 18:08:39', '2026-01-22 18:08:39');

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
(1, 'user', 1, 'Api-Access', 'c10ef280ba4802b252d28931dc1a698f5c7eccd2150ffdb23e9751e82fb0a441', '[\"*\"]', '2026-01-23 04:53:52', NULL, '2026-01-22 17:05:25', '2026-01-23 04:53:52'),
(2, 'user', 1, 'Api-Access', 'db6c8d7268717a3aa4b8f651b8009c0e3f93d6b20cc1d3e3b040f6a8c5299c55', '[\"*\"]', '2026-01-23 05:51:09', NULL, '2026-01-23 04:53:50', '2026-01-23 05:51:09'),
(3, 'user', 1, 'Api-Access', '43842805fc871a338935fde7da16f50e1fec5f5095a6e32fea7f8d0baf0390d2', '[\"*\"]', '2026-01-23 05:53:30', NULL, '2026-01-23 05:23:55', '2026-01-23 05:53:30'),
(4, 'user', 1, 'Api-Access', 'f2cd23ecf6f64fd9ff38aba07be52145546317c3eb846abec234f675860280cd', '[\"*\"]', '2026-01-23 07:21:59', NULL, '2026-01-23 07:21:45', '2026-01-23 07:21:59'),
(5, 'user', 1, 'Api-Access', '931b4555279114996df7b0801468e331a4a7f26436c0070747b070ab7cf227bb', '[\"*\"]', '2026-01-23 08:34:40', NULL, '2026-01-23 07:21:58', '2026-01-23 08:34:40'),
(6, 'user', 1, 'Api-Access', 'a8dade628bc7dcf5daa8278c6751e50aa46ccd6ddbc319dbb9e633e02167e6e6', '[\"*\"]', '2026-01-23 09:28:32', NULL, '2026-01-23 08:44:53', '2026-01-23 09:28:32');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `territory_level` enum('diocese','region','subregion','church') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `territory_level`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Global Administrator', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(2, 'Bishop', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(3, 'Diocese Council Member', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(4, 'Diocese Secretary', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(5, 'Diocese Treasurer', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(6, 'Diocese Administrator', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(7, 'Regional Overseer', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(8, 'Regional Secretary', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(9, 'Subregional Overseer', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(10, 'Senior Pastor', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(11, 'Associate Pastor', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(12, 'Church Secretary', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(13, 'Church Treasurer', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(14, 'Church Committee Member', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(15, 'Elder', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(16, 'Deacon', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(17, 'Youth Leader', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(18, 'Women\'s Ministry Leader', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(19, 'Men\'s Ministry Leader', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(20, 'Children\'s Ministry Leader', 'web', NULL, NULL, 1, '2026-01-22 16:42:40', '2026-01-22 16:42:40'),
(21, 'Music Director', 'web', NULL, NULL, 1, '2026-01-22 16:42:41', '2026-01-22 16:42:41'),
(22, 'Diocese Finance Officer', 'web', 'diocese', 'Financial operations and budget management', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(23, 'Regional Coordinator', 'web', 'region', 'Program implementation and support coordination', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(24, 'Regional Committee Member', 'web', 'region', 'Regional governance and decision making participation', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(25, 'Regional Treasurer', 'web', 'region', 'Regional financial coordination and oversight', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(26, 'Area Pastor', 'web', 'subregion', 'Multi-church pastoral oversight and support', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(27, 'Subregional Secretary', 'web', 'subregion', 'Subregional administration and communication', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(28, 'Youth Pastor', 'web', 'church', 'Dedicated youth ministry pastoral leadership', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(29, 'Church Administrator', 'web', 'church', 'Church operations and facility management', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(30, 'Worship Leader', 'web', 'church', 'Worship service coordination and spiritual leadership', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(31, 'Sunday School Teacher', 'web', 'church', 'Religious education and teaching ministry', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(32, 'Choir Director', 'web', 'church', 'Choir coordination and musical worship leadership', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(33, 'Usher Coordinator', 'web', 'church', 'Service coordination and congregational assistance', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(34, 'Prayer Group Leader', 'web', 'church', 'Prayer ministry coordination and spiritual support', 1, '2026-01-22 16:42:47', '2026-01-22 16:42:47');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1023, 7),
(1024, 7),
(1023, 8),
(1024, 8),
(1023, 10),
(1024, 10),
(1025, 10),
(1026, 10),
(1023, 11),
(1024, 11),
(1025, 11),
(1026, 11),
(1025, 12),
(1026, 12),
(1025, 13),
(1026, 13);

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
-- Table structure for table `statuses`
--

CREATE TABLE `statuses` (
  `id` bigint UNSIGNED NOT NULL,
  `status_category_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `color` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#3B82F6',
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_order` int NOT NULL DEFAULT '0',
  `is_initial` tinyint(1) NOT NULL DEFAULT '0',
  `is_final` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `statuses`
--

INSERT INTO `statuses` (`id`, `status_category_id`, `name`, `slug`, `description`, `color`, `icon`, `display_order`, `is_initial`, `is_final`, `is_active`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Draft', 'draft', 'Budget is in draft mode and can be edited', '#3B82F6', 'ri-draft-line', 1, 1, 0, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(2, 1, 'Submitted', 'submitted', 'Budget has been submitted for review', '#F59E0B', 'ri-send-plane-line', 2, 0, 0, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(3, 1, 'Under Review', 'under_review', 'Budget is being reviewed by approvers', '#F97316', 'ri-eye-line', 3, 0, 0, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(4, 1, 'Approved', 'approved', 'Budget has been approved', '#10B981', 'ri-checkbox-circle-line', 4, 0, 0, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(5, 1, 'Rejected', 'rejected', 'Budget has been rejected', '#EF4444', 'ri-close-circle-line', 5, 0, 0, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(6, 1, 'Active', 'active', 'Budget is currently active and in use', '#8B5CF6', 'ri-play-circle-line', 6, 0, 0, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(7, 1, 'Closed', 'closed', 'Budget has been closed and locked', '#6B7280', 'ri-lock-line', 7, 0, 1, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `status_categories`
--

CREATE TABLE `status_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `display_order` int NOT NULL DEFAULT '0',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `status_categories`
--

INSERT INTO `status_categories` (`id`, `name`, `slug`, `description`, `is_active`, `display_order`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Budget', 'budget', 'Status categories for budget management', 1, 1, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(2, 'Donation', 'donation', 'Status categories for donation tracking', 1, 2, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(3, 'Payment', 'payment', 'Status categories for payment processing', 1, 3, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(4, 'Project', 'project', 'Status categories for project management', 1, 4, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `submodules`
--

CREATE TABLE `submodules` (
  `id` bigint UNSIGNED NOT NULL,
  `module_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `submodules`
--

INSERT INTO `submodules` (`id`, `module_id`, `title`, `path`, `is_active`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, 'Key Metrics Cards', '/diocese/dashboard/metrics', 1, 'Key Metrics Cards for diocese overview', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(2, 1, 'Diocese Trends Charts', '/diocese/dashboard/trends', 1, 'Diocese Trends Charts for diocese overview', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(3, 1, 'Regional Comparison', '/diocese/dashboard/comparison', 1, 'Regional Comparison for diocese overview', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(4, 1, 'Compliance Dashboard', '/diocese/dashboard/compliance', 1, 'Compliance Dashboard for diocese overview', '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(5, 1, 'Financial Summary', '/diocese/dashboard/financial', 1, 'Financial Summary for diocese overview', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(6, 1, 'Map View', '/diocese/dashboard/map', 1, 'Map View for diocese overview', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(7, 2, 'Demographics Summary', '/diocese/analytics/demographics/summary', 1, 'Demographics Summary analytics', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(8, 2, 'Growth Analysis', '/diocese/analytics/demographics/growth', 1, 'Growth Analysis analytics', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(9, 2, 'Comparative Analysis', '/diocese/analytics/demographics/comparison', 1, 'Comparative Analysis analytics', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(10, 2, 'Demographic Forecasting', '/diocese/analytics/demographics/forecasting', 1, 'Demographic Forecasting analytics', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(11, 2, 'Demographic Heatmap', '/diocese/analytics/demographics/heatmap', 1, 'Demographic Heatmap analytics', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(12, 3, 'Pre-configured Reports', '/diocese/reports/templates', 1, 'Pre-configured Reports', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(13, 3, 'Custom Report Builder', '/diocese/reports/builder', 1, 'Custom Report Builder', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(14, 3, 'Reports Archive', '/diocese/reports/archive', 1, 'Reports Archive', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(15, 3, 'Scheduled Reports', '/diocese/reports/scheduled', 1, 'Scheduled Reports', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(16, 3, 'Real-time Analytics', '/diocese/reports/realtime', 1, 'Real-time Analytics', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(17, 4, 'Churches Summary Statistics', '/diocese/churches/all/summary', 1, 'Churches Summary Statistics', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(18, 4, 'Church List Management', '/diocese/churches/all/list', 1, 'Church List Management', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(19, 4, 'Church Search & Filter', '/diocese/churches/all/search', 1, 'Church Search & Filter', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(20, 4, 'Church Comparison Tool', '/diocese/churches/all/comparison', 1, 'Church Comparison Tool', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(21, 4, 'Churches Map View', '/diocese/churches/all/map', 1, 'Churches Map View', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(22, 4, 'Bulk Actions', '/diocese/churches/all/bulk', 1, 'Bulk Actions', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(23, 5, 'Church Basic Information', '/diocese/churches/details/basic', 1, 'Church Basic Information', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(24, 5, 'Demographics Dashboard', '/diocese/churches/details/demographics', 1, 'Demographics Dashboard', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(25, 5, 'Financial Summary', '/diocese/churches/details/financial', 1, 'Financial Summary', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(26, 5, 'Initiatives Participation', '/diocese/churches/details/initiatives', 1, 'Initiatives Participation', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(27, 5, 'Events Attendance', '/diocese/churches/details/events', 1, 'Events Attendance', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(28, 5, 'Church Performance Score', '/diocese/churches/details/performance', 1, 'Church Performance Score', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(29, 6, 'Compliance Overview', '/diocese/compliance/overview', 1, 'Compliance Overview', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(30, 6, 'Compliance Management', '/diocese/compliance/management', 1, 'Compliance Management', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(31, 6, 'Compliance Analytics', '/diocese/compliance/analytics', 1, 'Compliance Analytics', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(32, 6, 'Compliance Reports', '/diocese/compliance/reports', 1, 'Compliance Reports', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(33, 7, 'Tithe Overview Dashboard', '/diocese/financial/tithe/overview', 1, 'Tithe Overview Dashboard', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(34, 7, 'Tithe Collection by Region', '/diocese/financial/tithe/regions', 1, 'Tithe Collection by Region', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(35, 7, 'Church Tithe Compliance', '/diocese/financial/tithe/compliance', 1, 'Church Tithe Compliance', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(36, 7, 'Tithe Payment Recording', '/diocese/financial/tithe/recording', 1, 'Tithe Payment Recording', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(37, 7, 'Tithe Reminders', '/diocese/financial/tithe/reminders', 1, 'Tithe Reminders', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(38, 7, 'Tithe Analytics', '/diocese/financial/tithe/analytics', 1, 'Tithe Analytics', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(42, 9, 'Allocation Programs', '/diocese/financial/allocations/programs', 1, 'Allocation Programs', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(43, 9, 'Disbursement Management', '/diocese/financial/allocations/disbursement', 1, 'Disbursement Management', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(44, 9, 'Allocation Requests', '/diocese/financial/allocations/requests', 1, 'Allocation Requests', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(45, 9, 'Allocation Analytics', '/diocese/financial/allocations/analytics', 1, 'Allocation Analytics', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(46, 10, 'Income Dashboard', '/diocese/financial/income/dashboard', 1, 'Income Dashboard', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(47, 10, 'Income Sources Management', '/diocese/financial/income/sources', 1, 'Income Sources Management', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(48, 10, 'Income Recording', '/diocese/financial/income/recording', 1, 'Income Recording', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(49, 10, 'Income Analytics', '/diocese/financial/income/analytics', 1, 'Income Analytics', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(50, 10, 'Income Reports', '/diocese/financial/income/reports', 1, 'Income Reports', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(51, 11, 'Expense Dashboard', '/diocese/financial/expenses/dashboard', 1, 'Expense Dashboard', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(52, 11, 'Expense Categories', '/diocese/financial/expenses/categories', 1, 'Expense Categories', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(53, 11, 'Expense Recording', '/diocese/financial/expenses/recording', 1, 'Expense Recording', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(54, 11, 'Expense Approval', '/diocese/financial/expenses/approval', 1, 'Expense Approval', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(55, 11, 'Expense Analytics', '/diocese/financial/expenses/analytics', 1, 'Expense Analytics', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(56, 12, 'Report Templates', '/diocese/financial/reports/templates', 1, 'Report Templates', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(57, 12, 'Generate Reports', '/diocese/financial/reports/generate', 1, 'Generate Reports', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(58, 12, 'Custom Report Builder', '/diocese/financial/reports/builder', 1, 'Custom Report Builder', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(59, 12, 'Reports Archive', '/diocese/financial/reports/archive', 1, 'Reports Archive', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(60, 12, 'Scheduled Reports', '/diocese/financial/reports/scheduled', 1, 'Scheduled Reports', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(61, 13, 'Initiative Planning', '/diocese/initiatives/planning', 1, 'Initiative Planning', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(62, 13, 'Initiative Management', '/diocese/initiatives/management', 1, 'Initiative Management', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(63, 13, 'Initiatives Analytics', '/diocese/initiatives/analytics', 1, 'Initiatives Analytics', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(64, 13, 'Initiatives Calendar', '/diocese/initiatives/calendar', 1, 'Initiatives Calendar', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(65, 13, 'Lower Level Initiatives', '/diocese/initiatives/lower-level', 1, 'Lower Level Initiatives', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(66, 14, 'Event Planning', '/diocese/events/planning', 1, 'Event Planning', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(67, 14, 'Event Execution', '/diocese/events/execution', 1, 'Event Execution', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(68, 14, 'Event Financials', '/diocese/events/financials', 1, 'Event Financials', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(69, 14, 'Event Feedback', '/diocese/events/feedback', 1, 'Event Feedback', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(70, 14, 'Events Calendar', '/diocese/events/calendar', 1, 'Events Calendar', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(71, 15, 'Calendar Views', '/diocese/calendar/views', 1, 'Calendar Views', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(72, 15, 'Calendar Management', '/diocese/calendar/management', 1, 'Calendar Management', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(73, 15, 'Calendar Synchronization', '/diocese/calendar/sync', 1, 'Calendar Synchronization', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(74, 15, 'Meeting Scheduler', '/diocese/calendar/meetings', 1, 'Meeting Scheduler', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(75, 15, 'Calendar Reports', '/diocese/calendar/reports', 1, 'Calendar Reports', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(76, 16, 'Message Management', '/diocese/communications/messaging', 1, 'Message Management', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(77, 16, 'Communication Tracking', '/diocese/communications/tracking', 1, 'Communication Tracking', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(78, 16, 'Hierarchical Messaging', '/diocese/communications/hierarchical', 1, 'Hierarchical Messaging', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(79, 16, 'Message Scheduling', '/diocese/communications/scheduling', 1, 'Message Scheduling', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(80, 16, 'Inbox Management', '/diocese/communications/inbox', 1, 'Inbox Management', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(81, 17, 'General Configuration', '/diocese/settings/general', 1, 'General Configuration', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(82, 17, 'System Administration', '/diocese/settings/admin', 1, 'System Administration', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(83, 17, 'Compliance Settings', '/diocese/settings/compliance', 1, 'Compliance Settings', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(84, 17, 'Notification Preferences', '/diocese/settings/notifications', 1, 'Notification Preferences', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(85, 17, 'Help and Support', '/diocese/settings/support', 1, 'Help and Support', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(94, 20, 'Training Programs', '/pastoral/training', 1, 'Training Programs management', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(95, 20, 'Mentorship Coordination', '/pastoral/mentorship', 1, 'Mentorship Coordination management', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(96, 20, 'Performance Evaluation', '/pastoral/evaluation', 1, 'Performance Evaluation management', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(97, 20, 'Continuing Education', '/pastoral/education', 1, 'Continuing Education management', '2026-01-22 16:42:58', '2026-01-22 16:42:58'),
(98, 20, 'Pastoral Transfers', '/pastoral/transfers', 1, 'Pastoral Transfers management', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(99, 21, 'Material Distribution', '/resources/materials', 1, 'Material Distribution management', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(100, 21, 'Financial Resources', '/resources/financial', 1, 'Financial Resources management', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(101, 22, 'Regional Conferences', '/programs/conferences', 1, 'Regional Conferences coordination', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(102, 22, 'Youth Rallies', '/programs/youth', 1, 'Youth Rallies coordination', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(103, 22, 'Women\'s Conventions', '/programs/women', 1, 'Women\'s Conventions coordination', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(104, 22, 'Men\'s Retreats', '/programs/men', 1, 'Men\'s Retreats coordination', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(105, 22, 'Evangelism Campaigns', '/programs/evangelism', 1, 'Evangelism Campaigns coordination', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(106, 22, 'Leadership Seminars', '/programs/leadership', 1, 'Leadership Seminars coordination', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(107, 23, 'Church Disputes', '/conflicts/church', 1, 'Church Disputes management', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(108, 23, 'Leadership Conflicts', '/conflicts/leadership', 1, 'Leadership Conflicts management', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(109, 23, 'Member Grievances', '/conflicts/grievances', 1, 'Member Grievances management', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(110, 23, 'Disciplinary Actions', '/conflicts/discipline', 1, 'Disciplinary Actions management', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(111, 23, 'Mediation Sessions', '/conflicts/mediation', 1, 'Mediation Sessions management', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(112, 24, 'Church Contributions', '/finances/contributions', 1, 'Church Contributions management', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(113, 24, 'Regional Expenses', '/finances/expenses', 1, 'Regional Expenses management', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(114, 24, 'Regional Financial Reports', '/finances/reports', 1, 'Regional financial summaries and reports', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(115, 25, 'Church Statistics', '/reporting/statistics', 1, 'Church Statistics management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(116, 25, 'Regional Performance', '/reporting/performance', 1, 'Regional Performance management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(117, 25, 'Diocese Submissions', '/reporting/diocese', 1, 'Diocese Submissions management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(118, 25, 'Annual Reports', '/reporting/annual', 1, 'Annual Reports management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(119, 25, 'Dashboard Analytics', '/reporting/analytics', 1, 'Dashboard Analytics management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(120, 26, 'Member Registration', '/members/registration', 1, 'Member Registration management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(121, 26, 'Member Directory', '/members/directory', 1, 'Member Directory management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(122, 26, 'Member Profiles', '/members/profiles', 1, 'Member Profiles management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(123, 26, 'Member Transfer', '/members/transfer', 1, 'Member Transfer management', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(124, 26, 'Member Reports', '/members/reports', 1, 'Member Reports management', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(125, 27, 'Demographics Tracking', '/demographics/tracking', 1, 'Demographics Tracking', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(126, 27, 'Spiritual Activities', '/demographics/activities', 1, 'Spiritual Activities', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(127, 27, 'Growth Analytics', '/demographics/analytics', 1, 'Growth Analytics', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(128, 27, 'Monthly Statistics', '/demographics/monthly-stats', 1, 'Monthly Statistics', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(129, 28, 'Service Attendance', '/attendance/services', 1, 'Service Attendance tracking', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(130, 28, 'Ministry Attendance', '/attendance/ministries', 1, 'Ministry Attendance tracking', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(131, 28, 'Special Events Attendance', '/attendance/events', 1, 'Special Events Attendance tracking', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(132, 28, 'Attendance Reports', '/attendance/reports', 1, 'Attendance Reports tracking', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(133, 29, 'Income Management', '/finance/income', 1, 'Income Management', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(134, 29, 'Expense Management', '/finance/expenses', 1, 'Expense Management', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(135, 29, 'Budget Management', '/finance/budget', 1, 'Budget Management', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(136, 29, 'Financial Reports', '/finance/reports', 1, 'Financial reports and summaries', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(137, 30, 'Tithe Calculation', '/diocesan/tithe/calculation', 1, 'Tithe Calculation', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(138, 30, 'Tithe Remittance', '/diocesan/tithe/remittance', 1, 'Tithe Remittance', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(139, 30, 'Compliance Status', '/diocesan/tithe/compliance', 1, 'Compliance Status', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(140, 30, 'Late Payment Alerts', '/diocesan/tithe/alerts', 1, 'Late Payment Alerts', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(141, 30, 'Tithe Reports', '/diocesan/tithe/reports', 1, 'Tithe Reports', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(142, 31, 'Youth Ministry', '/ministries/youth', 1, 'Youth Ministry coordination', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(143, 31, 'Women\'s Ministry', '/ministries/women', 1, 'Women\'s Ministry coordination', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(144, 31, 'Men\'s Ministry', '/ministries/men', 1, 'Men\'s Ministry coordination', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(145, 31, 'Children\'s Ministry', '/ministries/children', 1, 'Children\'s Ministry coordination', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(146, 31, 'Music Ministry', '/ministries/music', 1, 'Music Ministry coordination', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(147, 31, 'Prayer Groups', '/ministries/prayer', 1, 'Prayer Groups coordination', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(148, 31, 'Ministry Reports', '/ministries/reports', 1, 'Ministry Reports coordination', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(149, 32, 'Worship Planning', '/services/worship', 1, 'Worship Planning management', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(150, 32, 'Sermon Scheduling', '/services/sermons', 1, 'Sermon Scheduling management', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(151, 32, 'Music Coordination', '/services/music', 1, 'Music Coordination management', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(152, 32, 'Special Services', '/services/special', 1, 'Special Services management', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(153, 32, 'Service Calendar', '/services/calendar', 1, 'Service Calendar management', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(154, 33, 'Building Maintenance', '/facility/maintenance', 1, 'Building Maintenance', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(155, 33, 'Equipment Management', '/facility/equipment', 1, 'Equipment Management', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(156, 33, 'Cleaning Schedule', '/facility/cleaning', 1, 'Cleaning Schedule', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(157, 33, 'Security Management', '/facility/security', 1, 'Security Management', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(158, 33, 'Facility Booking', '/facility/booking', 1, 'Facility Booking', '2026-01-22 16:43:06', '2026-01-22 16:43:06'),
(159, 34, 'Church Announcements', '/communication/announcements', 1, 'Church Announcements', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(160, 34, 'Member Communication', '/communication/members', 1, 'Member Communication', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(161, 34, 'Bulletin Management', '/communication/bulletin', 1, 'Bulletin Management', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(162, 34, 'Event Notifications', '/communication/events', 1, 'Event Notifications', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(163, 34, 'SMS/Email Templates', '/communication/templates', 1, 'SMS/Email Templates', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(164, 35, 'Visitor Registration', '/visitors/registration', 1, 'Visitor Registration', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(165, 35, 'Follow-up Tracking', '/visitors/followup', 1, 'Follow-up Tracking', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(166, 35, 'Visitor Reports', '/visitors/reports', 1, 'Visitor Reports', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(167, 35, 'Conversion Tracking', '/visitors/conversion', 1, 'Conversion Tracking', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(168, 36, 'Counseling Records', '/pastoral/counseling', 1, 'Counseling Records', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(169, 36, 'Sick & Shut-in Visits', '/pastoral/visits', 1, 'Sick & Shut-in Visits', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(170, 36, 'Prayer Requests', '/pastoral/prayer', 1, 'Prayer Requests', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(171, 36, 'Member Concerns', '/pastoral/concerns', 1, 'Member Concerns', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(172, 36, 'Hospital Visits', '/pastoral/hospital', 1, 'Hospital Visits', '2026-01-22 16:43:07', '2026-01-22 16:43:07'),
(173, 37, 'Monthly Reporting', '/reports/monthly', 1, 'Monthly Reporting', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(174, 37, 'Compliance Reporting', '/reports/compliance', 1, 'Compliance Reporting', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(175, 37, 'Annual Reports', '/reports/annual', 1, 'Annual Reports', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(176, 37, 'Custom Reports', '/reports/custom', 1, 'Custom Reports', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(177, 37, 'Reports Archive', '/reports/archive', 1, 'Reports Archive', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(178, 38, 'Dashboard Overview', '/region/dashboard/', 1, 'Main region dashboard landing page with overview metrics', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(179, 20, 'Dashboard Overview', '/church/dashboard/', 1, 'Main church dashboard landing page with overview metrics', '2026-01-22 16:43:10', '2026-01-22 16:43:10'),
(180, 17, 'Budget settings', '/diocese/settings/budget-settings', 1, 'Budget settings', '2026-01-22 17:33:26', '2026-01-22 17:38:12'),
(181, 8, 'Budget approvals', '/diocese/budget-management/budget-approvals', 1, 'budget approvals', '2026-01-22 18:00:39', '2026-01-22 18:00:39'),
(182, 8, 'Budget Monitoring', '/diocese/budget-management/budget-monitoring', 1, 'Budget Monitoring', '2026-01-22 18:01:09', '2026-01-22 18:01:09'),
(183, 8, 'Budget Overview', '/diocese/budget-management/budget-overview', 1, 'Budget Overview', '2026-01-22 18:01:36', '2026-01-22 18:01:36'),
(185, 8, 'Budget Reports', '/diocese/budget-management/budget-reports', 1, NULL, '2026-01-22 18:02:56', '2026-01-22 18:02:56');

-- --------------------------------------------------------

--
-- Table structure for table `sub_submodules`
--

CREATE TABLE `sub_submodules` (
  `id` bigint UNSIGNED NOT NULL,
  `submodule_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_submodules`
--

INSERT INTO `sub_submodules` (`id`, `submodule_id`, `title`, `path`, `is_active`, `description`, `created_at`, `updated_at`) VALUES
(1, 12, 'Monthly Diocese Summary', '/diocese/reports/templates/monthly', 1, 'Monthly Diocese Summary', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(2, 12, 'Quarterly Performance', '/diocese/reports/templates/quarterly', 1, 'Quarterly Performance', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(3, 12, 'Annual Comprehensive', '/diocese/reports/templates/annual', 1, 'Annual Comprehensive', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(4, 13, 'Report Wizard', '/diocese/reports/builder/wizard', 1, 'Report Wizard', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(5, 13, 'Data Fields Selection', '/diocese/reports/builder/fields', 1, 'Data Fields Selection', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(6, 13, 'Visualization Options', '/diocese/reports/builder/visualization', 1, 'Visualization Options', '2026-01-22 16:42:48', '2026-01-22 16:42:48'),
(7, 29, 'Compliance Dashboard', '/diocese/compliance/overview/dashboard', 1, 'Compliance Dashboard', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(8, 29, 'Church Compliance List', '/diocese/compliance/overview/list', 1, 'Church Compliance List', '2026-01-22 16:42:49', '2026-01-22 16:42:49'),
(9, 29, 'Compliance Categories', '/diocese/compliance/overview/categories', 1, 'Compliance Categories', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(10, 30, 'Compliance Alerts', '/diocese/compliance/management/alerts', 1, 'Compliance Alerts', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(11, 30, 'Compliance Reminders', '/diocese/compliance/management/reminders', 1, 'Compliance Reminders', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(12, 30, 'Compliance Exceptions', '/diocese/compliance/management/exceptions', 1, 'Compliance Exceptions', '2026-01-22 16:42:50', '2026-01-22 16:42:50'),
(19, 42, 'Create Allocation Program', '/diocese/financial/allocations/programs/create', 1, 'Create Allocation Program', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(20, 42, 'Allocation Formula Setup', '/diocese/financial/allocations/programs/formula', 1, 'Allocation Formula Setup', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(21, 42, 'Program Approval', '/diocese/financial/allocations/programs/approval', 1, 'Program Approval', '2026-01-22 16:42:51', '2026-01-22 16:42:51'),
(22, 43, 'Disbursement Processing', '/diocese/financial/allocations/disbursement/processing', 1, 'Disbursement Processing', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(23, 43, 'Payment Tracking', '/diocese/financial/allocations/disbursement/tracking', 1, 'Payment Tracking', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(24, 43, 'Utilization Monitoring', '/diocese/financial/allocations/disbursement/utilization', 1, 'Utilization Monitoring', '2026-01-22 16:42:52', '2026-01-22 16:42:52'),
(25, 61, 'Create Initiative', '/diocese/initiatives/planning/create', 1, 'Create Initiative', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(26, 61, 'Initiative Types', '/diocese/initiatives/planning/types', 1, 'Initiative Types', '2026-01-22 16:42:53', '2026-01-22 16:42:53'),
(27, 61, 'Target Audience', '/diocese/initiatives/planning/audience', 1, 'Target Audience', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(28, 62, 'Registration Management', '/diocese/initiatives/management/registration', 1, 'Registration Management', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(29, 62, 'Participation Tracking', '/diocese/initiatives/management/participation', 1, 'Participation Tracking', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(30, 62, 'Communication', '/diocese/initiatives/management/communication', 1, 'Communication', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(31, 66, 'Create Event', '/diocese/events/planning/create', 1, 'Create Event', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(32, 66, 'Event Types', '/diocese/events/planning/types', 1, 'Event Types', '2026-01-22 16:42:54', '2026-01-22 16:42:54'),
(33, 66, 'Venue Management', '/diocese/events/planning/venues', 1, 'Venue Management', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(34, 67, 'Registration Management', '/diocese/events/execution/registration', 1, 'Registration Management', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(35, 67, 'Attendance Tracking', '/diocese/events/execution/attendance', 1, 'Attendance Tracking', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(36, 67, 'Event Communication', '/diocese/events/execution/communication', 1, 'Event Communication', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(37, 76, 'Compose Messages', '/diocese/communications/messaging/compose', 1, 'Compose Messages', '2026-01-22 16:42:55', '2026-01-22 16:42:55'),
(38, 76, 'Message Templates', '/diocese/communications/messaging/templates', 1, 'Message Templates', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(39, 76, 'Broadcast Messages', '/diocese/communications/messaging/broadcast', 1, 'Broadcast Messages', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(40, 77, 'Message Delivery', '/diocese/communications/tracking/delivery', 1, 'Message Delivery', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(41, 77, 'Communications History', '/diocese/communications/tracking/history', 1, 'Communications History', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(42, 77, 'Analytics', '/diocese/communications/tracking/analytics', 1, 'Analytics', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(43, 81, 'Diocese Information', '/diocese/settings/general/info', 1, 'Diocese Information', '2026-01-22 16:42:56', '2026-01-22 16:42:56'),
(44, 81, 'Communication Settings', '/diocese/settings/general/communication', 1, 'Communication Settings', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(45, 81, 'Financial Settings', '/diocese/settings/general/financial', 1, 'Financial Settings', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(46, 82, 'User Management', '/diocese/settings/admin/users', 1, 'User Management', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(47, 82, 'Security Settings', '/diocese/settings/admin/security', 1, 'Security Settings', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(48, 82, 'System Maintenance', '/diocese/settings/admin/maintenance', 1, 'System Maintenance', '2026-01-22 16:42:57', '2026-01-22 16:42:57'),
(55, 99, 'Literature Distribution', '/resources/materials/literature', 1, 'Literature Distribution', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(56, 99, 'Equipment Allocation', '/resources/materials/equipment', 1, 'Equipment Allocation', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(57, 99, 'Supply Management', '/resources/materials/supplies', 1, 'Supply Management', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(58, 100, 'Church Grants', '/resources/financial/grants', 1, 'Church Grants', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(59, 100, 'Emergency Funds', '/resources/financial/emergency', 1, 'Emergency Funds', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(60, 100, 'Development Funds', '/resources/financial/development', 1, 'Development Funds', '2026-01-22 16:42:59', '2026-01-22 16:42:59'),
(61, 112, 'Monthly Assessments', '/finances/contributions/assessments', 1, 'Monthly Assessments', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(62, 112, 'Special Offerings', '/finances/contributions/special', 1, 'Special Offerings', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(63, 112, 'Project Contributions', '/finances/contributions/projects', 1, 'Project Contributions', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(64, 113, 'Administrative Costs', '/finances/expenses/admin', 1, 'Administrative Costs', '2026-01-22 16:43:00', '2026-01-22 16:43:00'),
(65, 113, 'Program Expenses', '/finances/expenses/programs', 1, 'Program Expenses', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(66, 113, 'Infrastructure Costs', '/finances/expenses/infrastructure', 1, 'Infrastructure Costs', '2026-01-22 16:43:01', '2026-01-22 16:43:01'),
(67, 125, 'Sunday School Enrollment', '/demographics/tracking/sunday-school', 1, 'Sunday School Enrollment', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(68, 125, 'Youth Ministry Tracking', '/demographics/tracking/youth', 1, 'Youth Ministry Tracking', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(69, 125, 'Men\'s Fellowship', '/demographics/tracking/men', 1, 'Men\'s Fellowship', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(70, 125, 'Women\'s Ministry', '/demographics/tracking/women', 1, 'Women\'s Ministry', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(71, 125, 'Age Group Distribution', '/demographics/tracking/age-groups', 1, 'Age Group Distribution', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(72, 126, 'Baptism Records', '/demographics/activities/baptisms', 1, 'Baptism Records', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(73, 126, 'Communion Participation', '/demographics/activities/communion', 1, 'Communion Participation', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(74, 126, 'New Converts Tracking', '/demographics/activities/converts', 1, 'New Converts Tracking', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(75, 126, 'Member Departures', '/demographics/activities/departures', 1, 'Member Departures', '2026-01-22 16:43:02', '2026-01-22 16:43:02'),
(76, 133, 'Tithe Collection', '/finance/income/tithe', 1, 'Tithe Collection', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(77, 133, 'Offerings', '/finance/income/offerings', 1, 'Offerings', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(78, 133, 'Special Collections', '/finance/income/special', 1, 'Special Collections', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(79, 133, 'Other Income', '/finance/income/other', 1, 'Other Income', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(80, 134, 'Utility Bills', '/finance/expenses/utilities', 1, 'Utility Bills', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(81, 134, 'Ministry Expenses', '/finance/expenses/ministry', 1, 'Ministry Expenses', '2026-01-22 16:43:03', '2026-01-22 16:43:03'),
(82, 134, 'Maintenance Costs', '/finance/expenses/maintenance', 1, 'Maintenance Costs', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(83, 134, 'Pastoral Support', '/finance/expenses/pastoral', 1, 'Pastoral Support', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(84, 135, 'Budget Planning', '/finance/budget/planning', 1, 'Budget Planning', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(85, 135, 'Budget Tracking', '/finance/budget/tracking', 1, 'Budget Tracking', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(86, 135, 'Budget Reports', '/finance/budget/reports', 1, 'Budget Reports', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(87, 137, 'Monthly Income Summary', '/diocesan/tithe/calculation/income', 1, 'Monthly Income Summary', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(88, 137, 'Tithe Percentage Setup', '/diocesan/tithe/calculation/percentage', 1, 'Tithe Percentage Setup', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(89, 137, 'Auto-calculation', '/diocesan/tithe/calculation/auto', 1, 'Auto-calculation', '2026-01-22 16:43:04', '2026-01-22 16:43:04'),
(90, 138, 'Payment Recording', '/diocesan/tithe/remittance/payment', 1, 'Payment Recording', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(91, 138, 'Payment History', '/diocesan/tithe/remittance/history', 1, 'Payment History', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(92, 138, 'Payment Receipts', '/diocesan/tithe/remittance/receipts', 1, 'Payment Receipts', '2026-01-22 16:43:05', '2026-01-22 16:43:05'),
(93, 173, 'Statistical Report', '/reports/monthly/statistics', 1, 'Statistical Report', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(94, 173, 'Financial Summary', '/reports/monthly/financial', 1, 'Financial Summary', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(95, 173, 'Activities Report', '/reports/monthly/activities', 1, 'Activities Report', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(96, 173, 'Demographics Summary', '/reports/monthly/demographics', 1, 'Demographics Summary', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(97, 174, 'Tithe Compliance', '/reports/compliance/tithe', 1, 'Tithe Compliance', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(98, 174, 'Reporting Compliance', '/reports/compliance/reporting', 1, 'Reporting Compliance', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(99, 174, 'Activity Compliance', '/reports/compliance/activities', 1, 'Activity Compliance', '2026-01-22 16:43:08', '2026-01-22 16:43:08'),
(100, 82, 'module groups', '/diocese/settings/admin/module-groups', 1, 'new', '2026-01-22 17:29:47', '2026-01-22 17:29:47'),
(101, 82, 'modules', '/diocese/settings/admin/modules', 1, 'modules', '2026-01-22 17:30:13', '2026-01-22 17:30:13'),
(102, 82, 'Role management', '/diocese/settings/admin/role-management', 1, 'Role management', '2026-01-22 17:30:48', '2026-01-22 17:30:48'),
(103, 82, 'Permissions', '/diocese/settings/admin/permissions', 1, NULL, '2026-01-22 17:31:30', '2026-01-22 17:31:30'),
(104, 180, 'Budget Category', '/diocese/settings/budget-settings/budget-category', 1, 'Budget Category', '2026-01-22 17:36:25', '2026-01-22 17:38:43'),
(105, 180, 'Budget line', '/diocese/settings/budget-settings/budget-line', 1, 'Budget line', '2026-01-22 17:37:09', '2026-01-22 17:39:07'),
(106, 180, 'Budget Type', '/diocese/settings/budget-settings/budget-type', 1, 'budget type', '2026-01-22 17:37:49', '2026-01-22 17:39:34'),
(107, 181, 'Approval history', '/diocese/budget-management/budget-approvals/approval-history', 1, 'approval history', '2026-01-22 18:03:35', '2026-01-22 18:03:35'),
(108, 181, 'Approval workflow', '/diocese/budget-management/budget-approvals/approval-workflow', 1, NULL, '2026-01-22 18:04:07', '2026-01-22 18:04:07'),
(109, 181, 'Pending Approval', '/diocese/budget-management/budget-approvals/pending-approval', 1, NULL, '2026-01-22 18:04:30', '2026-01-22 18:04:30'),
(110, 182, 'Budget Adjustments', '/diocese/budget-management/budget-monitoring/budget-adjustments', 1, 'Budget Adjustments', '2026-01-22 18:04:54', '2026-01-22 18:04:54'),
(111, 182, 'Variance tracking', '/diocese/budget-management/budget-monitoring/variance-tracking', 1, 'Variance tracking', '2026-01-22 18:05:15', '2026-01-22 18:05:15'),
(112, 182, 'Variance Analysis', '/diocese/budget-management/budget-monitoring/variance-analysis', 1, NULL, '2026-01-22 18:05:38', '2026-01-22 18:05:38'),
(113, 183, 'All budgets', '/diocese/budget-management/budget-overview/all-budgets', 1, 'all budgets', '2026-01-22 18:06:01', '2026-01-22 18:06:01'),
(114, 183, 'Create budget', '/diocese/budget-management/budget-overview/create-budget', 1, 'creaing budgets', '2026-01-22 18:06:30', '2026-01-22 18:06:30'),
(115, 185, 'Budget summary', '/diocese/budget-management/budget-reports/budget-summary', 1, 'budget summary', '2026-01-22 18:07:47', '2026-01-22 18:07:47'),
(116, 185, 'Export reports', '/diocese/budget-management/budget-reports/export-reports', 1, 'export repots', '2026-01-22 18:08:18', '2026-01-22 18:08:18'),
(117, 185, 'Performance report', '/diocese/budget-management/budget-reports/performance-report', 1, NULL, '2026-01-22 18:08:36', '2026-01-22 18:08:36');

-- --------------------------------------------------------

--
-- Table structure for table `super_admin_configs`
--

CREATE TABLE `super_admin_configs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `primary_territory_id` bigint UNSIGNED NOT NULL,
  `global_access` tinyint(1) NOT NULL DEFAULT '1',
  `default_territory_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'diocese',
  `preferences` json DEFAULT NULL,
  `restricted_territories` json DEFAULT NULL,
  `restricted_modules` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_admin_configs`
--

INSERT INTO `super_admin_configs` (`id`, `user_id`, `primary_territory_id`, `global_access`, `default_territory_type`, `preferences`, `restricted_territories`, `restricted_modules`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 1, 'diocese', '{\"ui_theme\": \"light\", \"notifications\": {\"sms\": true, \"email\": true, \"system\": true}, \"dashboard_view\": \"diocese_overview\", \"items_per_page\": 20, \"default_reports\": [\"financial_summary\", \"membership_overview\"]}', NULL, NULL, '2026-01-22 16:42:41', '2026-01-22 16:42:41');

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint UNSIGNED NOT NULL,
  `ticket_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('account_issues','technical_support','how_to_guides','general_inquiry') COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` enum('low','medium','high','urgent') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `subject` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('open','in_progress','resolved','closed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `assigned_to` bigint UNSIGNED DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `resolved_by` bigint UNSIGNED DEFAULT NULL,
  `admin_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `telescope_entries`
--

CREATE TABLE `telescope_entries` (
  `sequence` bigint UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `family_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `should_display_on_index` tinyint(1) NOT NULL DEFAULT '1',
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `telescope_entries_tags`
--

CREATE TABLE `telescope_entries_tags` (
  `entry_uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `telescope_monitoring`
--

CREATE TABLE `telescope_monitoring` (
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `territories`
--

CREATE TABLE `territories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `territory_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_territory_id` bigint UNSIGNED DEFAULT NULL,
  `level` tinyint NOT NULL,
  `full_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `address` text COLLATE utf8mb4_unicode_ci,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `town` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `county` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `established_date` date DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `metadata` json DEFAULT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `territories`
--

INSERT INTO `territories` (`id`, `name`, `code`, `territory_type`, `parent_territory_id`, `level`, `full_path`, `is_active`, `address`, `phone`, `email`, `postal_code`, `town`, `county`, `latitude`, `longitude`, `established_date`, `description`, `metadata`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Christian Church International Kenya', 'CCI-KENYA', 'global', NULL, 0, 'Christian Church International Kenya', 1, 'P.O. Box 12345, Nairobi', '+254700123456', 'info@ccikenya.or.ke', NULL, 'Nairobi', 'Nairobi', NULL, NULL, '1990-01-01', 'Christian Church International Kenya - National Organization', NULL, NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(2, 'Makueni West Diocese', 'CCI-MWD', 'diocese', 1, 1, 'Christian Church International Kenya > Makueni West Diocese', 1, 'P.O. Box 234, Wote', '+254712345678', 'info@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.88610000, 37.62880000, '2010-03-15', 'Makueni West Diocese covering western parts of Makueni County under CCI', NULL, NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(3, 'Sultan Hamud Region', 'CCI-MWD-SHR', 'region', 2, 2, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region', 1, 'P.O. Box 100, Sultan Hamud', '+254797806292', 'sultan@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.80000000, 37.60000000, '2010-03-15', 'Sultan Hamud Region covering Sultan Hamud area with 24 churches', '{\"spouse_phone\": \"0729159342\", \"overseer_name\": \"Rev. Titus Kenzi\", \"churches_count\": 24, \"overseer_phone\": \"0797806292\", \"overseer_spouse\": \"Esther Mutiso\"}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(4, 'Kilungu Region', 'CCI-MWD-KLG', 'region', 2, 2, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region', 1, 'P.O. Box 101, Kilungu', '+254734892294', 'kilungu@makueniwestdiocese.or.ke', NULL, 'Kilungu', 'Makueni', -1.90000000, 37.70000000, '2010-03-15', 'Kilungu Region covering Kilungu area with 12 churches', '{\"spouse_phone\": \"0736648842\", \"overseer_name\": \"Rev. Philip Mutiso\", \"churches_count\": 12, \"overseer_phone\": \"0734892294\", \"overseer_spouse\": \"Peninah Philip\"}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(5, 'Kalamba Region', 'CCI-MWD-KLB', 'region', 2, 2, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region', 1, 'P.O. Box 102, Kalamba', '+254723711634', 'kalamba@makueniwestdiocese.or.ke', NULL, 'Kalamba', 'Makueni', -2.00000000, 37.80000000, '2010-03-15', 'Kalamba Region covering Kalamba area with 13 churches and 2 fellowships', '{\"spouse_phone\": \"0713025322\", \"overseer_name\": \"Rev. Christopher Owuor Misori\", \"churches_count\": 15, \"overseer_phone\": \"0723711634\", \"overseer_spouse\": \"Pst. Beatrice Owuor\"}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(6, 'Kajiado South Region', 'CCI-MWD-KJS', 'region', 2, 2, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region', 1, 'P.O. Box 103, Emali', '+254718800398', 'kajiado@makueniwestdiocese.or.ke', NULL, 'Emali', 'Kajiado', -2.10000000, 37.90000000, '2010-03-15', 'Kajiado South Region covering Kajiado South area with 8 churches', '{\"spouse_phone\": \"0728726946\", \"overseer_name\": \"Prof. Rev. Moses Makonjio Okello\", \"churches_count\": 8, \"overseer_phone\": \"0718800398\", \"overseer_spouse\": \"Ms. Roselidah Okello\"}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(7, 'Mumela Region', 'CCI-MWD-MML', 'region', 2, 2, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region', 1, 'P.O. Box 104, Mumela', '+254725973875', 'mumela@makueniwestdiocese.or.ke', NULL, 'Mumela', 'Makueni', -2.20000000, 38.00000000, '2010-03-15', 'Mumela Region covering Mumela area with 11 churches', '{\"spouse_phone\": \"0727297257\", \"overseer_name\": \"Rev. Dishon Maweu\", \"churches_count\": 11, \"overseer_phone\": \"0725973875\", \"overseer_spouse\": \"Lilian Dishon\"}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(8, 'Kilungu Subregion', 'CCI-MWD-KLB-SR01', 'subregion', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > Kilungu Subregion', 1, 'P.O. Box 183, Kibwezi', '+254777921707', 'kilungusubregion@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.77700000, 37.77000000, '2012-06-01', 'Kilungu Subregion subregion', NULL, NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(9, 'Kalamba Central Subregion', 'CCI-MWD-KLB-SR02', 'subregion', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > Kalamba Central Subregion', 1, 'P.O. Box 107, Sultan Hamud', '+254797962512', 'kalambacentralsubregion@makueniwestdiocese.or.ke', NULL, 'Kibwezi', 'Makueni', -1.77800000, 37.51000000, '2012-06-01', 'Kalamba Central Subregion subregion', NULL, NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(10, 'Mbitini Subregion', 'CCI-MWD-KLB-SR03', 'subregion', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > Mbitini Subregion', 1, 'P.O. Box 174, Sultan Hamud', '+254762038770', 'mbitinisubregion@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.73000000, 37.72600000, '2012-06-01', 'Mbitini Subregion subregion', NULL, NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(11, 'Sultan Hamud Central Subregion', 'CCI-MWD-SHR-SR01', 'subregion', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > Sultan Hamud Central Subregion', 1, 'P.O. Box 171, Emali', '+254734258654', 'sultanhamudcentralsubregion@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.73400000, 37.58900000, '2012-06-01', 'Sultan Hamud Central Subregion subregion', NULL, NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(12, 'Kibwezi Subregion', 'CCI-MWD-SHR-SR02', 'subregion', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > Kibwezi Subregion', 1, 'P.O. Box 134, Emali', '+254733319480', 'kibwezisubregion@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.91500000, 37.61600000, '2012-06-01', 'Kibwezi Subregion subregion', NULL, NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(13, 'CCI SULTAN HAMUD', 'CCI-MWD-SHR-001', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI SULTAN HAMUD', 1, 'P.O. Box 867, Kibwezi', '+254730482987', 'sultanhamud@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.88300000, 37.68600000, '2015-11-25', 'CCI Church community serving the Kibwezi area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 191}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(14, 'CCI UPETE', 'CCI-MWD-SHR-002', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI UPETE', 1, 'P.O. Box 283, Sultan Hamud', '+254731066222', 'upete@makueniwestdiocese.or.ke', NULL, 'Kibwezi', 'Makueni', -1.98000000, 37.73100000, '2008-06-20', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 368}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(15, 'CCI MALILI', 'CCI-MWD-SHR-003', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MALILI', 1, 'P.O. Box 727, Makindu', '+254749646250', 'malili@makueniwestdiocese.or.ke', NULL, 'Kibwezi', 'Makueni', -1.86300000, 37.69400000, '2008-06-20', 'CCI Church community serving the Emali area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 236}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(16, 'CCI MUAMBANI', 'CCI-MWD-SHR-004', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MUAMBANI', 1, 'P.O. Box 190, Emali', '+254766708340', 'muambani@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.86100000, 37.67900000, '2012-08-05', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 359}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(17, 'CCI KASIKEU', 'CCI-MWD-SHR-005', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI KASIKEU', 1, 'P.O. Box 571, Sultan Hamud', '+254718041320', 'kasikeu@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.95800000, 37.74400000, '2012-08-05', 'CCI Church community serving the Kibwezi area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 243}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(18, 'CCI ILBISSIL', 'CCI-MWD-SHR-006', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI ILBISSIL', 1, 'P.O. Box 793, Sultan Hamud', '+254722452629', 'ilbissil@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.90600000, 37.73400000, '2010-03-10', 'CCI Church community serving the Kibwezi area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 181}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(19, 'CCI MWANYANI', 'CCI-MWD-SHR-007', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MWANYANI', 1, 'P.O. Box 948, Kibwezi', '+254787980417', 'mwanyani@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.85700000, 37.68200000, '2012-08-05', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 94}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(20, 'CCI MASAA', 'CCI-MWD-SHR-008', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MASAA', 1, 'P.O. Box 513, Sultan Hamud', '+254740590188', 'masaa@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.97000000, 37.66800000, '2012-08-05', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 353}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(21, 'CCI MUTYAMBUA', 'CCI-MWD-SHR-009', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MUTYAMBUA', 1, 'P.O. Box 560, Makindu', '+254757050473', 'mutyambua@makueniwestdiocese.or.ke', NULL, 'Kibwezi', 'Makueni', -1.99400000, 37.65600000, '2018-02-14', 'CCI Church community serving the Emali area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 273}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(22, 'CCI MLOLONGO', 'CCI-MWD-SHR-010', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MLOLONGO', 1, 'P.O. Box 139, Makindu', '+254787118906', 'mlolongo@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.91700000, 37.72600000, '2005-01-15', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 260}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(23, 'CCI KATIVANI', 'CCI-MWD-SHR-011', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI KATIVANI', 1, 'P.O. Box 629, Emali', '+254750948705', 'kativani@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.91100000, 37.72300000, '2005-01-15', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 354}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(24, 'CCI MBIINI', 'CCI-MWD-SHR-012', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MBIINI', 1, 'P.O. Box 643, Kibwezi', '+254789343254', 'mbiini@makueniwestdiocese.or.ke', NULL, 'Kibwezi', 'Makueni', -1.93500000, 37.67300000, '2015-11-25', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 493}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(25, 'CCI MBULUTINI', 'CCI-MWD-SHR-013', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MBULUTINI', 1, 'P.O. Box 782, Kibwezi', '+254742631406', 'mbulutini@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.88100000, 37.70800000, '2018-02-14', 'CCI Church community serving the Kibwezi area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 95}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(26, 'CCI ARROI', 'CCI-MWD-SHR-014', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI ARROI', 1, 'P.O. Box 265, Emali', '+254743452041', 'arroi@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.95400000, 37.68400000, '2012-08-05', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 110}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(27, 'CCI MUAMBWANI', 'CCI-MWD-SHR-015', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MUAMBWANI', 1, 'P.O. Box 24, Kibwezi', '+254712057339', 'muambwani@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.87500000, 37.68100000, '2018-02-14', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 411}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(28, 'CCI MIKUINI', 'CCI-MWD-SHR-016', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MIKUINI', 1, 'P.O. Box 705, Makindu', '+254777971076', 'mikuini@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.91100000, 37.66500000, '2018-02-14', 'CCI Church community serving the Emali area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 457}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(29, 'CCI OLRISYENYEK', 'CCI-MWD-SHR-017', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI OLRISYENYEK', 1, 'P.O. Box 848, Emali', '+254781958332', 'olrisyenyek@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.92300000, 37.73000000, '2005-01-15', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 248}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(30, 'CCI OLMAKARIKARA', 'CCI-MWD-SHR-018', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI OLMAKARIKARA', 1, 'P.O. Box 250, Emali', '+254751857220', 'olmakarikara@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.98300000, 37.70000000, '2008-06-20', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 143}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(31, 'CCI AMBOSELI', 'CCI-MWD-SHR-019', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI AMBOSELI', 1, 'P.O. Box 717, Sultan Hamud', '+254716614922', 'amboseli@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.95100000, 37.67100000, '2015-11-25', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 130}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(32, 'CCI EMISIGIYO', 'CCI-MWD-SHR-020', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI EMISIGIYO', 1, 'P.O. Box 532, Emali', '+254717211360', 'emisigiyo@makueniwestdiocese.or.ke', NULL, 'Emali', 'Makueni', -1.87800000, 37.69100000, '2015-11-25', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 194}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(33, 'CCI MATIKU', 'CCI-MWD-SHR-021', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MATIKU', 1, 'P.O. Box 703, Kibwezi', '+254771128080', 'matiku@makueniwestdiocese.or.ke', NULL, 'Kibwezi', 'Makueni', -1.91100000, 37.67200000, '2012-08-05', 'CCI Church community serving the Kibwezi area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 106}', NULL, NULL, '2026-01-22 16:42:39', '2026-01-22 16:42:39', NULL),
(34, 'CCI NANING\'O', 'CCI-MWD-SHR-022', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI NANING\'O', 1, 'P.O. Box 629, Makindu', '+254784435338', 'naningo@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.91600000, 37.73600000, '2010-03-10', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 361}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(35, 'CCI KIUANI', 'CCI-MWD-SHR-023', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI KIUANI', 1, 'P.O. Box 422, Emali', '+254752731988', 'kiuani@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.86000000, 37.67400000, '2008-06-20', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 277}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(36, 'CCI KITENGELA', 'CCI-MWD-SHR-024', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI KITENGELA', 1, 'P.O. Box 828, Sultan Hamud', '+254761582817', 'kitengela@makueniwestdiocese.or.ke', NULL, 'Kibwezi', 'Makueni', -1.97700000, 37.73700000, '2010-03-10', 'CCI Church community serving the Kibwezi area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 103}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(37, 'CCI MASAMUKYE', 'CCI-MWD-SHR-025', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI MASAMUKYE', 1, 'P.O. Box 539, Kibwezi', '+254768865651', 'masamukye@makueniwestdiocese.or.ke', NULL, 'Makindu', 'Makueni', -1.86800000, 37.73700000, '2012-08-05', 'CCI Church community serving the Sultan Hamud area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 324}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(38, 'CCI NABLA', 'CCI-MWD-SHR-026', 'church', 3, 3, 'Christian Church International Kenya > Makueni West Diocese > Sultan Hamud Region > CCI NABLA', 1, 'P.O. Box 579, Sultan Hamud', '+254778934382', 'nabla@makueniwestdiocese.or.ke', NULL, 'Sultan Hamud', 'Makueni', -1.97200000, 37.67500000, '2005-01-15', 'CCI Church community serving the Emali area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 321}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(39, 'CCI KALAMBA', 'CCI-MWD-KLB-001', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI KALAMBA', 1, 'P.O. Box 107, Kathonzweni', '+254779460345', 'kalamba@makueniwestdiocese.or.ke', NULL, 'Kalamba', 'Makueni', -1.96600000, 37.70000000, '2012-08-05', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 169}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(40, 'CCI UPENDO', 'CCI-MWD-KLB-002', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI UPENDO', 1, 'P.O. Box 159, Kathonzweni', '+254789027489', 'upendo@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.95800000, 37.66700000, '2010-03-10', 'CCI Church community serving the Kalamba area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 171}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(41, 'CCI MAKUTANO', 'CCI-MWD-KLB-003', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI MAKUTANO', 1, 'P.O. Box 965, Wote', '+254765496087', 'makutano@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.99700000, 37.66900000, '2008-06-20', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 123}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(42, 'CCI MATILIKU', 'CCI-MWD-KLB-004', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI MATILIKU', 1, 'P.O. Box 471, Wote', '+254733737314', 'matiliku@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.88300000, 37.67600000, '2012-08-05', 'CCI Church community serving the Kalamba area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 64}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(43, 'CCI MATHANGUNI', 'CCI-MWD-KLB-005', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI MATHANGUNI', 1, 'P.O. Box 751, Wote', '+254779613825', 'mathanguni@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.87300000, 37.65500000, '2008-06-20', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 469}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(44, 'CCI KIKUI', 'CCI-MWD-KLB-006', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI KIKUI', 1, 'P.O. Box 925, Kalamba', '+254724271945', 'kikui@makueniwestdiocese.or.ke', NULL, 'Kalamba', 'Makueni', -1.94200000, 37.73300000, '2012-08-05', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 449}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(45, 'CCI KALAANI', 'CCI-MWD-KLB-007', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI KALAANI', 1, 'P.O. Box 697, Kalamba', '+254777547571', 'kalaani@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.89000000, 37.73400000, '2018-02-14', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 471}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(46, 'CCI KIKWASUNI', 'CCI-MWD-KLB-008', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI KIKWASUNI', 1, 'P.O. Box 44, Kathonzweni', '+254770568145', 'kikwasuni@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.94600000, 37.70600000, '2012-08-05', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 412}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(47, 'CCI KYAU', 'CCI-MWD-KLB-009', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI KYAU', 1, 'P.O. Box 538, Wote', '+254745275002', 'kyau@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.98800000, 37.65800000, '2005-01-15', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 305}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(48, 'CCI WELOVEA', 'CCI-MWD-KLB-010', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI WELOVEA', 1, 'P.O. Box 244, Kalamba', '+254710795420', 'welovea@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.94200000, 37.72500000, '2010-03-10', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 480}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(49, 'CCI YUMBANI', 'CCI-MWD-KLB-011', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI YUMBANI', 1, 'P.O. Box 97, Kathonzweni', '+254794380387', 'yumbani@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.95800000, 37.70300000, '2015-11-25', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 94}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(50, 'CCI MUTULANI', 'CCI-MWD-KLB-012', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI MUTULANI', 1, 'P.O. Box 681, Kathonzweni', '+254730447749', 'mutulani@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.97400000, 37.71800000, '2012-08-05', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 78}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(51, 'CCI ISAMBANI', 'CCI-MWD-KLB-013', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI ISAMBANI', 1, 'P.O. Box 101, Wote', '+254757992684', 'isambani@makueniwestdiocese.or.ke', NULL, 'Kalamba', 'Makueni', -1.89200000, 37.73400000, '2010-03-10', 'CCI Church community serving the Kalamba area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 168}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(52, 'CCI KAWALA', 'CCI-MWD-KLB-014', 'church', 5, 3, 'Christian Church International Kenya > Makueni West Diocese > Kalamba Region > CCI KAWALA', 1, 'P.O. Box 372, Kathonzweni', '+254727523839', 'kawala@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.85000000, 37.70500000, '2008-06-20', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 483}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(53, 'CCI A/LIFE', 'CCI-MWD-MML-001', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI A/LIFE', 1, 'P.O. Box 683, Mumela', '+254755359435', 'alife@makueniwestdiocese.or.ke', NULL, 'Mumela', 'Makueni', -1.90100000, 37.68900000, '2010-03-10', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 71}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(54, 'CCI KITHEINI', 'CCI-MWD-MML-002', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI KITHEINI', 1, 'P.O. Box 571, Mumela', '+254776366755', 'kitheini@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.97100000, 37.65600000, '2018-02-14', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 186}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(55, 'CCI BHC', 'CCI-MWD-MML-003', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI BHC', 1, 'P.O. Box 211, Mumela', '+254761298770', 'bhc@makueniwestdiocese.or.ke', NULL, 'Mumela', 'Makueni', -1.99300000, 37.71300000, '2005-01-15', 'CCI Church community serving the Mumela area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 251}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(56, 'CCI KALUMBI', 'CCI-MWD-MML-004', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI KALUMBI', 1, 'P.O. Box 584, Wote', '+254731110783', 'kalumbi@makueniwestdiocese.or.ke', NULL, 'Mumela', 'Makueni', -1.93300000, 37.72400000, '2018-02-14', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 161}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(57, 'CCI MUTITU', 'CCI-MWD-MML-005', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI MUTITU', 1, 'P.O. Box 854, Kathonzweni', '+254792230874', 'mutitu@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.87900000, 37.71100000, '2005-01-15', 'CCI Church community serving the Mumela area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 51}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(58, 'CCI MATWIKU', 'CCI-MWD-MML-006', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI MATWIKU', 1, 'P.O. Box 117, Mumela', '+254767394570', 'matwiku@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.89000000, 37.67100000, '2018-02-14', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 439}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(59, 'CCI MWAANI', 'CCI-MWD-MML-007', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI MWAANI', 1, 'P.O. Box 595, Mumela', '+254714263839', 'mwaani@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.91700000, 37.73500000, '2015-11-25', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 499}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(60, 'CCI MALINDI', 'CCI-MWD-MML-008', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI MALINDI', 1, 'P.O. Box 216, Kathonzweni', '+254780680231', 'malindi@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.97100000, 37.70300000, '2012-08-05', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 408}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(61, 'CCI KATULYE', 'CCI-MWD-MML-009', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI KATULYE', 1, 'P.O. Box 852, Kathonzweni', '+254731780897', 'katulye@makueniwestdiocese.or.ke', NULL, 'Mumela', 'Makueni', -1.96600000, 37.75000000, '2012-08-05', 'CCI Church community serving the Kathonzweni area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 139}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(62, 'CCI MUANGINI', 'CCI-MWD-MML-010', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI MUANGINI', 1, 'P.O. Box 737, Wote', '+254756019015', 'muangini@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.99400000, 37.68700000, '2005-01-15', 'CCI Church community serving the Mumela area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 289}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(63, 'CCI SINAI', 'CCI-MWD-MML-011', 'church', 7, 3, 'Christian Church International Kenya > Makueni West Diocese > Mumela Region > CCI SINAI', 1, 'P.O. Box 251, Mumela', '+254766892279', 'sinai@makueniwestdiocese.or.ke', NULL, 'Kathonzweni', 'Makueni', -1.94900000, 37.65400000, '2018-02-14', 'CCI Church community serving the Mumela area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 319}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(64, 'CCI MITINI', 'CCI-MWD-KLG-001', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI MITINI', 1, 'P.O. Box 548, Kilungu', '+254798291516', 'mitini@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.96700000, 37.69600000, '2010-03-10', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 71}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(65, 'CCI WAUTU', 'CCI-MWD-KLG-002', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI WAUTU', 1, 'P.O. Box 435, Kilungu', '+254723704954', 'wautu@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.99100000, 37.72300000, '2015-11-25', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 195}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(66, 'CCI KYAMBEKE', 'CCI-MWD-KLG-003', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI KYAMBEKE', 1, 'P.O. Box 72, Wote', '+254751958497', 'kyambeke@makueniwestdiocese.or.ke', NULL, 'Kilungu', 'Makueni', -1.94000000, 37.72000000, '2005-01-15', 'CCI Church community serving the Kilungu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 280}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(67, 'CCI NDIANI', 'CCI-MWD-KLG-004', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI NDIANI', 1, 'P.O. Box 188, Wote', '+254792988621', 'ndiani@makueniwestdiocese.or.ke', NULL, 'Kilungu', 'Makueni', -1.98400000, 37.69900000, '2008-06-20', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 393}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(68, 'CCI GRACE VALLEY', 'CCI-MWD-KLG-005', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI GRACE VALLEY', 1, 'P.O. Box 50, Wote', '+254781576305', 'gracevalley@makueniwestdiocese.or.ke', NULL, 'Kilungu', 'Makueni', -1.97500000, 37.70300000, '2008-06-20', 'CCI Church community serving the Kilungu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 360}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(69, 'CCI IIANI', 'CCI-MWD-KLG-006', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI IIANI', 1, 'P.O. Box 839, Kilungu', '+254774719607', 'iiani@makueniwestdiocese.or.ke', NULL, 'Kilungu', 'Makueni', -1.89000000, 37.66600000, '2012-08-05', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 136}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(70, 'CCI KALIVIA', 'CCI-MWD-KLG-007', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI KALIVIA', 1, 'P.O. Box 32, Wote', '+254735826721', 'kalivia@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.91600000, 37.74600000, '2008-06-20', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 136}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(71, 'CCI BEULAH', 'CCI-MWD-KLG-008', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI BEULAH', 1, 'P.O. Box 791, Kilungu', '+254721190797', 'beulah@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.86000000, 37.67900000, '2005-01-15', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 317}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(72, 'CCI NZUKINI', 'CCI-MWD-KLG-009', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI NZUKINI', 1, 'P.O. Box 69, Kilungu', '+254771244484', 'nzukini@makueniwestdiocese.or.ke', NULL, 'Kilungu', 'Makueni', -1.94700000, 37.73200000, '2005-01-15', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 269}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(73, 'CCI ENGAVU', 'CCI-MWD-KLG-010', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI ENGAVU', 1, 'P.O. Box 675, Wote', '+254735349979', 'engavu@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.90300000, 37.66800000, '2005-01-15', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 79}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(74, 'CCI KITHIONI', 'CCI-MWD-KLG-011', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI KITHIONI', 1, 'P.O. Box 359, Wote', '+254774019295', 'kithioni@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.89300000, 37.72500000, '2008-06-20', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 298}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(75, 'CCI BETHSAIDA', 'CCI-MWD-KLG-012', 'church', 4, 3, 'Christian Church International Kenya > Makueni West Diocese > Kilungu Region > CCI BETHSAIDA', 1, 'P.O. Box 473, Kilungu', '+254727431203', 'bethsaida@makueniwestdiocese.or.ke', NULL, 'Wote', 'Makueni', -1.88000000, 37.68900000, '2010-03-10', 'CCI Church community serving the Wote area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 307}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(76, 'CCI EMALI', 'CCI-MWD-KJS-001', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI EMALI', 1, 'P.O. Box 502, Loitokitok', '+254771156732', 'emali@makueniwestdiocese.or.ke', NULL, 'Emali', 'Kajiado', -1.95300000, 37.73200000, '2008-06-20', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 351}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(77, 'CCI KIMANA', 'CCI-MWD-KJS-002', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI KIMANA', 1, 'P.O. Box 451, Loitokitok', '+254741313881', 'kimana@makueniwestdiocese.or.ke', NULL, 'Kimana', 'Kajiado', -1.91300000, 37.65300000, '2012-08-05', 'CCI Church community serving the Kimana area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 364}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL);
INSERT INTO `territories` (`id`, `name`, `code`, `territory_type`, `parent_territory_id`, `level`, `full_path`, `is_active`, `address`, `phone`, `email`, `postal_code`, `town`, `county`, `latitude`, `longitude`, `established_date`, `description`, `metadata`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(78, 'CCI SIMBA CEMENT', 'CCI-MWD-KJS-003', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI SIMBA CEMENT', 1, 'P.O. Box 596, Makindu', '+254750704800', 'simbacement@makueniwestdiocese.or.ke', NULL, 'Loitokitok', 'Kajiado', -1.97900000, 37.75000000, '2008-06-20', 'CCI Church community serving the Loitokitok area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 499}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(79, 'CCI LOITOKITOK', 'CCI-MWD-KJS-004', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI LOITOKITOK', 1, 'P.O. Box 352, Makindu', '+254784296363', 'loitokitok@makueniwestdiocese.or.ke', NULL, 'Loitokitok', 'Kajiado', -1.87000000, 37.69200000, '2005-01-15', 'CCI Church community serving the Kimana area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 173}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(80, 'CCI MAKINDU', 'CCI-MWD-KJS-005', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI MAKINDU', 1, 'P.O. Box 404, Makindu', '+254713122289', 'makindu@makueniwestdiocese.or.ke', NULL, 'Loitokitok', 'Kajiado', -1.92000000, 37.67500000, '2005-01-15', 'CCI Church community serving the Emali area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 306}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(81, 'CCI ISINET', 'CCI-MWD-KJS-006', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI ISINET', 1, 'P.O. Box 749, Loitokitok', '+254795755633', 'isinet@makueniwestdiocese.or.ke', NULL, 'Kimana', 'Kajiado', -1.97500000, 37.71600000, '2018-02-14', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 286}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(82, 'CCI MAKINDU', 'CCI-MWD-KJS-007', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI MAKINDU', 1, 'P.O. Box 49, Loitokitok', '+254772503500', 'makindu@makueniwestdiocese.or.ke', NULL, 'Emali', 'Kajiado', -1.90400000, 37.74200000, '2018-02-14', 'CCI Church community serving the Makindu area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 307}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL),
(83, 'CCI NDUNGUNI', 'CCI-MWD-KJS-008', 'church', 6, 3, 'Christian Church International Kenya > Makueni West Diocese > Kajiado South Region > CCI NDUNGUNI', 1, 'P.O. Box 558, Loitokitok', '+254746962424', 'ndunguni@makueniwestdiocese.or.ke', NULL, 'Loitokitok', 'Kajiado', -1.93400000, 37.67800000, '2018-02-14', 'CCI Church community serving the Kimana area', '{\"facilities\": [\"sanctuary\", \"fellowship_hall\"], \"denomination\": \"Christian Church International\", \"service_times\": {\"sunday_evening\": \"16:00\", \"sunday_morning\": \"09:00\", \"wednesday_prayer\": \"18:00\"}, \"membership_estimate\": 414}', NULL, NULL, '2026-01-22 16:42:40', '2026-01-22 16:42:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `firstname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lastname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_id` bigint UNSIGNED DEFAULT NULL,
  `employee_code` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pin` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pin_changed_at` timestamp NULL DEFAULT NULL,
  `failed_pin_attempts` tinyint NOT NULL DEFAULT '0',
  `pin_locked_until` timestamp NULL DEFAULT NULL,
  `status` enum('active','inactive','suspended') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `login_attempts` int NOT NULL DEFAULT '0',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `password_changed_at` timestamp NULL DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT '0',
  `password_expires_at` timestamp NULL DEFAULT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `lastname`, `username`, `email`, `phone`, `position`, `role_id`, `employee_code`, `email_verified_at`, `password`, `pin`, `pin_changed_at`, `failed_pin_attempts`, `pin_locked_until`, `status`, `login_attempts`, `last_login_at`, `password_changed_at`, `must_change_password`, `password_expires_at`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Joshua', 'John', 'jjohn.admin', 'joshujohn03@gmail.com', '+254700000001', 'System Administrator', 1, '000001', NULL, '$2y$12$Rzjj1oWbwhD.Zsg4yu76LeahvAwCvSfEZfTlWaGeK49RGRlTZ0tKy', '$2y$12$EYpP4NNAfZuS0WqJRJaJUuMhv5wQyT58UIXyc39.Lb9edRJ6o5Wn.', '2026-01-22 16:42:41', 0, NULL, 'active', 0, '2026-01-23 08:44:53', '2026-01-22 16:42:41', 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:41', '2026-01-23 08:44:53'),
(2, 'David', 'Mutua', 'bishop.mutua', 'bishop@makueniwestdiocese.or.ke', '+254712345678', 'Bishop', 2, '100001', NULL, '$2y$12$wdkhCrYQmoDv5IJJby/Uo.sLUD0FQn9aUUGqrNe3BtS.y.ch1JPjq', '$2y$12$EBSBS74VwtFcks4enSNGzeFk0nlyKw.Np4QE1mqccDVVLkWu73GN2', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:42', '2026-01-22 16:42:42'),
(3, 'Regional', 'Overseer Sultan Hamud Region', 'overseer.sultanhamudregion', 'sultanhamudregion.overseer@makueniwestdiocese.or.ke', '+254792222277', 'Regional Overseer', 7, '500001', NULL, '$2y$12$cRH3NJiGfnf/3Xi1yoBbc.5JSF3AardcDoq2vrCSNxy1KmQUKO.z6', '$2y$12$2Y0txK0AmgYMXtD6z2o1veERXCoIL2Pl7trdS0U8IoEcuG5fMSwYi', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:42', '2026-01-22 16:42:42'),
(4, 'Regional', 'Overseer Kilungu Region', 'overseer.kilunguregion', 'kilunguregion.overseer@makueniwestdiocese.or.ke', '+254712734692', 'Regional Overseer', 7, '500002', NULL, '$2y$12$lOYF50qT9zpKIoYGp9PjrOoeiOMDfGPFhih/x0EAPIC6ZxmrEV2Dy', '$2y$12$BQhFzxat66NtNJUL1JgbPu1RiVauyIXuE.owZ9XXn40qqmAqckLJ2', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:43', '2026-01-22 16:42:43'),
(5, 'Pastor', 'Sample 13', 'pastor.13', 'pastor.church13@makueniwestdiocese.or.ke', '+254797758943', 'Senior Pastor', 10, '600001', NULL, '$2y$12$VDwvJkPPRvUxX38E35Qt7.u0Q3DGaZkrq6E94L29yFsZPU55dkzT6', '$2y$12$nTICyR3Qz3TbBSLYbkJZtuVCZ2saAQLMvaROOXW3qKQCV63WRmUs.', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:44', '2026-01-22 16:42:44'),
(6, 'Pastor', 'Sample 14', 'pastor.14', 'pastor.church14@makueniwestdiocese.or.ke', '+254738611699', 'Senior Pastor', 10, '600002', NULL, '$2y$12$g7v0fsdKE5MD9KfIHurOJO3sVjvaXkwebMxWhJpCOQik/RBhCmZHm', '$2y$12$7tum395jbNaxaGdvpuVS7enqxurkM8PiZ9a.SrFulyIbGd/JkBQCi', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:44', '2026-01-22 16:42:44'),
(7, 'Pastor', 'Sample 15', 'pastor.15', 'pastor.church15@makueniwestdiocese.or.ke', '+254780202492', 'Senior Pastor', 10, '600003', NULL, '$2y$12$/F29n/WHBNlg/RZGd9lgcevbuXWKqJDg2uQ6b1f4D.VjJ2AQ2R.w2', '$2y$12$tzQbogE.mN5.s/f9b0WoNugim2k7k3Vl1187zikyOnNyOo/VJFydK', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:45', '2026-01-22 16:42:45'),
(8, 'Pastor', 'Sample 16', 'pastor.16', 'pastor.church16@makueniwestdiocese.or.ke', '+254797624887', 'Senior Pastor', 10, '600004', NULL, '$2y$12$QNEVNFIu3hwj4aUDWI.5mu87/WzKqp03Js.FVk6qSh1/LkVE3ZD2i', '$2y$12$GZalyX/NL4KAJXlTrTVMlu85eZji9mdcU7eCtDYC3SYu/b3l1UQ/G', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:46', '2026-01-22 16:42:46'),
(9, 'Pastor', 'Sample 17', 'pastor.17', 'pastor.church17@makueniwestdiocese.or.ke', '+254719680909', 'Senior Pastor', 10, '600005', NULL, '$2y$12$rvuC4jNKYR.HIwFNvMHQC.axe9s2szw9tu616YDCLzADd0.HNFMRO', '$2y$12$yFCBl9ERrC77uoh7rmcmYeZLp2GCpqxalSwINANub9nfRRGWrpPDu', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:42:47', '2026-01-22 16:42:47'),
(10, 'Damaris', 'Makau', 'rev.damaris', 'damaris.makau@makueniwestdiocese.or.ke', '+254724117533', 'Reverend (Bishop Spouse)', 11, '100002', NULL, '$2y$12$pcyP8yG3XiNK/ylbLAIMm.BQiTIUBY9WezXA/WQxHeRZScIc8uMs.', '$2y$12$n32w/Hmw34mKfcvjYTBjxOhLSAIujah0YaI.8AeckBd6k5V6YNmYy', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:12', '2026-01-22 16:43:12'),
(11, 'Titus', 'Kenzi', 'titus.kenzi', 'titus.kenzi@makueniwestdiocese.or.ke', '+254797806292', 'Regional Overseer - Sultan Hamud Region', 7, '200001', NULL, '$2y$12$um0MadJVAoNd2SARvpxnS.LeHxQy7zTtRF488vTTC1ezq5XP3YM0m', '$2y$12$uISigA4zpffMp2ZNUo34sOLlKuMi.CM7V4UuRnYUeqZWzdhZUxwvK', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:13', '2026-01-22 16:43:13'),
(12, 'Philip', 'Mutiso', 'philip.mutiso', 'philip.mutiso@makueniwestdiocese.or.ke', '+254734892294', 'Regional Overseer - Kilungu Region', 7, '200002', NULL, '$2y$12$r0IOwqGmw1C.wUxs5NU7YO9S4cnKBHMd2fTU/fzTncHBO1ttWNgDG', '$2y$12$wW3BbvsMx8axgtPn2TMWUu70zFcNisUh5nVKRJKq2/lwzLdzU5rAq', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:14', '2026-01-22 16:43:14'),
(13, 'Christopher', 'Owuor Misori', 'christopher.owuor', 'christopher.owuor@makueniwestdiocese.or.ke', '+254723711634', 'Regional Overseer - Kalamba Region', 7, '200003', NULL, '$2y$12$7taDyQ8nwHltpURptbFdOeT1avDD7c/empm7/QH2j631kibcon6ui', '$2y$12$Kyfh9ct8WrOH29feGAPui.RMFuOymDtdJpLzdy3vuJYjSVWZinYxm', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:15', '2026-01-22 16:43:15'),
(14, 'Moses', 'Makonjio Okello', 'moses.makonjio', 'moses.makonjio@makueniwestdiocese.or.ke', '+254718800398', 'Regional Overseer - Kajiado South Region', 7, '200004', NULL, '$2y$12$5ALGQRRXCN2SXYwAvapQVOvrV2V/g.8rhCAeSecZJPWH8s/9/EG4i', '$2y$12$pBwAwrmGJ3Fa6uJHXaIIK.kBlXvu89eSbWvm/TM3UAHYQE2jnJGO.', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:15', '2026-01-22 16:43:15'),
(15, 'Dishon', 'Maweu', 'dishon.maweu', 'dishon.maweu@makueniwestdiocese.or.ke', '+254725973875', 'Regional Overseer - Mumela Region', 7, '200005', NULL, '$2y$12$KfLUO9Soxl//k2V2Pw5XB.bGRBO265j2jGS7Im.nR7O596BY/iPti', '$2y$12$GB4HOvbXWxeybaZW2igbY.YWeWtCWWx8gcGXvRZCxM25BEX2KLXvG', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:16', '2026-01-22 16:43:16'),
(16, 'Stephen', 'Wambua', 'stephen.wambua', 'stephen.wambua@makueniwestdiocese.or.ke', '+254790503608', 'Senior Pastor - CCI EMALI', 10, '303000', NULL, '$2y$12$vmvBdavVhu3KFWqiC4LRd.O.U2h2YSZE6seZeorBXPvwvSIYRd3kW', '$2y$12$VTRaimU/48sT.N46a4h0EuGBGTZVo88ln1Y3/Ul7MxRadQeLT5ppa', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:17', '2026-01-22 16:43:17'),
(17, 'Julius', 'Mutua', 'julius.mutua', 'julius.mutua@makueniwestdiocese.or.ke', '+254724243254', 'Senior Pastor - CCI KIMANA', 10, '303001', NULL, '$2y$12$.X3FGGc5VaB7APEy4h71ee4VRv0CwGzHsR4TOkGX7PkeN6o.Zwgsm', '$2y$12$OYy6ho9.mGPXNf52hbowpOJpPjcqZSC52hLnKnnkQvYpqYiQUwW36', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:18', '2026-01-22 16:43:18'),
(18, 'Titus', 'Nthumbi', 'titus.nthumbi', 'titus.nthumbi@makueniwestdiocese.or.ke', '+254726377157', 'Senior Pastor - CCI KALAMBA', 10, '302000', NULL, '$2y$12$YJrSmUihVmapn/tvNHeTdupEqT2WOORyIDydKMR2KCk1cBAvAWYX2', '$2y$12$oktXRJLgNf1l9.KX1GpOYeMG/Tc9136ltcZ0HEK.PVgTW3G1WTlAq', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:19', '2026-01-22 16:43:19'),
(19, 'John', 'Ngala', 'john.ngala', 'john.ngala@makueniwestdiocese.or.ke', '+254710910813', 'Senior Pastor - CCI UPENDO', 10, '302001', NULL, '$2y$12$xaM47W34omqxkyKPSf3kSOO3irldepyIflrEkEHJnELiYOcCYKkGW', '$2y$12$A5LIEp3LEhly4hu943d/wup7VwV6rNOrv6yIN9f.JKDDe0Rwhdfba', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:20', '2026-01-22 16:43:20'),
(20, 'David', 'Kanyenyea', 'david.kanyenyea', 'david.kanyenyea@makueniwestdiocese.or.ke', '+254714895963', 'Senior Pastor - CCI MAKUTANO', 10, '302002', NULL, '$2y$12$mGB693g68aStpTMOB7ZU7.o5QJvE50DMjCIlX3aWVqH7Myb1EoK1.', '$2y$12$ODHds.BRT/wjFNPWjHSr4uDcKHEF4WM4JBgqXaX38sgollcuGzTf6', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:21', '2026-01-22 16:43:21'),
(21, 'Mark', 'Muema', 'mark.muema', 'mark.muema@makueniwestdiocese.or.ke', '+254712433882', 'Senior Pastor - CCI MITINI', 10, '301000', NULL, '$2y$12$Z.8lGURLBMngSc06xz6PieUW8xfsvPiEMUnpI3bLlZYxdVZvUFqeO', '$2y$12$3dFEScGFGAjJPs7iyPWCYeChJweTb8gkZvv2aypXGPSdHr13i5MNi', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:21', '2026-01-22 16:43:21'),
(22, 'Justus', 'Munyao', 'justus.munyao', 'justus.munyao@makueniwestdiocese.or.ke', '+254726773340', 'Senior Pastor - CCI WAUTU', 10, '301001', NULL, '$2y$12$5YFUQWmgOqSTgR.UTXXczOM/q2JBVJsaWiyEjoMtO8ukJ/8CfjYKO', '$2y$12$mp5YLBx9xxdHUbfquB1oHOG.vZ6u4UoA.K1dvnQcnjGLfrHk6iZKq', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:22', '2026-01-22 16:43:22'),
(23, 'Alice', 'Muia', 'alice.muia', 'alice.muia@makueniwestdiocese.or.ke', '+254715315690', 'Senior Pastor - CCI A/LIFE', 10, '304000', NULL, '$2y$12$J1S9GNj4fmYvC0NMzJl9NukKa0aQUhO94xmErIrtIRdw3jwyqTZT6', '$2y$12$PyljChFCGfWtkbK.IQvTpOPtB9rysPf4aBqtz7RxliBvlVc7oaZ2.', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:23', '2026-01-22 16:43:23'),
(24, 'Zacchaeus', 'Kavai', 'zacchaeus.kavai', 'zacchaeus.kavai@makueniwestdiocese.or.ke', '+254711882906', 'Senior Pastor - CCI KITHEINI', 10, '304001', NULL, '$2y$12$fEkr0uSAMBZQ3yyKV9M3vuk9wL.EWbf.zQevdT0V/E0H0rXjDXDIu', '$2y$12$haX8mPCs3ElgB5dp5cd/bubAHm3LOqdncRxU/133GAQwCxaBQYc46', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:24', '2026-01-22 16:43:24'),
(25, 'Jairus', 'Nzuki', 'jairus.nzuki', 'jairus.nzuki@makueniwestdiocese.or.ke', '+254707083042', 'Senior Pastor - CCI BHC', 10, '304002', NULL, '$2y$12$OaDLJQ5L27c4dSsjtgOnwOAclsWrWEbwWphuSX0.VXMZj2bhEBB/m', '$2y$12$nAnaKZllRw01cPB3DEnaYOoMbF.jTCCBjKGdD90Jxp6BGtwVZ50Si', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:24', '2026-01-22 16:43:24'),
(26, 'Benson', 'Manoo', 'benson.manoo', 'benson.manoo@makueniwestdiocese.or.ke', '+254722911402', 'Senior Pastor - CCI SULTAN HAMUD', 10, '300000', NULL, '$2y$12$6xqAjMuwIGDhcLCtWaNb2urRD.XeMIPp2Ru/R6alZJbmd7IIERvau', '$2y$12$GR24ARFaVs4xArI1YERVM.kcqZ2ycGVHR1d9Bkznn7LrEnQbuGG5i', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:25', '2026-01-22 16:43:25'),
(27, 'Stephen', 'Mutisya', 'stephen.mutisya', 'stephen.mutisya@makueniwestdiocese.or.ke', '+254720428202', 'Senior Pastor - CCI UPETE', 10, '300001', NULL, '$2y$12$cVvIvSzz531DB/9/2mAYGe9feLR.ONNjiNRkUWdtwXkC.pLPN7RKa', '$2y$12$xD8MeafJ6A1sd2pGMGND4.XnSp6iPM.jUbJz9zTVDmTQ37zbuaCA2', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:25', '2026-01-22 16:43:25'),
(28, 'Robinson', 'Nganda', 'robinson.nganda', 'robinson.nganda@makueniwestdiocese.or.ke', '+254720644512', 'Senior Pastor - CCI MALILI', 10, '300002', NULL, '$2y$12$dnW6xLqZnGwibiupi/Yn4uQV7QVI2czvaMzKBAauTVhHckL9Gro46', '$2y$12$s0RFJv6feH5icQjdRmDwTuHygAN0fyltzfHvdmS1E4afsA/DitnZG', NULL, 0, NULL, 'active', 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-22 16:43:26', '2026-01-22 16:43:26');

-- --------------------------------------------------------

--
-- Table structure for table `user_territory_assignments`
--

CREATE TABLE `user_territory_assignments` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `territory_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  `assignment_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'primary',
  `can_see_children` tinyint(1) NOT NULL DEFAULT '1',
  `can_see_siblings` tinyint(1) NOT NULL DEFAULT '0',
  `can_manage_users` tinyint(1) NOT NULL DEFAULT '0',
  `can_manage_finances` tinyint(1) NOT NULL DEFAULT '0',
  `assignment_reason` text COLLATE utf8mb4_unicode_ci,
  `effective_from` date NOT NULL DEFAULT '2026-01-22',
  `expires_at` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `assigned_by` bigint UNSIGNED NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT '2026-01-22 16:42:12',
  `approved_by` bigint UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_territory_assignments`
--

INSERT INTO `user_territory_assignments` (`id`, `user_id`, `territory_id`, `role_id`, `assignment_type`, `can_see_children`, `can_see_siblings`, `can_manage_users`, `can_manage_finances`, `assignment_reason`, `effective_from`, `expires_at`, `is_active`, `assigned_by`, `assigned_at`, `approved_by`, `approved_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 1, 'primary', 1, 1, 1, 1, 'System Administrator with global access', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:41', 1, '2026-01-22 16:42:41', '2026-01-22 16:42:41', '2026-01-22 16:42:41', NULL),
(2, 2, 2, 2, 'primary', 1, 0, 1, 1, 'Diocese Bishop appointment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:42', 1, '2026-01-22 16:42:42', '2026-01-22 16:42:42', '2026-01-22 16:42:42', NULL),
(3, 3, 3, 7, 'primary', 1, 0, 1, 0, 'Regional oversight assignment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:42', 2, '2026-01-22 16:42:42', '2026-01-22 16:42:42', '2026-01-22 16:42:42', NULL),
(4, 4, 4, 7, 'primary', 1, 0, 1, 0, 'Regional oversight assignment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:43', 2, '2026-01-22 16:42:43', '2026-01-22 16:42:43', '2026-01-22 16:42:43', NULL),
(5, 5, 13, 10, 'primary', 0, 0, 0, 0, 'Church pastoral assignment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:44', 2, '2026-01-22 16:42:44', '2026-01-22 16:42:44', '2026-01-22 16:42:44', NULL),
(6, 6, 14, 10, 'primary', 0, 0, 0, 0, 'Church pastoral assignment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:44', 2, '2026-01-22 16:42:44', '2026-01-22 16:42:44', '2026-01-22 16:42:44', NULL),
(7, 7, 15, 10, 'primary', 0, 0, 0, 0, 'Church pastoral assignment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:45', 2, '2026-01-22 16:42:45', '2026-01-22 16:42:45', '2026-01-22 16:42:45', NULL),
(8, 8, 16, 10, 'primary', 0, 0, 0, 0, 'Church pastoral assignment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:46', 2, '2026-01-22 16:42:46', '2026-01-22 16:42:46', '2026-01-22 16:42:46', NULL),
(9, 9, 17, 10, 'primary', 0, 0, 0, 0, 'Church pastoral assignment', '2026-01-22', NULL, 1, 1, '2026-01-22 16:42:47', 2, '2026-01-22 16:42:47', '2026-01-22 16:42:47', '2026-01-22 16:42:47', NULL),
(10, 10, 2, 11, 'secondary', 1, 0, 0, 0, 'Bishop Spouse - Reverend', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:12', 2, '2026-01-22 16:43:12', '2026-01-22 16:43:12', '2026-01-22 16:43:12', NULL),
(11, 11, 3, 7, 'primary', 1, 0, 1, 1, 'Regional Overseer for Sultan Hamud Region', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:13', 2, '2026-01-22 16:43:13', '2026-01-22 16:43:13', '2026-01-22 16:43:13', NULL),
(12, 12, 4, 7, 'primary', 1, 0, 1, 1, 'Regional Overseer for Kilungu Region', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:14', 2, '2026-01-22 16:43:14', '2026-01-22 16:43:14', '2026-01-22 16:43:14', NULL),
(13, 13, 5, 7, 'primary', 1, 0, 1, 1, 'Regional Overseer for Kalamba Region', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:15', 2, '2026-01-22 16:43:15', '2026-01-22 16:43:15', '2026-01-22 16:43:15', NULL),
(14, 14, 6, 7, 'primary', 1, 0, 1, 1, 'Regional Overseer for Kajiado South Region', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:16', 2, '2026-01-22 16:43:15', '2026-01-22 16:43:16', '2026-01-22 16:43:16', NULL),
(15, 15, 7, 7, 'primary', 1, 0, 1, 1, 'Regional Overseer for Mumela Region', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:16', 2, '2026-01-22 16:43:16', '2026-01-22 16:43:16', '2026-01-22 16:43:16', NULL),
(16, 11, 2, 3, 'secondary', 1, 1, 0, 0, 'Diocese Council Member (ex-officio as Regional Overseer)', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:16', 2, '2026-01-22 16:43:16', '2026-01-22 16:43:16', '2026-01-22 16:43:16', NULL),
(17, 12, 2, 3, 'secondary', 1, 1, 0, 0, 'Diocese Council Member (ex-officio as Regional Overseer)', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:16', 2, '2026-01-22 16:43:16', '2026-01-22 16:43:16', '2026-01-22 16:43:16', NULL),
(18, 13, 2, 3, 'secondary', 1, 1, 0, 0, 'Diocese Council Member (ex-officio as Regional Overseer)', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:16', 2, '2026-01-22 16:43:16', '2026-01-22 16:43:16', '2026-01-22 16:43:16', NULL),
(19, 14, 2, 3, 'secondary', 1, 1, 0, 0, 'Diocese Council Member (ex-officio as Regional Overseer)', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:16', 2, '2026-01-22 16:43:16', '2026-01-22 16:43:16', '2026-01-22 16:43:16', NULL),
(20, 15, 2, 3, 'secondary', 1, 1, 0, 0, 'Diocese Council Member (ex-officio as Regional Overseer)', '2026-01-22', NULL, 1, 2, '2026-01-22 16:43:16', 2, '2026-01-22 16:43:16', '2026-01-22 16:43:16', '2026-01-22 16:43:16', NULL),
(21, 16, 76, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI EMALI', '2026-01-22', NULL, 1, 14, '2026-01-22 16:43:17', 14, '2026-01-22 16:43:17', '2026-01-22 16:43:17', '2026-01-22 16:43:17', NULL),
(22, 16, 6, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Kajiado South Region', '2026-01-22', NULL, 1, 14, '2026-01-22 16:43:17', 14, '2026-01-22 16:43:17', '2026-01-22 16:43:17', '2026-01-22 16:43:17', NULL),
(23, 17, 77, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI KIMANA', '2026-01-22', NULL, 1, 14, '2026-01-22 16:43:18', 14, '2026-01-22 16:43:18', '2026-01-22 16:43:18', '2026-01-22 16:43:18', NULL),
(24, 17, 6, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Kajiado South Region', '2026-01-22', NULL, 1, 14, '2026-01-22 16:43:18', 14, '2026-01-22 16:43:18', '2026-01-22 16:43:18', '2026-01-22 16:43:18', NULL),
(25, 18, 39, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI KALAMBA', '2026-01-22', NULL, 1, 13, '2026-01-22 16:43:19', 13, '2026-01-22 16:43:19', '2026-01-22 16:43:19', '2026-01-22 16:43:19', NULL),
(26, 18, 5, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Kalamba Region', '2026-01-22', NULL, 1, 13, '2026-01-22 16:43:19', 13, '2026-01-22 16:43:19', '2026-01-22 16:43:19', '2026-01-22 16:43:19', NULL),
(27, 19, 40, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI UPENDO', '2026-01-22', NULL, 1, 13, '2026-01-22 16:43:20', 13, '2026-01-22 16:43:20', '2026-01-22 16:43:20', '2026-01-22 16:43:20', NULL),
(28, 19, 5, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Kalamba Region', '2026-01-22', NULL, 1, 13, '2026-01-22 16:43:20', 13, '2026-01-22 16:43:20', '2026-01-22 16:43:20', '2026-01-22 16:43:20', NULL),
(29, 20, 41, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI MAKUTANO', '2026-01-22', NULL, 1, 13, '2026-01-22 16:43:21', 13, '2026-01-22 16:43:21', '2026-01-22 16:43:21', '2026-01-22 16:43:21', NULL),
(30, 20, 5, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Kalamba Region', '2026-01-22', NULL, 1, 13, '2026-01-22 16:43:21', 13, '2026-01-22 16:43:21', '2026-01-22 16:43:21', '2026-01-22 16:43:21', NULL),
(31, 21, 64, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI MITINI', '2026-01-22', NULL, 1, 4, '2026-01-22 16:43:21', 4, '2026-01-22 16:43:21', '2026-01-22 16:43:21', '2026-01-22 16:43:21', NULL),
(32, 21, 4, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Kilungu Region', '2026-01-22', NULL, 1, 4, '2026-01-22 16:43:21', 4, '2026-01-22 16:43:21', '2026-01-22 16:43:21', '2026-01-22 16:43:21', NULL),
(33, 22, 65, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI WAUTU', '2026-01-22', NULL, 1, 4, '2026-01-22 16:43:22', 4, '2026-01-22 16:43:22', '2026-01-22 16:43:22', '2026-01-22 16:43:22', NULL),
(34, 22, 4, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Kilungu Region', '2026-01-22', NULL, 1, 4, '2026-01-22 16:43:22', 4, '2026-01-22 16:43:22', '2026-01-22 16:43:22', '2026-01-22 16:43:22', NULL),
(35, 23, 53, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI A/LIFE', '2026-01-22', NULL, 1, 15, '2026-01-22 16:43:23', 15, '2026-01-22 16:43:23', '2026-01-22 16:43:23', '2026-01-22 16:43:23', NULL),
(36, 23, 7, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Mumela Region', '2026-01-22', NULL, 1, 15, '2026-01-22 16:43:23', 15, '2026-01-22 16:43:23', '2026-01-22 16:43:23', '2026-01-22 16:43:23', NULL),
(37, 24, 54, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI KITHEINI', '2026-01-22', NULL, 1, 15, '2026-01-22 16:43:24', 15, '2026-01-22 16:43:24', '2026-01-22 16:43:24', '2026-01-22 16:43:24', NULL),
(38, 24, 7, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Mumela Region', '2026-01-22', NULL, 1, 15, '2026-01-22 16:43:24', 15, '2026-01-22 16:43:24', '2026-01-22 16:43:24', '2026-01-22 16:43:24', NULL),
(39, 25, 55, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI BHC', '2026-01-22', NULL, 1, 15, '2026-01-22 16:43:24', 15, '2026-01-22 16:43:24', '2026-01-22 16:43:24', '2026-01-22 16:43:24', NULL),
(40, 25, 7, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Mumela Region', '2026-01-22', NULL, 1, 15, '2026-01-22 16:43:24', 15, '2026-01-22 16:43:24', '2026-01-22 16:43:24', '2026-01-22 16:43:24', NULL),
(41, 26, 13, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI SULTAN HAMUD', '2026-01-22', NULL, 1, 3, '2026-01-22 16:43:25', 3, '2026-01-22 16:43:25', '2026-01-22 16:43:25', '2026-01-22 16:43:25', NULL),
(42, 26, 3, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Sultan Hamud Region', '2026-01-22', NULL, 1, 3, '2026-01-22 16:43:25', 3, '2026-01-22 16:43:25', '2026-01-22 16:43:25', '2026-01-22 16:43:25', NULL),
(43, 27, 14, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI UPETE', '2026-01-22', NULL, 1, 3, '2026-01-22 16:43:25', 3, '2026-01-22 16:43:25', '2026-01-22 16:43:25', '2026-01-22 16:43:25', NULL),
(44, 27, 3, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Sultan Hamud Region', '2026-01-22', NULL, 1, 3, '2026-01-22 16:43:25', 3, '2026-01-22 16:43:25', '2026-01-22 16:43:25', '2026-01-22 16:43:25', NULL),
(45, 28, 15, 10, 'primary', 0, 0, 0, 1, 'Senior Pastor for CCI MALILI', '2026-01-22', NULL, 1, 3, '2026-01-22 16:43:26', 3, '2026-01-22 16:43:26', '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL),
(46, 28, 3, 10, 'secondary', 1, 1, 0, 0, 'Regional Committee Member for Sultan Hamud Region', '2026-01-22', NULL, 1, 3, '2026-01-22 16:43:26', 3, '2026-01-22 16:43:26', '2026-01-22 16:43:26', '2026-01-22 16:43:26', NULL);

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
-- Indexes for table `audits`
--
ALTER TABLE `audits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audits_auditable_type_auditable_id_index` (`auditable_type`,`auditable_id`),
  ADD KEY `audits_user_id_user_type_index` (`user_id`,`user_type`);

--
-- Indexes for table `budgets`
--
ALTER TABLE `budgets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `budgets_slug_unique` (`slug`),
  ADD KEY `budgets_budget_type_id_foreign` (`budget_type_id`),
  ADD KEY `budgets_territory_type_territory_id_index` (`territory_type`,`territory_id`),
  ADD KEY `budgets_approved_by_foreign` (`approved_by`),
  ADD KEY `budgets_updated_by_foreign` (`updated_by`),
  ADD KEY `budgets_fiscal_year_index` (`fiscal_year`),
  ADD KEY `budgets_status_index` (`status`),
  ADD KEY `budgets_created_by_index` (`created_by`),
  ADD KEY `budgets_status_id_index` (`status_id`),
  ADD KEY `budgets_budget_period_id_foreign` (`budget_period_id`);

--
-- Indexes for table `budget_categories`
--
ALTER TABLE `budget_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `budget_categories_slug_unique` (`slug`),
  ADD KEY `budget_categories_created_by_foreign` (`created_by`);

--
-- Indexes for table `budget_deductions`
--
ALTER TABLE `budget_deductions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `budget_deductions_slug_unique` (`slug`),
  ADD KEY `budget_deductions_created_by_foreign` (`created_by`),
  ADD KEY `budget_deductions_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `budget_deduction_items`
--
ALTER TABLE `budget_deduction_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_budget_deduction` (`budget_id`,`budget_deduction_id`),
  ADD KEY `budget_deduction_items_budget_deduction_id_foreign` (`budget_deduction_id`),
  ADD KEY `budget_deduction_items_reversed_by_foreign` (`reversed_by`),
  ADD KEY `budget_deduction_items_created_by_foreign` (`created_by`),
  ADD KEY `budget_deduction_items_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `budget_lines`
--
ALTER TABLE `budget_lines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `budget_lines_slug_unique` (`slug`),
  ADD KEY `budget_lines_budget_category_id_foreign` (`budget_category_id`),
  ADD KEY `budget_lines_created_by_foreign` (`created_by`),
  ADD KEY `budget_lines_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `budget_line_items`
--
ALTER TABLE `budget_line_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_budget_line_per_budget` (`budget_id`,`budget_line_id`),
  ADD KEY `budget_line_items_created_by_foreign` (`created_by`),
  ADD KEY `budget_line_items_updated_by_foreign` (`updated_by`),
  ADD KEY `budget_line_items_budget_id_index` (`budget_id`),
  ADD KEY `budget_line_items_budget_line_id_index` (`budget_line_id`),
  ADD KEY `budget_line_items_budget_category_id_index` (`budget_category_id`);

--
-- Indexes for table `budget_logs`
--
ALTER TABLE `budget_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `budget_logs_reversal_of_log_id_foreign` (`reversal_of_log_id`),
  ADD KEY `budget_logs_budget_id_index` (`budget_id`),
  ADD KEY `budget_logs_action_index` (`action`),
  ADD KEY `budget_logs_performed_by_index` (`performed_by`),
  ADD KEY `budget_logs_created_at_index` (`created_at`),
  ADD KEY `budget_logs_is_reversal_index` (`is_reversal`);

--
-- Indexes for table `budget_periods`
--
ALTER TABLE `budget_periods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bp_type_year_month_unique` (`budget_type_id`,`fiscal_year_id`,`fiscal_month_id`),
  ADD UNIQUE KEY `bp_type_year_quarter_unique` (`budget_type_id`,`fiscal_year_id`,`fiscal_quarter_id`),
  ADD UNIQUE KEY `bp_type_year_semi_unique` (`budget_type_id`,`fiscal_year_id`,`fiscal_semi_annual_id`),
  ADD KEY `budget_periods_fiscal_year_id_foreign` (`fiscal_year_id`),
  ADD KEY `budget_periods_fiscal_month_id_foreign` (`fiscal_month_id`),
  ADD KEY `budget_periods_fiscal_quarter_id_foreign` (`fiscal_quarter_id`),
  ADD KEY `budget_periods_fiscal_semi_annual_id_foreign` (`fiscal_semi_annual_id`);

--
-- Indexes for table `budget_types`
--
ALTER TABLE `budget_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `budget_types_slug_unique` (`slug`),
  ADD KEY `budget_types_created_by_foreign` (`created_by`);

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
-- Indexes for table `fiscal_months`
--
ALTER TABLE `fiscal_months`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fiscal_months_number_unique` (`number`);

--
-- Indexes for table `fiscal_quarters`
--
ALTER TABLE `fiscal_quarters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fiscal_quarters_fiscal_year_id_number_unique` (`fiscal_year_id`,`number`);

--
-- Indexes for table `fiscal_semi_annuals`
--
ALTER TABLE `fiscal_semi_annuals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fiscal_semi_annuals_fiscal_year_id_number_unique` (`fiscal_year_id`,`number`);

--
-- Indexes for table `fiscal_years`
--
ALTER TABLE `fiscal_years`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fiscal_years_year_unique` (`year`);

--
-- Indexes for table `health_check_result_history_items`
--
ALTER TABLE `health_check_result_history_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `health_check_result_history_items_created_at_index` (`created_at`),
  ADD KEY `health_check_result_history_items_batch_index` (`batch`);

--
-- Indexes for table `impersonation_sessions`
--
ALTER TABLE `impersonation_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `impersonation_sessions_territory_context_id_foreign` (`territory_context_id`),
  ADD KEY `impersonation_sessions_ended_by_foreign` (`ended_by`),
  ADD KEY `impersonation_sessions_impersonator_id_is_active_index` (`impersonator_id`,`is_active`),
  ADD KEY `impersonation_sessions_impersonated_user_id_is_active_index` (`impersonated_user_id`,`is_active`),
  ADD KEY `impersonation_sessions_started_at_expires_at_index` (`started_at`,`expires_at`),
  ADD KEY `impersonation_sessions_is_active_index` (`is_active`);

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
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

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
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `modules_module_group_id_index` (`module_group_id`),
  ADD KEY `modules_is_active_index` (`is_active`);

--
-- Indexes for table `module_groups`
--
ALTER TABLE `module_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `module_groups_slug_unique` (`slug`);

--
-- Indexes for table `monitored_scheduled_tasks`
--
ALTER TABLE `monitored_scheduled_tasks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `monitored_scheduled_task_log_items`
--
ALTER TABLE `monitored_scheduled_task_log_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_scheduled_task_id` (`monitored_scheduled_task_id`);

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
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `permissions_module_id_foreign` (`module_id`),
  ADD KEY `permissions_submodule_id_foreign` (`submodule_id`),
  ADD KEY `permissions_sub_submodule_id_foreign` (`sub_submodule_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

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
-- Indexes for table `statuses`
--
ALTER TABLE `statuses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `statuses_status_category_id_slug_unique` (`status_category_id`,`slug`),
  ADD KEY `statuses_created_by_foreign` (`created_by`),
  ADD KEY `statuses_status_category_id_index` (`status_category_id`),
  ADD KEY `statuses_is_active_index` (`is_active`),
  ADD KEY `statuses_display_order_index` (`display_order`);

--
-- Indexes for table `status_categories`
--
ALTER TABLE `status_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `status_categories_slug_unique` (`slug`),
  ADD KEY `status_categories_created_by_foreign` (`created_by`),
  ADD KEY `status_categories_is_active_index` (`is_active`),
  ADD KEY `status_categories_display_order_index` (`display_order`);

--
-- Indexes for table `submodules`
--
ALTER TABLE `submodules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `submodules_module_id_title_unique` (`module_id`,`title`),
  ADD KEY `submodules_module_id_is_active_index` (`module_id`,`is_active`);

--
-- Indexes for table `sub_submodules`
--
ALTER TABLE `sub_submodules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sub_submodules_submodule_id_title_unique` (`submodule_id`,`title`),
  ADD KEY `sub_submodules_submodule_id_is_active_index` (`submodule_id`,`is_active`);

--
-- Indexes for table `super_admin_configs`
--
ALTER TABLE `super_admin_configs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `super_admin_configs_user_id_unique` (`user_id`),
  ADD KEY `super_admin_configs_primary_territory_id_foreign` (`primary_territory_id`),
  ADD KEY `super_admin_configs_user_id_global_access_index` (`user_id`,`global_access`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `support_tickets_ticket_number_unique` (`ticket_number`),
  ADD KEY `support_tickets_assigned_to_foreign` (`assigned_to`),
  ADD KEY `support_tickets_resolved_by_foreign` (`resolved_by`),
  ADD KEY `support_tickets_ticket_number_index` (`ticket_number`),
  ADD KEY `support_tickets_user_id_index` (`user_id`),
  ADD KEY `support_tickets_status_index` (`status`),
  ADD KEY `support_tickets_category_index` (`category`),
  ADD KEY `support_tickets_priority_index` (`priority`),
  ADD KEY `support_tickets_created_at_index` (`created_at`);

--
-- Indexes for table `telescope_entries`
--
ALTER TABLE `telescope_entries`
  ADD PRIMARY KEY (`sequence`),
  ADD UNIQUE KEY `telescope_entries_uuid_unique` (`uuid`),
  ADD KEY `telescope_entries_batch_id_index` (`batch_id`),
  ADD KEY `telescope_entries_family_hash_index` (`family_hash`),
  ADD KEY `telescope_entries_created_at_index` (`created_at`),
  ADD KEY `telescope_entries_type_should_display_on_index_index` (`type`,`should_display_on_index`);

--
-- Indexes for table `telescope_entries_tags`
--
ALTER TABLE `telescope_entries_tags`
  ADD PRIMARY KEY (`entry_uuid`,`tag`),
  ADD KEY `telescope_entries_tags_tag_index` (`tag`);

--
-- Indexes for table `telescope_monitoring`
--
ALTER TABLE `telescope_monitoring`
  ADD PRIMARY KEY (`tag`);

--
-- Indexes for table `territories`
--
ALTER TABLE `territories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `territories_code_unique` (`code`),
  ADD KEY `territories_created_by_foreign` (`created_by`),
  ADD KEY `territories_updated_by_foreign` (`updated_by`),
  ADD KEY `territories_territory_type_is_active_index` (`territory_type`,`is_active`),
  ADD KEY `territories_parent_territory_id_is_active_index` (`parent_territory_id`,`is_active`),
  ADD KEY `territories_level_is_active_index` (`level`,`is_active`),
  ADD KEY `territories_name_index` (`name`),
  ADD KEY `territories_level_index` (`level`),
  ADD KEY `territories_full_path_index` (`full_path`),
  ADD KEY `territories_is_active_index` (`is_active`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD UNIQUE KEY `users_employee_code_unique` (`employee_code`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_email_index` (`email`),
  ADD KEY `users_status_index` (`status`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- Indexes for table `user_territory_assignments`
--
ALTER TABLE `user_territory_assignments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_territory_role_unique` (`user_id`,`territory_id`,`role_id`),
  ADD KEY `user_territory_assignments_role_id_foreign` (`role_id`),
  ADD KEY `user_territory_assignments_assigned_by_foreign` (`assigned_by`),
  ADD KEY `user_territory_assignments_approved_by_foreign` (`approved_by`),
  ADD KEY `user_territory_assignments_user_id_is_active_index` (`user_id`,`is_active`),
  ADD KEY `user_territory_assignments_territory_id_is_active_index` (`territory_id`,`is_active`),
  ADD KEY `user_territory_assignments_assignment_type_is_active_index` (`assignment_type`,`is_active`),
  ADD KEY `user_territory_assignments_is_active_index` (`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `audits`
--
ALTER TABLE `audits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=155;

--
-- AUTO_INCREMENT for table `budgets`
--
ALTER TABLE `budgets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `budget_categories`
--
ALTER TABLE `budget_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `budget_deductions`
--
ALTER TABLE `budget_deductions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `budget_deduction_items`
--
ALTER TABLE `budget_deduction_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `budget_lines`
--
ALTER TABLE `budget_lines`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `budget_line_items`
--
ALTER TABLE `budget_line_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=314;

--
-- AUTO_INCREMENT for table `budget_logs`
--
ALTER TABLE `budget_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=344;

--
-- AUTO_INCREMENT for table `budget_periods`
--
ALTER TABLE `budget_periods`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT for table `budget_types`
--
ALTER TABLE `budget_types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fiscal_months`
--
ALTER TABLE `fiscal_months`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `fiscal_quarters`
--
ALTER TABLE `fiscal_quarters`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `fiscal_semi_annuals`
--
ALTER TABLE `fiscal_semi_annuals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `fiscal_years`
--
ALTER TABLE `fiscal_years`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `health_check_result_history_items`
--
ALTER TABLE `health_check_result_history_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `impersonation_sessions`
--
ALTER TABLE `impersonation_sessions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `module_groups`
--
ALTER TABLE `module_groups`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `monitored_scheduled_tasks`
--
ALTER TABLE `monitored_scheduled_tasks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `monitored_scheduled_task_log_items`
--
ALTER TABLE `monitored_scheduled_task_log_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1123;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `statuses`
--
ALTER TABLE `statuses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `status_categories`
--
ALTER TABLE `status_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `submodules`
--
ALTER TABLE `submodules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=186;

--
-- AUTO_INCREMENT for table `sub_submodules`
--
ALTER TABLE `sub_submodules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT for table `super_admin_configs`
--
ALTER TABLE `super_admin_configs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `telescope_entries`
--
ALTER TABLE `telescope_entries`
  MODIFY `sequence` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `territories`
--
ALTER TABLE `territories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `user_territory_assignments`
--
ALTER TABLE `user_territory_assignments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `budgets`
--
ALTER TABLE `budgets`
  ADD CONSTRAINT `budgets_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budgets_budget_period_id_foreign` FOREIGN KEY (`budget_period_id`) REFERENCES `budget_periods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budgets_budget_type_id_foreign` FOREIGN KEY (`budget_type_id`) REFERENCES `budget_types` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `budgets_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budgets_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `budgets_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `budget_categories`
--
ALTER TABLE `budget_categories`
  ADD CONSTRAINT `budget_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `budget_deductions`
--
ALTER TABLE `budget_deductions`
  ADD CONSTRAINT `budget_deductions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_deductions_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `budget_deduction_items`
--
ALTER TABLE `budget_deduction_items`
  ADD CONSTRAINT `budget_deduction_items_budget_deduction_id_foreign` FOREIGN KEY (`budget_deduction_id`) REFERENCES `budget_deductions` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `budget_deduction_items_budget_id_foreign` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `budget_deduction_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_deduction_items_reversed_by_foreign` FOREIGN KEY (`reversed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_deduction_items_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `budget_lines`
--
ALTER TABLE `budget_lines`
  ADD CONSTRAINT `budget_lines_budget_category_id_foreign` FOREIGN KEY (`budget_category_id`) REFERENCES `budget_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `budget_lines_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_lines_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `budget_line_items`
--
ALTER TABLE `budget_line_items`
  ADD CONSTRAINT `budget_line_items_budget_category_id_foreign` FOREIGN KEY (`budget_category_id`) REFERENCES `budget_categories` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `budget_line_items_budget_id_foreign` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `budget_line_items_budget_line_id_foreign` FOREIGN KEY (`budget_line_id`) REFERENCES `budget_lines` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `budget_line_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_line_items_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `budget_logs`
--
ALTER TABLE `budget_logs`
  ADD CONSTRAINT `budget_logs_budget_id_foreign` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `budget_logs_performed_by_foreign` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_logs_reversal_of_log_id_foreign` FOREIGN KEY (`reversal_of_log_id`) REFERENCES `budget_logs` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `budget_periods`
--
ALTER TABLE `budget_periods`
  ADD CONSTRAINT `budget_periods_budget_type_id_foreign` FOREIGN KEY (`budget_type_id`) REFERENCES `budget_types` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `budget_periods_fiscal_month_id_foreign` FOREIGN KEY (`fiscal_month_id`) REFERENCES `fiscal_months` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_periods_fiscal_quarter_id_foreign` FOREIGN KEY (`fiscal_quarter_id`) REFERENCES `fiscal_quarters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_periods_fiscal_semi_annual_id_foreign` FOREIGN KEY (`fiscal_semi_annual_id`) REFERENCES `fiscal_semi_annuals` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `budget_periods_fiscal_year_id_foreign` FOREIGN KEY (`fiscal_year_id`) REFERENCES `fiscal_years` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `budget_types`
--
ALTER TABLE `budget_types`
  ADD CONSTRAINT `budget_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `fiscal_quarters`
--
ALTER TABLE `fiscal_quarters`
  ADD CONSTRAINT `fiscal_quarters_fiscal_year_id_foreign` FOREIGN KEY (`fiscal_year_id`) REFERENCES `fiscal_years` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fiscal_semi_annuals`
--
ALTER TABLE `fiscal_semi_annuals`
  ADD CONSTRAINT `fiscal_semi_annuals_fiscal_year_id_foreign` FOREIGN KEY (`fiscal_year_id`) REFERENCES `fiscal_years` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `impersonation_sessions`
--
ALTER TABLE `impersonation_sessions`
  ADD CONSTRAINT `impersonation_sessions_ended_by_foreign` FOREIGN KEY (`ended_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `impersonation_sessions_impersonated_user_id_foreign` FOREIGN KEY (`impersonated_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `impersonation_sessions_impersonator_id_foreign` FOREIGN KEY (`impersonator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `impersonation_sessions_territory_context_id_foreign` FOREIGN KEY (`territory_context_id`) REFERENCES `territories` (`id`) ON DELETE SET NULL;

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
-- Constraints for table `modules`
--
ALTER TABLE `modules`
  ADD CONSTRAINT `modules_module_group_id_foreign` FOREIGN KEY (`module_group_id`) REFERENCES `module_groups` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `monitored_scheduled_task_log_items`
--
ALTER TABLE `monitored_scheduled_task_log_items`
  ADD CONSTRAINT `fk_scheduled_task_id` FOREIGN KEY (`monitored_scheduled_task_id`) REFERENCES `monitored_scheduled_tasks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `permissions`
--
ALTER TABLE `permissions`
  ADD CONSTRAINT `permissions_module_id_foreign` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `permissions_sub_submodule_id_foreign` FOREIGN KEY (`sub_submodule_id`) REFERENCES `sub_submodules` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `permissions_submodule_id_foreign` FOREIGN KEY (`submodule_id`) REFERENCES `submodules` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `statuses`
--
ALTER TABLE `statuses`
  ADD CONSTRAINT `statuses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `statuses_status_category_id_foreign` FOREIGN KEY (`status_category_id`) REFERENCES `status_categories` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `status_categories`
--
ALTER TABLE `status_categories`
  ADD CONSTRAINT `status_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `submodules`
--
ALTER TABLE `submodules`
  ADD CONSTRAINT `submodules_module_id_foreign` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sub_submodules`
--
ALTER TABLE `sub_submodules`
  ADD CONSTRAINT `sub_submodules_submodule_id_foreign` FOREIGN KEY (`submodule_id`) REFERENCES `submodules` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `super_admin_configs`
--
ALTER TABLE `super_admin_configs`
  ADD CONSTRAINT `super_admin_configs_primary_territory_id_foreign` FOREIGN KEY (`primary_territory_id`) REFERENCES `territories` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `super_admin_configs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `support_tickets_resolved_by_foreign` FOREIGN KEY (`resolved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `support_tickets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `telescope_entries_tags`
--
ALTER TABLE `telescope_entries_tags`
  ADD CONSTRAINT `telescope_entries_tags_entry_uuid_foreign` FOREIGN KEY (`entry_uuid`) REFERENCES `telescope_entries` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `territories`
--
ALTER TABLE `territories`
  ADD CONSTRAINT `territories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `territories_parent_territory_id_foreign` FOREIGN KEY (`parent_territory_id`) REFERENCES `territories` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `territories_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_territory_assignments`
--
ALTER TABLE `user_territory_assignments`
  ADD CONSTRAINT `user_territory_assignments_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `user_territory_assignments_assigned_by_foreign` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `user_territory_assignments_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_territory_assignments_territory_id_foreign` FOREIGN KEY (`territory_id`) REFERENCES `territories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_territory_assignments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
