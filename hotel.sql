-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Feb 11, 2026 at 09:00 AM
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
-- Database: `hotel`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity`
--

CREATE TABLE `activity` (
  `Activity_id` int NOT NULL,
  `Activity_type` enum('post','category','comment','message','user','admin','project','service') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Activity_operation` enum('created','updated','deleted','updated','registered','logged_in') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Admin_id` int NOT NULL,
  `Admin_username` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_password` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_email` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `Admin_profile` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_firstname` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_lastname` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `reset_token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_address` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_phone` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_bio` text COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_profile_photo` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_position` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`Admin_id`, `Admin_username`, `Admin_password`, `Admin_email`, `created_at`, `Admin_profile`, `Admin_firstname`, `Admin_lastname`, `reset_token`, `Admin_address`, `Admin_phone`, `Admin_bio`, `Admin_profile_photo`, `Admin_position`) VALUES
(26, '', '$2y$10$vkFhXtAImttrhpO28fLM2.G9B81wzHvcwtPb0.MdzE0GcGcK3Vuca', 'joshujohn03@gmail.com', '2025-08-29 14:30:31', 'male', 'Joshua', 'Ngumbau John', '19cc233bec1ae9e166d8dc293c968779b4b4944cbcc56989b5e75cf276a4f39a380c5fc27f09c8e5c8f8a18a08b86ee6e96d', 'Nairobi', '0759707049', 'My bio', '', ''),
(27, '', '$2y$10$2BFND7W2USup4fQfgMjNDumeoz3XujmkeAHf0wKfVwtDxI7JuaraK', 'techfinitysoftwares@gmail.com', '2024-02-19 12:46:15', 'male', 'Techfinity', 'Softwares', '', '', '', '', '', ''),
(30, '', '$2y$10$s45fqnvASL3IQ5kriXEJnOnRRGuYkUw/5J1E9.CeoDWtl4vOXeeNC', 'lumbasigwaro@gmail.com', '2024-03-14 22:33:50', 'male', 'Lumbasi ', 'Gwaro', '', '', '', '', '', ''),
(31, '', '$2y$10$rSHutlZk50QcjEwS4qvGp.B7q7rOB3XE2ely6H8TlJ/vvPOi/1Vt6', 'tonyodolo@gmail.com', '2024-03-14 22:36:21', 'male', 'Tony ', 'Odolo', '', '', '', '', '', ''),
(32, '', '$2y$10$/ucO6AZRHZ5pHKjmGwRQge2zUR3eOyPIw2a4WgjLIrUHVO.kgQCvK', 'ezrakathurima@gmail.com', '2024-03-14 22:38:57', 'male', 'Ezra ', 'Kathurima', '', '', '', '', '', ''),
(33, '', '$2y$10$LzLyisg2Ssd.5EOm4s.vPuEsuuZ.hr1ZnhZOwGcp.kRVV2jWhDwt6', 'loungetuvere@gmail.com', '2024-03-14 22:45:08', 'male', 'Lounge', 'Tuvere', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int NOT NULL,
  `booking_reference` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `guest_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `guest_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `guest_phone` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `guest_country` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `guest_address` text COLLATE utf8mb4_general_ci,
  `room_id` int NOT NULL,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `adults` int NOT NULL DEFAULT '1',
  `children` int NOT NULL DEFAULT '0',
  `total_nights` int NOT NULL,
  `room_rate` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `booking_status` enum('pending','confirmed','checked_in','checked_out','cancelled') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `payment_status` enum('pending','partial','paid','refunded') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `payment_method` enum('cash','card','bank_transfer','mobile_money') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `special_requests` text COLLATE utf8mb4_general_ci,
  `booking_source` enum('website','phone','email','walk_in','agent') COLLATE utf8mb4_general_ci DEFAULT 'website',
  `arrival_time` time DEFAULT NULL,
  `departure_time` time DEFAULT NULL,
  `booking_notes` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `booking_reference`, `guest_name`, `guest_email`, `guest_phone`, `guest_country`, `guest_address`, `room_id`, `check_in_date`, `check_out_date`, `adults`, `children`, `total_nights`, `room_rate`, `total_amount`, `booking_status`, `payment_status`, `payment_method`, `special_requests`, `booking_source`, `arrival_time`, `departure_time`, `booking_notes`, `created_at`, `updated_at`) VALUES
(1, 'KMG2025001', 'John Smith', 'john.smith@email.com', '+1234567890', 'United States', '123 Main St, New York, NY', 1, '2025-09-15', '2025-09-18', 2, 0, 3, 180.00, 540.00, 'confirmed', 'paid', NULL, 'Honeymoon celebration - please arrange romantic setup', 'website', NULL, NULL, NULL, '2025-08-21 10:41:40', '2025-08-21 10:41:40'),
(2, 'KMG2025002', 'Sarah Johnson', 'sarah.j@email.com', '+44987654321', 'United Kingdom', '456 London Road, Manchester', 2, '2025-09-20', '2025-09-23', 2, 1, 3, 280.00, 840.00, 'pending', 'pending', NULL, 'Vegetarian meals required', 'website', NULL, NULL, NULL, '2025-08-21 10:41:40', '2025-08-21 10:41:40'),
(3, 'KMG2025003', 'Joshua ngumbau john', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', '', 17, '2025-08-27', '2025-08-30', 2, 2, 3, 85.00, 255.00, 'pending', 'pending', NULL, 'nothing more i need somewhere to have a good sleep', 'website', NULL, NULL, NULL, '2025-08-27 16:54:03', '2025-08-27 16:54:03'),
(4, 'KMG2025004', 'Joshua ngumbau john', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', '', 17, '2025-08-27', '2025-08-30', 2, 2, 3, 85.00, 255.00, 'pending', 'pending', NULL, 'nothing more i need somewhere to have a good sleep', 'website', NULL, NULL, NULL, '2025-08-27 16:54:17', '2025-08-27 16:54:17'),
(5, 'KMG2025005', 'Tomas', 'techfinitysoftwares@gmail.com', '+254759707049', 'Kenya', '', 17, '2025-08-30', '2025-09-06', 2, 2, 7, 85.00, 595.00, 'pending', 'pending', NULL, 'cold solutions', 'website', NULL, NULL, NULL, '2025-08-27 17:04:14', '2025-08-27 17:04:14'),
(6, 'KMG2025006', 'Tomas', 'techfinitysoftwares@gmail.com', '+254748318032', 'Kenya', '', 16, '2025-08-27', '2025-08-29', 2, 1, 2, 85.00, 170.00, 'pending', 'pending', NULL, 'something', 'website', NULL, NULL, NULL, '2025-08-27 17:24:58', '2025-08-27 17:24:58'),
(7, 'KMG2025007', 'Joshua', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', '', 16, '2025-08-29', '2025-09-06', 2, 2, 8, 85.00, 680.00, 'checked_out', 'partial', 'bank_transfer', 'soemthig special', 'website', NULL, '12:32:21', 'Check-in: 2025-08-29 12:30:06 - nothing we are just checking yo uin\nCheck-out: 2025-08-29 12:32:21 - jokes', '2025-08-27 18:08:36', '2025-08-29 10:32:21'),
(8, 'KMG2025008', 'Joshua', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', '', 16, '2025-09-06', '2025-09-07', 2, 2, 1, 85.00, 85.00, 'pending', 'pending', NULL, 'soemthig special', 'website', NULL, NULL, NULL, '2025-08-27 18:09:28', '2025-08-27 18:09:28'),
(9, 'KMG2025009', 'Joshua', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', '', 16, '2025-09-09', '2025-09-11', 2, 2, 2, 85.00, 170.00, 'pending', 'pending', NULL, 'soemthig special', 'website', NULL, NULL, NULL, '2025-08-27 18:10:32', '2025-08-27 18:10:32'),
(10, 'KMG2025010', 'Joshua', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', '', 16, '2025-09-12', '2025-09-13', 2, 2, 1, 85.00, 85.00, 'pending', 'pending', NULL, 'soemthig special', 'website', NULL, NULL, NULL, '2025-08-27 18:17:54', '2025-08-27 18:17:54'),
(11, 'KMG2025011', 'Tomas franklin', 'franklin@gmail.com', '+254757140682', 'Kenya', '', 16, '2025-09-18', '2025-09-23', 2, 2, 5, 85.00, 425.00, 'pending', 'pending', NULL, 'we will come', 'website', NULL, NULL, NULL, '2025-08-28 12:52:24', '2025-08-28 12:52:24'),
(12, 'KMG2025012', 'Joshua John', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', 'memusi road\r\nole sur', 13, '2025-08-28', '2025-09-04', 3, 1, 7, 50.00, 350.00, 'pending', 'paid', 'mobile_money', 'Lorem ipsum dolor sit amet consectetur adipiscing elit velit sem, ornare aptent dapibus egestas sodales fames suspendisse est, praesent tempor ante auctor himenaeos eros imperdiet cum. Odio arcu parturient rhoncus dui non sodales velit, ullamcorper ornare pellentesque nascetur nullam consequat, magnis luctus phasellus mollis auctor congue. Tempor sociis faucibus luctus platea etiam tristique dis consequat varius torquent interdum, scelerisque felis tincidunt ligula tempus sapien phasellus arcu convallis mus, primis venenatis mauris tellus lacinia ultrices sagittis conubia facilisis pellentesque.', 'phone', '17:18:00', NULL, NULL, '2025-08-28 13:18:48', '2025-08-28 13:18:48'),
(13, 'KMG2025013', 'Joshua John', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', 'memusi road\r\nole sur', 14, '2025-08-28', '2025-09-04', 3, 1, 7, 50.00, 350.00, 'pending', 'paid', 'mobile_money', 'Lorem ipsum dolor sit amet consectetur adipiscing elit velit sem, ornare aptent dapibus egestas sodales fames suspendisse est, praesent tempor ante auctor himenaeos eros imperdiet cum. Odio arcu parturient rhoncus dui non sodales velit, ullamcorper ornare pellentesque nascetur nullam consequat, magnis luctus phasellus mollis auctor congue. Tempor sociis faucibus luctus platea etiam tristique dis consequat varius torquent interdum, scelerisque felis tincidunt ligula tempus sapien phasellus arcu convallis mus, primis venenatis mauris tellus lacinia ultrices sagittis conubia facilisis pellentesque.', 'phone', '17:18:00', NULL, NULL, '2025-08-28 13:19:34', '2025-08-28 13:19:34'),
(14, 'KMG2025014', 'jsohua munene', 'joshua@gmail.com', '0757140876', 'Not specified', '', 15, '2025-08-29', '2025-08-30', 3, 0, 1, 50.00, 50.00, 'checked_out', 'pending', NULL, '', 'website', NULL, '12:31:59', 'Bulk Check-in: 2025-08-29 12:30:19\nCheck-out: 2025-08-29 12:31:59', '2025-08-28 13:28:18', '2025-08-29 10:31:59'),
(15, 'KMG2025015', 'jsohua munene', 'munene@gmail.com', '0757140876', 'Not specified', '', 13, '2025-09-06', '2025-09-07', 2, 0, 1, 50.00, 50.00, 'pending', 'pending', NULL, '', 'website', NULL, NULL, NULL, '2025-08-28 13:31:54', '2025-08-28 13:31:54'),
(16, 'KMG2025016', 'Joshua John', 'joshujohn03@gmail.com', '+254757140682', 'Kenya', '', 17, '2025-09-21', '2025-09-25', 3, 0, 4, 85.00, 340.00, 'pending', 'pending', NULL, 'noting i will be there', 'website', '15:00:00', NULL, 'Client booking - pending staff confirmation', '2025-09-18 08:37:07', '2025-09-18 08:37:07');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int NOT NULL,
  `category_title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category_slug` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category_author` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_title`, `category_slug`, `category_author`, `created_at`) VALUES
(1, 'Wildlife & Safari', 'wildlife-and-safari', 'admin@kileleoni.com', '2025-09-13 13:00:38'),
(2, 'Accommodation & Rooms', 'accommodation-and-rooms', 'admin@kileleoni.com', '2025-09-13 13:00:38'),
(3, 'Activities & Experiences', 'activities-and-experiences', 'admin@kileleoni.com', '2025-09-13 13:00:38'),
(4, 'Conservation & Nature', 'conservation-and-nature', 'admin@kileleoni.com', '2025-09-13 13:00:38'),
(5, 'Travel Tips & Guides', 'travel-tips-and-guides', 'admin@kileleoni.com', '2025-09-13 13:00:38'),
(6, 'Local Culture & Community', 'local-culture-and-community', 'admin@kileleoni.com', '2025-09-13 13:00:38'),
(7, 'Dining & Cuisine', 'dining-and-cuisine', 'admin@kileleoni.com', '2025-09-13 13:00:38'),
(8, 'Events & Seasons', 'events-and-seasons', 'admin@kileleoni.com', '2025-09-13 13:00:38');

--
-- Triggers `categories`
--
DELIMITER $$
CREATE TRIGGER `auto_category_slug` BEFORE INSERT ON `categories` FOR EACH ROW BEGIN
    SET NEW.category_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.category_title), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `comment_id` int NOT NULL,
  `comment_post_id` int NOT NULL,
  `comment_author` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `comment_content` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `comment_status` enum('pending','authorized') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `comment_email` varchar(250) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `consultations`
--

CREATE TABLE `consultations` (
  `consultation_id` int NOT NULL,
  `consultation_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `consultation_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `consultation_phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `consultation_service` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `consultation_message` text COLLATE utf8mb4_general_ci NOT NULL,
  `consultation_status` enum('pending','contacted','scheduled','completed','cancelled') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `consultation_priority` enum('low','medium','high','urgent') COLLATE utf8mb4_general_ci DEFAULT 'medium',
  `consultation_preferred_date` date DEFAULT NULL,
  `consultation_preferred_time` time DEFAULT NULL,
  `consultation_notes` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `assigned_advisor` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `consultations`
--

INSERT INTO `consultations` (`consultation_id`, `consultation_name`, `consultation_email`, `consultation_phone`, `consultation_service`, `consultation_message`, `consultation_status`, `consultation_priority`, `consultation_preferred_date`, `consultation_preferred_time`, `consultation_notes`, `created_at`, `updated_at`, `assigned_advisor`, `follow_up_date`) VALUES
(1, 'joshua', 'joshujoh03@gmail.com', NULL, 'Energy Solutions', 'thsi is a test', 'pending', 'medium', NULL, NULL, NULL, '2024-02-16 08:49:03', '2025-08-13 09:13:44', NULL, NULL),
(2, 'test', 'test@gmail.com', NULL, 'Facility Consulting', 'test', 'pending', 'medium', NULL, NULL, NULL, '2024-02-16 08:49:46', '2025-08-13 09:13:44', NULL, NULL),
(3, 'Techfinity softwares', 'techfinitysoftwares@gmail.com', NULL, 'Facility Consulting', 'test', 'pending', 'medium', NULL, NULL, NULL, '2024-02-19 08:35:10', '2025-08-13 09:13:44', NULL, NULL),
(4, 'joshua', 'joshujohn03@gmail.com', NULL, 'Project Management', 'joshua', 'pending', 'medium', NULL, NULL, NULL, '2024-02-19 14:58:32', '2025-08-13 09:13:44', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `enquiry`
--

CREATE TABLE `enquiry` (
  `enquiry_id` int NOT NULL,
  `enquiry_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `enquiry_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `enquiry_message` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `enquiry_service` enum('facility-m','facility-co','energy','project') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enquiry`
--

INSERT INTO `enquiry` (`enquiry_id`, `enquiry_name`, `enquiry_email`, `enquiry_message`, `enquiry_service`, `created_at`) VALUES
(1, 'joshua', 'joshujoh03@gmail.com', 'thsi is a test', 'energy', '2024-02-16 08:49:03'),
(2, 'test', 'test@gmail.com', 'test', 'facility-co', '2024-02-16 08:49:46'),
(3, 'Techfinity softwares', 'techfinitysoftwares@gmail.com', 'test', 'facility-co', '2024-02-19 08:35:10'),
(4, 'joshua', 'joshujohn03@gmail.com', 'joshua', 'project', '2024-02-19 14:58:32'),
(5, '', '', '', 'energy', '2025-01-25 10:20:10');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `message_id` int NOT NULL,
  `message_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `message_subject` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `message_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `message_detail` text COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `message_phone` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`message_id`, `message_name`, `message_subject`, `message_email`, `message_detail`, `created_at`, `message_phone`) VALUES
(34, 'Joshua John', 'we are coming', 'joshujohn03@gmail.com', 'we will be coming to kileloni', '2025-09-18 11:27:36', '0757140682');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `subscriber_id` int NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `subscription_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  `preferences` text COLLATE utf8mb4_general_ci,
  `subscription_source` enum('website','booking','contact_form','social_media') COLLATE utf8mb4_general_ci DEFAULT 'website',
  `last_email_sent` timestamp NULL DEFAULT NULL,
  `unsubscribe_token` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter_subscribers`
--

INSERT INTO `newsletter_subscribers` (`subscriber_id`, `email`, `name`, `subscription_date`, `is_active`, `preferences`, `subscription_source`, `last_email_sent`, `unsubscribe_token`) VALUES
(1, 'wildlife.lover@email.com', 'Jane Doe', '2025-08-21 10:41:40', 1, 'Wildlife updates, Special offers', 'website', NULL, NULL),
(2, 'safari.enthusiast@email.com', 'Mike Wilson', '2025-08-21 10:41:40', 1, 'Safari tips, Seasonal updates', 'website', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `post_id` int NOT NULL,
  `post_category_id` int NOT NULL,
  `post_image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `post_image_2` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `post_title` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `post_slug` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `post_tags` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `post_author` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `post_status` enum('published','draft') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `post_content` text COLLATE utf8mb4_general_ci NOT NULL,
  `post_content_end` text COLLATE utf8mb4_general_ci,
  `post_comment_count` int NOT NULL,
  `post_remarks` text COLLATE utf8mb4_general_ci NOT NULL,
  `post_views` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`post_id`, `post_category_id`, `post_image`, `post_image_2`, `post_title`, `post_slug`, `post_tags`, `post_author`, `post_status`, `created_at`, `post_content`, `post_content_end`, `post_comment_count`, `post_remarks`, `post_views`) VALUES
(1, 1, '1758177416_1_1757750603_1_blog-maasai-mara.webp', '1758177416_2_1757750603_2_blog-maasai-mara.webp', 'Ultimate Wildlife Safari Experience in Maasai Mara', 'ultimate-wildlife-safari-experience-in-maasai-mara', 'Wildlife Safari, Maasai Mara, Big Five', 'admin@kileleoni.com', 'published', '2025-09-13 13:01:02', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Maasai Mara National Reserve stands as one of Africa\'s most spectacular wildlife destinations, offering an unparalleled safari experience that captivates visitors from around the world. At Kileleoni Mara Gateway, we serve as your perfect starting point for exploring this magnificent ecosystem, where nature\'s greatest drama unfolds daily across the vast savanna.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our location provides privileged access to the Mara\'s diverse wildlife populations, including the famous Big Five - lions, leopards, elephants, buffalo, and rhinoceros. Each game drive reveals new wonders, from massive elephant herds moving gracefully across the plains to the stealth of a leopard stalking through acacia groves.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Great Migration, one of nature\'s most awe-inspiring spectacles, transforms the Mara landscape between July and October. Millions of wildebeest, zebras, and gazelles surge across the Mara River in a life-and-death struggle that has continued for millennia. Our expert guides position you at the best vantage points to witness this incredible natural phenomenon.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Beyond the Big Five, the Mara ecosystem supports over 95 species of mammals and 570 bird species. Cheetahs sprint across open grasslands, hyenas patrol in packs, and giraffes browse peacefully among fever trees. The diversity is overwhelming and endlessly fascinating.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our experienced safari guides, with their intimate knowledge of animal behavior and migration patterns, ensure every game drive maximizes your wildlife viewing opportunities. They navigate the reserve\'s varied terrain, from riverine forests to open savannas, positioning you for optimal photography and observation.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: \" times=\"\" new=\"\" roman\";\"=\"\">Early morning and late afternoon game drives offer the best wildlife viewing, when animals are most active and the golden light creates perfect photographic conditions. The sounds of the African bush - roaring lions, calling elephants, and chattering birds - create an unforgettable symphony of wilderness.</span></p>', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">At Kileleoni Mara Gateway, every safari is crafted to create lasting memories. Whether you\'re a first-time visitor or a seasoned safari enthusiast, the Maasai Mara\'s wildlife spectacle never fails to amaze and inspire.</span></font></p>', 0, 'Experience the ultimate wildlife safari at Kileleoni Mara Gateway - where every game drive reveals the magnificent diversity of African wildlife in their natural habitat.', 0),
(2, 2, '1758177468_1_1757750566_1_blog-tent.webp', '1758177468_2_1757750567_1_blog-tent.webp', 'Luxury Safari Accommodation: Your Gateway to Maasai Mara', 'luxury-safari-accommodation:-your-gateway-to-maasai-mara', 'Safari Lodge, Luxury Lodge, Accommodation', 'admin@kileleoni.com', 'published', '2025-09-13 13:01:02', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Kileleoni Mara Gateway redefines luxury safari accommodation, seamlessly blending comfort with authentic African wilderness experiences. Nestled strategically near the Maasai Mara National Reserve, our lodge offers an intimate retreat where modern amenities meet traditional safari charm.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our accommodation options cater to diverse preferences, from spacious safari tents with panoramic views of the surrounding landscape to elegant lodge suites designed for ultimate comfort. Each room features carefully selected furnishings that reflect local craftsmanship while providing contemporary conveniences expected by discerning travelers.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The architectural design harmoniously integrates with the natural environment, using sustainable materials and traditional building techniques. Large windows and private verandas ensure guests remain connected to the sights and sounds of the African bush while enjoying complete comfort and privacy.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Wake up to the gentle sounds of the wilderness - bird calls, distant animal movements, and the whisper of wind through acacia trees. Each morning brings the anticipation of new adventures, whether it\'s an early game drive, a walking safari, or simply enjoying breakfast while watching wildlife from your private deck.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our dining experiences showcase both international cuisine and authentic local flavors, prepared by skilled chefs using fresh, locally-sourced ingredients. Bush dinners under star-filled African skies create unforgettable dining experiences that complement your safari adventure.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The lodge\'s common areas, including the main lounge and viewing deck, provide perfect spaces for relaxation and wildlife observation. Many guests spend peaceful afternoons watching elephants, giraffes, and various antelope species as they move across the landscape visible from the lodge.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: \" times=\"\" new=\"\" roman\";\"=\"\">Evening entertainment might include traditional Maasai cultural performances, educational talks about wildlife conservation, or simply gathering around the campfire to share the day\'s safari experiences with fellow travelers.</span></p>', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">At Kileleoni Mara Gateway, luxury means experiencing the raw beauty of Africa without compromising on comfort, service, or authentic cultural connections.</span></font></p>', 0, 'Discover luxury safari accommodation at Kileleoni Mara Gateway - where comfort meets adventure in the heart of Kenya\'s most famous wildlife reserve.', 0),
(3, 3, '1758177362_1_1757750530_1_blog-wildbeest.webp', '1758177362_2_1757750530_2_blog-wildbeest.webp', 'Witnessing the Great Migration: Nature\'s Greatest Spectacle', 'witnessing-the-great-migration:-nature\'s-greatest-spectacle', 'Great Migration, Wildlife Viewing, Migration Season', 'admin@kileleoni.com', 'published', '2025-09-13 13:01:15', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Great Migration stands as nature\'s most magnificent spectacle, where over two million wildebeest, zebras, and gazelles traverse the Serengeti-Mara ecosystem in an endless cycle of survival. At Kileleoni Mara Gateway, we offer front-row seats to this incredible natural phenomenon that has captivated wildlife enthusiasts for generations.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Between July and October, the Maasai Mara becomes the stage for one of Africa\'s most dramatic wildlife encounters. The migrating herds arrive from the Serengeti, driven by ancient instincts and the promise of fresh grazing lands. The sight of endless columns of animals stretching to the horizon creates an unforgettable impression of Africa\'s wild abundance.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Mara River crossings represent the migration\'s most perilous moments. Thousands of animals gather at crossing points, hesitating before plunging into crocodile-infested waters. The dramatic scenes that unfold - from successful crossings to predator encounters - showcase the raw reality of survival in the African wilderness.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our strategic location provides exceptional access to key migration routes and river crossing points. Our experienced guides understand animal behavior patterns and can position guests for optimal viewing opportunities. They know which crossing points are most active and can anticipate when major movements are likely to occur.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The migration brings increased predator activity as lions, cheetahs, leopards, and hyenas follow the herds. This concentration of wildlife creates exceptional game viewing opportunities, with multiple species interactions occurring throughout the day. Photography enthusiasts find endless subjects for capturing Africa\'s wildlife drama.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Beyond the river crossings, the migration transforms the entire Mara landscape. Vast herds spread across the plains, creating a dynamic, ever-changing wildlife spectacle. The sound of countless hooves, the dust clouds, and the constant movement create an atmosphere unlike anywhere else on Earth.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: \" times=\"\" new=\"\" roman\";\"=\"\">Weather patterns, grass quality, and water availability influence the migration\'s timing and routes. Our guides monitor these factors closely, ensuring guests experience the best possible migration viewing during their stay.</span></p>', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Great Migration represents nature\'s most powerful reminder of Africa\'s wild heritage. At Kileleoni Mara Gateway, we ensure you witness this extraordinary spectacle in comfort and with expert guidance.</span></font></p>', 0, 'Experience the Great Migration at Kileleoni Mara Gateway - witness nature\'s most spectacular wildlife event as millions of animals cross the Mara River in their ancient journey.', 0),
(4, 6, '1758177319_1_1757750494_1_blog-maasai-culture.webp', '1758177319_2_1757750494_2_blog-maasai-culture.webp', 'Authentic Maasai Cultural Experience: Beyond the Safari', 'authentic-maasai-cultural-experience:-beyond-the-safari', 'Maasai Culture, Cultural Tours, Local Community', 'admin@kileleoni.com', 'published', '2025-09-13 13:01:16', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Maasai people have lived harmoniously with wildlife in the greater Mara ecosystem for centuries, developing a rich cultural heritage that continues to thrive today. At Kileleoni Mara Gateway, we offer authentic cultural experiences that provide deeper understanding of this fascinating semi-nomadic community and their enduring traditions.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our cultural tours take guests to genuine Maasai villages where families continue traditional lifestyles while adapting to modern challenges. These visits offer intimate glimpses into daily life, from cattle herding practices that have sustained the community for generations to traditional crafts that reflect centuries of artistic expression.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Maasai\'s intricate relationship with wildlife becomes evident through their traditional stories, songs, and ceremonies. Their deep ecological knowledge, passed down through oral traditions, reveals sophisticated understanding of animal behavior, seasonal patterns, and sustainable land management practices that modern conservation efforts increasingly recognize and value.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Traditional Maasai dwellings, constructed from mud, cow dung, and local materials, demonstrate remarkable adaptation to the semi-arid environment. Guests learn about construction techniques, social organization within the village, and the important roles different age groups play in community life and decision-making processes.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Cultural demonstrations include traditional dances, where warriors showcase their jumping abilities and distinctive vocal styles. These performances, accompanied by authentic costumes and traditional instruments, provide entertainment while preserving important cultural expressions that strengthen community identity and pride.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Local artisans demonstrate traditional beadwork, woodcarving, and other crafts that have economic and cultural significance. Guests can purchase authentic handmade items directly from craftspeople, supporting local economies while acquiring meaningful mementos of their African experience.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: \" times=\"\" new=\"\" roman\";\"=\"\">These cultural interactions foster mutual understanding and respect between visitors and local communities. They highlight the importance of cultural preservation while demonstrating how traditional knowledge contributes to modern conservation efforts and sustainable tourism development.</span></p>', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Cultural experiences at Kileleoni Mara Gateway enrich your safari journey, providing authentic connections with the Maasai people and deeper appreciation for their remarkable heritage and ongoing contributions to conservation.</span></font></p>', 0, 'Discover authentic Maasai culture at Kileleoni Mara Gateway - experience traditional life, customs, and the deep connection between the Maasai people and wildlife conservation.', 0),
(5, 5, '1758177208_1_1757750377_1_blog-wildlife-photography.webp', '1758177208_2_1757750377_2_blog-wildlife-photography.webp', 'Ultimate Safari Photography Guide: Capturing African Wildlife', 'ultimate-safari-photography-guide:-capturing-african-wildlife', 'Wildlife Photography, Photography Safari, Safari Tips', 'admin@kileleoni.com', 'published', '2025-09-13 13:01:28', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Safari photography presents unique opportunities and challenges that differ significantly from other forms of wildlife photography. At Kileleoni Mara Gateway, we help guests capture stunning images of African wildlife by providing expert guidance, optimal positioning, and insider knowledge about animal behavior and the best photographic conditions in the Maasai Mara.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The golden hours of early morning and late afternoon provide the most spectacular lighting conditions for wildlife photography. During these times, the soft, warm light enhances animal colors and creates dramatic shadows that add depth and dimension to photographs. Our game drives are specifically timed to maximize these optimal lighting conditions.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Understanding animal behavior significantly improves photographic success. Lions resting during midday heat may suddenly become active as temperatures cool, providing action shots. Elephants often visit water sources at predictable times, creating opportunities for reflection shots and interaction photography. Our experienced guides share behavioral insights that help anticipate photogenic moments.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Camera settings require constant adjustment in the dynamic safari environment. Fast shutter speeds capture running cheetahs and leaping gazelles, while slower speeds can create artistic motion blur effects. Understanding depth of field helps isolate subjects from busy backgrounds, creating professional-quality wildlife portraits that stand out.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Composition techniques become crucial when photographing in the vast African landscape. The rule of thirds helps position animals effectively within the frame, while leading lines created by rivers, paths, or terrain features draw viewers into the image. Including environmental context showcases animals in their natural habitat rather than creating zoo-like portraits.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Patience often determines photographic success in safari settings. Waiting for the perfect moment - a lion yawning, an elephant throwing dust, or birds taking flight - separates exceptional images from merely good ones. Our guides understand when to wait and when to move to new locations for better opportunities.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: \" times=\"\" new=\"\" roman\";\"=\"\">Equipment considerations include bringing extra batteries, memory cards, and lens cleaning supplies. Dust protection becomes essential in the African environment. Telephoto lenses allow close-up shots while maintaining safe distances from wildlife, respecting both animal welfare and guest safety.</span></p>', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Safari photography at Kileleoni Mara Gateway combines technical expertise with intimate wildlife knowledge, ensuring guests return home with professional-quality images that capture the essence of their African adventure.</span></font></p>', 0, 'Master safari photography at Kileleoni Mara Gateway - learn professional techniques for capturing stunning African wildlife images with expert guidance and optimal positioning.', 0),
(6, 4, '1758177287_1_1757750441_1_blog-maasai-connservation.webp', '1758177287_2_1757750441_2_blog-maasai-connservation.webp', 'Conservation Through Tourism: Protecting Maasai Mara for Future Generations', 'conservation-through-tourism:-protecting-maasai-mara-for-future-generations', 'Conservation, Eco-Tourism, Wildlife Conservation', 'admin@kileleoni.com', 'published', '2025-09-13 13:01:28', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Conservation and tourism intersect powerfully in the Maasai Mara ecosystem, where responsible safari operations like Kileleoni Mara Gateway contribute directly to wildlife protection and community development. Our commitment to sustainable tourism practices ensures that every guest visit supports long-term conservation efforts while providing authentic African experiences.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Maasai Mara faces significant conservation challenges, including habitat fragmentation, human-wildlife conflict, and climate change impacts. Tourism revenue provides crucial funding for anti-poaching operations, wildlife monitoring programs, and community conservation initiatives that address these challenges through collaborative approaches involving local stakeholders.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Community conservancies surrounding the Maasai Mara National Reserve demonstrate successful models of conservation through tourism. Local Maasai communities receive direct benefits from wildlife conservation through employment opportunities, revenue sharing, and capacity building programs that create sustainable livelihoods while protecting critical wildlife habitat.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our eco-tourism practices minimize environmental impact through sustainable energy use, waste reduction programs, and water conservation measures. Solar power systems, locally-sourced materials, and minimal-impact construction techniques ensure our operations support rather than compromise the delicate ecosystem we depend on.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Educational programs integrated into safari experiences raise awareness about conservation challenges and successes. Guests learn about wildlife research projects, anti-poaching efforts, and community-based conservation initiatives, understanding how their visit contributes to these vital programs and long-term ecosystem protection.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Wildlife monitoring and research benefit from tourism infrastructure and accessibility. Scientists and conservationists utilize safari camps and guides to conduct research on animal populations, migration patterns, and ecosystem health, generating knowledge essential for effective conservation strategies and policy development.</span></font></p>\r\n\r\n<p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: \" times=\"\" new=\"\" roman\";\"=\"\">The economic value of wildlife through tourism creates powerful incentives for conservation among local communities. When wildlife generates more income than alternative land uses, communities become active conservation partners, protecting animals and habitats that might otherwise be threatened by development pressures.</span></p>', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">At Kileleoni Mara Gateway, every safari contributes to conservation success stories, ensuring that future generations will inherit the same magnificent wildlife heritage that captivates visitors today.</span></font></p>', 0, 'Support conservation through tourism at Kileleoni Mara Gateway - where every safari visit contributes to protecting the Maasai Mara ecosystem and supporting local communities.', 0);

--
-- Triggers `posts`
--
DELIMITER $$
CREATE TRIGGER `auto_post_slug` BEFORE INSERT ON `posts` FOR EACH ROW BEGIN
    SET NEW.post_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.post_title), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `post_tags`
--

CREATE TABLE `post_tags` (
  `post_id` int NOT NULL,
  `tag_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post_tags`
--

INSERT INTO `post_tags` (`post_id`, `tag_id`, `created_at`) VALUES
(1, 1, '2025-09-18 06:36:56'),
(1, 2, '2025-09-18 06:36:56'),
(1, 3, '2025-09-18 06:36:56'),
(1, 4, '2025-09-18 06:36:56'),
(1, 6, '2025-09-18 06:36:56'),
(1, 9, '2025-09-18 06:36:56'),
(2, 11, '2025-09-18 06:37:48'),
(2, 12, '2025-09-18 06:37:48'),
(2, 15, '2025-09-18 06:37:48'),
(2, 33, '2025-09-18 06:37:48'),
(2, 38, '2025-09-18 06:37:48'),
(2, 44, '2025-09-18 06:37:48'),
(3, 2, '2025-09-18 06:36:02'),
(3, 5, '2025-09-18 06:36:02'),
(3, 6, '2025-09-18 06:36:02'),
(3, 10, '2025-09-18 06:36:02'),
(3, 34, '2025-09-18 06:36:02'),
(3, 42, '2025-09-18 06:36:02'),
(4, 19, '2025-09-18 06:35:19'),
(4, 21, '2025-09-18 06:35:19'),
(4, 22, '2025-09-18 06:35:19'),
(4, 33, '2025-09-18 06:35:19'),
(4, 36, '2025-09-18 06:35:19'),
(4, 49, '2025-09-18 06:35:19'),
(5, 5, '2025-09-18 06:33:28'),
(5, 9, '2025-09-18 06:33:28'),
(5, 34, '2025-09-18 06:33:28'),
(5, 37, '2025-09-18 06:33:28'),
(5, 47, '2025-09-18 06:33:28'),
(5, 48, '2025-09-18 06:33:28'),
(6, 19, '2025-09-18 06:34:47'),
(6, 20, '2025-09-18 06:34:47'),
(6, 24, '2025-09-18 06:34:47'),
(6, 27, '2025-09-18 06:34:47'),
(6, 28, '2025-09-18 06:34:47'),
(6, 36, '2025-09-18 06:34:47');

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `room_id` int NOT NULL,
  `room_number` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `room_type_id` int NOT NULL,
  `room_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `room_status` enum('available','occupied','maintenance','out_of_order') COLLATE utf8mb4_general_ci DEFAULT 'available',
  `room_notes` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`room_id`, `room_number`, `room_type_id`, `room_name`, `room_status`, `room_notes`, `created_at`, `updated_at`) VALUES
(11, 'TENT-07', 1, 'Gardenia Safari Tent', 'available', 'Secluded location perfect for privacy and romance', '2025-08-22 13:38:56', '2025-08-22 13:38:56'),
(12, 'TENT-08', 1, 'Hibiscus Safari Tent', 'available', 'Best sunset views over the conservancy', '2025-08-22 13:38:56', '2025-08-22 13:38:56'),
(13, 'CAMP-A', 3, 'Riverside Camping Area', 'available', 'Near seasonal river - accommodates up to 6 tents', '2025-08-22 13:38:56', '2025-08-22 13:38:56'),
(14, 'CAMP-B', 3, 'Hilltop Camping Area', 'available', 'Elevated site with panoramic views - accommodates up to 6 tents', '2025-08-22 13:38:56', '2025-08-22 13:38:56'),
(15, 'CAMP-C', 3, 'Forest Edge Camping Area', 'available', 'Shaded area near acacia trees - accommodates up to 6 tents', '2025-08-22 13:38:56', '2025-08-29 10:31:59'),
(16, 'HOUSE-05', 2, 'accasia safari tent', 'available', 'sotign new', '2025-08-25 09:44:52', '2025-08-29 10:32:21'),
(17, 'TENT-02', 2, 'euphoria safari tent', 'available', 'room notes', '2025-08-27 08:44:00', '2025-08-27 10:27:16');

-- --------------------------------------------------------

--
-- Table structure for table `room_types`
--

CREATE TABLE `room_types` (
  `room_type_id` int NOT NULL,
  `type_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `type_slug` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `type_description` text COLLATE utf8mb4_general_ci NOT NULL,
  `type_short_description` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `base_capacity` int NOT NULL,
  `max_capacity` int NOT NULL,
  `room_size` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `base_price_per_night` decimal(10,2) NOT NULL,
  `type_amenities` text COLLATE utf8mb4_general_ci NOT NULL,
  `type_features` text COLLATE utf8mb4_general_ci NOT NULL,
  `type_images` text COLLATE utf8mb4_general_ci NOT NULL,
  `display_image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_types`
--

INSERT INTO `room_types` (`room_type_id`, `type_name`, `type_slug`, `type_description`, `type_short_description`, `base_capacity`, `max_capacity`, `room_size`, `base_price_per_night`, `type_amenities`, `type_features`, `type_images`, `display_image`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Our Tent', 'our-tent', 'Experience authentic safari living in our well-appointed tents at Kileleoni Mara Gateway. Located in the heart of Ol Chorro Oiroua Conservancy, these comfortable canvas accommodations offer a genuine bush experience with modern amenities. Each tent is carefully positioned for privacy and wildlife viewing, featuring furnished patios with views of the surrounding wilderness.', 'Comfortable safari tent with modern amenities in the heart of Maasai Mara conservancy.', 2, 3, '25 sqm', 75.00, 'Comfortable beds with quality bedding, En-suite bathroom with hot shower, Private furnished patio, Mosquito netting, 24-hour solar power, Complimentary Wi-Fi in common areas, Tea/coffee making facilities, Daily housekeeping, Restaurant meals available, Multilingual staff support', 'Canvas construction, Private patio, Safari atmosphere, Conservancy views, Solar powered, Authentic bush experience', 'gallery_1756378655_1_68b0361f0ed38.jpeg,gallery_1756378655_1_68b0361f14dc2.jpeg,gallery_1756378655_1_68b0361f15227.jpeg', 'display_1756378655_1_68b0361f0deed.jpeg', 1, '2025-08-21 10:41:40', '2025-08-28 10:57:35'),
(2, 'Guest House Room', 'guest-house-room', 'Our Guest House Rooms offer comfortable solid-walled accommodation with a home-away-from-home feeling. These well-appointed rooms provide modern amenities while maintaining the authentic safari lodge atmosphere. Perfect for guests who prefer traditional room accommodation over tents.', 'Comfortable guest house room with modern amenities and traditional lodge atmosphere.', 2, 4, '30 sqm', 85.00, 'Queen or twin beds with premium bedding, En-suite bathroom with rainfall shower, Private furnished patio with garden/conservancy views, Air circulation fans, 24-hour room service, Complimentary Wi-Fi, In-room safe, Tea/coffee station, Daily housekeeping, Restaurant access, Luggage storage', 'Solid construction, Private patio, Garden views, Modern amenities, Traditional lodge feel, Family-friendly', '1756115092_2_68ac3094be63c.jpeg,1756115092_2_68ac3094be960.jpeg,1756115092_2_68ac3094beacf.jpeg,1756115092_2_68ac3094beeb7.jpeg,gallery_1756284240_2_68aec5503fc9a.jpeg,gallery_1756284240_2_68aec5503ff14.jpeg,gallery_1756284240_2_68aec55040164.jpeg,gallery_1756291845_2_68aee305977b2.jpeg,gallery_1756291845_2_68aee30597e41.jpeg,gallery_1756291845_2_68aee305983e2.jpeg', 'display_1756291845_2_68aee30595b67.jpeg', 1, '2025-08-21 10:41:40', '2025-08-27 10:51:05'),
(3, 'Camping Site', 'camping-site', 'For the adventurous traveler, our camping sites offer the ultimate bush experience. Bring your own tent and camp under the African stars in designated areas within our conservancy. Shared facilities are provided including clean ablution blocks with hot showers and a communal area for meals.', 'Designated camping area for own tents with shared facilities and authentic bush experience.', 2, 6, 'Open area', 50.00, 'Designated camping spots, Shared ablution blocks with hot showers, Communal dining area, Shared kitchen facilities, Campfire area, Security patrol, Restaurant meals available, Wi-Fi in common areas, Parking area, 24-hour staff support', 'Own tent required, Shared facilities, Campfire experience, Under the stars, Budget-friendly, Adventure camping', 'gallery_1756378712_3_68b03658aec0a.jpeg,gallery_1756378712_3_68b03658af2d5.jpeg,gallery_1756378712_3_68b03658afed8.jpeg', 'display_1756378712_3_68b03658ae401.jpeg', 1, '2025-08-21 10:41:40', '2025-08-28 10:59:07');

--
-- Triggers `room_types`
--
DELIMITER $$
CREATE TRIGGER `auto_room_type_slug` BEFORE INSERT ON `room_types` FOR EACH ROW BEGIN
    SET NEW.type_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.type_name), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `tag_id` int NOT NULL,
  `tag_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `tag_slug` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`tag_id`, `tag_name`, `tag_slug`, `created_at`) VALUES
(1, 'Wildlife Safari', 'wildlife-safari', '2025-09-13 13:00:38'),
(2, 'Maasai Mara', 'maasai-mara', '2025-09-13 13:00:38'),
(3, 'Big Five', 'big-five', '2025-09-13 13:00:38'),
(4, 'Game Drives', 'game-drives', '2025-09-13 13:00:38'),
(5, 'Wildlife Photography', 'wildlife-photography', '2025-09-13 13:00:38'),
(6, 'Great Migration', 'great-migration', '2025-09-13 13:00:38'),
(7, 'Kenya Safari', 'kenya-safari', '2025-09-13 13:00:38'),
(8, 'African Wildlife', 'african-wildlife', '2025-09-13 13:00:38'),
(9, 'Safari Experience', 'safari-experience', '2025-09-13 13:00:38'),
(10, 'Wildlife Viewing', 'wildlife-viewing', '2025-09-13 13:00:38'),
(11, 'Safari Lodge', 'safari-lodge', '2025-09-13 13:00:38'),
(12, 'Accommodation', 'accommodation', '2025-09-13 13:00:38'),
(13, 'Guest Rooms', 'guest-rooms', '2025-09-13 13:00:38'),
(14, 'Safari Tents', 'safari-tents', '2025-09-13 13:00:38'),
(15, 'Luxury Lodge', 'luxury-lodge', '2025-09-13 13:00:38'),
(16, 'Bush Camp', 'bush-camp', '2025-09-13 13:00:38'),
(17, 'Safari Suites', 'safari-suites', '2025-09-13 13:00:38'),
(18, 'Hot Air Balloon', 'hot-air-balloon', '2025-09-13 13:00:38'),
(19, 'Bush Dining', 'bush-dining', '2025-09-13 13:00:38'),
(20, 'Sundowners', 'sundowners', '2025-09-13 13:00:38'),
(21, 'Nature Walks', 'nature-walks', '2025-09-13 13:00:38'),
(22, 'Cultural Tours', 'cultural-tours', '2025-09-13 13:00:38'),
(23, 'Maasai Culture', 'maasai-culture', '2025-09-13 13:00:38'),
(24, 'Adventure Activities', 'adventure-activities', '2025-09-13 13:00:38'),
(25, 'Safari Packages', 'safari-packages', '2025-09-13 13:00:38'),
(26, 'Conservation', 'conservation', '2025-09-13 13:00:38'),
(27, 'Eco-Tourism', 'eco-tourism', '2025-09-13 13:00:38'),
(28, 'Serengeti Ecosystem', 'serengeti-ecosystem', '2025-09-13 13:00:38'),
(29, 'African Savanna', 'african-savanna', '2025-09-13 13:00:38'),
(30, 'Wilderness', 'wilderness', '2025-09-13 13:00:38'),
(31, 'Natural Beauty', 'natural-beauty', '2025-09-13 13:00:38'),
(32, 'Wildlife Conservation', 'wildlife-conservation', '2025-09-13 13:00:38'),
(33, 'Environmental Protection', 'environmental-protection', '2025-09-13 13:00:38'),
(34, 'Guest Experience', 'guest-experience', '2025-09-13 13:00:38'),
(35, 'Safari Guides', 'safari-guides', '2025-09-13 13:00:38'),
(36, 'Hospitality Excellence', 'hospitality-excellence', '2025-09-13 13:00:38'),
(37, 'Premium Service', 'premium-service', '2025-09-13 13:00:38'),
(38, 'Travel Planning', 'travel-planning', '2025-09-13 13:00:38'),
(39, 'Booking Services', 'booking-services', '2025-09-13 13:00:38'),
(40, 'Safari Tips', 'safari-tips', '2025-09-13 13:00:38'),
(41, 'Guest Services', 'guest-services', '2025-09-13 13:00:38'),
(42, 'Kenya Tourism', 'kenya-tourism', '2025-09-13 13:00:38'),
(43, 'East Africa', 'east-africa', '2025-09-13 13:00:38'),
(44, 'Safari Destination', 'safari-destination', '2025-09-13 13:00:38'),
(45, 'Dry Season', 'dry-season', '2025-09-13 13:00:38'),
(46, 'Wet Season', 'wet-season', '2025-09-13 13:00:38'),
(47, 'Migration Season', 'migration-season', '2025-09-13 13:00:38'),
(48, 'Best Safari Time', 'best-safari-time', '2025-09-13 13:00:38'),
(49, 'African Cuisine', 'african-cuisine', '2025-09-13 13:00:38'),
(50, 'Bush Breakfast', 'bush-breakfast', '2025-09-13 13:00:38'),
(51, 'Safari Dining', 'safari-dining', '2025-09-13 13:00:38'),
(52, 'Local Food', 'local-food', '2025-09-13 13:00:38'),
(53, 'Outdoor Dining', 'outdoor-dining', '2025-09-13 13:00:38'),
(54, 'Safari Photography', 'safari-photography', '2025-09-13 13:00:38'),
(55, 'Wildlife Photography Tips', 'wildlife-photography-tips', '2025-09-13 13:00:38'),
(56, 'Adventure Travel', 'adventure-travel', '2025-09-13 13:00:38'),
(57, 'Safari Adventure', 'safari-adventure', '2025-09-13 13:00:38'),
(58, 'Photography Safari', 'photography-safari', '2025-09-13 13:00:38'),
(59, 'Family Safari', 'family-safari', '2025-09-13 13:00:38'),
(60, 'Group Tours', 'group-tours', '2025-09-13 13:00:38'),
(61, 'Honeymoon Safari', 'honeymoon-safari', '2025-09-13 13:00:38'),
(62, 'Safari Holidays', 'safari-holidays', '2025-09-13 13:00:38');

--
-- Triggers `tags`
--
DELIMITER $$
CREATE TRIGGER `auto_tag_slug` BEFORE INSERT ON `tags` FOR EACH ROW BEGIN
    SET NEW.tag_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.tag_name), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_firstname` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_lastname` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `reset_token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_phone` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_profile` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `user_firstname`, `user_lastname`, `user_email`, `user_password`, `user_token`, `reset_token`, `created_at`, `user_phone`, `user_profile`) VALUES
(15, 'joshujohn', '', '', 'joshujohn03@gmail.com', '$2y$10$FXRRpRvs4SEq3e0SU6HW/u3Qfbtf6H7rVU.avOcQ2Vq8gV7KatxxW', '', 'af2bc7e1223a0179da4f883eb17ba7f99fd482fe0c4e0b776d95950fdc7efe2f712430c9f5fca1f725f2824e83f880cd38ce', '2024-02-16 21:06:54', '', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity`
--
ALTER TABLE `activity`
  ADD PRIMARY KEY (`Activity_id`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`Admin_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD UNIQUE KEY `booking_reference` (`booking_reference`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `check_in_date` (`check_in_date`),
  ADD KEY `check_out_date` (`check_out_date`),
  ADD KEY `booking_status` (`booking_status`),
  ADD KEY `guest_email` (`guest_email`),
  ADD KEY `booking_dates` (`check_in_date`,`check_out_date`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`comment_id`);

--
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`consultation_id`),
  ADD KEY `idx_service` (`consultation_service`),
  ADD KEY `idx_status` (`consultation_status`),
  ADD KEY `idx_email` (`consultation_email`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD PRIMARY KEY (`enquiry_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`message_id`);

--
-- Indexes for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`subscriber_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `is_active` (`is_active`),
  ADD KEY `subscription_date` (`subscription_date`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`post_id`);

--
-- Indexes for table `post_tags`
--
ALTER TABLE `post_tags`
  ADD PRIMARY KEY (`post_id`,`tag_id`),
  ADD KEY `tag_id` (`tag_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`room_id`),
  ADD UNIQUE KEY `room_number` (`room_number`),
  ADD KEY `room_type_id` (`room_type_id`),
  ADD KEY `room_status` (`room_status`);

--
-- Indexes for table `room_types`
--
ALTER TABLE `room_types`
  ADD PRIMARY KEY (`room_type_id`),
  ADD UNIQUE KEY `type_slug` (`type_slug`),
  ADD KEY `is_active` (`is_active`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`tag_id`),
  ADD UNIQUE KEY `tag_name` (`tag_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity`
--
ALTER TABLE `activity`
  MODIFY `Activity_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `Admin_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `consultation_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `enquiry_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `message_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `subscriber_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `post_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `room_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `room_types`
--
ALTER TABLE `room_types`
  MODIFY `room_type_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `tag_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
