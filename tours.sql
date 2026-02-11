-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Feb 11, 2026 at 07:18 AM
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
-- Database: `tours`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Admin_id` int NOT NULL,
  `Admin_password` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_email` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `Admin_profile` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_firstname` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_lastname` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `reset_token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_bio` text COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_address` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_phone` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`Admin_id`, `Admin_password`, `Admin_email`, `created_at`, `Admin_profile`, `Admin_firstname`, `Admin_lastname`, `reset_token`, `Admin_bio`, `Admin_address`, `Admin_phone`) VALUES
(37, '$2y$10$CeDuSUuc9bi7Glfnm.B.VujcRhrC4Ay7uGXNO2Lm.0eP8VFHOiPWi', 'joshujohn03@gmail.com', '2025-05-01 11:00:37', 'male', 'Joshua', 'John', '1cfb31c20aa60bf93e0f9e1dfe0da7243fa40f009a068aa6941886d3865d63a92de838872b2bbbcdd4179eb299f4df7840d7', 'nairobi', 'Ngong', '0757140682'),
(40, '$2y$10$f5G4Y6axGSScGwC41Muh3.sWXHKPcoAsSYr8w7PHiqdMeSjLwa6mu', 'techfinitysoftwares@gmail.com', '2025-05-01 11:15:14', 'male', 'Techfinity', 'softwares', '', '', '', ''),
(41, '$2y$10$FL1eZFf3VPhYYcEA9XXEvOHocYfJho.2l6jH.uQfvbprMcjvmkjAO', 'tbuleti@gmail.com', '2025-05-02 10:23:09', 'male', 'Titus', 'Buleti', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int NOT NULL,
  `package_id` int NOT NULL,
  `customer_firstname` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_lastname` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_phone` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_country` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `number_of_adults` int NOT NULL DEFAULT '0',
  `number_of_children` int NOT NULL DEFAULT '0',
  `number_of_infants` int NOT NULL DEFAULT '0',
  `travel_start_date` date NOT NULL,
  `travel_end_date` date NOT NULL,
  `special_requirements` text COLLATE utf8mb4_general_ci,
  `booking_status` enum('pending','confirmed','cancelled') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `package_id`, `customer_firstname`, `customer_lastname`, `customer_email`, `customer_phone`, `customer_country`, `number_of_adults`, `number_of_children`, `number_of_infants`, `travel_start_date`, `travel_end_date`, `special_requirements`, `booking_status`, `created_at`, `updated_at`) VALUES
(1, 10, 'Joshua', 'John', 'joshujohn03@gmail.com', '0757140682', 'Kenya', 2, 2, 0, '2025-01-21', '2025-01-27', '', 'pending', '2025-01-19 21:37:58', '2025-05-20 12:15:39'),
(2, 10, 'Joshua', 'John', 'joshujohn03@gmail.com', '0757140682', 'Kenya', 2, 2, 0, '2025-01-21', '2025-01-27', '', 'pending', '2025-01-19 21:45:44', '2025-07-29 10:05:08'),
(8, 21, 'TITUS', 'BULETI', 'tbuleti@gmail.com', '0710501355', 'KENYA', 1, 0, 0, '2025-05-05', '2025-05-09', '', 'pending', '2025-05-03 07:27:20', '2025-05-03 07:27:20'),
(9, 21, 'TITUS', 'BULETI', 'tbuleti@gmail.com', '0710501355', 'KENYA', 1, 0, 0, '2025-05-05', '2025-05-09', '', 'pending', '2025-05-03 07:32:21', '2025-05-20 12:20:27'),
(10, 5, 'Techfinity', 'softwares', 'techfinitysoftwares@gmail.com', '0748318032', 'Kenya', 2, 2, 3, '2025-07-24', '2025-07-27', 'sometng', 'pending', '2025-07-23 08:14:09', '2025-07-23 08:14:09'),
(11, 5, 'Techfinity', 'softwares', 'techfinitysoftwares@gmail.com', '0748318032', 'Kenya', 2, 2, 4, '2025-07-25', '2025-07-28', 'please input me i will make it well ', 'pending', '2025-07-23 08:24:02', '2025-07-23 08:24:02'),
(12, 5, 'Techfinity', 'softwares', 'techfinitysoftwares@gmail.com', '0748318032', 'Kenya', 2, 2, 4, '2025-07-24', '2025-07-27', 'please input me i will make it well please', 'pending', '2025-07-23 08:28:09', '2025-07-23 08:28:09'),
(13, 5, 'Techfinity', 'softwares', 'techfinitysoftwares@gmail.com', '0748318032', 'Kenya', 2, 2, 4, '2025-07-25', '2025-07-28', 'please input me i will make it well please', 'pending', '2025-07-23 08:29:49', '2025-07-23 08:29:49'),
(14, 6, 'Techfinity', 'softwares', 'techfinitysoftwares@gmail.com', '0748318032', 'Kenya', 2, 1, 0, '2025-07-26', '2025-07-31', 'jjkjlk', 'pending', '2025-07-25 12:12:14', '2025-07-25 12:12:14');

-- --------------------------------------------------------

--
-- Table structure for table `budget_preferences`
--

CREATE TABLE `budget_preferences` (
  `budget_id` int NOT NULL,
  `inquiry_id` int NOT NULL,
  `budget_range` enum('under_5000','5000_to_8000','8000_to_10000','over_10000','not_sure') COLLATE utf8mb4_general_ci NOT NULL,
  `budget_currency` varchar(10) COLLATE utf8mb4_general_ci DEFAULT 'USD',
  `budget_per` enum('per_person','total_group') COLLATE utf8mb4_general_ci DEFAULT 'per_person',
  `flexible_budget` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'no',
  `budget_priorities` text COLLATE utf8mb4_general_ci COMMENT 'What they want to spend most on - accommodation, activities, etc.',
  `all_inclusive_preference` enum('yes','no','no_preference') COLLATE utf8mb4_general_ci DEFAULT 'no_preference',
  `luxury_level` enum('budget','mid_range','luxury','ultra_luxury') COLLATE utf8mb4_general_ci DEFAULT 'mid_range',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `budget_preferences`
--

INSERT INTO `budget_preferences` (`budget_id`, `inquiry_id`, `budget_range`, `budget_currency`, `budget_per`, `flexible_budget`, `budget_priorities`, `all_inclusive_preference`, `luxury_level`, `created_at`, `updated_at`) VALUES
(1, 1, '5000_to_8000', 'USD', 'per_person', 'no', NULL, 'no_preference', 'mid_range', '2025-07-23 10:06:10', '2025-07-23 10:06:10'),
(2, 2, 'under_5000', 'USD', 'per_person', 'no', NULL, 'no_preference', 'budget', '2025-07-25 12:14:33', '2025-07-25 12:14:33');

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
(1, 'Travel Tips & Planning', 'travel-tips-and-planning', 'joshujohn03@gmail.com', '2025-01-11 12:22:00'),
(2, 'Destination Guides', 'destination-guides', 'joshujohn03@gmail.com', '2025-01-11 12:24:21'),
(3, 'Adventure Stories', 'adventure-stories', 'joshujohn03@gmail.com', '2025-01-11 12:24:40'),
(4, 'Safari & Wildlife', 'safari-and-wildlife', 'joshujohn03@gmail.com', '2025-01-11 12:25:02'),
(5, 'Cultural Insights', 'cultural-insights', 'joshujohn03@gmail.com', '2025-01-11 12:25:40'),
(6, 'Travel Photography', 'travel-photography', 'joshujohn03@gmail.com', '2025-01-11 12:26:03'),
(8, 'Eco-Tourism & Sustainability', 'eco-tourism-and-sustainability', 'joshujohn03@gmail.com', '2025-01-11 12:26:49'),
(10, 'Budget Travel', 'budget-travel', 'joshujohn03@gmail.com', '2025-01-11 12:27:27');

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
  `comment_content` text COLLATE utf8mb4_general_ci NOT NULL,
  `comment_status` enum('pending','authorized') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `comment_email` varchar(250) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `country_id` int NOT NULL,
  `country_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `country_description` text COLLATE utf8mb4_general_ci NOT NULL,
  `best_time_to_visit` text COLLATE utf8mb4_general_ci NOT NULL,
  `country_icon` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `country_image` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `climate_data` text COLLATE utf8mb4_general_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`country_id`, `country_name`, `country_description`, `best_time_to_visit`, `country_icon`, `country_image`, `created_at`, `updated_at`, `climate_data`) VALUES
(1, 'Kenya', '<p>Kenya stands as East Africa\'s crown jewel, where ancient traditions meet modern African dynamism. Home to the world-famous Masai Mara, Kenya offers an unparalleled safari experience, particularly during the Great Migration when millions of wildebeest thunder across its plains. The country\'s diverse landscapes range from snow-capped mountains to pristine beaches, creating a tapestry of natural wonder.</p><p>The Masai Mara\'s endless savannas teem with Africa\'s most iconic wildlife, while Amboseli National Park offers the world\'s most spectacular views of Mount Kilimanjaro. Lake Nakuru\'s shores pink with flamingos create one of nature\'s most memorable displays, and the ancient forests of Mount Kenya harbor unique alpine species.</p><p>Along the coast, the warm waters of the Indian Ocean lap against white-sand beaches, where centuries-old Swahili culture thrives in historic towns like Lamu and Mombasa. The coral reefs provide world-class snorkeling and diving opportunities, while coastal forests hide ancient ruins that tell tales of historic trade routes.</p><p>The Great Rift Valley cuts through the country, creating dramatic landscapes dotted with lakes, hot springs, and volcanic features. Lake Naivasha and Lake Baringo offer havens for birdwatchers, while Hell\'s Gate National Park provides unique opportunities for cycling among wildlife.</p><p>Kenya\'s cultural heritage is equally rich, with over 40 ethnic groups including the iconic Maasai, whose traditional lifestyle and vibrant ceremonies continue to captivate visitors. The bustling capital Nairobi perfectly balances urban sophistication with natural wonder, hosting the world\'s only urban national park.</p><p>For adventure seekers, Kenya offers everything from hot air balloon safaris over the Mara to mountain climbing on Mount Kenya, and from camel trekking in the northern frontier to deep-sea fishing off the coast. The country\'s diverse ecosystems support an incredible variety of wildlife, including the \"Big Five\" and numerous endemic species.</p><p>The warmth of Kenyan hospitality, combined with well-developed tourism infrastructure, makes it an ideal destination for both first-time visitors to Africa and seasoned travelers. Whether tracking lions in the savanna, relaxing on pristine beaches, or exploring vibrant markets, Kenya offers an African adventure that sets the standard for wildlife and cultural tourism.</p>', '<p>The optimal time to visit Kenya varies depending on your interests, but generally falls between June and October during the dry season. This period coincides with the Great Migration in the Masai Mara (July to October), offering spectacular wildlife viewing opportunities.</p><p>December to March provides another excellent window for travel, with short rains giving way to warm, dry conditions. This period is ideal for bird watching as many migratory species are present, and the landscapes are lush and green.</p><p>Beach destinations along the coast are best visited from December to March when temperatures are comfortable and waters are clearest for diving and snorkeling. July to October offers another good period for coastal visits with pleasant temperatures and low rainfall.</p><p>For mountain climbing on Mount Kenya, January-February and July-September offer the driest conditions and clearest skies. The shoulder seasons (March-May and November) may experience some rain but offer the advantage of fewer tourists and lower prices.</p><p>Cultural festivals and events occur throughout the year, with many Maasai ceremonies taking place during the dry seasons when travel is easier.</p>', 'https://cdn.countryflags.com/thumbs/kenya/flag-square-250.png', '1736780198_image_kenya.png', '2025-01-06 09:57:22', '2025-07-22 07:09:01', '{\r\n    \"dry_season\": \"June - October, January - February\",\r\n    \"wet_season\": \"March - May, November - December\",\r\n    \"best_safari_months\": \"July - October (Great Migration), January - February\",\r\n    \"temperature_range\": \"15-29°C year-round\",\r\n    \"rainfall_pattern\": \"Two rainy seasons annually\",\r\n    \"best_wildlife_viewing\": \"July - October (Masai Mara), January - February (Calving season)\",\r\n    \"peak_season\": \"July - September, December - January\",\r\n    \"shoulder_season\": \"October - November, February - March\",\r\n    \"low_season\": \"April - June\",\r\n    \"what_to_pack\": {\r\n        \"dry_season\": \"Light layers, warm jacket for evenings, sun hat, sunscreen\",\r\n        \"wet_season\": \"Waterproof jacket, quick-dry clothing, umbrella\"\r\n    },\r\n    \"photography_conditions\": {\r\n        \"best_light\": \"June - September (clear skies)\",\r\n        \"wildlife_concentration\": \"July - October (river crossings)\",\r\n        \"fewer_crowds\": \"January - February, May - June\"\r\n    },\r\n    \"monthly_highlights\": {\r\n        \"January\": \"Calving season in Serengeti, clear skies, fewer tourists\",\r\n        \"February\": \"Calving continues, excellent wildlife viewing\",\r\n        \"March\": \"Long rains begin, green landscapes, bird watching\",\r\n        \"April\": \"Peak wet season, some camps closed, budget-friendly\",\r\n        \"May\": \"End of long rains, excellent photography, very few tourists\",\r\n        \"June\": \"Dry season begins, migration moves north\",\r\n        \"July\": \"Peak season, river crossings, high prices\",\r\n        \"August\": \"Continued river crossings, excellent game viewing\",\r\n        \"September\": \"Migration in Masai Mara, perfect weather\",\r\n        \"October\": \"Migration returns south, shoulder season pricing\",\r\n        \"November\": \"Short rains, green season begins\",\r\n        \"December\": \"Holiday season, excellent weather, high prices\"\r\n    }\r\n}'),
(2, 'Uganda', '<p>Uganda, the \"Pearl of Africa,\" is a land of exceptional natural beauty and biodiversity, where lush rainforests meet vast savannas and snow-capped mountains. This enchanting country is perhaps best known as home to half the world\'s remaining mountain gorillas, offering one of the most profound wildlife encounters on Earth in the misty forests of Bwindi Impenetrable National Park.</p><p>The country\'s primate experiences extend beyond gorillas, with chimpanzee tracking in Kibale Forest National Park providing intimate encounters with our closest relatives. Queen Elizabeth National Park, with its famous tree-climbing lions and diverse wildlife, showcases Uganda\'s savanna ecosystem at its finest.</p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">Murchison Falls National Park presents one of Africa\'s most dramatic natural spectacles, where the mighty Nile River forces its way through a narrow gorge before plunging 43 meters. The thundering waters create a magnificent rainbow-crowned display that has captivated visitors for generations.</span></p><p>The Rwenzori Mountains, also known as the Mountains of the Moon, offer a challenging but rewarding experience for mountaineers and hikers, with their glaciated peaks and unique alpine vegetation. Lake Victoria, Africa\'s largest lake, provides excellent fishing opportunities and serves as a source of the Nile River.</p><p>Uganda\'s cultural heritage is equally rich, with over 50 ethnic groups contributing to a vibrant tapestry of traditions, music, and dance. The warmth and friendliness of Ugandans have earned the country a reputation for exceptional hospitality.</p><p>The capital Kampala bustles with energy, offering a glimpse into modern African city life while maintaining its traditional charm. Local markets, craft villages, and cultural sites provide insights into Uganda\'s rich heritage and contemporary culture.</p><p>From the remote wilderness of Kidepo Valley to the serene shores of Lake Bunyonyi, Uganda offers diverse landscapes and experiences that reward both adventure seekers and nature lovers. The country\'s commitment to conservation and sustainable tourism ensures these natural treasures will continue to inspire future generations.</p>', '<p>Uganda can be visited year-round, but the best wildlife viewing opportunities occur during the dry seasons from June to August and December to February. These months offer optimal conditions for gorilla tracking, with drier trails and better photography opportunities.</p><p>The dry seasons are also ideal for chimpanzee tracking in Kibale Forest and game viewing in the savanna parks. December to February tends to be slightly warmer than June to August, but both periods offer comfortable temperatures for outdoor activities.</p><p>Bird watching is exceptional year-round, but the November to April period is particularly rewarding as migratory species are present and many resident birds are in breeding plumage.</p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">For hiking in the Rwenzori Mountains, the driest months of December to February provide the best conditions, though some rain can be expected even during these months due to the mountain\'s microclimate.</span></p><p>Cultural festivals and community visits can be enjoyed throughout the year, though road conditions to remote areas are best during the dry seasons.</p>', 'https://cdn.countryflags.com/thumbs/uganda/flag-square-250.png', '1736780339_image_uganda.png', '2025-01-06 09:57:22', '2025-07-22 07:09:01', '{\r\n    \"dry_season\": \"December - February, June - August\",\r\n    \"wet_season\": \"March - May, September - November\",\r\n    \"best_safari_months\": \"December - February, June - August\",\r\n    \"temperature_range\": \"18-28°C year-round\",\r\n    \"rainfall_pattern\": \"Two rainy seasons, equatorial climate\",\r\n    \"best_wildlife_viewing\": \"December - February, June - August (Gorilla trekking year-round)\",\r\n    \"peak_season\": \"June - August, December - January\",\r\n    \"shoulder_season\": \"February - March, September - November\",\r\n    \"low_season\": \"April - May\",\r\n    \"what_to_pack\": {\r\n        \"dry_season\": \"Light layers, waterproof hiking boots, warm jacket for highlands\",\r\n        \"wet_season\": \"Waterproof clothing, extra socks, quick-dry materials\"\r\n    },\r\n    \"photography_conditions\": {\r\n        \"best_light\": \"December - February (clearest skies)\",\r\n        \"gorilla_trekking\": \"Year-round (permits required)\",\r\n        \"landscapes\": \"March - May (lush greenery)\"\r\n    },\r\n    \"monthly_highlights\": {\r\n        \"January\": \"Peak dry season, excellent gorilla trekking conditions\",\r\n        \"February\": \"Continued dry weather, perfect for Murchison Falls\",\r\n        \"March\": \"Rains begin, fewer tourists, good value\",\r\n        \"April\": \"Peak wet season, challenging but rewarding trekking\",\r\n        \"May\": \"End of long rains, beautiful landscapes\",\r\n        \"June\": \"Dry season returns, excellent wildlife viewing\",\r\n        \"July\": \"Peak season, best weather for all activities\",\r\n        \"August\": \"Continued excellent conditions, high season pricing\",\r\n        \"September\": \"Weather remains good, fewer crowds than peak\",\r\n        \"October\": \"Short rains begin, still good for trekking\",\r\n        \"November\": \"Wet season, budget-friendly, fewer tourists\",\r\n        \"December\": \"Dry season begins, holiday season\"\r\n    }\r\n}'),
(3, 'Tanzania', '<p>Tanzania embodies the very essence of East African adventure, offering an unparalleled combination of wildlife spectacles, pristine beaches, and ancient cultures. The country is home to the iconic Serengeti National Park, where the Great Migration sees millions of wildebeest and zebra traverse the endless plains in nature\'s most spectacular wildlife show.</p><p>Mount Kilimanjaro, Africa\'s highest peak and the world\'s highest free-standing mountain, rises majestically above the savanna, offering adventurous travelers the challenge of climbing to the \"Roof of Africa.\" Its snow-capped peak provides one of the most remarkable sights in natural history – snow on the equator.</p><p>The Ngorongoro Crater, a UNESCO World Heritage site, represents nature\'s perfect amphitheater. This extinct volcano crater hosts one of the densest concentrations of wildlife in Africa, offering visitors the chance to spot the \"Big Five\" in a single day within its ancient caldera walls.</p><p>Tarangire National Park, famous for its ancient baobab trees and large elephant herds, provides an intimate safari experience away from the crowds. Lake Manyara, with its tree-climbing lions and vast flocks of flamingos, offers yet another unique wildlife viewing opportunity.</p><p>Off the mainland, the Zanzibar Archipelago beckons with its pristine beaches, turquoise waters, and rich history. Stone Town, a UNESCO World Heritage site, tells tales of ancient trade routes through its narrow streets, ornate doors, and historic architecture. The island\'s spice plantations continue centuries-old traditions that once made Zanzibar the \"Spice Island.\"</p><p>The southern circuit, including Selous Game Reserve and Ruaha National Park, offers vast wilderness experiences for those seeking more remote adventures. These lesser-visited parks provide exceptional wildlife viewing without the crowds of their northern counterparts.</p><p>Tanzania\'s cultural heritage is equally diverse, from the traditional Maasai communities of the northern plains to the coastal Swahili culture. The country\'s commitment to conservation, exemplified by the protection of vast wilderness areas, ensures these natural and cultural treasures will endure for generations.</p>', '<p>The best time to visit Tanzania depends largely on what you wish to experience. The dry seasons from June to October and January to February offer the best wildlife viewing opportunities, with the Great Migration reaching the northern Serengeti between July and September.</p><p>For climbing Mount Kilimanjaro, January to March and June to October provide the most favorable conditions, with clearer skies and lower precipitation. The December to February period is particularly popular as it combines good weather with excellent wildlife viewing.</p><p>Zanzibar can be visited year-round, but the best beach weather occurs during the dry seasons. July to October offers pleasant temperatures and low rainfall, perfect for combining a beach holiday with safari activities.</p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">The southern circuit parks are best visited during the dry season from June to October when wildlife concentrates around water sources. However, the green season (November to December and March to May) offers unique opportunities for bird watching and photography with fewer tourists.</span></p><p>Cultural experiences and festivals can be enjoyed throughout the year, though some remote areas are more accessible during the dry seasons when roads are in better condition.</p>', 'https://cdn.countryflags.com/thumbs/tanzania/flag-square-250.png', '1736780465_image_tanzania.png', '2025-01-06 09:57:22', '2025-07-22 07:09:01', '{\r\n    \"dry_season\": \"June - October, January - February\",\r\n    \"wet_season\": \"March - May, November - December\",\r\n    \"best_safari_months\": \"June - October (Dry season), January - February\",\r\n    \"temperature_range\": \"16-30°C year-round\",\r\n    \"rainfall_pattern\": \"Two distinct rainy seasons\",\r\n    \"best_wildlife_viewing\": \"June - October (Serengeti), December - March (Calving)\",\r\n    \"peak_season\": \"June - September, December - February\",\r\n    \"shoulder_season\": \"October - November, March\",\r\n    \"low_season\": \"April - May\",\r\n    \"what_to_pack\": {\r\n        \"dry_season\": \"Warm layers for early mornings, light clothes for day, sun protection\",\r\n        \"wet_season\": \"Rain gear, quick-dry fabrics, waterproof bags\"\r\n    },\r\n    \"photography_conditions\": {\r\n        \"best_light\": \"June - September (minimal clouds)\",\r\n        \"wildlife_action\": \"December - March (calving), July - September (migration)\",\r\n        \"landscapes\": \"March - May (green season, fewer tourists)\"\r\n    },\r\n    \"monthly_highlights\": {\r\n        \"January\": \"Calving season in Ndutu, excellent predator action\",\r\n        \"February\": \"Peak calving, incredible wildlife photography\",\r\n        \"March\": \"Migration moves north, rains begin, fewer crowds\",\r\n        \"April\": \"Green season, dramatic skies, budget travel\",\r\n        \"May\": \"End of rains, excellent birding, minimal tourism\",\r\n        \"June\": \"Perfect weather begins, migration in central Serengeti\",\r\n        \"July\": \"Peak season, river crossings preparation\",\r\n        \"August\": \"Migration in northern Serengeti, excellent game viewing\",\r\n        \"September\": \"Perfect weather continues, great photography\",\r\n        \"October\": \"Migration returns, shoulder season benefits\",\r\n        \"November\": \"Short rains, green landscapes emerging\",\r\n        \"December\": \"Excellent weather, migration in south, holiday season\"\r\n    }\r\n}'),
(4, 'Rwanda', '<p>Rwanda, known as the \"Land of a Thousand Hills,\" has emerged as one of Africa\'s most remarkable success stories and premier tourism destinations. The country\'s transformation is as inspiring as its natural beauty, offering visitors a unique blend of wildlife encounters, cultural experiences, and modern African development.</p><p>The crown jewel of Rwanda\'s tourism is Volcanoes National Park, home to the endangered mountain gorillas. Here, amid the misty slopes of the Virunga Mountains, visitors can experience one of the most profound wildlife encounters on Earth – coming face-to-face with these gentle giants in their natural habitat.</p><p>Nyungwe Forest National Park, one of Africa\'s oldest rainforests, provides sanctuary to 13 primate species, including chimpanzees and colobus monkeys. The forest\'s canopy walk offers a unique perspective of this ancient ecosystem, suspended high above the forest floor.</p><p>Akagera National Park represents Rwanda\'s renaissance in conservation, having been restored to its former glory as a Big Five safari destination. The park\'s scenic savannas, woodlands, and lakes create a diverse ecosystem supporting lions, rhinos, elephants, and a wealth of bird species.</p><p>Lake Kivu, one of Africa\'s Great Lakes, offers a perfect retreat with its pristine beaches and clear waters. The lake\'s shoreline, dotted with small towns and islands, provides opportunities for water sports, boat trips, and relaxation against a backdrop of stunning sunsets.</p><p>The capital city, Kigali, stands as a model of African urban development with its clean streets, modern infrastructure, and vibrant cultural scene. The Kigali Genocide Memorial serves as a powerful reminder of the country\'s past while highlighting the remarkable journey of reconciliation and progress.</p><p>Rwanda\'s commitment to sustainable tourism and conservation is evident in its pioneering environmental policies and community-based tourism initiatives. The country\'s emphasis on high-value, low-impact tourism ensures the preservation of its natural and cultural heritage.</p>', '<p>Rwanda\'s moderate climate makes it a year-round destination, but the best time for gorilla trekking is during the dry seasons from June to September and December to February. These periods offer more comfortable hiking conditions with reduced rainfall.</p><p>The long dry season (June to September) is particularly popular for combining gorilla trekking with other activities like game viewing in Akagera National Park. During this time, wildlife tends to concentrate around water sources, making them easier to spot.</p><p>For chimpanzee tracking in Nyungwe Forest, the dry seasons provide better trail conditions, though the forest can be visited year-round. Bird watching is excellent throughout the year, with the wet seasons (October-November and March-May) being particularly rewarding as migratory species are present.</p><p>Cultural festivals and events occur throughout the year, and Kigali can be comfortably visited in any season. Lake Kivu is most enjoyable during the dry seasons when water activities are least likely to be interrupted by rain.</p><p>The shoulder seasons (October and November) can offer good value for money with fewer tourists, though some rain showers should be expected.</p>', 'https://cdn.countryflags.com/thumbs/rwanda/flag-square-250.png', '1736780605_image_rwanda.png', '2025-01-06 09:57:22', '2025-07-22 07:09:01', '{\r\n    \"dry_season\": \"June - September, December - February\",\r\n    \"wet_season\": \"March - May, October - November\",\r\n    \"best_safari_months\": \"June - September, December - February\",\r\n    \"temperature_range\": \"16-24°C year-round\",\r\n    \"rainfall_pattern\": \"Two rainy seasons, highland climate\",\r\n    \"best_wildlife_viewing\": \"June - September (Gorilla trekking optimal), December - February\",\r\n    \"peak_season\": \"June - September, December - January\",\r\n    \"shoulder_season\": \"February - March, October - November\",\r\n    \"low_season\": \"April - May\",\r\n    \"what_to_pack\": {\r\n        \"dry_season\": \"Layers for temperature variation, sturdy hiking boots, warm jacket\",\r\n        \"wet_season\": \"Waterproof gear, extra layers, waterproof day pack\"\r\n    },\r\n    \"photography_conditions\": {\r\n        \"best_light\": \"June - September (clear mountain skies)\",\r\n        \"gorilla_encounters\": \"Year-round availability\",\r\n        \"cultural_experiences\": \"Dry season optimal for village visits\"\r\n    },\r\n    \"monthly_highlights\": {\r\n        \"January\": \"Excellent weather, perfect for gorilla trekking\",\r\n        \"February\": \"Continued dry conditions, great visibility\",\r\n        \"March\": \"Long rains begin, fewer tourists, budget season\",\r\n        \"April\": \"Peak wet season, challenging but possible trekking\",\r\n        \"May\": \"End of rains, beautiful green landscapes\",\r\n        \"June\": \"Dry season begins, optimal trekking conditions\",\r\n        \"July\": \"Peak season, best weather, book permits early\",\r\n        \"August\": \"Continued excellent conditions, high demand\",\r\n        \"September\": \"Perfect weather continues, shoulder season starts\",\r\n        \"October\": \"Short rains, still good for activities\",\r\n        \"November\": \"Wet season, fewer crowds, good value\",\r\n        \"December\": \"Dry season returns, holiday bookings\"\r\n    }\r\n}');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int NOT NULL,
  `first_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_general_ci GENERATED ALWAYS AS (concat(`first_name`,_utf8mb4' ',`last_name`)) STORED,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `country_of_residence` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `preferred_contact_method` enum('email','phone','whatsapp','sms') COLLATE utf8mb4_general_ci DEFAULT 'email',
  `contact_timezone` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'For scheduling follow-ups',
  `date_of_birth` date DEFAULT NULL,
  `passport_country` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `how_did_you_hear` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Referral source tracking',
  `customer_type` enum('first_time','returning','vip','corporate') COLLATE utf8mb4_general_ci DEFAULT 'first_time',
  `marketing_consent` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'no',
  `communication_preferences` text COLLATE utf8mb4_general_ci COMMENT 'JSON of preferences like newsletter, promotions',
  `total_inquiries` int DEFAULT '0' COMMENT 'Count of inquiries made',
  `total_bookings` int DEFAULT '0' COMMENT 'Count of actual bookings',
  `last_contact_date` datetime DEFAULT NULL,
  `customer_notes` text COLLATE utf8mb4_general_ci COMMENT 'Internal notes about customer',
  `is_active` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'yes',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `first_name`, `last_name`, `email`, `phone`, `country_of_residence`, `preferred_contact_method`, `contact_timezone`, `date_of_birth`, `passport_country`, `how_did_you_hear`, `customer_type`, `marketing_consent`, `communication_preferences`, `total_inquiries`, `total_bookings`, `last_contact_date`, `customer_notes`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Joshua', 'John', 'joshujohn03@gmail.com', '0757140682', 'Kenya', 'email', NULL, NULL, NULL, NULL, 'first_time', 'yes', NULL, 1, 0, '2025-07-23 13:06:10', NULL, 'yes', '2025-07-23 10:06:10', '2025-07-23 10:06:10'),
(2, 'Techfinity', 'softwares', 'techfinitysoftwares@gmail.com', '0748318032', 'Kenya', 'email', NULL, NULL, NULL, NULL, 'first_time', 'yes', NULL, 1, 0, '2025-07-25 15:14:33', NULL, 'yes', '2025-07-25 12:14:33', '2025-07-25 12:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `customer_communications`
--

CREATE TABLE `customer_communications` (
  `communication_id` int NOT NULL,
  `inquiry_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `communication_type` enum('email','phone_call','whatsapp','sms','meeting','quote_sent','follow_up','other') COLLATE utf8mb4_general_ci NOT NULL,
  `direction` enum('outbound','inbound') COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Who initiated the communication',
  `subject` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `message_content` text COLLATE utf8mb4_general_ci COMMENT 'Summary or full content of communication',
  `staff_member` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Who handled this communication',
  `duration_minutes` int DEFAULT NULL COMMENT 'For phone calls and meetings',
  `outcome` enum('positive','neutral','negative','no_response','needs_follow_up') COLLATE utf8mb4_general_ci DEFAULT 'neutral',
  `attachments` text COLLATE utf8mb4_general_ci COMMENT 'JSON list of attached files/documents',
  `customer_response_required` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'no',
  `internal_notes` text COLLATE utf8mb4_general_ci COMMENT 'Private admin notes',
  `scheduled_date` datetime DEFAULT NULL COMMENT 'For scheduled communications',
  `completed_date` datetime DEFAULT NULL COMMENT 'When communication was completed',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `custom_safari_inquiries`
--

CREATE TABLE `custom_safari_inquiries` (
  `inquiry_id` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_phone` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `customer_country` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `inquiry_status` enum('new','in_progress','quote_sent','converted','cancelled') COLLATE utf8mb4_general_ci DEFAULT 'new',
  `preferred_travel_date` date DEFAULT NULL,
  `flexible_dates` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'no',
  `duration_preference` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'e.g., 7-10 days, 2 weeks',
  `special_requests` text COLLATE utf8mb4_general_ci,
  `budget_range` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `admin_notes` text COLLATE utf8mb4_general_ci,
  `priority_level` enum('low','medium','high','urgent') COLLATE utf8mb4_general_ci DEFAULT 'medium',
  `quote_sent_date` datetime DEFAULT NULL,
  `follow_up_date` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `custom_safari_inquiries`
--

INSERT INTO `custom_safari_inquiries` (`inquiry_id`, `customer_id`, `customer_name`, `customer_email`, `customer_phone`, `customer_country`, `inquiry_status`, `preferred_travel_date`, `flexible_dates`, `duration_preference`, `special_requests`, `budget_range`, `admin_notes`, `priority_level`, `quote_sent_date`, `follow_up_date`, `created_at`, `updated_at`) VALUES
(1, 1, 'Joshua John', 'joshujohn03@gmail.com', '0757140682', 'Kenya', 'new', NULL, 'no', NULL, 'we would like to travel', '5000_to_8000', 'Inquiry submitted via Safari Planner Form v2.0 on 2025-07-23 12:06:10', 'medium', NULL, NULL, '2025-07-23 10:06:10', '2025-07-23 10:06:10'),
(2, 2, 'Techfinity softwares', 'techfinitysoftwares@gmail.com', '0748318032', 'Kenya', 'new', NULL, 'no', NULL, 'i want to go to gedi', 'under_5000', 'Inquiry submitted via Safari Planner Form v2.0 on 2025-07-25 14:14:33', 'medium', NULL, NULL, '2025-07-25 12:14:33', '2025-07-25 12:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `discounts`
--

CREATE TABLE `discounts` (
  `discount_id` int NOT NULL,
  `discount_percentage` decimal(5,2) NOT NULL,
  `discount_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `discount_description` text COLLATE utf8mb4_general_ci NOT NULL,
  `active` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'yes',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `discounts`
--

INSERT INTO `discounts` (`discount_id`, `discount_percentage`, `discount_name`, `discount_description`, `active`, `created_at`, `updated_at`) VALUES
(1, 15.00, 'Early Bird Discount', 'Special 15% off for early bookings made at least 60 days before departure date. Perfect for planning ahead!', 'yes', '2025-01-14 09:46:13', '2025-01-14 09:46:13'),
(2, 25.00, 'Group Booking Discount', 'Save 25% when booking for groups of 6 or more people. Great for family trips and friend getaways!', 'yes', '2025-01-14 09:46:13', '2025-01-14 09:46:13'),
(3, 10.00, 'Last Minute Deal', '10% off for last-minute bookings made within 7 days of departure. Perfect for spontaneous travelers!', 'yes', '2025-01-14 09:46:13', '2025-01-14 09:46:13'),
(4, 20.00, 'Off-Season Special', 'Enjoy 20% off during off-peak seasons. Experience the beauty of destinations with fewer crowds.', 'yes', '2025-01-14 09:46:13', '2025-01-14 09:46:13'),
(5, 30.00, 'Holiday Package Discount', 'Special 30% holiday season discount for bookings during major holidays. Make your holidays extra special!', 'yes', '2025-01-14 09:46:13', '2025-01-14 09:46:13');

-- --------------------------------------------------------

--
-- Table structure for table `hotels`
--

CREATE TABLE `hotels` (
  `hotel_id` int NOT NULL,
  `location_id` int NOT NULL,
  `hotel_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `hotel_image` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hotels`
--

INSERT INTO `hotels` (`hotel_id`, `location_id`, `hotel_name`, `hotel_image`, `created_at`, `updated_at`) VALUES
(1, 1, 'Sanctuary Olonana', '1736838323_swimming-pool-sanctuary-olonana-camp-mara-small.jpg', '2025-01-14 07:05:23', '2025-01-14 07:05:23'),
(2, 1, 'Angama Mara', '1736838634_angama.avif', '2025-01-14 07:10:34', '2025-01-14 07:10:34'),
(3, 1, 'Mara Serena Safari Lodge', '1736838674_mara-serena.jpg', '2025-01-14 07:11:14', '2025-01-14 07:11:14'),
(4, 1, 'Sarova Mara Game Camp', '1736838705_mara-sarova.jpg', '2025-01-14 07:11:45', '2025-01-14 07:11:45'),
(5, 1, 'Olare Mara Kempinski', '1736838741_mara-kempinski.avif', '2025-01-14 07:12:21', '2025-01-14 07:12:21'),
(6, 2, 'The Sands at Nomad', '1736839464_nomad-beach-resort.jpg', '2025-01-14 07:24:25', '2025-01-14 07:24:25'),
(7, 2, 'Diani Reef Beach Resort & Spa', '1736839539_diani-reef.png', '2025-01-14 07:25:39', '2025-01-14 07:25:39'),
(8, 2, 'Swahili Beach Resort', '1736839584_swahili beach-resort.jpg', '2025-01-14 07:26:24', '2025-01-14 07:26:24'),
(9, 11, 'The Residence Zanzibar', '1736840069_the-residence-zazibar.jpg', '2025-01-14 07:34:29', '2025-01-14 07:34:29'),
(10, 11, 'Park Hyatt Zanzibar', '1736840097_the-residence-zazibar.jpg', '2025-01-14 07:34:57', '2025-01-14 07:34:57'),
(11, 9, 'Singita Sasakwa Lodge', '1736840135_sakwa.webp', '2025-01-14 07:35:35', '2025-01-14 07:35:35'),
(12, 9, 'Four Seasons Safari Lodge Serengeti', '1736840165_four-seasons.jpg', '2025-01-14 07:36:05', '2025-01-14 07:36:05'),
(13, 17, 'Mweya Safari Lodge', '1736840565_mweya-lodge.jpg', '2025-01-14 07:42:45', '2025-01-14 07:42:45'),
(14, 17, 'Queen Elizabeth Bush Lodge', '1736843939_queen.jpeg', '2025-01-14 07:43:10', '2025-01-14 08:38:59'),
(15, 17, 'Simba Safari Camp', '1736840712_bush-logde.jpg', '2025-01-14 07:45:12', '2025-01-14 07:45:12'),
(17, 18, 'Mfangano Island Lodge', '1736841058_mfangano.jpg', '2025-01-14 07:50:58', '2025-01-14 07:50:58'),
(18, 18, 'Lake Victoria Hotel', '1736841110_lake victoria hotel.jpg', '2025-01-14 07:51:50', '2025-01-14 07:51:50'),
(19, 23, 'Mantis Akagera Game Lodge', '1736841527_mantis akagera.jpg', '2025-01-14 07:58:47', '2025-01-14 07:58:47'),
(20, 23, 'Ruzizi Tented Lodge', '1736841572_ruzizi tented lodge.jpg', '2025-01-14 07:59:32', '2025-01-14 07:59:32'),
(21, 7, 'Lake Naivasha Sopa Resort', '1736841891_sopa-lake naivasha.jpg', '2025-01-14 08:04:51', '2025-01-14 08:04:51'),
(22, 7, 'Enashipai Resort & Spa', '1736841929_enshapai-lake-naivasha.jpg', '2025-01-14 08:05:29', '2025-01-14 08:05:29');

-- --------------------------------------------------------

--
-- Table structure for table `inquiry_activities`
--

CREATE TABLE `inquiry_activities` (
  `inquiry_activity_id` int NOT NULL,
  `inquiry_id` int NOT NULL,
  `activity_id` int NOT NULL,
  `priority_level` enum('must_have','preferred','optional') COLLATE utf8mb4_general_ci DEFAULT 'preferred',
  `specific_notes` text COLLATE utf8mb4_general_ci COMMENT 'Special requirements for this activity',
  `estimated_duration` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'How long they want to spend on this',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inquiry_activities`
--

INSERT INTO `inquiry_activities` (`inquiry_activity_id`, `inquiry_id`, `activity_id`, `priority_level`, `specific_notes`, `estimated_duration`, `created_at`) VALUES
(1, 1, 1, 'preferred', NULL, NULL, '2025-07-23 10:06:10'),
(2, 1, 11, 'preferred', NULL, NULL, '2025-07-23 10:06:10'),
(3, 2, 1, 'preferred', NULL, NULL, '2025-07-25 12:14:33'),
(4, 2, 12, 'preferred', NULL, NULL, '2025-07-25 12:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `inquiry_countries`
--

CREATE TABLE `inquiry_countries` (
  `inquiry_country_id` int NOT NULL,
  `inquiry_id` int NOT NULL,
  `country_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `is_primary_choice` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'no',
  `specific_regions` text COLLATE utf8mb4_general_ci COMMENT 'Specific areas within country they want to visit',
  `priority_order` int DEFAULT '1' COMMENT '1 = first choice, 2 = second choice, etc.',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inquiry_status_history`
--

CREATE TABLE `inquiry_status_history` (
  `status_id` int NOT NULL,
  `inquiry_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `previous_status` enum('new','contacted','in_progress','quote_prepared','quote_sent','follow_up_1','follow_up_2','follow_up_3','negotiating','converted','cancelled','lost') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `current_status` enum('new','contacted','in_progress','quote_prepared','quote_sent','follow_up_1','follow_up_2','follow_up_3','negotiating','converted','cancelled','lost') COLLATE utf8mb4_general_ci NOT NULL,
  `status_changed_by` varchar(100) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Admin user who made the change',
  `change_reason` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Why status was changed',
  `admin_notes` text COLLATE utf8mb4_general_ci COMMENT 'Detailed notes about this status change',
  `next_action_required` text COLLATE utf8mb4_general_ci COMMENT 'What needs to be done next',
  `next_follow_up_date` datetime DEFAULT NULL,
  `assigned_to` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Which staff member is handling this',
  `priority_level` enum('low','medium','high','urgent') COLLATE utf8mb4_general_ci DEFAULT 'medium',
  `estimated_quote_value` decimal(10,2) DEFAULT NULL COMMENT 'Estimated value of potential booking',
  `actual_quote_value` decimal(10,2) DEFAULT NULL COMMENT 'Actual quote sent to customer',
  `conversion_probability` enum('very_low','low','medium','high','very_high') COLLATE utf8mb4_general_ci DEFAULT 'medium',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inquiry_status_history`
--

INSERT INTO `inquiry_status_history` (`status_id`, `inquiry_id`, `customer_id`, `previous_status`, `current_status`, `status_changed_by`, `change_reason`, `admin_notes`, `next_action_required`, `next_follow_up_date`, `assigned_to`, `priority_level`, `estimated_quote_value`, `actual_quote_value`, `conversion_probability`, `created_at`) VALUES
(1, 1, 1, NULL, 'new', 'System', 'Initial inquiry submission', 'Safari inquiry submitted via online form. Travel type: Myself. Budget range: 5000 to 8000. Selected 2 activity preferences. Auto-generated on 2025-07-23 12:06:10', 'Contact customer within 24 hours with initial quote', '2025-07-24 13:06:10', NULL, 'medium', NULL, NULL, 'medium', '2025-07-23 10:06:10'),
(2, 2, 2, NULL, 'new', 'System', 'Initial inquiry submission', 'Safari inquiry submitted via online form. Travel type: Family. Budget range: under 5000. Selected 2 activity preferences. Auto-generated on 2025-07-25 14:14:33', 'Contact customer within 24 hours with initial quote', '2025-07-26 15:14:33', NULL, 'medium', NULL, NULL, 'medium', '2025-07-25 12:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `location_id` int NOT NULL,
  `country_id` int NOT NULL,
  `location_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `location_type` enum('beach','safari','city','mountain','lake','park') COLLATE utf8mb4_general_ci NOT NULL,
  `location_image` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`location_id`, `country_id`, `location_name`, `location_type`, `location_image`, `created_at`, `updated_at`) VALUES
(1, 1, 'Masai Mara', 'safari', '1736803105_maasai-mara.jpg', '2025-01-06 10:01:30', '2025-01-13 21:18:25'),
(2, 1, 'Diani Beach', 'beach', '1736803266_Diani Beach.jpg', '2025-01-06 10:01:30', '2025-01-13 21:21:06'),
(3, 1, 'Lake Nakuru', 'lake', '1736800974_DeWatermark.ai_1736800339888.png', '2025-01-06 10:01:30', '2025-01-13 20:42:54'),
(4, 1, 'Mount Kenya', 'mountain', '1736801212_DeWatermark.ai_1736801170483.png', '2025-01-06 10:01:30', '2025-01-13 20:46:52'),
(5, 1, 'Mombasa', 'beach', '1736801453_DeWatermark.ai_1736801425776.png', '2025-01-06 10:01:30', '2025-01-13 20:50:53'),
(6, 1, 'Amboseli National Park', 'safari', '1736801657_amboseli.jpg', '2025-01-06 10:01:30', '2025-01-13 20:54:17'),
(7, 1, 'Lake Naivasha', 'lake', '1736801710_lake-naivasha.jpg', '2025-01-06 10:01:30', '2025-01-13 20:55:10'),
(8, 1, 'Lamu Island', 'beach', '1736801779_lamu.jpg', '2025-01-06 10:01:30', '2025-01-13 20:56:19'),
(9, 3, 'Serengeti National Park', 'safari', '1736802243_serengeti-na.jpg', '2025-01-06 10:01:30', '2025-01-13 21:04:03'),
(10, 3, 'Mount Kilimanjaro', 'mountain', '1736802318_kilimanjaro.jpg', '2025-01-06 10:01:30', '2025-01-13 21:05:18'),
(11, 3, 'Zanzibar', 'beach', '1736802383_zazibar2.jpg', '2025-01-06 10:01:30', '2025-01-13 21:06:23'),
(12, 3, 'Ngorongoro Crater', 'safari', '1736802439_ngorongoro.jpg', '2025-01-06 10:01:30', '2025-01-13 21:07:19'),
(13, 3, 'Lake Manyara', 'lake', '1736802645_manyara.jpg', '2025-01-06 10:01:30', '2025-01-13 21:10:45'),
(14, 3, 'Tarangire National Park', 'safari', '1736802794_tarangire.jpg', '2025-01-06 10:01:30', '2025-01-13 21:13:14'),
(15, 2, 'Bwindi Impenetrable Forest', 'park', '1736801843_bwidi.jpg', '2025-01-06 10:01:30', '2025-01-13 20:57:23'),
(16, 2, 'Murchison Falls', 'park', '1736801952_Murchison Falls.jpg', '2025-01-06 10:01:30', '2025-01-13 20:59:12'),
(17, 2, 'Queen Elizabeth National Park', 'safari', '1736802028_queen elizabeth.jpg', '2025-01-06 10:01:30', '2025-01-13 21:00:28'),
(18, 2, 'Lake Victoria', 'lake', '1736802122_lake-victoria.jpg', '2025-01-06 10:01:30', '2025-01-13 21:02:02'),
(19, 2, 'Rwenzori Mountains', 'mountain', '1736802182_ruwezori.jpg', '2025-01-06 10:01:30', '2025-01-13 21:03:02'),
(20, 4, 'Volcanoes National Park', 'park', '1736802961_Volcanoes National Park.jpg', '2025-01-06 10:01:30', '2025-01-13 21:16:01'),
(21, 4, 'Lake Kivu', 'lake', '1736803033_lake-kivu.jpg', '2025-01-06 10:01:30', '2025-01-13 21:17:13'),
(22, 4, 'Nyungwe Forest', 'park', '1736803206_Nyungwe Forest.jpg', '2025-01-06 10:01:30', '2025-01-13 21:20:06'),
(23, 4, 'Akagera National Park', 'safari', '1736803338_zebraij.jpg', '2025-01-06 10:01:30', '2025-01-13 21:22:18'),
(28, 1, 'Tsavo East National Park', 'safari', '1736798538_DeWatermark.ai_1736798488102.png', '2025-01-13 20:02:18', '2025-01-13 20:02:18');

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
(17, 'Techfinity softwares', 'Collaboration', 'techfinitysoftwares@gmail.com', 'Hello Maggie can we collaborate in a poem please', '2024-10-03 09:12:42', '0759707049'),
(18, 'Joshua john', 'test', 'joshujohn03@gmail.com', 'my message', '2025-01-11 12:08:36', ''),
(19, 'Joshua john', 'reports', 'techfinitysoftwares@gmail.com', 'joshua', '2025-01-11 12:11:57', ''),
(20, 'John D', 'Free SEO Audit', 'rachel@oval9.com', 'Hi, I represent an SEO company that specializes in getting you AI citations and higher rankings on Google. I’d like to offer you a 100% free SEO audit for your website. Would you be interested?', '2025-06-10 06:59:13', ''),
(21, 'Techfinity softwares', 'bookings', 'techfinitysoftwares@gmail.com', 'someting', '2025-07-29 08:56:20', '0748318032');

-- --------------------------------------------------------

--
-- Table structure for table `package_exclusions`
--

CREATE TABLE `package_exclusions` (
  `exclusion_id` int NOT NULL,
  `package_id` int NOT NULL,
  `exclusion_item` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_exclusions`
--

INSERT INTO `package_exclusions` (`exclusion_id`, `package_id`, `exclusion_item`, `created_at`) VALUES
(1, 1, 'tickets', '2025-01-14 11:58:10'),
(2, 1, 'somethings', '2025-01-14 11:58:10'),
(3, 1, 'caravan', '2025-01-14 11:58:10'),
(95, 22, 'Airfare to Kigali International Airport', '2025-01-14 14:09:17'),
(96, 22, 'Travel insurance', '2025-01-14 14:09:17'),
(97, 22, 'Visa fees', '2025-01-14 14:09:17'),
(98, 22, 'Alcoholic beverages not included in meals', '2025-01-14 14:09:17'),
(99, 22, 'Personal expenses', '2025-01-14 14:09:17'),
(100, 22, 'Gratuities for guides and lodge staff', '2025-01-14 14:09:17'),
(101, 21, 'Airfare', '2025-01-14 14:19:04'),
(102, 21, 'Alcoholic beverages not included in meals', '2025-01-14 14:19:04'),
(103, 21, 'Travel insurance', '2025-01-14 14:19:04'),
(104, 21, 'Tips and gratuities', '2025-01-14 14:19:04'),
(105, 21, 'Personal expenses', '2025-01-14 14:19:04'),
(106, 19, 'Airfare', '2025-01-14 14:27:54'),
(107, 19, 'Alcoholic beverages', '2025-01-14 14:27:54'),
(108, 19, 'Travel insurance', '2025-01-14 14:27:54'),
(109, 19, 'Personal expenses', '2025-01-14 14:27:54'),
(110, 19, 'Optional bike rental for Hell’s Gate exploration', '2025-01-14 14:27:54'),
(111, 18, 'Airfare', '2025-01-14 14:42:12'),
(112, 18, 'Travel insurance', '2025-01-14 14:42:12'),
(113, 18, 'Visa fees', '2025-01-14 14:42:12'),
(114, 18, 'Alcoholic beverages', '2025-01-14 14:42:12'),
(115, 18, 'Optional chimpanzee tracking permit', '2025-01-14 14:42:12'),
(116, 18, 'Personal expenses', '2025-01-14 14:42:12'),
(117, 16, 'Travel insurance', '2025-01-14 14:50:39'),
(118, 16, 'Gratuities', '2025-01-14 14:50:39'),
(119, 16, 'Personal shopping expenses', '2025-01-14 14:50:39'),
(120, 16, 'Alcoholic beverages outside of package inclusions', '2025-01-14 14:50:39'),
(121, 15, 'Lunches', '2025-01-14 15:02:26'),
(122, 15, 'Travel insurance', '2025-01-14 15:02:26'),
(123, 15, 'Alcoholic beverages', '2025-01-14 15:02:26'),
(124, 15, 'Personal expenses', '2025-01-14 15:02:26'),
(125, 15, 'Water sports (optional add-on)', '2025-01-14 15:02:26'),
(126, 14, 'Personal shopping', '2025-01-14 15:09:11'),
(127, 14, 'Insurance', '2025-01-14 15:09:11'),
(128, 14, 'Gratuities', '2025-01-14 15:09:11'),
(129, 13, 'Personal expenses', '2025-01-14 15:16:25'),
(130, 13, 'Gratuities', '2025-01-14 15:16:25'),
(131, 13, 'Insurance', '2025-01-14 15:16:25'),
(137, 10, 'International airfare', '2025-01-15 05:52:01'),
(138, 10, 'Personal expenses', '2025-01-15 05:52:01'),
(139, 10, 'Optional spa treatments', '2025-01-15 05:52:01'),
(140, 10, 'Gratuities for staff', '2025-01-15 05:52:01'),
(141, 10, 'Insurance', '2025-01-15 05:52:01'),
(142, 9, 'International airfare', '2025-01-15 06:01:12'),
(143, 9, 'Travel insurance', '2025-01-15 06:01:12'),
(144, 9, 'Gratuities for guides', '2025-01-15 06:01:12'),
(145, 9, 'Alcoholic beverages', '2025-01-15 06:01:12'),
(146, 9, 'Specialized photography equipment rental', '2025-01-15 06:01:12'),
(147, 8, 'Airfare', '2025-01-15 06:14:19'),
(148, 8, 'Travel insurance', '2025-01-15 06:14:19'),
(149, 8, 'Personal expenses', '2025-01-15 06:14:19'),
(150, 8, 'Premium beverages', '2025-01-15 06:14:19'),
(151, 8, 'Optional balloon safari', '2025-01-15 06:14:19'),
(152, 11, 'Lunches', '2025-01-15 06:19:51'),
(153, 11, 'Travel insurance', '2025-01-15 06:19:51'),
(154, 11, 'Premium beach activities (jet-skiing, kite-surfing)', '2025-01-15 06:19:51'),
(155, 11, 'Personal expenses', '2025-01-15 06:19:51'),
(156, 11, 'Alcoholic beverages', '2025-01-15 06:19:51'),
(157, 7, 'Airfare', '2025-01-15 06:26:43'),
(158, 7, 'Travel insurance', '2025-01-15 06:26:43'),
(159, 7, 'Visa fees', '2025-01-15 06:26:43'),
(160, 7, 'Personal expenses', '2025-01-15 06:26:43'),
(161, 7, 'Hot air balloon safari', '2025-01-15 06:26:43'),
(162, 6, 'Airfare', '2025-01-15 06:31:50'),
(163, 6, 'Travel insurance', '2025-01-15 06:31:50'),
(164, 6, 'Visa fees', '2025-01-15 06:31:50'),
(165, 6, 'Personal expenses', '2025-01-15 06:31:50'),
(166, 6, 'Camera equipment', '2025-01-15 06:31:50'),
(167, 5, 'Airfare', '2025-01-15 06:35:55'),
(168, 5, 'Travel insurance', '2025-01-15 06:35:55'),
(169, 5, 'Visa fees', '2025-01-15 06:35:55'),
(170, 5, 'Personal expenses', '2025-01-15 06:35:55');

-- --------------------------------------------------------

--
-- Table structure for table `package_gallery`
--

CREATE TABLE `package_gallery` (
  `gallery_id` int NOT NULL,
  `package_id` int NOT NULL,
  `image_1` varchar(250) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Main large image',
  `image_2` varchar(250) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'First small image',
  `image_3` varchar(250) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Second small image',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_gallery`
--

INSERT INTO `package_gallery` (`gallery_id`, `package_id`, `image_1`, `image_2`, `image_3`, `created_at`) VALUES
(1, 1, '1736855890_gallery_amboseli.jpg', '1736855890_gallery_angama.avif', '1736855890_gallery_bush-logde.jpg', '2025-01-14 11:58:10'),
(2, 22, '1736863326_gallery_akangera-feature.jpg', '1736863326_gallery_akangera-gal1.jpeg', '1736863326_gallery_akangera-gal2.jpg', '2025-01-14 14:02:06'),
(3, 21, '1736864344_gallery_naivasha2.jpg', '1736864344_gallery_naivasha3.jpg', '1736864344_gallery_naivasha1.jpg', '2025-01-14 14:19:04'),
(4, 19, '1736864874_gallery_naivasha-2-1.avif', '1736864874_gallery_naivasha-2-2.jpg', '1736864874_gallery_naivasha-2-3.jpg', '2025-01-14 14:27:54'),
(5, 18, '1736865732_gallery_queen-1.jpg', '1736865732_gallery_queen-2.jpg', '1736865732_gallery_queen3.jpg', '2025-01-14 14:42:12'),
(6, 16, '1736866239_gallery_zazibar-2.jpg', '1736866239_gallery_zazibar-3.jpg', '1736866239_gallery_zazibar-1.jpg', '2025-01-14 14:50:39'),
(7, 15, '1736866946_gallery_zazibar-2-2.jpg', '1736866946_gallery_zazibar-2-3.jpg', '1736866946_gallery_zazibar-2-1.jpg', '2025-01-14 15:02:27'),
(8, 14, '1736867351_gallery_diani-1.jpg', '1736867351_gallery_diani-2.jpg', '1736867351_gallery_diani-3.jpg', '2025-01-14 15:09:11'),
(9, 13, '1736867785_gallery_diani-2-2.jpg', '1736867785_gallery_diani-2-3.jpg', '1736867785_gallery_diani-2-1.jpg', '2025-01-14 15:16:25'),
(10, 10, '1736920273_gallery_serengeti-1.jpg', '1736920273_gallery_serengeti-2.jpg', '1736920273_gallery_serengeti-na.jpg', '2025-01-15 05:51:13'),
(11, 9, '1736920872_gallery_serenget-2-2.jpg', '1736920872_gallery_serenget-2-3.jpg', '1736920872_gallery_serengeti-2-1.jpg', '2025-01-15 06:01:12'),
(12, 8, '1736921659_gallery_serengeti-3-1.jpg', '1736921659_gallery_serengeti-3-2.jpg', '1736921659_gallery_serengeti-3-3.jpg', '2025-01-15 06:14:19'),
(13, 11, '1736921991_gallery_diani-3-1.jpg', '1736921991_gallery_diani-3-2.jpg', '1736921991_gallery_diani-3-3.jpg', '2025-01-15 06:19:51'),
(14, 7, '1736922403_gallery_mara-21.avif', '1736922403_gallery_mara-22.avif', '1736922403_gallery_mara-23.avif', '2025-01-15 06:26:43'),
(15, 6, '1736922710_gallery_mara-32.jpg', '1736922710_gallery_mara-33.jpg', '1736922710_gallery_mara-31.jpg', '2025-01-15 06:31:50'),
(16, 5, '1736922955_gallery_mara-41.jpg', '1736922955_gallery_mara-42.jpg', '1736922955_gallery_mara-43.jpg', '2025-01-15 06:35:55');

-- --------------------------------------------------------

--
-- Table structure for table `package_hotel_mappings`
--

CREATE TABLE `package_hotel_mappings` (
  `package_id` int NOT NULL,
  `hotel_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_hotel_mappings`
--

INSERT INTO `package_hotel_mappings` (`package_id`, `hotel_id`) VALUES
(1, 1),
(6, 1),
(6, 2),
(7, 2),
(1, 3),
(5, 3),
(6, 3),
(1, 4),
(5, 4),
(7, 4),
(1, 5),
(5, 5),
(6, 5),
(11, 6),
(13, 6),
(14, 6),
(11, 7),
(14, 7),
(11, 8),
(14, 8),
(15, 9),
(16, 9),
(15, 10),
(16, 10),
(8, 11),
(9, 11),
(10, 11),
(8, 12),
(9, 12),
(10, 12),
(18, 13),
(18, 14),
(18, 15),
(22, 19),
(22, 20),
(19, 21),
(21, 21),
(19, 22),
(21, 22);

-- --------------------------------------------------------

--
-- Table structure for table `package_inclusions`
--

CREATE TABLE `package_inclusions` (
  `inclusion_id` int NOT NULL,
  `package_id` int NOT NULL,
  `inclusion_item` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_inclusions`
--

INSERT INTO `package_inclusions` (`inclusion_id`, `package_id`, `inclusion_item`, `created_at`) VALUES
(1, 1, 'water', '2025-01-14 11:58:10'),
(2, 1, 'ticket', '2025-01-14 11:58:10'),
(3, 1, 'something', '2025-01-14 11:58:10'),
(4, 1, 'air ticket 2', '2025-01-14 11:58:10'),
(5, 1, 'nothing', '2025-01-14 11:58:10'),
(168, 22, 'Luxury accommodation in Akagera National Park lodges', '2025-01-14 14:09:17'),
(169, 22, 'Transportation in a private safari vehicle', '2025-01-14 14:09:17'),
(170, 22, 'All meals (Breakfast, Lunch, Dinner)', '2025-01-14 14:09:17'),
(171, 22, 'Game drives with a professional guide', '2025-01-14 14:09:17'),
(172, 22, 'Boat safari on Lake Ihema', '2025-01-14 14:09:17'),
(173, 22, 'Park entry fees', '2025-01-14 14:09:17'),
(174, 22, 'Sundowner experience', '2025-01-14 14:09:17'),
(175, 22, 'Night game drive for nocturnal wildlife viewing', '2025-01-14 14:09:17'),
(176, 22, 'Refreshments and bottled water during safaris', '2025-01-14 14:09:17'),
(177, 21, 'Luxury accommodation', '2025-01-14 14:19:04'),
(178, 21, 'Transportation in a private vehicle', '2025-01-14 14:19:04'),
(179, 21, 'Daily gourmet meals (Breakfast, Lunch, Dinner)', '2025-01-14 14:19:04'),
(180, 21, 'Private boat ride on Lake Naivasha', '2025-01-14 14:19:04'),
(181, 21, 'Guided bird-watching tours', '2025-01-14 14:19:04'),
(182, 21, 'Visit to Hell’s Gate National Park', '2025-01-14 14:19:04'),
(183, 21, 'Entry fees to parks and attractions', '2025-01-14 14:19:04'),
(184, 21, 'Evening sundowners and bonfires', '2025-01-14 14:19:04'),
(185, 21, 'Professional guide services', '2025-01-14 14:19:04'),
(186, 21, 'Complimentary spa treatments', '2025-01-14 14:19:04'),
(187, 19, 'Accommodation in mid-range lodges', '2025-01-14 14:27:54'),
(188, 19, 'Transportation to and from Nairobi', '2025-01-14 14:27:54'),
(189, 19, 'Daily meals (Breakfast, Lunch, Dinner)', '2025-01-14 14:27:54'),
(190, 19, 'Guided nature walks', '2025-01-14 14:27:54'),
(191, 19, 'Boat ride on Lake Naivasha', '2025-01-14 14:27:54'),
(192, 19, 'Visit to Hell’s Gate National Park', '2025-01-14 14:27:54'),
(193, 19, 'Park entry fees', '2025-01-14 14:27:54'),
(194, 19, 'Bottled water during activities', '2025-01-14 14:27:54'),
(195, 18, 'Accommodation in mid-range lodges', '2025-01-14 14:42:12'),
(196, 18, 'Transportation in 4x4 safari vehicles', '2025-01-14 14:42:12'),
(197, 18, 'Game drives', '2025-01-14 14:42:12'),
(198, 18, 'Kazinga Channel boat safari', '2025-01-14 14:42:12'),
(199, 18, 'Park entrance fees', '2025-01-14 14:42:12'),
(200, 18, 'Daily meals (Breakfast, Lunch, Dinner)', '2025-01-14 14:42:12'),
(201, 18, 'Bottled water during activities', '2025-01-14 14:42:12'),
(202, 18, 'Guided forest walk in Maramagambo Forest', '2025-01-14 14:42:12'),
(203, 18, 'Visit to the Katwe Salt Crater Lake', '2025-01-14 14:42:12'),
(204, 16, 'Accommodation in private beachfront villas', '2025-01-14 14:50:39'),
(205, 16, 'Round-trip flights from Nairobi to Zanzibar', '2025-01-14 14:50:39'),
(206, 16, 'Private airport transfers', '2025-01-14 14:50:39'),
(207, 16, 'Welcome champagne and fruit basket', '2025-01-14 14:50:39'),
(208, 16, 'Daily breakfast, lunch, and candlelit dinners', '2025-01-14 14:50:39'),
(209, 16, 'Private dhow sunset cruise', '2025-01-14 14:50:39'),
(210, 16, 'Spice farm tour with cooking class', '2025-01-14 14:50:39'),
(211, 16, 'Couples’ spa treatment', '2025-01-14 14:50:39'),
(212, 16, 'Beachside bonfire and stargazing experience', '2025-01-14 14:50:39'),
(213, 16, 'Personal concierge service', '2025-01-14 14:50:39'),
(214, 15, 'Accommodation in family-friendly resorts', '2025-01-14 15:02:26'),
(215, 15, 'Round-trip flights from Nairobi to Zanzibar', '2025-01-14 15:02:26'),
(216, 15, 'Airport transfers', '2025-01-14 15:02:26'),
(217, 15, 'Daily breakfast and dinner', '2025-01-14 15:02:26'),
(218, 15, 'Guided Stone Town tour', '2025-01-14 15:02:26'),
(219, 15, 'Prison Island excursion with snorkeling', '2025-01-14 15:02:26'),
(220, 15, 'Cultural dance performance', '2025-01-14 15:02:26'),
(221, 15, 'Access to kids’ play areas and activities', '2025-01-14 15:02:26'),
(222, 15, 'Beach games and family bonding activities', '2025-01-14 15:02:26'),
(223, 14, 'Accommodation in luxury private villas', '2025-01-14 15:09:11'),
(224, 14, 'Round-trip flight tickets from Nairobi to Ukunda', '2025-01-14 15:09:11'),
(225, 14, 'Chauffeured private transfers', '2025-01-14 15:09:11'),
(226, 14, 'All meals with chef-prepared dining', '2025-01-14 15:09:11'),
(227, 14, 'Helicopter tours of the coastline', '2025-01-14 15:09:11'),
(228, 14, 'Luxury dhow cruise with live music', '2025-01-14 15:09:11'),
(229, 14, 'Marine park excursion', '2025-01-14 15:09:11'),
(230, 14, 'Personal butler services', '2025-01-14 15:09:11'),
(231, 14, 'Guided yoga sessions', '2025-01-14 15:09:11'),
(232, 13, 'Accommodation in 5-star beachfront resorts', '2025-01-14 15:16:25'),
(233, 13, 'Round-trip flight tickets from Nairobi to Ukunda', '2025-01-14 15:16:25'),
(234, 13, 'Private transfers with luxury vehicles', '2025-01-14 15:16:25'),
(235, 13, 'Gourmet meals and premium drinks', '2025-01-14 15:16:25'),
(236, 13, 'Spa treatments', '2025-01-14 15:16:25'),
(237, 13, 'Private sunset dhow cruise', '2025-01-14 15:16:25'),
(238, 13, 'Exclusive beach access and private cabanas', '2025-01-14 15:16:25'),
(239, 13, 'Scuba diving and deep-sea fishing trips', '2025-01-14 15:16:25'),
(248, 10, 'Accommodation in luxury lodges', '2025-01-15 05:52:01'),
(249, 10, 'Private transportation in 4x4 vehicles', '2025-01-15 05:52:01'),
(250, 10, 'Morning and evening game drives with expert guides', '2025-01-15 05:52:01'),
(251, 10, 'All park fees', '2025-01-15 05:52:01'),
(252, 10, 'Gourmet meals and premium drinks', '2025-01-15 05:52:01'),
(253, 10, 'Hot air balloon safari', '2025-01-15 05:52:01'),
(254, 10, 'Sundowner cocktails and bush dining experiences', '2025-01-15 05:52:01'),
(255, 10, 'Photography workshops', '2025-01-15 05:52:01'),
(256, 9, 'Accommodation in mid-range lodges', '2025-01-15 06:01:12'),
(257, 9, 'Private ground transportation', '2025-01-15 06:01:12'),
(258, 9, 'Morning and evening game drives', '2025-01-15 06:01:12'),
(259, 9, 'Park entry fees', '2025-01-15 06:01:12'),
(260, 9, 'Daily meals and soft drinks', '2025-01-15 06:01:12'),
(261, 9, 'Visit to local Maasai village', '2025-01-15 06:01:12'),
(262, 9, 'Guided bush walks', '2025-01-15 06:01:12'),
(263, 8, 'Accommodation in budget tents', '2025-01-15 06:14:19'),
(264, 8, 'Shared transportation', '2025-01-15 06:14:19'),
(265, 8, 'Morning and evening game drives', '2025-01-15 06:14:19'),
(266, 8, 'Park fees', '2025-01-15 06:14:19'),
(267, 8, 'Daily meals (Breakfast, Lunch, Dinner)', '2025-01-15 06:14:19'),
(268, 8, 'Guided tours by experienced guides', '2025-01-15 06:14:19'),
(269, 11, 'Accommodation at budget hotels', '2025-01-15 06:19:51'),
(270, 11, 'Round-trip SGR economy tickets', '2025-01-15 06:19:51'),
(271, 11, 'Shared ground transfers to hotel', '2025-01-15 06:19:51'),
(272, 11, 'Daily breakfast and dinner', '2025-01-15 06:19:51'),
(273, 11, 'Beach access and activities (beach volleyball, snorkeling)', '2025-01-15 06:19:51'),
(274, 11, 'Complimentary Wi-Fi', '2025-01-15 06:19:51'),
(275, 7, 'Accommodation', '2025-01-15 06:26:43'),
(276, 7, 'Transportation', '2025-01-15 06:26:43'),
(277, 7, 'Game drives', '2025-01-15 06:26:43'),
(278, 7, 'Park fees', '2025-01-15 06:26:43'),
(279, 7, 'Meals (Breakfast, Lunch, Dinner)', '2025-01-15 06:26:43'),
(280, 7, 'Maasai cultural visit', '2025-01-15 06:26:43'),
(281, 7, 'Bush walks', '2025-01-15 06:26:43'),
(282, 7, 'Sundowner cocktails', '2025-01-15 06:26:43'),
(283, 6, 'Accommodation', '2025-01-15 06:31:50'),
(284, 6, 'Transportation', '2025-01-15 06:31:50'),
(285, 6, 'Game drives', '2025-01-15 06:31:50'),
(286, 6, 'Park fees', '2025-01-15 06:31:50'),
(287, 6, 'Meals (Breakfast, Lunch, Dinner)', '2025-01-15 06:31:50'),
(288, 6, 'Photography workshops', '2025-01-15 06:31:50'),
(289, 6, 'Photographic vehicle', '2025-01-15 06:31:50'),
(290, 6, 'Experienced photography guide', '2025-01-15 06:31:50'),
(291, 5, 'Family-friendly accommodation', '2025-01-15 06:35:55'),
(292, 5, 'Transportation', '2025-01-15 06:35:55'),
(293, 5, 'Game drives', '2025-01-15 06:35:55'),
(294, 5, 'Park fees', '2025-01-15 06:35:55'),
(295, 5, 'Meals (Breakfast, Lunch, Dinner)', '2025-01-15 06:35:55'),
(296, 5, 'Kids activities', '2025-01-15 06:35:55'),
(297, 5, 'Maasai cultural visit', '2025-01-15 06:35:55');

-- --------------------------------------------------------

--
-- Table structure for table `package_itinerary`
--

CREATE TABLE `package_itinerary` (
  `itinerary_id` int NOT NULL,
  `package_id` int NOT NULL,
  `day_number` int NOT NULL,
  `day_title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Example: Day 1: Arrival and Exploration',
  `day_description` text COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Full description of the day''s activities',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_itinerary`
--

INSERT INTO `package_itinerary` (`itinerary_id`, `package_id`, `day_number`, `day_title`, `day_description`, `created_at`) VALUES
(1, 1, 1, 'start', 'start two', '2025-01-14 11:58:10'),
(2, 1, 2, 'day 4', 'day 6', '2025-01-14 11:58:10'),
(3, 1, 3, 'just a day', 'day', '2025-01-14 11:58:10'),
(94, 22, 1, 'Arrival in Kigali and Transfer to Akagera', 'Arrive at Kigali International Airport and transfer to Akagera National Park. Check into your luxury lodge and enjoy a sundowner experience.', '2025-01-14 14:09:17'),
(95, 22, 2, 'Game Drives and Lake Ihema Boat Safari', 'Start your day with a morning game drive to spot the Big Five. In the afternoon, embark on a boat safari on Lake Ihema to observe hippos, crocodiles, and waterbirds.', '2025-01-14 14:09:17'),
(96, 22, 3, 'Full Day Safari and Night Game Drive', 'Spend the day exploring Akagera’s diverse ecosystems with guided game drives. In the evening, enjoy a thrilling night game drive to spot nocturnal wildlife.', '2025-01-14 14:09:17'),
(97, 22, 4, 'Final Game Drive and Return to Kigali', 'Take a final morning game drive before departing Akagera. Enjoy lunch en route to Kigali, where your tour ends.', '2025-01-14 14:09:17'),
(98, 21, 1, 'Arrival at Lake Naivasha', 'Depart from Nairobi and check into a luxury lodge at Lake Naivasha. Relax with a welcome drink and enjoy a sundowner boat ride.', '2025-01-14 14:19:04'),
(99, 21, 2, 'Private Hell’s Gate Tour', 'Explore Hell’s Gate National Park with a private guided tour. Enjoy wildlife sightings and breathtaking landscapes.', '2025-01-14 14:19:04'),
(100, 21, 3, 'Bird Watching & Nature Trails', 'Join a guided bird-watching tour in the morning. Spend the afternoon on scenic nature trails.', '2025-01-14 14:19:04'),
(101, 21, 4, 'Leisure and Spa Day', 'Unwind with spa treatments and leisure time at the lodge. Enjoy evening sundowners and a bonfire.', '2025-01-14 14:19:04'),
(102, 21, 5, 'Departure to Nairobi', 'Take a morning nature walk or boat ride before returning to Nairobi after breakfast.', '2025-01-14 14:19:04'),
(103, 19, 1, 'Nairobi to Lake Naivasha', 'Depart from Nairobi and arrive at Lake Naivasha. Enjoy a boat ride and explore the lake’s ecosystem. Relax at your lodge.', '2025-01-14 14:27:54'),
(104, 19, 2, 'Hell’s Gate National Park Adventure', 'Explore Hell’s Gate National Park with a guided tour. Optional biking available. Return to the lodge for leisure time.', '2025-01-14 14:27:54'),
(105, 19, 3, 'Nature Walk and Departure', 'Take a guided nature walk along the shores of Lake Naivasha. After breakfast, depart for Nairobi, arriving in the afternoon.', '2025-01-14 14:27:54'),
(106, 18, 1, 'Arrival in Queen Elizabeth National Park', 'Travel from Kampala to Queen Elizabeth National Park. Check into your lodge and enjoy an evening game drive.', '2025-01-14 14:42:12'),
(107, 18, 2, 'Morning Game Drive and Salt Crater Visit', 'Embark on an early morning game drive. Later, visit the Katwe Salt Crater Lake to learn about traditional salt mining.', '2025-01-14 14:42:12'),
(108, 18, 3, 'Kazinga Channel Boat Safari', 'Spend the morning at leisure or on a forest walk in Maramagambo Forest. In the afternoon, enjoy a boat safari on the Kazinga Channel, spotting wildlife and birdlife.', '2025-01-14 14:42:12'),
(109, 18, 4, 'Ishasha Sector Adventure', 'Head to the Ishasha sector to search for the famous tree-climbing lions and other wildlife. Return to the lodge in the evening.', '2025-01-14 14:42:12'),
(110, 18, 5, 'Final Game Drive and Return to Kampala', 'Enjoy a final early morning game drive before departing for Kampala. Arrive in the evening.', '2025-01-14 14:42:12'),
(111, 16, 1, 'Arrival and Villa Check-In', 'Fly from Nairobi to Zanzibar. Check into your luxurious private beachfront villa and enjoy a welcome champagne toast.', '2025-01-14 14:50:39'),
(112, 16, 2, 'Spice Farm Tour and Relaxation', 'Visit a local spice farm for a guided tour and cooking class. Spend the afternoon relaxing on the beach.', '2025-01-14 14:50:39'),
(113, 16, 3, 'Sunset Dhow Cruise', 'Enjoy a private sunset dhow cruise with champagne and hors d’oeuvres. Return to a candlelit dinner by the beach.', '2025-01-14 14:50:39'),
(114, 16, 4, 'Couples’ Spa Day', 'Indulge in a rejuvenating spa treatment for two, followed by leisure time at the villa’s infinity pool.', '2025-01-14 14:50:39'),
(115, 16, 5, 'Beach Bonfire and Stargazing', 'Spend the day exploring the island at your own pace. Enjoy a romantic beach bonfire with stargazing in the evening.', '2025-01-14 14:50:39'),
(116, 16, 6, 'Farewell and Departure', 'Savor a final breakfast in your villa before transferring to the airport for your flight back to Nairobi.', '2025-01-14 14:50:39'),
(117, 15, 1, 'Arrival and Stone Town Exploration', 'Fly from Nairobi to Zanzibar. Check into your family-friendly resort, then enjoy a guided tour of historic Stone Town.', '2025-01-14 15:02:26'),
(118, 15, 2, 'Prison Island and Snorkeling', 'Take a boat trip to Prison Island for snorkeling and tortoise viewing. Relax on the beach in the afternoon.', '2025-01-14 15:02:26'),
(119, 15, 3, 'Cultural Fun and Relaxation', 'Enjoy a morning of cultural activities, including traditional music and dance performances. Spend the afternoon at leisure on the beach.', '2025-01-14 15:02:26'),
(120, 15, 4, 'Beach Morning and Departure', 'Spend the morning playing beach games with the family, then transfer to the airport for your flight back to Nairobi.', '2025-01-14 15:02:26'),
(121, 14, 1, 'Fly to Diani', 'Fly from Nairobi to Diani. Arrive at your private villa with a personalized welcome ceremony.', '2025-01-14 15:09:11'),
(122, 14, 2, 'Marine Park Adventure', 'Explore Kisite Marine Park with guided snorkeling and a seafood BBQ.', '2025-01-14 15:09:11'),
(123, 14, 3, 'Helicopter Tour', 'Take a private helicopter tour of the Diani coastline, followed by a beach picnic.', '2025-01-14 15:09:11'),
(124, 14, 4, 'Luxury Beach Day', 'Relax on the beach with personal cabanas and butler service.', '2025-01-14 15:09:11'),
(125, 14, 5, 'Dhow Cruise', 'Enjoy a sunset dhow cruise with live music and gourmet dining.', '2025-01-14 15:09:11'),
(126, 14, 6, 'Yoga and Spa Retreat', 'Indulge in yoga sessions and luxury spa treatments.', '2025-01-14 15:09:11'),
(127, 14, 7, 'Return to Nairobi', 'Fly back to Nairobi after a leisurely breakfast.', '2025-01-14 15:09:11'),
(128, 13, 1, 'Fly to Diani', 'Take a morning flight to Ukunda, followed by a luxury transfer to your beachfront resort. Enjoy a relaxing evening.', '2025-01-14 15:16:25'),
(129, 13, 2, 'Beach Leisure and Spa', 'Spend the day enjoying private beach access, luxury spa treatments, and gourmet dining.', '2025-01-14 15:16:25'),
(130, 13, 3, 'Water Adventures', 'Embark on scuba diving and deep-sea fishing trips, with optional kite-surfing lessons.', '2025-01-14 15:16:25'),
(131, 13, 4, 'Private Dhow Cruise', 'Enjoy a private sunset dhow cruise with champagne and breathtaking views.', '2025-01-14 15:16:25'),
(132, 13, 5, 'Return to Nairobi', 'Fly back to Nairobi after a leisurely breakfast at the resort.', '2025-01-14 15:16:25'),
(140, 10, 1, 'Arrival in Serengeti', 'Fly into Serengeti from Arusha. Enjoy a welcome lunch and an evening game drive.', '2025-01-15 05:52:01'),
(141, 10, 2, 'Luxury Game Drives', 'Spend the day exploring the Serengeti with private safaris and a bush lunch.', '2025-01-15 05:52:01'),
(142, 10, 3, 'Serengeti Full-Day Safari', 'Indulge in luxury safaris and enjoy a hot air balloon ride with champagne breakfast.', '2025-01-15 05:52:01'),
(143, 10, 4, 'Sundowners in Serengeti', 'Experience guided tours followed by sundowner cocktails overlooking the savannah.', '2025-01-15 05:52:01'),
(144, 10, 5, 'Serengeti Bush Dining', 'Enjoy personalized safari adventures and a bush dining experience.', '2025-01-15 05:52:01'),
(145, 10, 6, 'Serengeti Relaxation', 'Spend the day at leisure with optional spa treatments or more game drives.', '2025-01-15 05:52:01'),
(146, 10, 7, 'Farewell Serengeti', 'Enjoy a final morning safari before flying back to Arusha.', '2025-01-15 05:52:01'),
(147, 9, 1, 'Arusha to Serengeti', 'Depart Arusha and drive to the Serengeti. Check into your lodge and enjoy an evening game drive.', '2025-01-15 06:01:12'),
(148, 9, 2, 'Serengeti Safari', 'Explore the Serengeti on game drives, focusing on the diverse ecosystems and wildlife. Visit a local Maasai village.', '2025-01-15 06:01:12'),
(149, 9, 3, 'Serengeti Full-Day Safari', 'Spend the day immersed in the Serengeti’s beauty with guided bush walks and wildlife spotting.', '2025-01-15 06:01:12'),
(150, 9, 4, 'Serengeti Game Drives', 'Continue your exploration of the Serengeti with game drives and an optional balloon safari.', '2025-01-15 06:01:12'),
(151, 9, 5, 'Serengeti to Arusha', 'Enjoy a final morning game drive before heading back to Arusha.', '2025-01-15 06:01:12'),
(152, 8, 1, 'Arusha to Serengeti', 'Depart from Arusha and drive to the Serengeti National Park. Settle into your budget camp and enjoy an evening game drive.', '2025-01-15 06:14:19'),
(153, 8, 2, 'Serengeti Game Drives', 'Spend the day exploring the Serengeti with morning and evening game drives, spotting the Big Five and other wildlife.', '2025-01-15 06:14:19'),
(154, 8, 3, 'Serengeti to Arusha', 'After breakfast, enjoy a final game drive before returning to Arusha.', '2025-01-15 06:14:19'),
(155, 11, 1, 'Nairobi to Diani via SGR', 'Take the SGR train to Mombasa, with a scenic transfer to Diani Beach. Relax and explore the beach upon arrival.', '2025-01-15 06:19:51'),
(156, 11, 2, 'Beach Day in Diani', 'Enjoy a leisurely day at the beach with optional activities like snorkeling and a local seafood dinner.', '2025-01-15 06:19:51'),
(157, 11, 3, 'Return to Nairobi', 'Spend the morning on the beach, then travel back to Nairobi via SGR.', '2025-01-15 06:19:51'),
(158, 7, 1, 'Nairobi to Maasai Mara', 'Drive from Nairobi to Maasai Mara. Check into your accommodations and enjoy an afternoon game drive.', '2025-01-15 06:26:43'),
(159, 7, 2, 'Maasai Mara Game Drives', 'Spend a full day exploring the Maasai Mara with morning and afternoon game drives. Witness the incredible wildlife and stunning landscapes.', '2025-01-15 06:26:43'),
(160, 7, 3, 'Maasai Mara Game Drives', 'Continue your adventure in the Maasai Mara with another day of game drives. Enjoy sundowner cocktails in the bush.', '2025-01-15 06:26:43'),
(161, 7, 4, 'Maasai Mara Game Drives', 'Embark on more game drives in the Maasai Mara, seeking out the Big Five and other remarkable wildlife.', '2025-01-15 06:26:43'),
(162, 7, 5, 'Maasai Mara Game Drives', 'Another full day in the Maasai Mara, immersing yourself in the wonders of the savannah. Enjoy a bush walk with a Maasai guide.', '2025-01-15 06:26:43'),
(163, 7, 6, 'Maasai Mara Game Drives', 'Spend your final full day in the Maasai Mara on game drives, soaking in the incredible wildlife and breathtaking scenery.', '2025-01-15 06:26:43'),
(164, 7, 7, 'Maasai Mara to Nairobi', 'Enjoy a final early morning game drive before returning to Nairobi, arriving in the late afternoon.', '2025-01-15 06:26:43'),
(165, 6, 1, 'Nairobi to Maasai Mara', 'Drive from Nairobi to Maasai Mara. Check into your accommodations and attend a photography briefing.', '2025-01-15 06:31:50'),
(166, 6, 2, 'Maasai Mara Photography', 'Spend a full day in the Maasai Mara, focusing on wildlife photography. Attend photography workshops and receive guidance from your expert guide.', '2025-01-15 06:31:50'),
(167, 6, 3, 'Maasai Mara Photography', 'Continue exploring the Maasai Mara, capturing the incredible wildlife and landscapes. Utilize the photographic vehicle for optimal shots.', '2025-01-15 06:31:50'),
(168, 6, 4, 'Maasai Mara Photography', 'Another full day dedicated to photography in the Maasai Mara. Work on perfecting your techniques and compositions.', '2025-01-15 06:31:50'),
(169, 6, 5, 'Maasai Mara Photography', 'Spend your final full day in the Maasai Mara, capturing any remaining shots and enjoying the breathtaking scenery.', '2025-01-15 06:31:50'),
(170, 6, 6, 'Maasai Mara to Nairobi', 'Enjoy a final early morning photography session before returning to Nairobi, arriving in the late afternoon.', '2025-01-15 06:31:50'),
(171, 5, 1, 'Nairobi to Maasai Mara', 'Drive from Nairobi to Maasai Mara. Check into your family-friendly accommodations and enjoy an afternoon game drive.', '2025-01-15 06:35:55'),
(172, 5, 2, 'Maasai Mara Game Drives', 'Spend a full day exploring the Maasai Mara with your family. Participate in kid-friendly activities and learn about the wildlife.', '2025-01-15 06:35:55'),
(173, 5, 3, 'Maasai Mara Game Drives', 'Continue your family adventure in the Maasai Mara with morning and afternoon game drives. Visit a Maasai village for a cultural experience.', '2025-01-15 06:35:55'),
(174, 5, 4, 'Maasai Mara to Nairobi', 'Enjoy a final early morning game drive before returning to Nairobi, arriving in the late afternoon.', '2025-01-15 06:35:55');

-- --------------------------------------------------------

--
-- Table structure for table `package_reviews`
--

CREATE TABLE `package_reviews` (
  `review_id` int NOT NULL,
  `package_id` int NOT NULL,
  `reviewer_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `reviewer_email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `comment` text COLLATE utf8mb4_general_ci NOT NULL,
  `service_rating` decimal(2,1) NOT NULL COMMENT 'Rating out of 5',
  `location_rating` decimal(2,1) NOT NULL COMMENT 'Rating out of 5',
  `amenities_rating` decimal(2,1) NOT NULL COMMENT 'Rating out of 5',
  `price_rating` decimal(2,1) NOT NULL COMMENT 'Rating out of 5',
  `food_rating` decimal(2,1) NOT NULL COMMENT 'Rating out of 5',
  `overall_rating` decimal(2,1) GENERATED ALWAYS AS ((((((`service_rating` + `location_rating`) + `amenities_rating`) + `price_rating`) + `food_rating`) / 5)) STORED,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_reviews`
--

INSERT INTO `package_reviews` (`review_id`, `package_id`, `reviewer_name`, `reviewer_email`, `comment`, `service_rating`, `location_rating`, `amenities_rating`, `price_rating`, `food_rating`, `status`, `created_at`) VALUES
(1, 6, 'Ngumbau Joshua', 'joshujohn03@gmail.com', 'The best package i have experienced', 5.0, 4.0, 4.0, 5.0, 3.0, 'pending', '2025-01-17 14:56:30'),
(2, 1, 'Sophie Kimani', 'sophie.k@email.com', 'A truly exceptional experience at maasai mara! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2024-12-19 14:59:11'),
(3, 1, 'Lars Nyambura', 'lars.n@email.com', 'We had an amazing family adventure at maasai mara. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2025-01-10 14:59:11'),
(4, 1, 'Isabella Wanjiku', 'isabella.w@email.com', 'Fantastic value at maasai mara. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-10 14:59:11'),
(5, 1, 'Jamal Schmidt', 'jamal.s@email.com', 'Just returned from maasai mara and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-02 14:59:11'),
(6, 5, 'Emma Omondi', 'emma.o@email.com', 'A truly exceptional experience at 4 Days/3 Nights Maasai Mara Family Safari! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2024-12-23 14:59:11'),
(7, 5, 'Kariuki Anderson', 'k.anderson@email.com', 'We had an amazing family adventure at 4 Days/3 Nights Maasai Mara Family Safari. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-26 14:59:11'),
(8, 5, 'Maria Akinyi', 'maria.a@email.com', 'Fantastic value at 4 Days/3 Nights Maasai Mara Family Safari. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-14 14:59:11'),
(9, 5, 'Henrik Mutua', 'henrik.m@email.com', 'Just returned from 4 Days/3 Nights Maasai Mara Family Safari and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-07 14:59:11'),
(10, 6, 'Kariuki Anderson', 'k.anderson@email.com', 'A truly exceptional experience at 6 Days/5 Nights Maasai Mara Photography Safari! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-05 14:59:11'),
(11, 6, 'Maria Akinyi', 'maria.a@email.com', 'We had an amazing family adventure at 6 Days/5 Nights Maasai Mara Photography Safari. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2025-01-16 14:59:11'),
(12, 6, 'Henrik Mutua', 'henrik.m@email.com', 'Fantastic value at 6 Days/5 Nights Maasai Mara Photography Safari. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2024-12-19 14:59:11'),
(13, 6, 'Zara Wangari', 'zara.w@email.com', 'Just returned from 6 Days/5 Nights Maasai Mara Photography Safari and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2024-12-25 14:59:11'),
(14, 7, 'Maria Akinyi', 'maria.a@email.com', 'A truly exceptional experience at 7 Days/6 Nights Maasai Mara Wildlife Adventure! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-17 14:59:11'),
(15, 7, 'Henrik Mutua', 'henrik.m@email.com', 'We had an amazing family adventure at 7 Days/6 Nights Maasai Mara Wildlife Adventure. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-29 14:59:11'),
(16, 7, 'Zara Wangari', 'zara.w@email.com', 'Fantastic value at 7 Days/6 Nights Maasai Mara Wildlife Adventure. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-09 14:59:11'),
(17, 7, 'Klaus Otieno', 'klaus.o@email.com', 'Just returned from 7 Days/6 Nights Maasai Mara Wildlife Adventure and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-06 14:59:11'),
(18, 8, 'Henrik Mutua', 'henrik.m@email.com', 'A truly exceptional experience at 3 Days/2 Nights Budget Serengeti Safari! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-13 14:59:11'),
(19, 8, 'Zara Wangari', 'zara.w@email.com', 'We had an amazing family adventure at 3 Days/2 Nights Budget Serengeti Safari. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-30 14:59:11'),
(20, 8, 'Klaus Otieno', 'klaus.o@email.com', 'Fantastic value at 3 Days/2 Nights Budget Serengeti Safari. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2024-12-29 14:59:11'),
(21, 8, 'Aisha Mueller', 'aisha.m@email.com', 'Just returned from 3 Days/2 Nights Budget Serengeti Safari and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-05 14:59:11'),
(22, 9, 'Zara Wangari', 'zara.w@email.com', 'A truly exceptional experience at 5 Days/4 Nights Classic Serengeti Adventure! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-14 14:59:11'),
(23, 9, 'Klaus Otieno', 'klaus.o@email.com', 'We had an amazing family adventure at 5 Days/4 Nights Classic Serengeti Adventure. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2025-01-08 14:59:11'),
(24, 9, 'Aisha Mueller', 'aisha.m@email.com', 'Fantastic value at 5 Days/4 Nights Classic Serengeti Adventure. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-09 14:59:11'),
(25, 9, 'Felix Kamau', 'felix.k@email.com', 'Just returned from 5 Days/4 Nights Classic Serengeti Adventure and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-04 14:59:11'),
(26, 10, 'Klaus Otieno', 'klaus.o@email.com', 'A truly exceptional experience at 7 Days/6 Nights Luxury Serengeti Safari! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-06 14:59:11'),
(27, 10, 'Aisha Mueller', 'aisha.m@email.com', 'We had an amazing family adventure at 7 Days/6 Nights Luxury Serengeti Safari. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-31 14:59:11'),
(28, 10, 'Felix Kamau', 'felix.k@email.com', 'Fantastic value at 7 Days/6 Nights Luxury Serengeti Safari. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2024-12-26 14:59:11'),
(29, 10, 'Nina Adhiambo', 'nina.a@email.com', 'Just returned from 7 Days/6 Nights Luxury Serengeti Safari and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-17 14:59:11'),
(30, 11, 'Aisha Mueller', 'aisha.m@email.com', 'A truly exceptional experience at 3 Days/2 Nights Budget Diani Getaway! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2024-12-24 14:59:11'),
(31, 11, 'Felix Kamau', 'felix.k@email.com', 'We had an amazing family adventure at 3 Days/2 Nights Budget Diani Getaway. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2025-01-17 14:59:11'),
(32, 11, 'Nina Adhiambo', 'nina.a@email.com', 'Fantastic value at 3 Days/2 Nights Budget Diani Getaway. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2024-12-30 14:59:11'),
(33, 11, 'Hans Gathoni', 'hans.g@email.com', 'Just returned from 3 Days/2 Nights Budget Diani Getaway and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2024-12-19 14:59:11'),
(34, 13, 'Nina Adhiambo', 'nina.a@email.com', 'A truly exceptional experience at 5 Days/4 Nights Luxury Diani Escape! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-12 14:59:11'),
(35, 13, 'Hans Gathoni', 'hans.g@email.com', 'We had an amazing family adventure at 5 Days/4 Nights Luxury Diani Escape. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-21 14:59:11'),
(36, 13, 'Eva Njeri', 'eva.n@email.com', 'Fantastic value at 5 Days/4 Nights Luxury Diani Escape. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2024-12-19 14:59:11'),
(37, 13, 'Thomas Mwangi', 'thomas.m@email.com', 'Just returned from 5 Days/4 Nights Luxury Diani Escape and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-12 14:59:11'),
(38, 14, 'Hans Gathoni', 'hans.g@email.com', 'A truly exceptional experience at 7 Days/6 Nights Ultimate Diani Experience! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-17 14:59:11'),
(39, 14, 'Eva Njeri', 'eva.n@email.com', 'We had an amazing family adventure at 7 Days/6 Nights Ultimate Diani Experience. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2025-01-04 14:59:11'),
(40, 14, 'Thomas Mwangi', 'thomas.m@email.com', 'Fantastic value at 7 Days/6 Nights Ultimate Diani Experience. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-11 14:59:11'),
(41, 14, 'Lucia Owuor', 'lucia.o@email.com', 'Just returned from 7 Days/6 Nights Ultimate Diani Experience and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2024-12-24 14:59:11'),
(42, 15, 'Eva Njeri', 'eva.n@email.com', 'A truly exceptional experience at 4 Days/3 Nights Zanzibar Family Retreat! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-07 14:59:11'),
(43, 15, 'Thomas Mwangi', 'thomas.m@email.com', 'We had an amazing family adventure at 4 Days/3 Nights Zanzibar Family Retreat. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2025-01-08 14:59:11'),
(44, 15, 'Lucia Owuor', 'lucia.o@email.com', 'Fantastic value at 4 Days/3 Nights Zanzibar Family Retreat. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-02 14:59:11'),
(45, 15, 'Markus Kariuki', 'markus.k@email.com', 'Just returned from 4 Days/3 Nights Zanzibar Family Retreat and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2024-12-31 14:59:11'),
(46, 16, 'Thomas Mwangi', 'thomas.m@email.com', 'A truly exceptional experience at 6 Days/5 Nights Zanzibar Honeymoon Bliss! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-03 14:59:11'),
(47, 16, 'Lucia Owuor', 'lucia.o@email.com', 'We had an amazing family adventure at 6 Days/5 Nights Zanzibar Honeymoon Bliss. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2025-01-01 14:59:11'),
(48, 16, 'Markus Kariuki', 'markus.k@email.com', 'Fantastic value at 6 Days/5 Nights Zanzibar Honeymoon Bliss. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-07 14:59:11'),
(49, 16, 'Anna Wambui', 'anna.w@email.com', 'Just returned from 6 Days/5 Nights Zanzibar Honeymoon Bliss and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-15 14:59:11'),
(50, 18, 'Markus Kariuki', 'markus.k@email.com', 'A truly exceptional experience at 5 Days/4 Nights Queen Elizabeth Wildlife Safari Adventure! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-06 14:59:11'),
(51, 18, 'Anna Wambui', 'anna.w@email.com', 'We had an amazing family adventure at 5 Days/4 Nights Queen Elizabeth Wildlife Safari Adventure. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-27 14:59:11'),
(52, 18, 'Amani Ochieng', 'amani.o@email.com', 'Fantastic value at 5 Days/4 Nights Queen Elizabeth Wildlife Safari Adventure. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-04 14:59:11'),
(53, 18, 'Sophie Kimani', 'sophie.k@email.com', 'Just returned from 5 Days/4 Nights Queen Elizabeth Wildlife Safari Adventure and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-15 14:59:11'),
(54, 19, 'Anna Wambui', 'anna.w@email.com', 'A truly exceptional experience at 3 Days/2 Nights Lake Naivasha Safari Escape! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-17 14:59:11'),
(55, 19, 'Amani Ochieng', 'amani.o@email.com', 'We had an amazing family adventure at 3 Days/2 Nights Lake Naivasha Safari Escape. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-25 14:59:11'),
(56, 19, 'Sophie Kimani', 'sophie.k@email.com', 'Fantastic value at 3 Days/2 Nights Lake Naivasha Safari Escape. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2024-12-21 14:59:11'),
(57, 19, 'Lars Nyambura', 'lars.n@email.com', 'Just returned from 3 Days/2 Nights Lake Naivasha Safari Escape and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-08 14:59:11'),
(58, 21, 'Sophie Kimani', 'sophie.k@email.com', 'A truly exceptional experience at 5 Days/4 Nights Lake Naivasha Luxury Retreat! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2024-12-27 14:59:11'),
(59, 21, 'Lars Nyambura', 'lars.n@email.com', 'We had an amazing family adventure at 5 Days/4 Nights Lake Naivasha Luxury Retreat. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-27 14:59:11'),
(60, 21, 'Isabella Wanjiku', 'isabella.w@email.com', 'Fantastic value at 5 Days/4 Nights Lake Naivasha Luxury Retreat. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-05 14:59:11'),
(61, 21, 'Jamal Schmidt', 'jamal.s@email.com', 'Just returned from 5 Days/4 Nights Lake Naivasha Luxury Retreat and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2024-12-21 14:59:11'),
(62, 22, 'Lars Nyambura', 'lars.n@email.com', 'A truly exceptional experience at 4 Days/3 Nights Akagera Wildlife & Luxury Safari! The guides were incredibly knowledgeable about local culture and wildlife. The accommodations exceeded our expectations, and the entire trip was well-organized.', 5.0, 5.0, 4.8, 4.5, 4.7, 'approved', '2025-01-08 14:59:11'),
(63, 22, 'Isabella Wanjiku', 'isabella.w@email.com', 'We had an amazing family adventure at 4 Days/3 Nights Akagera Wildlife & Luxury Safari. Our children learned so much about the wildlife and local traditions. The staff was particularly good with kids, making it educational and fun.', 4.5, 4.8, 4.0, 4.3, 4.4, 'approved', '2024-12-22 14:59:11'),
(64, 22, 'Jamal Schmidt', 'jamal.s@email.com', 'Fantastic value at 4 Days/3 Nights Akagera Wildlife & Luxury Safari. The tour struck a perfect balance between comfort and authenticity. The local cuisine was a highlight, and we appreciated the attention to detail.', 4.0, 4.5, 4.2, 4.8, 4.5, 'approved', '2025-01-05 14:59:11'),
(65, 22, 'Emma Omondi', 'emma.o@email.com', 'Just returned from 4 Days/3 Nights Akagera Wildlife & Luxury Safari and it was incredible! The sunrise views were breathtaking, and the cultural experiences were authentic. A perfect mix of adventure and relaxation.', 4.8, 4.7, 4.5, 4.2, 4.6, 'approved', '2025-01-03 14:59:11');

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
  `post_author` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `post_status` enum('published','draft') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `post_content` text COLLATE utf8mb4_general_ci NOT NULL,
  `post_content_end` text COLLATE utf8mb4_general_ci,
  `post_comment_count` int NOT NULL DEFAULT '0',
  `post_remarks` text COLLATE utf8mb4_general_ci NOT NULL,
  `post_views` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`post_id`, `post_category_id`, `post_image`, `post_image_2`, `post_title`, `post_slug`, `post_author`, `post_status`, `created_at`, `post_content`, `post_content_end`, `post_comment_count`, `post_remarks`, `post_views`) VALUES
(1, 2, '1736604912_1_mara3.jpg', '1736604912_2_mara2.jpg', 'Ultimate Guide to Maasai Mara: Kenya\'s Wildlife Paradise', 'ultimate-guide-to-maasai-mara:-kenya\'s-wildlife-paradise', '', 'published', '2025-01-11 14:15:12', '<p class=\"whitespace-pre-wrap break-words\"><b>Introduction to Maasai Mara</b></p><p class=\"whitespace-pre-wrap break-words\">\r\nNestled in the southwestern region of Kenya, the Maasai Mara National Reserve stands as one of Africa\'s most magnificent wildlife sanctuaries. This vast savannah, stretching over 1,500 square kilometers, offers visitors an unparalleled opportunity to witness nature\'s grandest spectacle - the Great Migration.</p><p class=\"whitespace-pre-wrap break-words\"><b>Best Time to Visit\r\n</b></p><p class=\"whitespace-pre-wrap break-words\">While the Mara is spectacular year-round, the peak season runs from July to October, coinciding with the Great Migration. However, visiting during the \"green season\" (November to December) offers unique photographic opportunities and lower tourist numbers.</p><p>\r\n\r\n</p><p class=\"whitespace-pre-wrap break-words\"><b>What to Expect\r\n</b></p><p class=\"whitespace-pre-wrap break-words\">The Mara offers incredible wildlife viewing opportunities with the Big Five always present. Visitors can experience traditional Maasai culture through village visits, stay in luxurious lodges or authentic tented camps, take hot air balloon safaris over the savannah, and enjoy professional photography opportunities.</p><p class=\"whitespace-pre-wrap break-words\"><b>Safari Experience</b></p><p class=\"whitespace-pre-wrap break-words\">\r\nMorning and evening game drives offer the best wildlife viewing opportunities. Witness lions lounging in the golden grass, elephants traversing ancient paths, and if you\'re lucky, a leopard perched in an acacia tree. The reserve\'s rich ecosystem supports over 95 species of mammals and 570 recorded bird species.</p>', '<p class=\"whitespace-pre-wrap break-words\"><b>Practical Tips</b></p><ul class=\"[&amp;:not(:last-child)_ul]:pb-1 [&amp;:not(:last-child)_ol]:pb-1 list-disc space-y-1.5 pl-7\" depth=\"0\">\r\n<li class=\"whitespace-normal break-words\" index=\"0\">Book accommodations well in advance, especially during migration season</li>\r\n<li class=\"whitespace-normal break-words\" index=\"1\">Pack neutral-colored clothing for safari drives</li>\r\n<li class=\"whitespace-normal break-words\" index=\"2\">Bring a good camera with a telephoto lens</li>\r\n<li class=\"whitespace-normal break-words\" index=\"3\">Consider combining your visit with other Kenyan destinations</li>\r\n<li class=\"whitespace-normal break-words\" index=\"4\">Respect local customs and wildlife viewing guidelines</li>\r\n</ul><p class=\"whitespace-pre-wrap break-words\"><b>Getting There\r\n</b></p><p class=\"whitespace-pre-wrap break-words\">Access is available via scheduled flights from Nairobi\'s Wilson Airport or by road (approximately 5-6 hours). Most lodges offer airport transfers and game drive vehicles.</p><p>\r\n\r\n\r\n</p><p class=\"whitespace-pre-wrap break-words\"><b>Where to Stay</b></p><p class=\"whitespace-pre-wrap break-words\">\r\nFrom luxury lodges to authentic tented camps, the Mara offers accommodation for every budget. Popular options include Governors\' Camp, Angama Mara, and Mara Serena Safari Lodge.</p>', 0, 'Comprehensive guide to visiting Maasai Mara, covering essential travel tips, wildlife viewing opportunities, and accommodation options. Perfect for first-time safari goers and photography enthusiasts.', 0),
(2, 1, '1736610757_1_post1.jpg', '1736610757_2_post1-1-1.jpg', 'Essential Travel Tips for East Africa: Your Complete Guide', 'essential-travel-tips-for-east-africa:-your-complete-guide', '', 'published', '2025-01-11 15:52:37', '<p>Planning your East African adventure is exciting but requires thoughtful preparation. From understanding visa requirements to organizing travel essentials, having the right information ensures a smooth and enjoyable journey. East Africa offers a diverse experience, so knowing what to expect in each country, including cultural norms and seasonal variations, will help you make the most of your trip.</p><p><strong>Key Planning Details:</strong><br>East Africa\'s diversity means timing your visit is crucial. Countries like Kenya and Tanzania are popular for safaris during the dry seasons (June to October), while Uganda and Rwanda shine for gorilla trekking. Always check visa requirements for each country you plan to visit and apply in advance if needed. Don’t forget to carry copies of important documents, including your passport and insurance.</p><p>Health precautions are essential when traveling to this region. Vaccinations like yellow fever are mandatory in most countries, and malaria prevention is highly recommended. Pack a travel-friendly first-aid kit, including prescribed medications, sunscreen, and insect repellent.</p><p>Currency in East Africa varies, so research the official currency of each country and carry a mix of cash and cards. Mobile payment services like M-Pesa are widely used in Kenya and Tanzania, providing convenience for daily transactions. Staying connected is easy if you buy a local SIM card upon arrival for affordable data and calls.</p>', '<p>Traveling through East Africa requires patience and adaptability. Roads in rural areas can be challenging, and weather conditions might change your plans. Always have a backup plan and maintain a spirit of adventure – some of the best experiences happen off the beaten path. Remember to respect local cultures, conserve nature, and leave only footprints.</p>', 0, 'East Africa awaits – where every journey tells a story, and every step reveals a wonder. Prepare, explore, and embrace the adventure!', 0),
(3, 3, '1736611862_1_mount-kenya-1.jpg', '1736611862_2_mount-kenya 2.jpg', 'Conquering Mount Kenya: A Trek to Remember', 'conquering-mount-kenya:-a-trek-to-remember', '', 'published', '2025-01-11 16:11:02', '<p class=\"whitespace-pre-wrap break-words\">The journey to Mount Kenya\'s peaks is more than just a climb; it\'s a story of perseverance, discovery, and natural wonder. As Africa\'s second-highest mountain, this UNESCO World Heritage site offers adventurers a less crowded but equally spectacular alternative to its famous neighbor, Kilimanjaro. Our recent expedition with a group of intrepid climbers revealed why this majestic peak deserves a spot on every adventurer\'s bucket list.</p><p>\r\n</p><p class=\"whitespace-pre-wrap break-words\">The adventure begins in the mountain\'s lower slopes, where dense bamboo forests create a mysterious entrance to your journey. Here, the air is thick with the sweet scent of wild orchids, and the forest floor buzzes with life. Buffalo and elephant tracks cross the trails, reminding us that we\'re guests in this wild realm. The first day\'s trek through this zone tests your endurance while rewarding you with glimpses of rare birdlife and, if you\'re lucky, the shy forest elephants that call this area home.</p><p class=\"whitespace-pre-wrap break-words\">As you ascend higher, the landscape transforms dramatically into what feels like an alien world. The alpine meadows, adorned with giant groundsels and lobelias, create an otherworldly atmosphere that\'s unique to East African high-altitude environments. These prehistoric-looking plants, some standing over 5 meters tall, have adapted to the harsh conditions over millennia. The thin air at this altitude challenges even the most seasoned climbers, but the spectacular views of the surrounding highlands provide ample excuse to pause and catch your breath.</p><p class=\"whitespace-pre-wrap break-words\">\r\n</p><p class=\"whitespace-pre-wrap break-words\">The final push to Point Lenana, at 4,985 meters, demands everything from a climber - physical strength, mental fortitude, and technical skill. Starting the summit attempt in the dark, headlamps illuminate the path as you navigate the rocky terrain. The reward comes at dawn, as the first rays of sun paint the African plains below in hues of gold and purple. From this vantage point, you can sometimes see all the way to Mount Kilimanjaro on a clear day, floating like an island above the clouds. The sense of accomplishment at the summit is indescribable, made even sweeter by the challenging journey to reach it.</p>', '<p>For those seeking an authentic African mountain adventure, Mount Kenya delivers an unforgettable experience that combines technical climbing, stunning landscapes, and rich biodiversity. Join us on your next summit adventure and discover why this magnificent peak has captured the imagination of adventurers for generations. Whether you\'re an experienced mountaineer or taking on your first major climb, Mount Kenya offers a perfect blend of challenge and natural beauty that will leave you with stories to tell for years to come.</p>', 0, 'The mountains are calling and I must go. - John Muir', 0),
(4, 4, '1736612395_1_mara-1.jpg', '1736612395_2_mara-2.jpg', 'East Africa\'s Greatest Wildlife Spectacle: Your Ultimate Safari Guide', 'east-africa\'s-greatest-wildlife-spectacle:-your-ultimate-safari-guide', '', 'published', '2025-01-11 16:19:55', '<p class=\"whitespace-pre-wrap break-words\">The vast savannas and rolling hills of East Africa host one of nature\'s most spectacular shows - a wildlife experience that draws visitors from around the globe. From Tanzania\'s endless Serengeti plains to Uganda\'s lush forests, and from Rwanda\'s volcanic landscapes to Kenya\'s vibrant Masai Mara, East Africa stands as the ultimate safari destination where unforgettable encounters with wildlife await at every turn.</p><p>\r\n</p><p class=\"whitespace-pre-wrap break-words\">The legendary Great Migration remains one of nature\'s most awe-inspiring events, where over two million wildebeest, zebras, and gazelles make their annual journey across the Serengeti-Mara ecosystem. This spectacular movement isn\'t just about the herbivores - it attracts all of Africa\'s most iconic predators. Lions, cheetahs, and leopards follow the herds, providing visitors with incredible opportunities to witness nature\'s drama unfold. Our specialized safari guides know exactly where and when to position you for the best viewing experiences, whether it\'s witnessing a dramatic river crossing or observing a pride of lions during their morning hunt.</p><p class=\"whitespace-pre-wrap break-words\">Beyond the famous migration, East Africa offers unique wildlife experiences that can\'t be found anywhere else in the world. In Uganda\'s Bwindi Impenetrable Forest, you can trek to meet gentle mountain gorillas in their natural habitat, while Rwanda\'s Volcanoes National Park offers similar profound encounters. Tanzania\'s Ngorongoro Crater, a natural amphitheater teeming with wildlife, provides one of the most reliable places to spot all of the Big Five - lion, leopard, elephant, rhino, and buffalo - in a single day. Meanwhile, Kenya\'s Amboseli National Park offers the iconic view of free-roaming elephants against the backdrop of snow-capped Mount Kilimanjaro.</p><p class=\"whitespace-pre-wrap break-words\">\r\n</p><p class=\"whitespace-pre-wrap break-words\">For bird enthusiasts, the region\'s diversity is unmatched. Lake Nakuru in Kenya turns pink with millions of flamingos, while Uganda\'s Kibale Forest is a paradise for primate watchers, home to 13 different species including chimpanzees. The lesser-known parks like Tanzania\'s Tarangire, famous for its ancient baobab trees and large elephant herds, or Uganda\'s Queen Elizabeth National Park with its rare tree-climbing lions, offer equally memorable experiences away from the more crowded tourist circuits.</p>', '<p>Whether you\'re a first-time safari-goer or a seasoned wildlife enthusiast, East Africa\'s diverse ecosystems and abundant wildlife provide an unmatched safari experience. Let our experienced guides lead you through this natural wonderland, where every game drive brings new discoveries and every sunset tells a different story. Book your East African safari adventure with us and prepare for a journey that will forever change how you see the natural world.</p>', 0, 'In Africa, you can see a sunset and believe you have witnessed the Hand of God. - Isak Dinesen', 0),
(5, 5, '1736612854_1_maasai-1.jpg', '1736612854_2_maasai-2.jpg', 'From Traditions to Modern Life: A Journey Through African Cultures', 'from-traditions-to-modern-life:-a-journey-through-african-cultures', '', 'published', '2025-01-11 16:27:34', '<p class=\"whitespace-pre-wrap break-words\">Africa\'s cultural heritage is a vibrant tapestry woven from countless traditions, each telling its own unique story of heritage, resilience, and celebration. While our tours explore the rich cultural traditions of East Africa\'s Maasai, Samburu, and Swahili communities, we also venture into the fascinating cultural landscapes of other African regions, offering our travelers a comprehensive glimpse into the continent\'s diverse cultural mosaic.</p><p>\r\n</p><p class=\"whitespace-pre-wrap break-words\">In East Africa, we take pride in introducing visitors to the Maasai communities, where ancient traditions still guide daily life. Experience the legendary jumping dance of Maasai warriors, learn about their intricate beadwork, and understand how these proud people maintain their traditions while adapting to modern times. Along the coastal regions, the Swahili culture presents a fascinating blend of African, Arab, and Indian influences, visible in everything from the architecture of ancient stone towns to the aromatic spices in local cuisine.</p><p class=\"whitespace-pre-wrap break-words\">Venturing beyond East Africa, our cultural tours explore the vibrant markets of Marrakech, where centuries-old trading traditions continue in a kaleidoscope of colors, sounds, and scents. In West Africa, we visit the musical heartlands of Mali and Senegal, where the rhythms of traditional drums blend with modern African jazz. The ancient kingdoms of Ethiopia reveal their secrets through remarkable rock-hewn churches and time-honored coffee ceremonies that have influenced global culture.</p><p class=\"whitespace-pre-wrap break-words\">\r\n</p><p class=\"whitespace-pre-wrap break-words\">Back in our home region, we take special pride in showcasing how modern African life harmoniously blends with traditional customs. Visit contemporary art galleries in Nairobi, participate in community-led conservation initiatives, and experience how young Africans are reimagining their cultural heritage through fashion, music, and technology. Whether it\'s learning traditional pottery techniques in Uganda or participating in a modern African cooking class in Rwanda, our tours bridge the gap between ancient wisdom and contemporary African life.</p>', '<p>Join us on a journey that goes beyond the usual tourist trails to discover the true heart of African cultures. Our experienced local guides, many born and raised in the communities we visit, offer authentic insights and meaningful connections that transform ordinary travel into extraordinary cultural experiences. Whether you\'re interested in traditional ceremonies, contemporary African art, or the fascinating blend of old and new, our cultural tours offer a window into the soul of this diverse continent.</p>', 0, 'Culture is the widening of the mind and of the spirit. - Jawaharlal Nehru', 0),
(6, 6, '1736613220_1_picture1.jpg', '1736613220_2_picture2.jpg', 'Capturing Africa\'s Magic: A Photographer\'s Paradise', 'capturing-africa\'s-magic:-a-photographer\'s-paradise', '', 'published', '2025-01-11 16:33:40', '<p class=\"whitespace-pre-wrap break-words\">Photography in Africa offers endless opportunities to capture extraordinary moments, from breathtaking landscapes to vibrant street scenes. Whether you\'re wielding a professional DSLR or simply shooting with your smartphone, our photography-focused tours are designed to put you in the right place at the right time, helping you create stunning images that tell compelling stories of your African adventure.</p><p>\r\n</p><p class=\"whitespace-pre-wrap break-words\">The golden light of an African sunrise paints the savanna in warm hues, creating perfect conditions for landscape photography. Our expert guides understand the importance of timing and positioning, ensuring you\'re ready to capture that perfect moment when the sun peeks over the horizon, silhouetting a lone acacia tree or illuminating a family of elephants starting their day. These early morning shoots often yield the most spectacular results, with the soft light creating magical conditions for both wildlife and landscape photography.</p><p class=\"whitespace-pre-wrap break-words\">Urban photography in Africa presents its own exciting challenges and rewards. From the colorful markets of Stone Town to the modern skylines of Nairobi and Kigali, city life provides endless opportunities for street photography and architectural shots. We\'ll guide you through bustling markets, introducing you to friendly local vendors who are often happy to be photographed, and show you hidden corners where traditional life meets modern Africa. Our tours include stops at viewpoints carefully selected to showcase the best urban perspectives, especially during the golden and blue hours.</p><p class=\"whitespace-pre-wrap break-words\">\r\n</p><p class=\"whitespace-pre-wrap break-words\">Beyond the technical aspects of photography, we focus on helping you tell visual stories through your lens. Whether it\'s capturing the intricate details of traditional crafts, the joy of children playing in a village, or the dramatic moments of wildlife interactions, our guides help you find and frame these narrative moments. We also organize special photography sessions with local communities, where you can practice portrait photography while learning about traditional cultures in a respectful and engaging way.</p>', '<p>Whether you\'re an experienced photographer or just starting your photographic journey, our photography tours combine technical guidance with unparalleled access to some of Africa\'s most photogenic locations. Join us to not just see Africa, but to capture its essence through your lens. Our small group sizes ensure personal attention, and our flexible itineraries allow for those spontaneous photographic moments that often become trip highlights.</p>', 0, 'Photography is the story I fail to put into words. - Destin Sparks', 0),
(7, 8, '1736613570_1_tour1.jpg', '1736613570_2_tour2.jpg', 'Responsible Adventures: Making Every Step Count', 'responsible-adventures:-making-every-step-count', '', 'published', '2025-01-11 16:39:30', '<p class=\"whitespace-pre-wrap break-words\">Nestled between the misty peaks of Kilimanjaro and the pristine beaches of Zanzibar lies a world of sustainable travel opportunities waiting to be discovered. Our carefully crafted eco-friendly tours showcase how luxury and responsibility can blend seamlessly, creating memories that benefit both travelers and local communities.</p><p class=\"whitespace-pre-wrap break-words\">Picture yourself waking up in a solar-powered banda overlooking the endless plains of the Serengeti, where your morning coffee supports local farmers and your stay directly contributes to community education projects. At our partner lodges in places like Karatu and Arusha, you\'ll experience how sustainable tourism comes to life through innovative practices - from rainwater harvesting systems to organic gardens that supply farm-to-table dining experiences.</p><p>\r\n\r\n</p><p class=\"whitespace-pre-wrap break-words\">The magic continues in Uganda\'s pearl - Bwindi, where community-owned lodges offer more than just a place to rest. Here, former poachers now work as conservation guides, sharing their profound knowledge of the forest while supporting their families through sustainable tourism. In Rwanda\'s volcanic region, your trek to see the gorillas supports both wildlife conservation and local infrastructure development, proving that responsible tourism can create lasting positive change.</p><p class=\"whitespace-pre-wrap break-words\">Take a journey to the Spice Islands, where our partnerships with local fishing communities in Matemwe and Nungwi help preserve traditional fishing methods while providing sustainable livelihoods. Learn about mangrove restoration projects, join beach clean-up initiatives, and discover how local communities are protecting their marine heritage while sharing it with visitors.</p>', '<p>Whether you\'re tracking chimps in Kibale Forest or exploring the cultural heritage of Lamu Old Town, our eco-friendly adventures prove that sustainable travel enhances rather than diminishes your experience. Join us in making tourism a force for positive change, one responsible step at a time.</p>', 0, 'Take nothing but pictures, leave nothing but footprints, keep nothing but memories.', 0),
(8, 10, '1736614292_1_food1.jpg', '1736614292_2_food2.jpg', 'Adventure Rich, Pocket Friendly: Smart Travel Guide', 'adventure-rich,-pocket-friendly:-smart-travel-guide', '', 'published', '2025-01-11 16:51:32', '<p class=\"whitespace-pre-wrap break-words\">Dreaming of watching the sunrise over the Serengeti plains or diving into the turquoise waters of Zanzibar doesn\'t have to remain just a dream. Let us show you how to experience the magic of these incredible destinations without breaking the bank. From hidden guesthouses in Stone Town\'s winding alleys to local markets in Arusha, budget travel here is all about smart choices and authentic experiences.</p><p class=\"whitespace-pre-wrap break-words\">Start your journey in the bustling city of Moshi, where affordable guesthouses offer stunning views of Kilimanjaro. Here, local mama lishe food stalls serve delicious mishkaki and biriani at a fraction of restaurant prices. Skip the tourist traps and join locals for breakfast at the vibrant Kariakoo Market, where fresh mandazi and chai cost less than a dollar. Our insider tips will guide you to spots like Khan\'s BBQ in Nairobi, where mouthwatering grilled meats and fresh naan create unforgettable meals without the hefty price tag.</p><p>\r\n\r\n</p><p class=\"whitespace-pre-wrap break-words\">Transportation doesn\'t have to drain your wallet either. We\'ll show you how to navigate the reliable shuttle services between major towns like Arusha and Mwanza, and when to opt for shared safari vehicles to split costs while making new friends. Learn about seasonal discounts at camps near Tarangire, where you can watch elephants roam beneath ancient baobabs without premium pricing. In Jinja, discover budget-friendly adventure activities along the Nile, from scenic hikes to affordable rafting experiences.</p><p class=\"whitespace-pre-wrap break-words\">Accommodation gems await your discovery - from the charming family-run guesthouses in Lamu\'s historic district to community homestays near Lake Nakuru. These alternatives not only save money but offer authentic cultural experiences you won\'t find in luxury lodges. We\'ll guide you to spots like the backpacker-friendly camps in Kendwa, where you can enjoy pristine beaches and stunning sunsets without the resort prices.</p>', '<p>Smart travel isn\'t about cutting corners; it\'s about making informed choices that maximize both your experiences and your budget. Let us help you discover how far your travel money can really go, creating memories that are rich in experience while light on expense.</p>', 0, 'Travel is not about money, it\'s about moments.', 0);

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
(1, 5, '2025-01-11 15:33:56'),
(1, 12, '2025-01-11 15:33:56'),
(1, 18, '2025-01-11 15:33:56'),
(2, 5, '2025-01-11 15:52:37'),
(2, 6, '2025-01-11 15:52:37'),
(2, 7, '2025-01-11 15:52:37'),
(3, 9, '2025-01-11 16:11:02'),
(3, 18, '2025-01-11 16:11:02'),
(3, 27, '2025-01-11 16:11:02'),
(4, 10, '2025-01-11 16:19:55'),
(4, 12, '2025-01-11 16:19:55'),
(4, 18, '2025-01-11 16:19:55'),
(5, 13, '2025-01-11 16:27:34'),
(5, 14, '2025-01-11 16:27:34'),
(5, 15, '2025-01-11 16:27:34'),
(6, 10, '2025-01-11 16:33:40'),
(6, 16, '2025-01-11 16:33:40'),
(6, 17, '2025-01-11 16:33:40'),
(7, 23, '2025-01-11 16:39:30'),
(7, 24, '2025-01-11 16:39:30'),
(7, 27, '2025-01-11 16:39:30'),
(8, 19, '2025-01-11 16:51:32'),
(8, 20, '2025-01-11 16:51:32'),
(8, 22, '2025-01-11 16:51:32');

-- --------------------------------------------------------

--
-- Table structure for table `safari_activities`
--

CREATE TABLE `safari_activities` (
  `activity_id` int NOT NULL,
  `activity_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `activity_description` text COLLATE utf8mb4_general_ci,
  `activity_category` enum('wildlife','adventure','cultural','relaxation','photography','special') COLLATE utf8mb4_general_ci DEFAULT 'wildlife',
  `duration_hours` decimal(4,2) DEFAULT NULL COMMENT 'Typical duration in hours',
  `physical_level` enum('easy','moderate','challenging','extreme') COLLATE utf8mb4_general_ci DEFAULT 'easy',
  `min_age` int DEFAULT NULL,
  `seasonal_availability` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Best months or all year',
  `additional_cost` enum('included','extra_cost','premium') COLLATE utf8mb4_general_ci DEFAULT 'included',
  `is_active` enum('yes','no') COLLATE utf8mb4_general_ci DEFAULT 'yes',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `safari_activities`
--

INSERT INTO `safari_activities` (`activity_id`, `activity_name`, `activity_description`, `activity_category`, `duration_hours`, `physical_level`, `min_age`, `seasonal_availability`, `additional_cost`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Game Drives', 'Traditional wildlife viewing in safari vehicles', 'wildlife', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(2, 'Hot Air Balloon', 'Aerial wildlife viewing and landscape photography', 'adventure', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(3, 'Guided Walking Safari', 'Walking safari with experienced guides', 'wildlife', NULL, 'moderate', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(4, 'Cultural Visits', 'Visit local communities and cultural sites', 'cultural', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(5, 'Bird Watching', 'Specialized bird watching expeditions', 'wildlife', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(6, 'Night Safari', 'Evening and night wildlife viewing', 'wildlife', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(7, 'Boat Safari', 'Water-based wildlife viewing', 'wildlife', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(8, 'Beach Extension', 'Relaxation time at coastal destinations', 'relaxation', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(9, 'Camping Safari', 'Authentic bush camping experience', 'adventure', NULL, 'moderate', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(10, 'Photography Workshop', 'Professional wildlife photography guidance', 'photography', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 08:47:59', '2025-07-23 08:47:59'),
(11, 'Hot Air Balloon Safari', NULL, 'adventure', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-23 10:06:10', '2025-07-23 10:06:10'),
(12, 'Cultural Village Visits', NULL, 'cultural', NULL, 'easy', NULL, NULL, 'included', 'yes', '2025-07-25 12:14:33', '2025-07-25 12:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `special_requests`
--

CREATE TABLE `special_requests` (
  `request_id` int NOT NULL,
  `inquiry_id` int NOT NULL,
  `request_type` enum('dream_destination','celebration','accessibility','dietary','accommodation','transportation','photography','other') COLLATE utf8mb4_general_ci NOT NULL,
  `request_title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Brief title of the request',
  `request_details` text COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Full description of the special request',
  `importance_level` enum('nice_to_have','important','critical') COLLATE utf8mb4_general_ci DEFAULT 'important',
  `feasibility_status` enum('pending','possible','difficult','not_possible') COLLATE utf8mb4_general_ci DEFAULT 'pending',
  `admin_response` text COLLATE utf8mb4_general_ci COMMENT 'Admin notes on how to handle this request',
  `estimated_cost_impact` enum('none','low','medium','high') COLLATE utf8mb4_general_ci DEFAULT 'none',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `special_requests`
--

INSERT INTO `special_requests` (`request_id`, `inquiry_id`, `request_type`, `request_title`, `request_details`, `importance_level`, `feasibility_status`, `admin_response`, `estimated_cost_impact`, `created_at`, `updated_at`) VALUES
(1, 1, 'other', 'Custom Safari Requirements', 'we would like to travel', 'important', 'pending', NULL, 'none', '2025-07-23 10:06:10', '2025-07-23 10:06:10'),
(2, 2, 'other', 'Custom Safari Requirements', 'i want to go to gedi', 'important', 'pending', NULL, 'none', '2025-07-25 12:14:33', '2025-07-25 12:14:33');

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
(5, 'Bugdet Travel', 'bugdet-travel', '2025-01-11 12:58:07'),
(6, 'Travel Safety', 'travel-safety', '2025-01-11 12:58:17'),
(7, 'Visa Guide', 'visa-guide', '2025-01-11 12:58:26'),
(8, 'City Guides', 'city-guides', '2025-01-11 12:58:37'),
(9, 'Hidden Gems', 'hidden-gems', '2025-01-11 12:58:47'),
(10, 'Tourist Spots', 'tourist-spots', '2025-01-11 12:59:04'),
(12, 'Big Five', 'big-five', '2025-01-11 12:59:26'),
(13, 'Local Customs', 'local-customs', '2025-01-11 12:59:40'),
(14, 'Heritage Sites', 'heritage-sites', '2025-01-11 12:59:51'),
(15, 'Traditional Music', 'traditional-music', '2025-01-11 13:00:00'),
(16, 'Photo Tips', 'photo-tips', '2025-01-11 13:00:09'),
(17, 'Camera Gear', 'camera-gear', '2025-01-11 13:00:21'),
(18, 'Nature Shots', 'nature-shots', '2025-01-11 13:00:31'),
(19, 'Money Saving', 'money-saving', '2025-01-11 13:00:48'),
(20, 'Affordable Hotels', 'affordable-hotels', '2025-01-11 13:00:57'),
(21, 'Budget Airlines', 'budget-airlines', '2025-01-11 13:01:06'),
(22, 'Cheap Eats', 'cheap-eats', '2025-01-11 13:01:13'),
(23, 'Green Travel', 'green-travel', '2025-01-11 13:01:26'),
(24, 'Sustainable Tourism', 'sustainable-tourism', '2025-01-11 13:01:39'),
(25, 'Local Communities', 'local-communities', '2025-01-11 13:01:52'),
(26, 'Carbon Footprint', 'carbon-footprint', '2025-01-11 13:02:02'),
(27, 'Environmental Tips', 'environmental-tips', '2025-01-11 13:02:11');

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
-- Table structure for table `tour_packages`
--

CREATE TABLE `tour_packages` (
  `package_id` int NOT NULL,
  `tour_type_id` int NOT NULL,
  `location_id` int NOT NULL,
  `discount_id` int DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `featured_image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `rating` decimal(2,1) NOT NULL DEFAULT '0.0',
  `duration_days` int NOT NULL,
  `duration_nights` int NOT NULL,
  `minimum_age` int DEFAULT NULL,
  `display_price` decimal(10,2) NOT NULL COMMENT 'Starting price shown on package listing',
  `price_per_adult` decimal(10,2) NOT NULL COMMENT 'Price per adult for booking',
  `price_per_child` decimal(10,2) NOT NULL COMMENT 'Price per child (4-12 years)',
  `price_per_infant` decimal(10,2) DEFAULT '0.00' COMMENT 'Price per infant (0-3 years)',
  `group_discount_percentage` decimal(5,2) DEFAULT NULL COMMENT 'Discount for group bookings',
  `min_people_for_group_discount` int DEFAULT NULL COMMENT 'Minimum people for group discount',
  `group_size_min` int NOT NULL DEFAULT '1',
  `group_size_max` int DEFAULT NULL,
  `difficulty_level` enum('easy','moderate','challenging') COLLATE utf8mb4_general_ci DEFAULT 'easy',
  `status` enum('active','inactive','draft') COLLATE utf8mb4_general_ci DEFAULT 'draft',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tour_packages`
--

INSERT INTO `tour_packages` (`package_id`, `tour_type_id`, `location_id`, `discount_id`, `title`, `description`, `featured_image`, `rating`, `duration_days`, `duration_nights`, `minimum_age`, `display_price`, `price_per_adult`, `price_per_child`, `price_per_infant`, `group_discount_percentage`, `min_people_for_group_discount`, `group_size_min`, `group_size_max`, `difficulty_level`, `status`, `created_at`, `updated_at`) VALUES
(1, 10, 1, NULL, 'maasai mara', '<p>sample description&nbsp;</p>', '1736855890_featured_maasai-mara.jpg', 0.0, 10, 11, 4, 30000.00, 30000.00, 15000.00, 0.00, 0.00, 5, 1, 5, 'easy', 'active', '2025-01-14 11:58:10', '2025-01-14 11:58:10'),
(5, 9, 1, NULL, '4 Days/3 Nights Maasai Mara Family Safari', '<p>Take your family on an unforgettable journey into the heart of Kenya’s most famous wildlife reserve with the <strong>4 Days/3 Nights Maasai Mara Family Safari</strong>. Designed for families, this safari combines the magic of nature with comfort, ensuring every member of your group—from the youngest adventurer to the seasoned traveler—has an enriching and enjoyable experience.</p><p>Your adventure begins with a scenic drive or flight to the Maasai Mara, where your family will settle into a family-friendly camp or lodge. These accommodations offer spacious rooms or tents, child-friendly amenities, and a welcoming environment to ensure everyone feels at home.</p><p>Each day unfolds with exciting game drives led by knowledgeable guides who make wildlife exploration engaging for all ages. Spot lions lounging in the sun, elephants moving gracefully through the plains, or giraffes nibbling on acacia leaves. The Maasai Mara’s diverse wildlife provides endless opportunities for discovery, making every drive a new adventure.</p><p>For young explorers, special activities such as bush walks (in safe zones), storytelling around the campfire, or learning about animal tracks add an extra layer of excitement. Parents can relax knowing the itinerary is designed to balance adventure with downtime, ensuring no one feels overwhelmed.</p><p>Beyond the wildlife, your family will enjoy an authentic cultural encounter with a visit to a local Maasai village. Watch traditional dances, learn about their customs, and let the children interact with their Maasai peers, fostering cultural appreciation and understanding.</p><p>Evenings are for quality family time. Gather around the fire for stargazing and stories of the day’s adventures. Enjoy hearty, family-friendly meals prepared with fresh, local ingredients, and relax in the serene ambiance of the African bush.</p><p>The <strong>4 Days/3 Nights Maasai Mara Family Safari</strong> offers a perfect blend of adventure, education, and bonding. Whether it’s your child’s first sight of a lion or a shared moment watching the sunset over the savannah, this safari promises memories your family will treasure forever.</p>', '1736922955_featured_mara-4feature.jpg', 0.0, 4, 3, 0, 80000.00, 75000.00, 50000.00, 0.00, 0.00, 0, 1, 8, 'easy', 'active', '2025-01-14 12:05:56', '2025-01-15 06:35:55'),
(6, 8, 1, NULL, '6 Days/5 Nights Maasai Mara Photography Safari', '<p>Embark on an extraordinary journey through the Maasai Mara, designed specifically for photography enthusiasts. The <strong>6 Days/5 Nights Maasai Mara Photography Safari</strong> combines the thrill of wildlife observation with the art of capturing perfect moments in one of the most picturesque and biodiverse locations on Earth.</p><p>Your safari begins with a scenic drive into the heart of the Maasai Mara, where golden savannahs, dramatic landscapes, and abundant wildlife set the stage for a photographer’s dream. You’ll stay in carefully selected accommodations, offering comfort, proximity to key wildlife areas, and amenities to recharge yourself and your gear.</p><p>Guided by expert safari guides and a dedicated photography professional (optional), you’ll have access to unparalleled game-viewing opportunities. Each day, you’ll enjoy extended game drives timed to take advantage of the magical golden hours at sunrise and sunset. The Mara’s vast plains, acacia-studded landscapes, and teeming herds of wildlife provide a dynamic canvas for your shots.</p><p>Capture iconic moments like a lion’s regal gaze, the stealthy movements of a leopard, or the synchronized strides of migrating wildebeests. With luck, you might document a thrilling predator hunt or a dramatic river crossing. Your guides will share insights on animal behavior, helping you anticipate and frame the perfect shot.</p><p>Off the game drives, enjoy immersive cultural experiences, including a visit to a Maasai village. Photograph vibrant traditional attire, dances, and daily life, adding depth to your collection.</p><p>Evenings are for unwinding and refining your craft. Review your images, share tips with fellow travelers, and enjoy delicious meals under the vast African sky. If you’re staying at a camp with photography-focused facilities, take advantage of photo editing workshops or equipment support.</p><p>The <strong>6 Days/5 Nights Maasai Mara Photography Safari</strong> is more than a wildlife safari—it’s a chance to turn your passion for photography into a collection of stunning visuals that tell the story of Africa’s untamed beauty. Whether you’re an amateur or a seasoned professional, this safari promises unforgettable experiences and images you’ll cherish forever.</p>', '1736922710_featured_mara-3.jpg', 0.0, 6, 5, 0, 120000.00, 110000.00, 80000.00, 0.00, 0.00, 0, 1, 6, 'moderate', 'active', '2025-01-14 12:06:21', '2025-01-15 06:31:50'),
(7, 1, 1, NULL, '7 Days/6 Nights Maasai Mara Wildlife Adventure', '<p>Discover the untamed beauty of the <strong>Maasai Mara</strong>, one of Africa\'s most iconic wildlife destinations, in this immersive <strong>7 Days/6 Nights Wildlife Adventure</strong>. Perfect for nature enthusiasts, photographers, and anyone seeking a deeper connection with the wild, this safari promises unforgettable encounters with the diverse wildlife and breathtaking landscapes of Kenya’s premier game reserve.</p><p>Your adventure begins as you journey into the Maasai Mara, where rolling savannahs dotted with acacia trees stretch endlessly into the horizon. Settle into your comfortable safari camp or lodge, offering modern amenities while keeping you close to the sights and sounds of nature. Each day is a new opportunity to explore the wilderness and witness the magic of the African bush.</p><p>Experience the thrill of twice-daily game drives led by expert guides who bring the Mara to life with their knowledge and keen wildlife-spotting skills. Marvel at the “Big Five”—lions, leopards, elephants, rhinos, and buffalo—as they roam their natural habitat. Watch in awe as cheetahs sprint across the plains, giraffes nibble on treetops, and hippos wallow in the Mara River.</p><p>The adventure peaks with a chance to witness the <strong>Great Wildebeest Migration</strong> (seasonal), one of the most extraordinary natural spectacles on Earth. Picture thousands of wildebeest and zebras braving the treacherous river crossings, their survival instincts on full display.</p><p>Beyond the game drives, delve into the rich culture of the Maasai people. Visit a traditional Maasai village, where you’ll be welcomed with vibrant dances and stories that shed light on their deep connection to the land and its wildlife.</p><p>Evenings are a time to relax and reflect. Unwind with a sundowner as the sky turns brilliant shades of orange and red, followed by a sumptuous dinner under the stars. Gather around the campfire and share the day’s adventures with fellow travelers as the sounds of the bush serenade you.</p><p>The <strong>7 Days/6 Nights Maasai Mara Wildlife Adventure</strong> is more than just a safari; it’s a journey into the heart of nature’s greatest theater. Whether you\'re ticking off your bucket list or fulfilling a lifelong dream, this adventure promises to leave you with stories, photos, and memories you’ll treasure forever.</p>', '1736922403_featured_mara2-feature.avif', 0.0, 7, 6, 0, 100000.00, 95000.00, 70000.00, 0.00, 0.00, 0, 1, 8, 'easy', 'active', '2025-01-14 12:06:45', '2025-01-15 06:26:43'),
(8, 3, 9, NULL, '3 Days/2 Nights Budget Serengeti Safari', '<p>For those looking to explore the iconic Serengeti without straining their finances, the <strong>3 Days/2 Nights Budget Serengeti Safari</strong> offers an incredible opportunity to witness the magic of the African wilderness at an affordable price. This short but unforgettable adventure provides the perfect introduction to the Serengeti’s breathtaking landscapes and abundant wildlife.</p><p>Your journey begins with an exciting drive into the Serengeti National Park, where endless plains stretch as far as the eye can see. You’ll stay in budget-friendly accommodations such as basic lodges or public campsites, designed to give you comfort while keeping you close to nature. The accommodations include essentials like clean bedding, shared or en-suite facilities, and hearty, freshly prepared meals to keep you energized for the day’s adventures.</p><p>Over the course of three days, you’ll join guided game drives that take you deep into the park’s prime wildlife areas. Watch in awe as herds of wildebeest and zebras graze, elephants roam the savannah, and giraffes tower over the acacia trees. Keep your camera ready for the chance to spot lions, cheetahs, and other predators in action. Your knowledgeable guide will ensure you have the best views and plenty of insight into the Serengeti’s rich ecosystem.</p><p>Evenings are spent relaxing under the vast African sky, where the twinkling stars create a magical ambiance. Gather around the campfire (if camping), share stories with fellow travelers, and soak in the sounds of the wild as you wind down from an adventurous day.</p><p>The <strong>3 Days/2 Nights Budget Serengeti Safari</strong> is perfect for solo travelers, backpackers, or groups looking for a cost-effective way to explore one of the world’s most famous wildlife destinations. It’s proof that you don’t need luxury to have an unforgettable safari experience.</p><p>Join this adventure and leave with cherished memories, breathtaking photos, and the satisfaction of ticking the Serengeti off your bucket list—all without stretching your wallet.</p>', '1736921659_featured_serengeti-3.jpg', 0.0, 3, 2, 0, 25000.00, 20000.00, 15000.00, 0.00, 0.00, 0, 1, 6, 'easy', 'active', '2025-01-14 12:25:13', '2025-01-15 06:14:19'),
(9, 4, 9, NULL, '5 Days/4 Nights Classic Serengeti Adventure', '<p>Discover the beauty of the Serengeti with this thoughtfully curated <strong>5 Days/4 Nights Classic Serengeti Adventure</strong>, offering a perfect balance of comfort, affordability, and unforgettable experiences. This package is crafted for travelers who want to immerse themselves in the wonders of the African wilderness without stretching their budget.</p><p>Your adventure begins as you arrive in the Serengeti and settle into comfortable mid-range accommodations, such as cozy safari lodges or charming tented camps that blend seamlessly with the natural surroundings. These accommodations provide all the essentials for a relaxing stay, including en-suite bathrooms, hearty meals, and friendly hospitality, ensuring you feel right at home after a day of exploring.</p><p>Each day, set out on thrilling game drives led by experienced guides who know the Serengeti like the back of their hand. Traverse the sweeping plains and woodlands as you search for the region’s iconic wildlife, including elephants, zebras, giraffes, and the “Big Five.” With a bit of luck, you may even witness a predator in action or spot a majestic lion basking under the African sun.</p><p>The Serengeti is famous for its annual wildebeest migration, and depending on the season, you may find yourself in the midst of this breathtaking spectacle. Experience the raw power of nature as thousands of wildebeest, zebras, and gazelles traverse the plains in search of fresh grazing grounds, followed closely by opportunistic predators.</p><p>Evenings are a time to relax and reflect. Back at your lodge or camp, unwind under the starlit sky and share stories of the day’s adventures over delicious, home-style meals. The simplicity and warmth of these moments perfectly complement the day’s excitement, creating memories that will stay with you for years.</p><p>The <strong>5 Days/4 Nights Classic Serengeti Adventure</strong> is ideal for families, small groups, or solo travelers looking for an authentic African safari experience at an affordable price. It offers the best of the Serengeti, from incredible wildlife encounters to serene landscapes, all without breaking the bank.</p><p>Embark on this adventure and let the Serengeti capture your heart with its timeless beauty, unforgettable wildlife, and moments of pure connection to nature.</p>', '1736920872_featured_serengeti-2-feature.jpg', 0.0, 5, 4, 0, 85000.00, 75000.00, 50000.00, 0.00, 0.00, 0, 1, 10, 'moderate', 'active', '2025-01-14 12:25:45', '2025-01-15 06:01:12'),
(10, 4, 9, NULL, '7 Days/6 Nights Luxury Serengeti Safari', '<p>Experience the thrill of one of Africa’s most iconic wildlife destinations with the <strong>7 Days/6 Nights Luxury Serengeti Safari</strong>. This immersive journey takes you deep into the heart of the Serengeti, where the endless plains and extraordinary wildlife promise an adventure like no other. From the moment you step into this natural wonderland, you’ll be surrounded by breathtaking landscapes, awe-inspiring animals, and luxurious accommodations.</p><p>The adventure begins with your arrival in the Serengeti, where you’ll stay at exclusive, luxurious lodges or tented camps, blending comfort with a sense of immersion in the wild. These accommodations offer world-class amenities, fine dining, and uninterrupted views of the African savannah, ensuring a relaxing retreat after each exciting day of game drives.</p><p>Over the next six days, you’ll embark on thrilling game drives with expert guides, taking you through the Serengeti’s diverse ecosystems. Marvel at the sight of the “Big Five” — lions, elephants, buffaloes, leopards, and rhinoceros — as well as cheetahs, giraffes, zebras, and countless other species that call the Serengeti home. The Serengeti is also famous for its annual wildebeest migration, an awe-inspiring natural spectacle, and depending on the time of year, you might witness this incredible event up close.</p><p>In addition to game drives, your safari includes exclusive experiences like walking safaris, where you’ll get up close to the landscape with a professional guide, learning about the flora, fauna, and the intricate ecosystem. Whether you’re photographing a majestic lion on the hunt or simply enjoying the serene beauty of the savannah, every moment on this safari is designed to create memories that will last a lifetime.</p><p>End your days with a sundowner drink, watching the golden African sunset over the plains, followed by exquisite dining under the stars. Your luxury camp offers private viewing decks, intimate dining experiences, and the chance to sleep under the African sky in style, all while listening to the sounds of the wilderness around you.</p><p>The <strong>7 Days/6 Nights Luxury Serengeti Safari</strong> offers the perfect blend of adventure, luxury, and discovery. Whether you’re seeking the thrill of a safari, a romantic retreat, or an unforgettable family adventure, this experience promises a journey into one of the world’s most spectacular wildlife regions, where every moment is a chance to witness nature at its most raw and beautiful.</p>', '1736920273_featured_serengeti-feature.jpg', 0.0, 7, 6, 0, 150000.00, 140000.00, 100000.00, 0.00, 0.00, 0, 1, 6, 'easy', 'active', '2025-01-14 12:26:02', '2025-01-15 05:52:01'),
(11, 9, 2, NULL, '3 Days/2 Nights Budget Diani Getaway', '<p>Escape the everyday and treat your family to a fun-filled holiday at the stunning <strong>Diani Beach</strong>, all without breaking the bank. The <strong>3 Days/2 Nights Budget Diani Getaway</strong> is designed to offer an affordable yet unforgettable family vacation, combining pristine beaches, exciting activities, and quality bonding time.</p><p>Your getaway begins with a warm welcome to Diani, where you’ll stay in cozy, budget-friendly family accommodations. Whether it’s a charming guesthouse or a small boutique hotel, you’ll find comfortable rooms, friendly service, and family-focused amenities to ensure everyone feels right at home.</p><p>Spend your days exploring the white sandy beaches and sparkling turquoise waters that make Diani a paradise for all ages. Let the kids enjoy splashing in the warm Indian Ocean or building sandcastles, while the adults relax under the shade of swaying palm trees. Take advantage of local activities like snorkeling to discover vibrant coral reefs, or hop on a glass-bottom boat for a fascinating view of marine life without getting wet!</p><p>Adventure-loving families can explore the lush Shimba Hills National Reserve, just a short drive from Diani, for a chance to see elephants, sable antelopes, and other wildlife. Alternatively, immerse yourselves in local culture with a visit to a nearby village or a trip to the lively Diani Beach Art Market.</p><p>Evenings are for unwinding and enjoying delicious, budget-friendly meals together. From fresh seafood to local Swahili dishes, there’s something to delight every palate. End the day with a stroll along the beach under the moonlight, listening to the soothing waves and sharing stories from the day.</p><p>The <strong>3 Days/2 Nights Budget Diani Getaway</strong> is the perfect opportunity for families to reconnect, relax, and enjoy the beauty of Kenya’s coast without stretching your budget. With its mix of beachside relaxation, family-friendly activities, and warm hospitality, this getaway promises memories your family will treasure forever.</p>', '1736921991_featured_diani-3-feature.jpg', 0.0, 3, 2, 0, 25000.00, 20000.00, 15000.00, 0.00, 0.00, 0, 1, 8, 'easy', 'active', '2025-01-14 12:31:28', '2025-01-15 06:19:51'),
(13, 2, 2, NULL, '5 Days/4 Nights Luxury Diani Escape', '<p>Step into a world of luxury and serenity with the <strong>5 Days/4 Nights Luxury Diani Escape</strong>, where the sun, sand, and sea come together to create a paradise-like retreat. Set on the beautiful Diani Beach, this all-inclusive experience promises unparalleled relaxation, exquisite dining, and unforgettable adventures, all wrapped up in the stunning backdrop of Kenya\'s Indian Ocean coastline.</p><p>Your journey begins as you arrive at the pristine Diani Beach, known for its soft, white sands and crystal-clear waters. Spend your days unwinding in luxury with access to exclusive beachfront resorts, where you can enjoy private sunbeds, beachside service, and world-class amenities. Whether you\'re soaking in the sun, swimming in the warm waters, or indulging in a relaxing spa treatment, the focus is entirely on you and your comfort.</p><p>The <strong>5 Days/4 Nights Luxury Diani Escape</strong> includes exhilarating experiences designed to make your stay unforgettable. Take a boat ride to <strong>Wasini Island</strong>, where you can snorkel in vibrant coral reefs, encounter playful dolphins, and explore hidden coves. Or, head to the <strong>Shimba Hills National Reserve</strong> for an unforgettable safari experience, spotting elephants, giraffes, and zebras amidst the scenic hills and savannahs.</p><p>Your evenings are just as enchanting. Indulge in fine dining at your luxury resort, where fresh seafood and locally inspired dishes are served with a view of the ocean as the sun sets. Savor expertly crafted cocktails by the beach, or take a private sunset dhow cruise on the Indian Ocean for a romantic and intimate experience under the stars.</p><p>With its combination of adventure and relaxation, the <strong>5 Days/4 Nights Luxury Diani Escape</strong> is the perfect way to experience the best of Diani Beach. Whether you\'re on a romantic getaway, a family retreat, or simply looking to relax in style, this luxurious package ensures that every moment is filled with beauty, comfort, and memories to last a lifetime.</p>', '1736867785_featured_diani-2-feature.jpg', 0.0, 5, 4, 2, 120000.00, 100000.00, 80000.00, 0.00, 0.00, 0, 1, 4, 'easy', 'active', '2025-01-14 12:32:31', '2025-01-14 15:16:25'),
(14, 2, 2, NULL, '7 Days/6 Nights Ultimate Diani Experience', '<p>If you\'re looking for the perfect tropical getaway, the <strong>7 Days/6 Nights Ultimate Diani Experience</strong> offers the ideal mix of adventure, relaxation, and vibrant local culture. Located along Kenya’s stunning Indian Ocean coastline, Diani Beach is a paradise known for its crystal-clear waters, white sandy beaches, and lush green surroundings—making it the perfect destination for a week of fun and relaxation.</p><p>Your journey begins with a warm welcome to the serene Diani Beach, where you can spend your days lounging under swaying palms, swimming in the warm, inviting waters, or enjoying a variety of water sports like snorkeling, kite surfing, and scuba diving. The calm turquoise waters are ideal for both beginners and seasoned enthusiasts, and you’ll have plenty of opportunities to explore the underwater world full of colorful coral reefs and marine life.</p><p>This 7-day retreat also offers exciting excursions for those seeking adventure. Explore the nearby <strong>Shimba Hills National Reserve</strong>, where you can take thrilling game drives through lush forests, spotting elephants, giraffes, zebras, and more. Or, enjoy a boat trip to <strong>Wasini Island</strong>, where you’ll encounter the dolphins and pristine coral reefs, perfect for snorkeling or simply soaking in the natural beauty.</p><p>To further immerse yourself in the local culture, visit the vibrant <strong>Diani Beach Art Gallery</strong>, or experience the warm hospitality of the local community by visiting nearby villages. The experience also includes a traditional Swahili dinner, where you can savor the region\'s famous seafood and dishes, with the sound of the waves adding to the ambiance.</p><p>In the evenings, enjoy relaxing beachside dinners, where you can savor fresh seafood while watching the sun set over the Indian Ocean. Your luxurious accommodation provides the perfect blend of comfort and style, with ocean-view rooms and a laid-back, tropical vibe that lets you unwind and recharge.</p><p>Whether you’re seeking relaxation, adventure, or a little bit of both, the <strong>7 Days/6 Nights Ultimate Diani Experience</strong> is the perfect way to immerse yourself in the beauty of Diani Beach while creating unforgettable memories with loved ones. Let the calm waves, stunning landscapes, and warm culture make this an experience you’ll cherish forever.</p>', '1736867351_featured_diani-feature.jpg', 0.0, 7, 6, 0, 150000.00, 140000.00, 100000.00, 0.00, 0.00, 2, 1, 6, 'easy', 'active', '2025-01-14 12:32:52', '2025-01-14 15:09:11'),
(15, 9, 11, NULL, '4 Days/3 Nights Zanzibar Family Retreat', '<p>Escape to the stunning island of Zanzibar, where the whole family can enjoy a perfect blend of relaxation, adventure, and cultural exploration. Our 4 Days/3 Nights Zanzibar Family Retreat is designed to provide a fun-filled yet relaxing experience for families, offering something for everyone—from young children to adults.</p><p>Your family adventure begins with the island’s breathtaking beaches. The soft, white sands and crystal-clear waters are perfect for building sandcastles, playing beach games, or simply relaxing by the shore. The kids will love swimming and exploring the shallow waters, while parents can unwind under the swaying palms.</p><p>But Zanzibar offers so much more than just beaches. On this retreat, you’ll visit the fascinating Stone Town, a UNESCO World Heritage Site, where you can stroll through the historic streets and discover Zanzibar’s rich culture and history. The whole family will enjoy the sights and sounds of this vibrant town, from the bustling markets to the unique architecture and colorful spice shops.</p><p>A visit to the island’s famous spice farms is another exciting family activity. The kids will love learning about the island’s aromatic spices and fruits, while adults can enjoy the rich flavors and the opportunity to pick fresh ingredients.</p><p>For a truly unforgettable experience, you’ll take a family boat trip to Prison Island, a short distance from Stone Town. Here, you can swim, snorkel, or simply relax on the island’s pristine beaches. The island is also home to giant tortoises, which will fascinate both kids and adults alike.</p><p>Evenings are just as magical. Enjoy family dinners on the beach, with the soft sound of waves and the warm evening breeze. The entire family can come together to enjoy delicious local cuisine, making every meal part of the adventure.</p><p>The 4 Days/3 Nights Zanzibar Family Retreat is the perfect way to bond, unwind, and create lasting memories with your loved ones. With a mix of beach fun, cultural exploration, and outdoor activities, it’s a family getaway you won’t soon forget.</p>', '1736866946_featured_zazibar-2-feature.jpg', 0.0, 4, 3, 1, 80000.00, 75000.00, 50000.00, 20000.00, 0.00, 3, 1, 10, 'easy', 'active', '2025-01-14 12:35:09', '2025-01-14 15:02:26'),
(16, 7, 11, NULL, '6 Days/5 Nights Zanzibar Honeymoon Bliss', '<p>Celebrate your love in one of the most romantic destinations in the world—Zanzibar. Our 6 Days/5 Nights Zanzibar Honeymoon Bliss is designed for couples who want to indulge in a perfect mix of adventure, relaxation, and intimate experiences. From the pristine beaches to the rich cultural heritage, Zanzibar is the ultimate honeymoon destination.</p><p>Your journey begins with a welcome to Zanzibar’s white sandy beaches and crystal-clear turquoise waters. Spend your days lounging by the beach, enjoying the warm ocean breeze, and taking in the breathtaking views of the Indian Ocean. Whether you prefer relaxing under a palm tree or swimming in the warm waters, your stay will be all about unwinding in paradise.</p><p>Zanzibar offers more than just beaches. You’ll explore the island’s vibrant culture and history with visits to Stone Town, where you can wander through its maze of narrow streets, visit historic landmarks, and shop for local treasures. Discover the spice farms where you can take a guided tour and learn about the island’s rich spice trade.</p><p>For those who crave adventure, the package includes a boat trip to the idyllic Prison Island, where you can snorkel and swim in the clear waters or simply relax on the island’s secluded beaches. You can also enjoy romantic sunset dhow cruises, where you can sip on cocktails while watching the sun dip below the horizon.</p><p>To top off your romantic escape, you’ll enjoy private candlelit dinners on the beach, with the sound of the waves and the starry sky setting the perfect backdrop for an unforgettable evening. Whether you’re seeking relaxation, cultural exploration, or exciting adventures, Zanzibar offers the perfect setting to celebrate your love.</p><p>The 6 Days/5 Nights Zanzibar Honeymoon Bliss package is designed for couples looking for the ultimate honeymoon experience in one of the world’s most beautiful destinations. Let Zanzibar be the place where your love story continues to unfold.</p>', '1736866239_featured_zazibar-feauture.jpg', 0.0, 6, 5, 2, 150000.00, 140000.00, 0.00, 0.00, 0.00, 0, 1, 2, 'easy', 'active', '2025-01-14 12:35:24', '2025-01-14 14:50:39'),
(18, 4, 17, NULL, '5 Days/4 Nights Queen Elizabeth Wildlife Safari Adventure', '<p>Get ready for the ultimate safari experience in one of Uganda’s most celebrated national parks—Queen Elizabeth National Park. Over five exciting days and four nights, you’ll explore the diverse landscapes of this park, from the vast savannahs to the lush forests and peaceful lakes. It’s a true haven for wildlife lovers, offering up-close encounters with Africa’s Big Five and much more.</p><p>Your adventure begins with a game drive through the park’s iconic sectors, where you’ll spot everything from lions and elephants to leopards, buffaloes, and Uganda kob. But Queen Elizabeth isn’t just about the Big Five—this park is also home to a wide variety of animals like hippos, warthogs, and hundreds of bird species, making it a photographer’s dream.</p><p>One of the highlights of this safari is the boat safari on the Kazinga Channel. You’ll glide through the waters, surrounded by hippos and crocodiles, while watching birds like pelicans, kingfishers, and eagles in action. The channel is also known for its large populations of buffaloes and elephants that often come down to drink, offering incredible photo opportunities.</p><p>Between safaris, you’ll enjoy relaxing evenings at your lodge, where you can unwind in comfort. From delicious meals to stunning views, you’ll have everything you need to recharge for the next day’s adventure. The accommodations are carefully selected to provide the perfect mix of luxury and nature, giving you a true taste of Ugandan hospitality.</p><p>Whether you’re a seasoned traveler or a first-time safari-goer, the 5 Days/4 Nights Queen Elizabeth Wildlife Safari Adventure offers an unforgettable journey into one of East Africa’s top wildlife destinations. Get ready for a once-in-a-lifetime experience that’s sure to leave you with memories to last a lifetime.</p>', '1736865732_featured_queen-feature.jpg', 0.0, 5, 4, 2, 95000.00, 90000.00, 70000.00, 20000.00, 0.00, 0, 1, 10, 'moderate', 'active', '2025-01-14 12:40:20', '2025-01-14 14:42:12'),
(19, 1, 7, NULL, '3 Days/2 Nights Lake Naivasha Safari Escape', '<p>Looking for an unforgettable wildlife experience? Our 3 Days/2 Nights Lake Naivasha Safari Escape offers the perfect blend of adventure and nature, taking you deep into the heart of Kenya’s rich wildlife and stunning landscapes. Over the course of two nights, you’ll explore the incredible diversity of both land and water life around Lake Naivasha, one of Kenya’s most famous freshwater lakes.</p><p>Your safari kicks off with exciting game drives across the shores of the lake and the surrounding savannahs. The area is home to a variety of animals, including giraffes, zebras, wildebeests, and buffaloes, with frequent sightings of predators like lions and cheetahs. Get up close to these magnificent creatures as your expert guide shares fascinating facts about their behavior and the ecosystem they thrive in.</p><p>In addition to thrilling game drives, you’ll experience a boat safari on Lake Naivasha itself. As you cruise along the waters, you’ll have the chance to observe hippos bathing in the sun and a variety of bird species, including the famous fish eagles and flamingos that flock to the lake. The boat ride gives you a unique perspective on the wildlife and the stunning natural beauty of the area.</p><p>To wrap up each day, retreat to your comfortable lodge, where you can relax and enjoy a peaceful evening surrounded by nature. With delicious meals, stunning views, and the sounds of wildlife in the background, you’ll experience the ultimate safari getaway.</p><p>This 3 Days/2 Nights Lake Naivasha Safari Escape is perfect for wildlife enthusiasts, photographers, and anyone looking to connect with nature. Whether you\'re new to safaris or a seasoned adventurer, this experience promises a thrilling and unforgettable journey into one of Kenya’s premier wildlife destinations.</p>', '1736864874_featured_naivasha-2-feature.avif', 0.0, 3, 2, 0, 35000.00, 30000.00, 25000.00, 0.00, 0.00, 3, 1, 12, 'easy', 'active', '2025-01-14 12:41:21', '2025-01-14 14:27:54'),
(21, 10, 7, NULL, '5 Days/4 Nights Lake Naivasha Luxury Retreat', '<p>Get ready for a peaceful escape to one of Kenya’s most scenic destinations. Our 5 Days/4 Nights Lake Naivasha Luxury Retreat takes you to a serene paradise where nature and luxury meet. Situated along the shores of the stunning Lake Naivasha, this retreat offers the perfect combination of breathtaking views, relaxation, and adventure.</p><p>Throughout your stay, you’ll experience the beauty of the lake with boat rides that offer an up-close view of hippos, a wide variety of birds, and the lush landscapes surrounding the water. You’ll also enjoy nature walks around the lake and get a chance to explore the nearby Crescent Island, known for its friendly wildlife, including giraffes, zebras, and gazelles.</p><p>But it’s not all about the wildlife – your accommodation is second to none. You’ll stay in a luxury lodge that boasts elegant rooms, world-class amenities, and private balconies where you can soak in the incredible views. The retreat also offers delicious meals made from fresh, local ingredients, giving you a taste of the best that the region has to offer.</p><p>Whether you’re looking to explore nature, indulge in spa treatments, or simply unwind in the lap of luxury, this retreat is the perfect way to disconnect from the hustle and bustle and immerse yourself in the tranquility of Lake Naivasha. Perfect for families, couples, or anyone looking for a peaceful getaway, this is an experience you’ll cherish long after you leave.</p>', '1736864344_featured_naivasha-feature.jpg', 0.0, 5, 4, 2, 120000.00, 110000.00, 85000.00, 20000.00, 0.00, 2, 1, 8, 'moderate', 'active', '2025-01-14 12:41:53', '2025-01-14 14:19:04'),
(22, 4, 23, NULL, '4 Days/3 Nights Akagera Wildlife & Luxury Safari', '<p>Ready to dive into an unforgettable experience? This safari takes you on an exciting journey through Akagera National Park, one of the most beautiful and diverse wildlife reserves in Rwanda. For four days, you\'ll have the chance to see Africa’s iconic Big Five—lions, elephants, buffaloes, leopards, and rhinos—along with a stunning array of other animals, all while exploring the park’s varied landscapes, from open savannahs to dense woodlands and tranquil lakes.</p><p>Your adventure kicks off with thrilling game drives where you\'ll get up close with the wildlife, guided by experienced rangers who will share fascinating insights about the animals and their habitats. The highlight of your safari includes a serene boat ride on Lake Ihema, where you can spot hippos, crocodiles, and a variety of bird species, offering a totally different perspective of the park.</p><p>When it’s time to relax, you’ll be staying in luxurious lodges that combine comfort with breathtaking views of the surrounding nature. After a day of safari excitement, you can unwind with delicious meals prepared using the freshest local ingredients, enjoy the peaceful surroundings, and recharge for the next day’s adventure. The accommodations are designed to offer you the perfect blend of relaxation and style, ensuring you experience nature in the most comfortable way possible.</p><p>This 4 Days/3 Nights safari is the ideal getaway for those seeking a perfect balance of adventure, relaxation, and luxury. Whether you’re an avid wildlife enthusiast or just looking to escape the hustle and bustle of daily life, this trip promises to be an experience that will leave you with lasting memories. So pack your bags and get ready for an adventure you’ll never forget!</p>', '1736863326_featured_akangera-feature.jpg', 0.0, 4, 3, 2, 145000.00, 135000.00, 95000.00, 0.00, 0.00, 0, 1, 8, 'moderate', 'active', '2025-01-14 12:44:33', '2025-01-14 14:09:17');

-- --------------------------------------------------------

--
-- Table structure for table `tour_types`
--

CREATE TABLE `tour_types` (
  `tour_type_id` int NOT NULL,
  `type_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `type_description` text COLLATE utf8mb4_general_ci NOT NULL,
  `type_image` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `type_icon` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tour_types`
--

INSERT INTO `tour_types` (`tour_type_id`, `type_name`, `type_description`, `type_image`, `type_icon`, `created_at`, `updated_at`) VALUES
(1, 'Wildlife Safari', 'Experience the incredible wildlife of East Africa in their natural habitat. Perfect for photography and nature lovers.', '', 'safari-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(2, 'Beach Holiday', 'Relax on pristine beaches with crystal clear waters, perfect for swimming, snorkeling, and water sports.', '', 'beach-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(3, 'Cultural Tour', 'Immerse yourself in local traditions, visit indigenous communities, and experience authentic cultural ceremonies.', '', 'culture-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(4, 'Adventure Tour', 'For thrill-seekers! Including activities like hiking, mountain climbing, white water rafting, and zip lining.', '', 'adventure-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(5, 'Mountain Trekking', 'Climb some of Africa\'s most magnificent peaks and experience breathtaking views.', '', 'mountain-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(6, 'Bird Watching', 'Discover the rich avian diversity of East Africa with specialized bird watching tours.', '', 'bird-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(7, 'Honeymoon Package', 'Romantic getaways specially designed for newlyweds combining luxury, privacy, and memorable experiences.', '', 'honeymoon-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(8, 'Photography Tour', 'Specially designed tours for photography enthusiasts with perfect timing for optimal lighting and wildlife activity.', '', 'camera-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(9, 'Family Holiday', 'Family-friendly tours with activities suitable for all ages and comfortable accommodations.', '', 'family-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(10, 'Luxury Safari', 'High-end safari experiences with exclusive lodges, private guides, and premium services.', '', 'luxury-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(11, 'Gorilla Trekking', 'Specialized tours to observe mountain gorillas in their natural habitat in Uganda and Rwanda.', '', 'gorilla-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39'),
(12, 'Historical Tour', 'Explore historical sites, ancient ruins, and learn about the rich history of East Africa.', '', 'history-icon.png', '2025-01-06 10:03:39', '2025-01-06 10:03:39');

-- --------------------------------------------------------

--
-- Table structure for table `travel_groups`
--

CREATE TABLE `travel_groups` (
  `group_id` int NOT NULL,
  `inquiry_id` int NOT NULL,
  `group_type` enum('myself','partner','family','friends') COLLATE utf8mb4_general_ci NOT NULL,
  `number_of_adults` int NOT NULL DEFAULT '1',
  `number_of_children` int NOT NULL DEFAULT '0',
  `number_of_infants` int NOT NULL DEFAULT '0',
  `total_travelers` int GENERATED ALWAYS AS (((`number_of_adults` + `number_of_children`) + `number_of_infants`)) STORED,
  `age_ranges` text COLLATE utf8mb4_general_ci COMMENT 'JSON or comma-separated ages if needed',
  `special_group_needs` text COLLATE utf8mb4_general_ci COMMENT 'Wheelchair access, dietary requirements, etc.',
  `group_dynamics` text COLLATE utf8mb4_general_ci COMMENT 'First time safari, experienced travelers, etc.',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `travel_groups`
--

INSERT INTO `travel_groups` (`group_id`, `inquiry_id`, `group_type`, `number_of_adults`, `number_of_children`, `number_of_infants`, `age_ranges`, `special_group_needs`, `group_dynamics`, `created_at`, `updated_at`) VALUES
(1, 1, 'myself', 1, 0, 0, NULL, NULL, 'Travel preference: Myself', '2025-07-23 10:06:10', '2025-07-23 10:06:10'),
(2, 2, 'family', 7, 3, 0, NULL, NULL, 'Travel preference: Family (7 adults, 3 children)', '2025-07-25 12:14:33', '2025-07-25 12:14:33');

--
-- Indexes for dumped tables
--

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
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `budget_preferences`
--
ALTER TABLE `budget_preferences`
  ADD PRIMARY KEY (`budget_id`),
  ADD UNIQUE KEY `unique_inquiry_budget` (`inquiry_id`),
  ADD KEY `idx_budget_range` (`budget_range`),
  ADD KEY `idx_luxury_level` (`luxury_level`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `idx_category_slug` (`category_slug`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `comment_post_id` (`comment_post_id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`country_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `unique_email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_full_name` (`first_name`,`last_name`),
  ADD KEY `idx_country` (`country_of_residence`),
  ADD KEY `idx_customer_type` (`customer_type`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `customer_communications`
--
ALTER TABLE `customer_communications`
  ADD PRIMARY KEY (`communication_id`),
  ADD KEY `idx_inquiry_id` (`inquiry_id`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_communication_type` (`communication_type`),
  ADD KEY `idx_direction` (`direction`),
  ADD KEY `idx_scheduled_date` (`scheduled_date`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `custom_safari_inquiries`
--
ALTER TABLE `custom_safari_inquiries`
  ADD PRIMARY KEY (`inquiry_id`),
  ADD KEY `idx_status` (`inquiry_status`),
  ADD KEY `idx_customer_email` (`customer_email`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_customer_id` (`customer_id`);

--
-- Indexes for table `discounts`
--
ALTER TABLE `discounts`
  ADD PRIMARY KEY (`discount_id`);

--
-- Indexes for table `hotels`
--
ALTER TABLE `hotels`
  ADD PRIMARY KEY (`hotel_id`),
  ADD KEY `location_id` (`location_id`);

--
-- Indexes for table `inquiry_activities`
--
ALTER TABLE `inquiry_activities`
  ADD PRIMARY KEY (`inquiry_activity_id`),
  ADD UNIQUE KEY `unique_inquiry_activity` (`inquiry_id`,`activity_id`),
  ADD KEY `idx_inquiry_id` (`inquiry_id`),
  ADD KEY `idx_activity_id` (`activity_id`),
  ADD KEY `idx_priority` (`priority_level`);

--
-- Indexes for table `inquiry_countries`
--
ALTER TABLE `inquiry_countries`
  ADD PRIMARY KEY (`inquiry_country_id`),
  ADD KEY `idx_inquiry_id` (`inquiry_id`),
  ADD KEY `idx_country_name` (`country_name`),
  ADD KEY `idx_priority` (`priority_order`);

--
-- Indexes for table `inquiry_status_history`
--
ALTER TABLE `inquiry_status_history`
  ADD PRIMARY KEY (`status_id`),
  ADD KEY `idx_inquiry_id` (`inquiry_id`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_current_status` (`current_status`),
  ADD KEY `idx_assigned_to` (`assigned_to`),
  ADD KEY `idx_follow_up_date` (`next_follow_up_date`),
  ADD KEY `idx_priority` (`priority_level`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`location_id`),
  ADD KEY `country_id` (`country_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`message_id`);

--
-- Indexes for table `package_exclusions`
--
ALTER TABLE `package_exclusions`
  ADD PRIMARY KEY (`exclusion_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `package_gallery`
--
ALTER TABLE `package_gallery`
  ADD PRIMARY KEY (`gallery_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `package_hotel_mappings`
--
ALTER TABLE `package_hotel_mappings`
  ADD PRIMARY KEY (`package_id`,`hotel_id`),
  ADD KEY `hotel_id` (`hotel_id`);

--
-- Indexes for table `package_inclusions`
--
ALTER TABLE `package_inclusions`
  ADD PRIMARY KEY (`inclusion_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `package_itinerary`
--
ALTER TABLE `package_itinerary`
  ADD PRIMARY KEY (`itinerary_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `package_reviews`
--
ALTER TABLE `package_reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`post_id`),
  ADD UNIQUE KEY `idx_post_slug` (`post_slug`),
  ADD KEY `post_category_id` (`post_category_id`);

--
-- Indexes for table `post_tags`
--
ALTER TABLE `post_tags`
  ADD PRIMARY KEY (`post_id`,`tag_id`),
  ADD KEY `tag_id` (`tag_id`);

--
-- Indexes for table `safari_activities`
--
ALTER TABLE `safari_activities`
  ADD PRIMARY KEY (`activity_id`),
  ADD UNIQUE KEY `unique_activity_name` (`activity_name`),
  ADD KEY `idx_category` (`activity_category`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `special_requests`
--
ALTER TABLE `special_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `idx_inquiry_id` (`inquiry_id`),
  ADD KEY `idx_request_type` (`request_type`),
  ADD KEY `idx_importance` (`importance_level`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`tag_id`),
  ADD UNIQUE KEY `tag_name` (`tag_name`),
  ADD UNIQUE KEY `idx_tag_slug` (`tag_slug`);

--
-- Indexes for table `tour_packages`
--
ALTER TABLE `tour_packages`
  ADD PRIMARY KEY (`package_id`),
  ADD KEY `tour_type_id` (`tour_type_id`),
  ADD KEY `location_id` (`location_id`),
  ADD KEY `discount_id` (`discount_id`);

--
-- Indexes for table `tour_types`
--
ALTER TABLE `tour_types`
  ADD PRIMARY KEY (`tour_type_id`);

--
-- Indexes for table `travel_groups`
--
ALTER TABLE `travel_groups`
  ADD PRIMARY KEY (`group_id`),
  ADD UNIQUE KEY `unique_inquiry_group` (`inquiry_id`),
  ADD KEY `idx_group_type` (`group_type`),
  ADD KEY `idx_total_travelers` (`total_travelers`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `Admin_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `budget_preferences`
--
ALTER TABLE `budget_preferences`
  MODIFY `budget_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `country_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `customer_communications`
--
ALTER TABLE `customer_communications`
  MODIFY `communication_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_safari_inquiries`
--
ALTER TABLE `custom_safari_inquiries`
  MODIFY `inquiry_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `discounts`
--
ALTER TABLE `discounts`
  MODIFY `discount_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `hotels`
--
ALTER TABLE `hotels`
  MODIFY `hotel_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `inquiry_activities`
--
ALTER TABLE `inquiry_activities`
  MODIFY `inquiry_activity_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `inquiry_countries`
--
ALTER TABLE `inquiry_countries`
  MODIFY `inquiry_country_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inquiry_status_history`
--
ALTER TABLE `inquiry_status_history`
  MODIFY `status_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `location_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `message_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `package_exclusions`
--
ALTER TABLE `package_exclusions`
  MODIFY `exclusion_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;

--
-- AUTO_INCREMENT for table `package_gallery`
--
ALTER TABLE `package_gallery`
  MODIFY `gallery_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `package_inclusions`
--
ALTER TABLE `package_inclusions`
  MODIFY `inclusion_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=298;

--
-- AUTO_INCREMENT for table `package_itinerary`
--
ALTER TABLE `package_itinerary`
  MODIFY `itinerary_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=175;

--
-- AUTO_INCREMENT for table `package_reviews`
--
ALTER TABLE `package_reviews`
  MODIFY `review_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `post_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `safari_activities`
--
ALTER TABLE `safari_activities`
  MODIFY `activity_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `special_requests`
--
ALTER TABLE `special_requests`
  MODIFY `request_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `tag_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tour_packages`
--
ALTER TABLE `tour_packages`
  MODIFY `package_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `tour_types`
--
ALTER TABLE `tour_types`
  MODIFY `tour_type_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `travel_groups`
--
ALTER TABLE `travel_groups`
  MODIFY `group_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `tour_packages` (`package_id`);

--
-- Constraints for table `budget_preferences`
--
ALTER TABLE `budget_preferences`
  ADD CONSTRAINT `budget_preferences_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `custom_safari_inquiries` (`inquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`comment_post_id`) REFERENCES `posts` (`post_id`) ON DELETE CASCADE;

--
-- Constraints for table `customer_communications`
--
ALTER TABLE `customer_communications`
  ADD CONSTRAINT `customer_communications_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `custom_safari_inquiries` (`inquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `customer_communications_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `custom_safari_inquiries`
--
ALTER TABLE `custom_safari_inquiries`
  ADD CONSTRAINT `custom_safari_inquiries_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `hotels`
--
ALTER TABLE `hotels`
  ADD CONSTRAINT `hotels_ibfk_1` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`);

--
-- Constraints for table `inquiry_activities`
--
ALTER TABLE `inquiry_activities`
  ADD CONSTRAINT `inquiry_activities_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `custom_safari_inquiries` (`inquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `inquiry_activities_ibfk_2` FOREIGN KEY (`activity_id`) REFERENCES `safari_activities` (`activity_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `inquiry_countries`
--
ALTER TABLE `inquiry_countries`
  ADD CONSTRAINT `inquiry_countries_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `custom_safari_inquiries` (`inquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `inquiry_status_history`
--
ALTER TABLE `inquiry_status_history`
  ADD CONSTRAINT `inquiry_status_history_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `custom_safari_inquiries` (`inquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `inquiry_status_history_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `locations`
--
ALTER TABLE `locations`
  ADD CONSTRAINT `locations_ibfk_1` FOREIGN KEY (`country_id`) REFERENCES `countries` (`country_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `package_exclusions`
--
ALTER TABLE `package_exclusions`
  ADD CONSTRAINT `package_exclusions_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `tour_packages` (`package_id`) ON DELETE CASCADE;

--
-- Constraints for table `package_gallery`
--
ALTER TABLE `package_gallery`
  ADD CONSTRAINT `package_gallery_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `tour_packages` (`package_id`) ON DELETE CASCADE;

--
-- Constraints for table `package_hotel_mappings`
--
ALTER TABLE `package_hotel_mappings`
  ADD CONSTRAINT `package_hotel_mappings_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `tour_packages` (`package_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `package_hotel_mappings_ibfk_2` FOREIGN KEY (`hotel_id`) REFERENCES `hotels` (`hotel_id`) ON DELETE CASCADE;

--
-- Constraints for table `package_inclusions`
--
ALTER TABLE `package_inclusions`
  ADD CONSTRAINT `package_inclusions_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `tour_packages` (`package_id`) ON DELETE CASCADE;

--
-- Constraints for table `package_itinerary`
--
ALTER TABLE `package_itinerary`
  ADD CONSTRAINT `package_itinerary_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `tour_packages` (`package_id`) ON DELETE CASCADE;

--
-- Constraints for table `package_reviews`
--
ALTER TABLE `package_reviews`
  ADD CONSTRAINT `package_reviews_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `tour_packages` (`package_id`) ON DELETE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`post_category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE;

--
-- Constraints for table `post_tags`
--
ALTER TABLE `post_tags`
  ADD CONSTRAINT `post_tags_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`post_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`tag_id`) ON DELETE CASCADE;

--
-- Constraints for table `special_requests`
--
ALTER TABLE `special_requests`
  ADD CONSTRAINT `special_requests_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `custom_safari_inquiries` (`inquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tour_packages`
--
ALTER TABLE `tour_packages`
  ADD CONSTRAINT `tour_packages_ibfk_1` FOREIGN KEY (`tour_type_id`) REFERENCES `tour_types` (`tour_type_id`),
  ADD CONSTRAINT `tour_packages_ibfk_2` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`),
  ADD CONSTRAINT `tour_packages_ibfk_3` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`discount_id`) ON DELETE SET NULL;

--
-- Constraints for table `travel_groups`
--
ALTER TABLE `travel_groups`
  ADD CONSTRAINT `travel_groups_ibfk_1` FOREIGN KEY (`inquiry_id`) REFERENCES `custom_safari_inquiries` (`inquiry_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
