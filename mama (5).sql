-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Feb 11, 2026 at 09:02 AM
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
-- Database: `mama`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity`
--

CREATE TABLE `activity` (
  `Activity_id` int NOT NULL,
  `Activity_type` enum('post','category','comment','message','user','admin','project','service') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Activity_operation` enum('created','updated','deleted','updated','registered','logged_in') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Admin_id` int NOT NULL,
  `Admin_username` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_password` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_email` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `Admin_profile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_firstname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `reset_token` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `Admin_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `Admin_bio` text COLLATE utf8mb4_general_ci,
  `Admin_profile_photo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `Admin_position` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`Admin_id`, `Admin_username`, `Admin_password`, `Admin_email`, `created_at`, `Admin_profile`, `Admin_firstname`, `Admin_lastname`, `reset_token`, `Admin_address`, `Admin_phone`, `Admin_bio`, `Admin_profile_photo`, `Admin_position`) VALUES
(26, '', '$2y$10$NYITgBt3R8NQGNCcnB2FVOlBvhnLAvufAa3plFjZf7vNqwPlHS1E.', 'joshujohn03@gmail.com', '2026-01-20 06:01:32', 'male', 'Joshua', 'Ngumbau John', '19cc233bec1ae9e166d8dc293c968779b4b4944cbcc56989b5e75cf276a4f39a380c5fc27f09c8e5c8f8a18a08b86ee6e96d', 'Nairobi', '0759707049', 'My bio', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `case_studies`
--

CREATE TABLE `case_studies` (
  `case_study_id` int NOT NULL,
  `case_study_category_id` int NOT NULL,
  `case_study_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `case_study_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `client_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `client_industry` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `client_size` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `case_study_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `challenge` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `solution` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `results` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `case_study_author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `case_study_status` enum('published','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'draft',
  `case_study_views` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `case_studies`
--

INSERT INTO `case_studies` (`case_study_id`, `case_study_category_id`, `case_study_title`, `case_study_slug`, `client_name`, `client_industry`, `client_size`, `case_study_image`, `challenge`, `solution`, `results`, `case_study_author`, `case_study_status`, `case_study_views`, `created_at`) VALUES
(1, 1, 'Advanced Healthcare Technology at AGC Tenwek Hospital Cardiothoracic Centre', 'advanced-healthcare-technology-at-agc-tenwek-hospital-cardiothoracic-centre', 'AGC Tenwek Hospital Cardiothoracic Centre', 'Specialized Cardiac Healthcare', '176-Bed Cardiothoracic Facility', '1758281414_tenwek-1.jpg', 'AGC Tenwek Hospital Cardiothoracic Centre, East Africa\'s premier cardiac specialty facility, was facing critical technology challenges in managing their state-of-the-art 176-bed cardiothoracic facility that serves as the largest cardiac center in the region. With over 850 patients on their waiting list for life-saving heart surgeries and conducting 50% of Kenya\'s corrective heart surgeries annually, the hospital needed advanced facility management technology to ensure perfect operational reliability for cardiac procedures. Key technology challenges included: managing complex cardiac surgery environments where facility failures could be life-threatening, with operating theaters, ICU units, and specialized cardiac equipment requiring 24/7 monitoring and immediate response to any issues. Critical systems monitoring for cardiac surgery suites, catheterization labs, and 52 ICU beds demanded real-time visibility into medical gas systems, backup power, specialized HVAC, and biomedical equipment performance. Manual tracking of biomedical equipment maintenance created unacceptable risks, as equipment failure during cardiac procedures could result in patient mortality. Environmental control for pharmaceutical storage, blood bank operations, and sterile processing areas required precise monitoring with zero tolerance for temperature or humidity deviations. The hospital\'s specialized infrastructure including medical gas delivery systems, cardiac catheterization equipment, imaging systems, and life support technology needed integrated monitoring and predictive maintenance capabilities. Patient safety compliance required comprehensive documentation and audit trails for all facility-related activities, which was resource-intensive when managed manually. With a facility cost of over KSH 4.5 billion and serving patients from across Africa, the hospital needed technology solutions that could ensure operational excellence while supporting their mission of providing world-class cardiac care.', 'Kusoya implemented a specialized healthcare facility technology solution using the SOLID IFMS platform with advanced configurations specifically designed for cardiac care environments and life-critical facility operations. The implementation was structured around the fundamental principle that any facility system failure could directly impact patient lives during cardiac procedures. Phase 1 established comprehensive critical systems monitoring with IoT sensors and automated alert systems for all life-safety infrastructure including medical gas delivery (oxygen, nitrous oxide, compressed air), backup power systems with automatic transfer switches, specialized HVAC systems for operating theaters and ICU units, and water quality monitoring for dialysis and surgical procedures. The Help Desk system was configured with medical emergency protocols ensuring that any facility issue affecting patient care triggered immediate response within 10 minutes, with escalation to senior management and clinical teams. Integration with the hospital\'s existing patient management and surgical scheduling systems ensured that facility maintenance activities were precisely coordinated with cardiac procedures and patient care routines. Phase 2 deployed the Asset Management module specifically configured for biomedical equipment tracking and cardiac specialty equipment including heart-lung machines, cardiac monitors, defibrillators, catheterization equipment, and advanced imaging systems. The platform maintained detailed maintenance histories, performance analytics, and regulatory compliance documentation for each piece of equipment. Predictive maintenance algorithms analyzed equipment performance patterns to identify potential failures before they could impact patient care. Phase 3 implemented specialized Environmental Monitoring for pharmaceutical storage including cardiac medications, blood bank temperature control, laboratory environmental conditions, and sterile processing areas. Real-time monitoring with immediate alert capabilities ensured that any environmental deviation triggered automatic responses and notifications to appropriate clinical and facility staff. The system maintained complete audit trails for regulatory compliance and accreditation requirements. Phase 4 deployed Energy Management with detailed monitoring of high-consumption cardiac equipment, specialized climate control systems, and backup power systems, while ensuring that patient care requirements always took priority over energy optimization goals.', 'The SOLID platform implementation at AGC Tenwek Hospital Cardiothoracic Centre delivered exceptional results that established new standards for healthcare facility technology in cardiac care while directly supporting patient outcomes and clinical excellence. Critical systems reliability achieved unprecedented levels with 99.98% uptime for all life-safety systems including medical gas delivery, backup power, and specialized HVAC systems. Zero facility-related disruptions to cardiac surgeries were recorded, with the automated monitoring system preventing 18 potential critical system failures that could have impacted patient care. Medical equipment management reached perfect operational standards with 100% completion of scheduled biomedical equipment maintenance, zero equipment-related patient safety incidents during cardiac procedures, and 98% reduction in unplanned equipment downtime. The comprehensive asset tracking system maintained complete regulatory audit trails that supported successful Joint Commission International accreditation and Kenya Medical Practitioners and Dentists Council inspections with zero facility-related findings. Environmental compliance achieved optimal performance with 100% pharmaceutical storage compliance for cardiac medications, zero temperature excursions in blood bank operations, and perfect environmental conditions maintained in all sterile processing and surgical areas. Real-time monitoring prevented 12 potential pharmaceutical losses and maintained precise environmental control for the cardiac catheterization labs and imaging equipment. Patient safety improvements were substantial with facility-related patient safety incidents eliminated entirely, enhanced emergency response capabilities during cardiac procedures, and improved overall clinical environment supporting better patient outcomes for the 850+ patients on the waiting list. Clinical staff productivity increased significantly with biomedical engineers able to focus 85% of their time on equipment optimization rather than administrative tasks, improved coordination between facility and clinical teams during complex cardiac procedures, and streamlined documentation processes that reduced regulatory compliance time by 80%. Energy management delivered substantial cost savings with 30% reduction in overall facility energy consumption while maintaining precise environmental control for all cardiac care areas, including specialized climate control for operating theaters and ICU units. The hospital maintained its position as Africa\'s premier cardiac facility, performing over 50% of Kenya\'s corrective heart surgeries with enhanced facility reliability supporting increased surgical capacity. The success established AGC Tenwek Hospital as Kusoya\'s flagship healthcare technology reference, with over 40 healthcare administrators from across Africa visiting to study the advanced healthcare facility technology implementation.', 'joshujohn03@gmail.com', 'published', 0, '2025-09-19 10:47:07'),
(2, 2, 'Comprehensive Cold Chain Technology Platform for Cold Solutions Kenya', 'comprehensive-cold-chain-technology-platform-for-cold-solutions-kenya', 'Cold Solutions Kenya', 'Cold Chain and Temperature-Controlled Logistics', 'Multiple Cold Storage and Distribution Facilities', '1758281546_red-buildings-households.jpg', 'Cold Solutions Kenya, East Africa\'s leading cold chain logistics provider, was managing multiple temperature-controlled facilities serving pharmaceutical, agricultural, and food processing clients across Kenya. Their operations required maintaining precise temperature ranges from -25°C for frozen products to controlled room temperature for pharmaceuticals, but manual monitoring and management systems were creating compliance risks and operational inefficiencies. Key technology challenges included: lack of real-time temperature and environmental monitoring across their distributed facilities, creating blind spots that could result in product losses worth millions of shillings. Manual temperature recording was labor-intensive, error-prone, and difficult to verify during client audits or regulatory inspections. Energy consumption for refrigeration systems was escalating without visibility into optimization opportunities or equipment performance patterns. Client reporting was time-consuming and often delayed, impacting customer satisfaction and contract renewals with pharmaceutical and export clients who demanded real-time visibility into their product storage conditions. Compliance management for different product categories including pharmaceuticals, organic produce, and export-quality goods required different protocols and documentation standards that were difficult to maintain with manual systems. Predictive maintenance capabilities were limited, leading to unexpected refrigeration equipment failures that could compromise entire product batches. The company needed a comprehensive technology solution that could ensure product integrity, provide real-time client reporting, optimize energy consumption, and maintain strict compliance with diverse regulatory requirements while supporting their expansion across East Africa.', 'Kusoya implemented a state-of-the-art cold chain technology platform using the SOLID IFMS system with specialized modules designed specifically for temperature-controlled logistics and multi-client cold storage operations. The implementation was structured around the critical requirement that product integrity must be maintained 24/7 across all facilities and all product categories. Phase 1 established comprehensive environmental monitoring with IoT sensors throughout all cold storage areas, monitoring temperature, humidity, door status, power consumption, and equipment performance in real-time across all facilities. The system was configured with different alert parameters for different product categories, ensuring that pharmaceutical storage alerts triggered within 2 minutes of deviation while produce storage had appropriate tolerances. Integration with mobile applications enabled facility technicians to receive immediate alerts and take corrective action from any location. Phase 2 deployed the specialized Asset Management module configured for refrigeration equipment, cold room infrastructure, backup power systems, and temperature monitoring equipment. Predictive maintenance algorithms analyzed equipment performance patterns to identify potential failures before they occurred, with automated scheduling that minimized disruption to client operations. The system maintained complete maintenance histories and performance analytics for all equipment across the distributed facility network. Phase 3 implemented the Energy Management system with detailed monitoring of refrigeration energy consumption, power quality analysis, and optimization algorithms that maintained perfect temperature control while minimizing energy costs. Real-time monitoring enabled immediate identification of energy efficiency opportunities and equipment performance issues. Phase 4 developed custom client portals that provided real-time access to temperature data, storage conditions, and compliance reports for each client\'s products. Pharmaceutical clients could access FDA-compliant storage documentation, while agricultural export clients received organic certification compliance reports. The platform integrated with client inventory management systems and provided automated alerts for products approaching expiration dates. Advanced analytics capabilities identified trends in energy consumption, equipment performance, and facility utilization that supported strategic planning and capacity optimization. The Contract Management module streamlined relationships with equipment service providers, energy suppliers, and regulatory compliance partners.', 'The SOLID cold chain technology platform implementation at Cold Solutions Kenya delivered transformative results that established new standards for temperature-controlled logistics in East Africa and significantly expanded their market position. Temperature and product integrity management achieved unprecedented reliability with 99.98% temperature compliance across all facilities and product categories, zero product losses due to temperature deviations in the first 18 months, and perfect compliance records for all pharmaceutical and export clients. The real-time monitoring system prevented 23 potential temperature excursions in the first year, protecting over KSH 45 million worth of client products. Client satisfaction and retention improved dramatically with real-time product monitoring capabilities that exceeded client expectations and led to 100% contract renewal rates. The automated client reporting system provided instant access to compliance documentation, reducing client inquiry response time from days to minutes and enabling Cold Solutions Kenya to command premium pricing for enhanced service levels. New pharmaceutical clients were attracted by the technology capabilities, resulting in 40% growth in pharmaceutical cold storage revenue. Energy management delivered substantial cost savings with 28% reduction in overall energy consumption across all facilities through optimization algorithms and predictive maintenance. Equipment efficiency improvements reduced energy costs by over KSH 8.5 million annually while maintaining perfect temperature control. The predictive maintenance system prevented 18 potential equipment failures that could have resulted in product losses exceeding KSH 30 million. Operational efficiency improvements were significant with automated monitoring reducing manual temperature recording tasks by 90%, enabling staff to focus on value-added client services and facility optimization. Compliance management became seamless with automated documentation that reduced regulatory audit preparation time by 85% and provided real-time compliance monitoring for multiple regulatory frameworks simultaneously. The platform supported successful certification renewals for pharmaceutical storage, organic handling, and export facility standards. Business growth accelerated substantially with technology capabilities enabling expansion into new market segments including vaccine storage and high-value agricultural exports. The competitive advantage provided by real-time monitoring and guaranteed temperature compliance helped secure 8 new major contracts worth over KSH 120 million. Facility utilization optimization increased storage capacity efficiency by 25% without additional infrastructure investment. The success established Cold Solutions Kenya as East Africa\'s premier cold chain logistics provider, with technology capabilities that attracted international clients and supported expansion into Tanzania and Uganda markets. The implementation became Kusoya\'s flagship cold chain reference, demonstrating specialized industry expertise that led to securing 4 additional cold chain facility contracts worth over KSH 85 million.', 'joshujohn03@gmail.com', 'published', 0, '2025-09-19 10:47:07'),
(3, 3, 'Internal Digital Transformation and Client Showcase: Kusoya Real Estate', 'internal-digital-transformation-and-client-showcase:-kusoya-real-estate', 'Kusoya Real Estate', 'Property Development and Management', 'Multiple Property Portfolio', '1758281585_african-technicaian.jpg', 'Kusoya Real Estate, as the infrastructure development and property management division of Kusoya Limited, faced the unique challenge of managing an expanding portfolio of diverse properties while simultaneously serving as the primary demonstration platform for Kusoya\'s facility management technology solutions. The division was responsible for commercial office buildings, residential developments, retail spaces, and industrial facilities across Kenya, but more importantly, needed to achieve exceptional operational performance that would serve as a compelling showcase for potential clients. Key technology challenges included: managing facility operations across geographically distributed properties with varying requirements and tenant expectations, while ensuring that each property demonstrated world-class facility management capabilities. Coordinating construction project handovers with ongoing facility management operations required seamless technology integration from development through operations phases. As Kusoya\'s primary client showcase, every property needed to demonstrate measurable operational excellence, cost optimization, and tenant satisfaction that would convince potential clients to choose Kusoya\'s services. The division needed to integrate construction management, property operations, tenant services, and performance analytics into a unified platform that could serve both operational needs and business development requirements. Demonstrating ROI and operational excellence required detailed performance tracking, benchmarking against industry standards, and real-time visibility into all facility operations that could be showcased to prospective clients. Managing multiple stakeholder relationships including construction contractors, tenants, investors, regulatory bodies, and potential clients required sophisticated communication and reporting capabilities. The technology implementation needed to support both day-to-day operations and serve as a live demonstration environment for Kusoya\'s sales and marketing efforts.', 'Kusoya Real Estate became the comprehensive pilot implementation and ongoing showcase for the complete SOLID IFMS platform ecosystem, representing the most advanced deployment of integrated facility management technology in East Africa. The implementation was designed to serve dual purposes: optimizing operational performance across the property portfolio and providing a live demonstration environment for client acquisition efforts. Phase 1 established the foundation with complete platform deployment across all properties including commercial office buildings, residential complexes, retail centers, and industrial facilities. Each property type was configured with specialized modules appropriate to its operational requirements while maintaining consistent performance monitoring and reporting standards. The Asset Management system tracked all property assets from construction handover through operational lifecycle, creating detailed asset histories, performance analytics, and predictive maintenance capabilities across the diverse portfolio. Phase 2 implemented integrated construction-to-operations workflows that seamlessly transitioned new developments from construction management through commissioning, tenant fit-out, and ongoing facility operations. The platform coordinated construction contractors, facility management teams, and tenant move-in activities through unified project management and communication tools. Real-time performance monitoring began immediately upon building commissioning, establishing baseline performance metrics and optimization opportunities. Phase 3 deployed comprehensive tenant and client service management through integrated Help Desk systems that provided multiple service channels, real-time request tracking, and detailed service level reporting. Custom tenant portals were created for different property types, with commercial tenants receiving detailed space performance analytics while residential tenants accessed community services and maintenance coordination. The platform served as a live demonstration environment with real-time dashboards and performance metrics available for client presentations and property tours. Phase 4 implemented advanced analytics and business intelligence capabilities that supported both operational management and client acquisition efforts. Comprehensive reporting systems provided property-by-property performance analysis, portfolio optimization insights, and comparative benchmarking against industry standards. The platform generated client-ready case studies, ROI demonstrations, and operational excellence metrics that supported Kusoya\'s business development activities. Integration with financial management systems provided complete operational cost tracking and profitability analysis for each property and the overall portfolio.', 'The Kusoya Real Estate showcase implementation delivered exceptional results that established Kusoya as the undisputed leader in integrated facility management technology while generating substantial business value both operationally and as a client acquisition tool. Property operational performance achieved industry-leading standards with 99.8% tenant satisfaction across all properties in the portfolio, consistently maintained 96% occupancy rates even during challenging market conditions, and achieved 45% faster tenant turnover and space preparation processes compared to industry averages. The integrated technology platform enabled premium positioning with rental rates 18% above market averages for comparable properties, justified by superior facility management and tenant services. Operational efficiency delivered substantial cost savings with 42% reduction in overall property management costs across the portfolio, streamlined coordination between construction and operations teams that reduced project handover timelines by 35%, and automated systems that improved maintenance response times by 65% while reducing administrative overhead. Energy and sustainability performance exceeded expectations with average energy consumption reduction of 38% across all properties, achievement of green building certifications for 85% of the commercial portfolio, and annual energy cost savings exceeding KSH 18 million across all properties. The demonstration and business development value proved transformational with over 300 client visits to showcase facilities resulting in 45% conversion rate to signed contracts. Live performance data and operational excellence demonstrations supported new facility management contract acquisitions worth over KSH 280 million in 24 months. The showcase capabilities established Kusoya as a thought leader in the industry, with speaking engagements, industry awards, and media coverage that enhanced brand recognition and market credibility. Construction-to-operations integration optimization achieved 92% reduction in post-construction facility issues, seamless integration of new properties into the management platform within days of commissioning, and 55% faster time-to-occupancy for new developments. Financial performance exceeded projections with 35% improvement in property ROI across the portfolio, enhanced property values through demonstrated operational excellence, and operational efficiency that supported expansion into new markets and property types. The internal showcase became Kusoya\'s most powerful business development tool, providing concrete evidence of platform capabilities, operational excellence, and client value that directly supported the company\'s growth from regional leader to East Africa\'s premier facility management technology provider. The success attracted international attention, with technology partnerships and expansion opportunities that positioned Kusoya for continental growth and recognition as a global leader in facility management innovation.', 'joshujohn03@gmail.com', 'published', 0, '2025-09-19 10:47:07');

--
-- Triggers `case_studies`
--
DELIMITER $$
CREATE TRIGGER `auto_case_study_slug` BEFORE INSERT ON `case_studies` FOR EACH ROW BEGIN
    SET NEW.case_study_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.case_study_title), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `case_study_categories`
--

CREATE TABLE `case_study_categories` (
  `category_id` int NOT NULL,
  `category_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `case_study_categories`
--

INSERT INTO `case_study_categories` (`category_id`, `category_title`, `category_slug`, `created_at`) VALUES
(1, 'Healthcare Technology Solutions', 'healthcare-technology-solutions', '2025-09-19 10:47:06'),
(2, 'Cold Chain Technology Implementation', 'cold-chain-technology-implementation', '2025-09-19 10:47:06'),
(3, 'Commercial Real Estate Technology', 'commercial-real-estate-technology', '2025-09-19 10:47:06'),
(4, 'Internal Technology Showcase', 'internal-technology-showcase', '2025-09-19 10:47:06');

--
-- Triggers `case_study_categories`
--
DELIMITER $$
CREATE TRIGGER `auto_case_study_category_slug` BEFORE INSERT ON `case_study_categories` FOR EACH ROW BEGIN
    SET NEW.category_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.category_title), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int NOT NULL,
  `category_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category_author` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_title`, `category_slug`, `category_author`, `created_at`) VALUES
(33, 'Success Stories', 'success-stories', 'joshujohn03@gmail.com', '2026-01-13 17:23:35'),
(34, 'Mental Health', 'mental-health', 'joshujohn03@gmail.com', '2026-01-13 17:23:35'),
(35, 'Child Welfare', 'child-welfare', 'joshujohn03@gmail.com', '2026-01-13 17:23:35'),
(36, 'Community News', 'community-news', 'joshujohn03@gmail.com', '2026-01-13 17:23:35'),
(37, 'Volunteer Spotlight', 'volunteer-spotlight', 'joshujohn03@gmail.com', '2026-01-13 17:23:35'),
(38, 'Organization Updates', 'organization-updates', 'joshujohn03@gmail.com', '2026-01-13 17:23:35');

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
  `comment_author` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `comment_content` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `comment_status` enum('pending','authorized') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `comment_email` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`comment_id`, `comment_post_id`, `comment_author`, `comment_content`, `comment_status`, `created_at`, `comment_email`) VALUES
(18, 42, '', 'var userposition=location.href.indexOf(\"user=\");\r\nvar user=location.href.substring(userposition+5);\r\ndocument.write(\"<h1>Hello, \" + user +\"</h1>\");', 'pending', '2024-06-16 17:35:46', '');

-- --------------------------------------------------------

--
-- Table structure for table `donations`
--

CREATE TABLE `donations` (
  `donation_id` int NOT NULL,
  `donor_name` varchar(255) NOT NULL,
  `donor_email` varchar(255) NOT NULL,
  `donor_phone` varchar(20) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) DEFAULT 'KES',
  `donation_type` enum('one-time','recurring') DEFAULT 'one-time',
  `purpose` varchar(255) DEFAULT 'General Fund',
  `status` enum('pending','completed','failed','refunded') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `donations`
--

INSERT INTO `donations` (`donation_id`, `donor_name`, `donor_email`, `donor_phone`, `amount`, `currency`, `donation_type`, `purpose`, `status`, `created_at`, `updated_at`) VALUES
(1, 'joshua', 'john@gmail.com', '', 100000.00, 'KES', 'one-time', 'Education', 'completed', '2026-01-09 10:36:46', '2026-01-13 16:14:10'),
(2, 'joshua', 'john@gmail.com', '', 100.00, 'KES', 'one-time', 'Education', 'completed', '2026-01-09 10:41:01', '2026-01-13 16:21:09'),
(3, 'joshua', 'joshn@gmail.com', '', 100.00, 'KES', 'one-time', 'General Fund', 'refunded', '2026-01-09 12:55:25', '2026-01-13 16:21:05'),
(4, 'joshua', 'john@gmai.com', '', 100.00, 'KES', 'one-time', 'Education', 'completed', '2026-01-13 09:22:33', '2026-01-13 16:14:07'),
(5, 'Joshua john', 'joshujohn03@gmail.com', '0757140682', 100.00, 'KES', 'one-time', 'General Fund', 'pending', '2026-01-16 12:46:23', '2026-01-16 12:46:23'),
(6, 'Joshua john', 'joshujohn03@gmail.com', '0757140682', 500.00, 'KES', 'one-time', 'General Fund', 'pending', '2026-01-16 16:38:28', '2026-01-16 16:38:28'),
(7, 'joshua', 'john05@gmail.com', 'password', 100.00, 'KES', 'one-time', 'Education', 'pending', '2026-01-20 06:35:28', '2026-01-20 06:35:28');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int NOT NULL,
  `event_category_id` int NOT NULL,
  `event_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `event_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `event_type_id` int DEFAULT NULL,
  `event_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `event_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `event_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `event_date` datetime NOT NULL,
  `event_duration` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `event_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_online` tinyint(1) DEFAULT '1',
  `registration_link` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `max_attendees` int DEFAULT NULL,
  `current_attendees` int DEFAULT '0',
  `event_speaker` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `speaker_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `speaker_bio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `event_status` enum('upcoming','ongoing','completed','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'upcoming',
  `is_featured` tinyint(1) DEFAULT '0',
  `event_views` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `event_category_id`, `event_title`, `event_slug`, `event_type_id`, `event_description`, `event_content`, `event_image`, `event_date`, `event_duration`, `event_location`, `is_online`, `registration_link`, `max_attendees`, `current_attendees`, `event_speaker`, `speaker_title`, `speaker_bio`, `event_status`, `is_featured`, `event_views`, `created_at`, `updated_at`) VALUES
(2, 30, 'Easter Special 2026 - Joy for Children', 'easter-special-2026---joy-for-children', 17, 'Every year, Mama Africa Pendo hosts its signature Easter Special event, bringing together over 350 children from the Mathare informal settlement for a day of celebration, joy, and spiritual nourishment. This beloved annual tradition has become a cornerstone of our community outreach, providing children with a memorable experience filled with laughter, games, delicious meals, and the warmth of togetherness.', '<h4>Program Highlights</h4><ul><li>Easter Egg Hunt Adventure</li><li>Special Easter Feast</li><li>Talent Showcase by MAP children</li><li>Gift Distribution</li><li>Community Fellowship</li><li>Face Painting and Games</li></ul><h4>How You Can Participate</h4><ul><li>Sponsor a Child Easter Package (KES 2,500)</li><li>Donate Food Items</li><li>Volunteer Your Time</li><li>Contribute Gifts</li></ul>', '1768304703_Gemini_Generated_Image_j6hs6hj6hs6hj6hs.png', '2026-04-05 09:00:00', '6 hours', 'MAP Center, Mathare, Nairobi', 0, 'http://localhost:8080/mama/', 400, 0, 'Mary Njeru', 'Founder, Mama Africa Pendo', '<p><br></p>', 'upcoming', 1, 2, '2026-01-13 10:40:23', '2026-01-13 15:59:00'),
(3, 25, 'Women to Business - Digital Marketing Workshop', 'women-to-business---digital-marketing-workshop', 15, 'The Women to Business program is Mama Africa Pendo flagship economic empowerment initiative, designed to transform the lives of women in Mathare by equipping them with practical business and digital marketing skills. In partnership with Toyota Kenya Foundation and UNDP, this intensive workshop provides hands-on training in leveraging digital platforms to grow small and medium enterprises.', '<h4>Workshop Curriculum</h4><ul><li>Module 1 - Digital Marketing Foundations</li><li>Module 2 - Social Media for Business</li><li>Module 3 - Content Creation Made Easy</li><li>Module 4 - Customer Engagement Strategies</li><li>Module 5 - Mobile Money Integration</li><li>Module 6 - Growth and Scaling</li></ul><h4>Who Should Attend</h4><ul><li>Women running small businesses</li><li>Aspiring entrepreneurs</li><li>Caregivers seeking income</li></ul>', '1768304730_Gemini_Generated_Image_4v3p3k4v3p3k4v3p.png', '2026-02-15 10:00:00', '4 hours', 'MAP Training Center, Mathare', 0, '', 50, 23, 'Grace Wanjiku', 'Business Trainer, Toyota Kenya', '<p><br></p>', 'upcoming', 1, 2, '2026-01-13 10:40:23', '2026-01-16 12:04:51'),
(4, 28, 'Elderly Caravan 2026 - Warmth for Our Elders', 'elderly-caravan-2026---warmth-for-our-elders', 13, 'The Elderly Caravan is one of Mama Africa Pendo most touching annual initiatives, dedicated to honoring and caring for the senior members of our community who are often overlooked and forgotten. During the cold season, many elderly residents of Mathare struggle without adequate warm clothing, bedding, or even regular nutritious meals.', '<h4>What We Provide</h4><ul><li>Warm Blankets and Duvets</li><li>Winter Clothing Package</li><li>Hot Nutritious Meal</li><li>Basic Health Checkups</li><li>Hygiene Essentials</li><li>Grocery Package</li></ul><h4>How to Support</h4><ul><li>Donate Blankets</li><li>Contribute Warm Clothing</li><li>Sponsor an Elder (KES 3,000)</li><li>Volunteer Your Time</li></ul>', '1768304773_Gemini_Generated_Image_ggcw7rggcw7rggcw.png', '2026-02-22 08:00:00', '5 hours', 'Mathare Community Hall, Nairobi', 0, '', 150, 45, 'Mary Njeru', 'Founder, Mama Africa Pendo', '<p><br></p>', 'upcoming', 1, 0, '2026-01-13 10:40:23', '2026-01-13 11:46:13'),
(5, 27, 'Dream with CODE - Youth Computer Literacy Program', 'dream-with-code---youth-computer-literacy-program', 15, 'Dream with CODE is Mama Africa Pendo ambitious digital literacy initiative, designed to bridge the technology gap for youth in Mathare and equip them with essential skills for the 21st-century workforce. This program introduces young people aged 10-18 to computer fundamentals, internet navigation, office applications, and even basic coding concepts.', '<h4>Program Curriculum</h4><ul><li>Week 1-2: Computer Basics</li><li>Week 3-4: Internet and Digital Safety</li><li>Week 5-7: Microsoft Office Essentials</li><li>Week 8-10: Introduction to Coding with Scratch</li></ul><h4>Target Participants</h4><ul><li>School-going children aged 10-18</li><li>Teen mothers seeking skills</li><li>School leavers</li></ul>', '1768305153_Gemini_Generated_Image_vvy6mgvvy6mgvvy6.png', '2026-03-01 14:00:00', '3 hours', 'MAP Computer Lab, Mathare', 0, '', 30, 18, 'David Omondi', 'IT Volunteer', '<p><br></p>', 'upcoming', 0, 0, '2026-01-13 10:40:23', '2026-01-13 11:52:33'),
(6, 26, 'Uzima Milele - Mental Health Awareness Day', 'uzima-milele---mental-health-awareness-day', 16, 'Uzima Milele (Health Forever) is Mama Africa Pendo comprehensive health and wellness program, with a special focus on mental health. Life in informal settlements comes with unique stressors: poverty, overcrowding, unemployment, gender-based violence, and limited access to healthcare. Our Mental Health Awareness Day creates a safe, judgment-free space.', '<h4>Program Activities</h4><ul><li>Opening Session: Breaking the Stigma</li><li>Youth Peer Support Groups</li><li>Women Wellness Circle</li><li>Men Mental Health Forum</li><li>Free One-on-One Counseling</li><li>Life Skills Workshop</li></ul><h4>Partners</h4><ul><li>AIDS Healthcare Foundation Kenya</li><li>CBN Kenya</li></ul>', '1768305297_Gemini_Generated_Image_iz0m5piz0m5piz0m.png', '2026-03-15 09:00:00', '6 hours', 'MAP Community Center, Mathare', 0, '', 200, 67, 'Mercy Otieno', 'Youth Peer Counselor', '<p><br></p>', 'upcoming', 1, 0, '2026-01-13 10:40:23', '2026-01-13 11:54:57'),
(7, 24, 'Back to School 2026 - Education Drive', 'back-to-school-2026---education-drive', 18, 'Education is the cornerstone of Mama Africa Pendo mission, and our Back to School drive ensures that every child we support begins the academic year fully equipped and ready to learn. For families in Mathare, the cost of school supplies can be an insurmountable barrier to education. Through our annual Education Drive, we remove these barriers.', '<h4>What We Provide</h4><ul><li>School Uniforms - Two complete sets</li><li>School Shoes - Durable and fitted</li><li>School Bag - Quality backpacks</li><li>Stationery Set - Books, pens, pencils</li><li>Textbooks - Grade appropriate</li></ul><h4>Sponsorship Options</h4><ul><li>Full Package (KES 5,000)</li><li>Uniform Only (KES 2,000)</li><li>Stationery Set (KES 1,000)</li><li>Monthly Sponsor (KES 3,000/month)</li></ul>', '1768305250_Gemini_Generated_Image_4npd1l4npd1l4npd.png', '2026-01-06 08:00:00', '4 hours', 'MAP Education Center, Mathare', 0, '', 400, 387, 'Mary Njeru', 'Founder, Mama Africa Pendo', '<p><br></p>', 'completed', 0, 0, '2026-01-13 10:40:23', '2026-01-13 11:54:10');

--
-- Triggers `events`
--
DELIMITER $$
CREATE TRIGGER `auto_event_slug` BEFORE INSERT ON `events` FOR EACH ROW BEGIN
    SET NEW.event_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.event_title), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `event_categories`
--

CREATE TABLE `event_categories` (
  `category_id` int NOT NULL,
  `category_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_categories`
--

INSERT INTO `event_categories` (`category_id`, `category_title`, `category_slug`, `created_at`) VALUES
(24, 'Touch of Love - Education', 'touch-of-love---education', '2026-01-13 10:36:14'),
(25, 'Women Empowerment', 'women-empowerment', '2026-01-13 10:36:14'),
(26, 'Uzima Milele - Health', 'uzima-milele---health', '2026-01-13 10:36:14'),
(27, 'Dream with CODE', 'dream-with-code', '2026-01-13 10:36:14'),
(28, 'Elderly Caravan', 'elderly-caravan', '2026-01-13 10:36:14'),
(29, 'Emergency Response', 'emergency-response', '2026-01-13 10:36:14'),
(30, 'Community Celebrations', 'community-celebrations', '2026-01-13 10:36:14');

--
-- Triggers `event_categories`
--
DELIMITER $$
CREATE TRIGGER `auto_event_category_slug` BEFORE INSERT ON `event_categories` FOR EACH ROW BEGIN
    SET NEW.category_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.category_title), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `event_types`
--

CREATE TABLE `event_types` (
  `type_id` int NOT NULL,
  `type_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `type_slug` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `type_color` varchar(20) COLLATE utf8mb4_general_ci DEFAULT '#eb6424',
  `type_description` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_types`
--

INSERT INTO `event_types` (`type_id`, `type_name`, `type_slug`, `type_color`, `type_description`, `created_at`) VALUES
(13, 'Community Outreach', 'outreach', '#eb6424', 'Community engagement and support activities', '2026-01-13 10:36:14'),
(14, 'Fundraising', 'fundraiser', '#4c5739', 'Fundraising drives and donation campaigns', '2026-01-13 10:36:14'),
(15, 'Workshop & Training', 'workshop', '#c49353', 'Educational workshops and skill training', '2026-01-13 10:36:14'),
(16, 'Health Campaign', 'health', '#3B82F6', 'Health awareness and medical outreach', '2026-01-13 10:36:14'),
(17, 'Celebration', 'celebration', '#8B5CF6', 'Anniversaries, holidays, and special events', '2026-01-13 10:36:14'),
(18, 'Education Drive', 'education', '#10B981', 'Back to school and educational support events', '2026-01-13 10:36:14');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `message_id` int NOT NULL,
  `message_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message_subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message_detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `message_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`message_id`, `message_name`, `message_subject`, `message_email`, `message_detail`, `created_at`, `message_phone`) VALUES
(31, 'Techfinity softwares', 'joshua', 'techfinitysoftwares@gmail.com', 'something new', '2025-09-18 19:10:29', '0748318032'),
(32, 'Techfinity softwares', 'testing', 'techfinitysoftwares@gmail.com', 'test email', '2025-09-24 06:57:34', '0748318032'),
(33, 'Joshua John', 'ddd', 'joshujohn03@gmail.com', 'something new', '2025-09-24 06:57:58', '0757140682'),
(34, 'kinanga', 'about kusoya real estate', 'kinanga@gmail.com', 'i wnat to know', '2025-09-24 12:45:08', '0757140682'),
(35, 'joshua', 'inquery', 'joshujohn03@gmail.com', 'new message', '2026-01-19 11:39:06', '0757140682');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `subscriber_id` int NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `subscription_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_active` tinyint(1) DEFAULT '1',
  `preferences` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `subscription_source` enum('website','booking','contact_form','social_media') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'website',
  `last_email_sent` timestamp NULL DEFAULT NULL,
  `unsubscribe_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter_subscribers`
--

INSERT INTO `newsletter_subscribers` (`subscriber_id`, `email`, `name`, `subscription_date`, `is_active`, `preferences`, `subscription_source`, `last_email_sent`, `unsubscribe_token`) VALUES
(3, 'joshujohn03@gmail.com', NULL, '2026-01-19 12:14:33', 1, NULL, 'website', NULL, '1a619545bb64daba7ad935888f231e1fb636dbb2df5c4edda6ffaa1b2e2f3d12');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int NOT NULL,
  `donation_id` int NOT NULL,
  `payment_reference` varchar(255) NOT NULL,
  `paystack_reference` varchar(255) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT 'card',
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) DEFAULT 'KES',
  `status` enum('pending','success','failed','abandoned') DEFAULT 'pending',
  `paystack_response` text,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `donation_id`, `payment_reference`, `paystack_reference`, `payment_method`, `amount`, `currency`, `status`, `paystack_response`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, 1, 'MAP_1767955006_6960da3e5656b', NULL, 'card', 100000.00, 'KES', 'pending', NULL, '::1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', '2026-01-09 10:36:46', '2026-01-09 10:36:46'),
(2, 2, 'MAP_1767955261_6960db3d8bd35', NULL, 'card', 100.00, 'KES', 'pending', NULL, '::1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', '2026-01-09 10:41:01', '2026-01-09 10:41:01'),
(3, 3, 'MAP_1767963325_6960fabd378db', NULL, 'card', 100.00, 'KES', 'pending', NULL, '::1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', '2026-01-09 12:55:25', '2026-01-09 12:55:25'),
(6, 4, 'MAP_1768296153_69660ed9b8ec3', NULL, 'card', 100.00, 'KES', 'pending', NULL, '::1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', '2026-01-13 09:22:33', '2026-01-13 09:22:33'),
(7, 5, 'MAP_1768567583_696a331f320f1', NULL, 'card', 100.00, 'KES', 'pending', NULL, '::1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', '2026-01-16 12:46:23', '2026-01-16 12:46:23'),
(8, 6, 'MAP_1768581508_696a6984755b7', NULL, 'card', 500.00, 'KES', 'pending', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2026-01-16 16:38:28', '2026-01-16 16:38:28'),
(9, 7, 'MAP_1768890928_696f2230cefb8', NULL, 'card', 100.00, 'KES', 'pending', NULL, '::1', 'Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 CrKey/1.54.250320', '2026-01-20 06:35:28', '2026-01-20 06:35:28');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `post_id` int NOT NULL,
  `post_category_id` int NOT NULL,
  `post_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `post_image_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `post_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `post_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `post_tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `post_author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `post_status` enum('published','draft') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `post_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `post_content_end` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `post_comment_count` int NOT NULL,
  `post_remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `post_views` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`post_id`, `post_category_id`, `post_image`, `post_image_2`, `post_title`, `post_slug`, `post_tags`, `post_author`, `post_status`, `created_at`, `post_content`, `post_content_end`, `post_comment_count`, `post_remarks`, `post_views`) VALUES
(44, 33, '1768326410_1_transformation.jpeg', NULL, 'From Street Child to University Graduate: Kevin\'s Journey of Hope', 'from-street-child-to-university-graduate:-kevin\'s-journey-of-hope', 'Success Story, Education, Transformation', 'Mary Njeru', 'published', '2025-12-15 05:00:00', '<p>When Kevin first arrived at Mama Africa Pendo Rescue Centre in 2015, he was a malnourished 10-year-old who had been living on the streets of Mathare for two years. Today, at 20 years old, Kevin is a second-year student at Kenyatta University studying Social Work.</p>\r\n\r\n<p>\"I still remember the day Mama Mary found me sleeping under a market stall,\" Kevin recalls with emotion. \"She didn\'t just give me food—she gave me a future.\"</p>\r\n\r\n<h4>The Long Road to Recovery</h4>\r\n\r\n<p>Kevin\'s transformation didn\'t happen overnight. It took months of trauma counseling, nutritional rehabilitation, and patient mentorship before he was ready to return to formal education. Our MHPSS (Mental Health and Psychosocial Support) team worked closely with him to address the deep psychological wounds left by years of neglect and abuse.</p>\r\n\r\n<p>\"The counseling sessions were difficult at first,\" Kevin admits. \"I had built walls around myself. But slowly, with the support of the counselors and the other children at the centre, I began to open up and trust again.\"</p>\r\n\r\n<h4>Academic Excellence Against All Odds</h4>\r\n\r\n<p>Despite joining primary school three years behind his peers, Kevin showed remarkable determination. He spent extra hours studying, often staying up late with borrowed textbooks. By the time he sat for his KCPE exams, he scored 387 marks—a score that earned him a scholarship to a national secondary school.</p>\r\n\r\n<p>\"Education is my way of honoring everyone who believed in me,\" Kevin says. \"Every time I feel tired or discouraged, I remember where I came from and what Mama Africa Pendo gave me.\"</p>\r\n\r\n<h4>Giving Back to the Community</h4>\r\n\r\n<p>Now pursuing a degree in Social Work, Kevin regularly returns to the rescue centre to mentor younger children. He leads study groups and shares his story to inspire others who are just beginning their journey of recovery.</p>\r\n\r\n<p>\"I want these children to know that their past doesn\'t define their future,\" Kevin says. \"If a street kid from Mathare can become a university student, anything is possible.\"</p>\r\n\r\n<p><em>Kevin\'s story is one of over 350 children whose lives have been transformed through Mama Africa Pendo\'s programs. Your support makes stories like his possible.</em></p>', '<p>To support more children like Kevin, consider sponsoring a child\'s education or making a donation to our Child Rescue program.</p>', 0, 'Featured success story showcasing long-term impact of our programs', 245),
(45, 34, '1768325554_1_DSC_3021.jpg', NULL, 'Breaking the Silence: Mental Health Awareness in Mathare', 'breaking-the-silence:-mental-health-awareness-in-mathare', 'Mental Health, MHPSS, Awareness, Community', 'Dr. Sarah Kamau', 'published', '2025-12-20 07:30:00', '<p>In informal settlements like Mathare, mental health has long been a taboo subject. Many residents associate psychological struggles with weakness or spiritual possession, leading to widespread stigma and a reluctance to seek help. Our MHPSS program is working to change this narrative.</p>\r\n\r\n<h4>The Hidden Epidemic</h4>\r\n\r\n<p>Studies suggest that up to 30% of residents in urban informal settlements experience symptoms of depression or anxiety. In Mathare, these numbers may be even higher due to factors like extreme poverty, overcrowding, lack of sanitation, and exposure to violence.</p>\r\n\r\n<p>\"Before the awareness campaigns, most people didn\'t even have words to describe what they were feeling,\" explains our lead counselor, Grace Wanjiku. \"They knew something was wrong, but they didn\'t know it had a name or that help was available.\"</p>\r\n\r\n<h4>Community Health Workers Leading Change</h4>\r\n\r\n<p>Our approach centers on training community health workers (CHWs) who live in Mathare to identify and support neighbors struggling with mental health challenges. These CHWs serve as trusted bridges between the community and professional mental health services.</p>\r\n\r\n<p>In 2024 alone, our network of 25 trained CHWs provided initial support to over 800 individuals and referred 234 people for specialized counseling services.</p>\r\n\r\n<h4>Group Therapy in Safe Spaces</h4>\r\n\r\n<p>One of our most successful interventions has been the establishment of Gender-Based Violence support groups. These weekly gatherings provide survivors with a safe space to share their experiences, learn coping strategies, and support one another.</p>\r\n\r\n<p>\"The group gave me my voice back,\" shares one participant who asked to remain anonymous. \"For the first time, I realized I wasn\'t alone, and I wasn\'t crazy. What happened to me wasn\'t my fault.\"</p>\r\n\r\n<h4>Integrating Mental Health into Daily Life</h4>\r\n\r\n<p>Rather than treating mental health as a separate issue, we integrate psychosocial support into all our programs—from education to women\'s empowerment. Teachers at our Education Centre are trained to recognize signs of trauma in children. Women in our table banking groups receive stress management training alongside financial literacy.</p>\r\n\r\n<p>This holistic approach recognizes that mental health is not a luxury but a fundamental component of overall wellbeing and community development.</p>', '<p>If you or someone you know is struggling with mental health challenges, please reach out to our MHPSS team. All services are free and confidential.</p>', 0, 'Important article on mental health awareness', 189),
(46, 35, '1768325472_1_DSC_2770.jpg', NULL, 'A Day in the Life at Mama Africa Pendo Education Centre', 'a-day-in-the-life-at-mama-africa-pendo-education-centre', 'Education, Children, School, Daily Life', 'Mary Njeru', 'published', '2025-12-28 06:00:00', '<p>The morning sun is barely up, but the sound of children\'s voices already fills the air at Mama Africa Pendo Education Centre. By 6:30 AM, our gates open to welcome over 350 children from across Mathare for a day of learning, growth, and nourishment.</p>\r\n\r\n<h4>Morning Assembly: Starting with Purpose</h4>\r\n\r\n<p>Each day begins with morning assembly at 7:00 AM. Children gather in the courtyard, their freshly washed uniforms—many provided by donors—standing out against the backdrop of corrugated iron rooftops. We sing the national anthem, recite our values pledge, and share morning announcements.</p>\r\n\r\n<p>\"I love assembly time,\" says 8-year-old Amina. \"It\'s when I feel like we\'re all one big family.\"</p>\r\n\r\n<h4>Breakfast: No Child Learns Hungry</h4>\r\n\r\n<p>Before classes begin, every child receives a nutritious breakfast. For many of our students, this is their first meal of the day—and sometimes their only guaranteed meal. Our feeding program, serving over 150,000 meals annually, ensures that hunger never stands between a child and their education.</p>\r\n\r\n<p>Today\'s breakfast is uji (porridge) with bread, supplemented with fruits when available. The kitchen team, led by Mama Rose, arrives at 5 AM each day to prepare fresh meals.</p>\r\n\r\n<h4>Classes: Learning Beyond Textbooks</h4>\r\n\r\n<p>Our curriculum follows the national syllabus but goes beyond traditional academics. In addition to Mathematics, English, Kiswahili, and Science, students participate in life skills classes covering topics like hygiene, conflict resolution, and emotional intelligence.</p>\r\n\r\n<p>Each classroom is designed to be a safe space where children can ask questions, make mistakes, and build confidence. Our student-to-teacher ratio of 25:1 allows for personalized attention that many overcrowded public schools cannot provide.</p>\r\n\r\n<h4>Afternoon Activities: Nurturing Talents</h4>\r\n\r\n<p>After lunch (a hearty meal of beans, vegetables, and ugali), the afternoon is devoted to extracurricular activities. Some children head to the music room to practice for the upcoming community concert. Others join the football team on the makeshift pitch. Our newly established art program, taught by volunteer instructors, has become increasingly popular.</p>\r\n\r\n<p>\"Art helps me express what I can\'t say with words,\" explains 12-year-old Brian, who lost both parents to illness. His drawings have been featured in our annual exhibition.</p>\r\n\r\n<h4>Homework Hour and Evening Drop-off</h4>\r\n\r\n<p>Before leaving, students complete their homework in supervised study groups. Teachers and older students help those who are struggling, ensuring no child falls behind. By 5:00 PM, children begin their walk home, often in groups for safety.</p>\r\n\r\n<p>For the 35 children who live at our rescue centre, the evening continues with more study time, recreation, and dinner with their residential family.</p>', '<p>You can sponsor a child\'s education for just $30 per month, covering their tuition, meals, and learning materials.</p>', 0, 'Engaging article about daily life at the education centre', 313),
(47, 36, '1768325358_1_DSC_3165.jpg', NULL, 'New Partnership with AIDS Healthcare Foundation Expands Our Health Services', 'new-partnership-with-aids-healthcare-foundation-expands-our-health-services', 'Partnership, Health, Community', 'Mary Njeru', 'published', '2026-01-05 08:00:00', '<p>We are thrilled to announce a new partnership with the AIDS Healthcare Foundation (AHF) that will significantly expand health services available to the Mathare community through Mama Africa Pendo.</p>\r\n\r\n<h4>About the Partnership</h4>\r\n\r\n<p>This collaboration, formalized in December 2025, enables us to offer free HIV testing and counseling, reproductive health services, and referrals for treatment—all at our community centre. AHF will provide training for our staff, medical supplies, and ongoing technical support.</p>\r\n\r\n<p>\"This partnership aligns perfectly with our holistic approach to community development,\" says our Executive Director, Mary Njeru. \"Health and education are inseparable—you cannot have one without the other.\"</p>\r\n\r\n<h4>Services Now Available</h4>\r\n\r\n<p>Starting this month, community members can access:</p>\r\n<ul>\r\n<li>Free, confidential HIV testing and counseling</li>\r\n<li>Family planning services and education</li>\r\n<li>STI screening and treatment referrals</li>\r\n<li>Maternal health consultations</li>\r\n<li>Adolescent reproductive health education</li>\r\n</ul>\r\n\r\n<h4>Addressing a Critical Need</h4>\r\n\r\n<p>Mathare has one of the highest HIV prevalence rates in Nairobi, yet access to testing and treatment remains limited. Many residents, particularly women and youth, face barriers including stigma, cost, and distance to health facilities.</p>\r\n\r\n<p>By bringing these services directly into the community through a trusted organization, we hope to remove these barriers and encourage more people to know their status and access care.</p>\r\n\r\n<h4>Community Response</h4>\r\n\r\n<p>The response from the community has been overwhelmingly positive. In the first week alone, over 150 people accessed the new health services.</p>\r\n\r\n<p>\"I\'ve been wanting to get tested for years but was always afraid,\" shares one community member. \"Knowing I can do it here, with people I trust, made all the difference.\"</p>', '<p>Health services are available at our community centre Monday through Friday, 9 AM to 4 PM. All services are free and confidential.</p>', 0, 'Partnership announcement with AHF', 156),
(48, 37, '1768325269_1_DSC_2904.jpg', '1768325269_2_DSC_2904.jpg', 'Volunteer Spotlight: Meet James, Our Dedicated Weekend Teacher', 'volunteer-spotlight:-meet-james,-our-dedicated-weekend-teacher', 'Volunteer, Teaching, Impact, Community', 'Grace Wanjiku', 'published', '2026-01-08 11:00:00', '<p>Every Saturday morning, while most of Nairobi enjoys a leisurely weekend, James Ochieng boards a matatu from Westlands to Mathare. For the past three years, this 28-year-old software developer has been volunteering as a weekend teacher at Mama Africa Pendo Education Centre.</p>\r\n\r\n<h4>How It All Started</h4>\r\n\r\n<p>\"I was looking for something meaningful to do with my weekends,\" James recalls. \"I saw a post about Mama Africa Pendo on social media and something just clicked. I knew I had to be part of this.\"</p>\r\n\r\n<p>James began by tutoring small groups of students in Mathematics and Science. Word of his patient teaching style spread quickly, and soon children were specifically requesting to be in \"Mr. James\'s class.\"</p>\r\n\r\n<h4>Beyond the Books</h4>\r\n\r\n<p>What sets James apart is his ability to connect with students beyond academics. He often stays after class to play football with the boys or simply listen to children who need someone to talk to.</p>\r\n\r\n<p>\"Many of these kids have been through things I can\'t even imagine,\" James says. \"Sometimes they don\'t need a teacher—they need a friend, a role model, someone who shows up consistently.\"</p>\r\n\r\n<h4>Impact That Goes Both Ways</h4>\r\n\r\n<p>James is quick to point out that volunteering has transformed his own life as much as it has impacted the children.</p>\r\n\r\n<p>\"My work in tech can feel disconnected from the real world sometimes,\" he admits. \"Coming to Mathare every week grounds me. It reminds me why I work hard and what really matters in life.\"</p>\r\n\r\n<p>He has even introduced basic computer skills to older students, using donated laptops to teach typing and internet research.</p>\r\n\r\n<h4>Encouraging Others to Join</h4>\r\n\r\n<p>James actively recruits colleagues and friends to volunteer. So far, he has brought in seven new regular volunteers from his professional network.</p>\r\n\r\n<p>\"You don\'t need special skills to make a difference,\" James insists. \"Just show up. Be present. Be consistent. That\'s what these kids need most.\"</p>', '<p>Interested in volunteering? We welcome individuals with skills in teaching, counseling, arts, sports, and more. Contact us to learn about our volunteer programs.</p>', 0, 'Volunteer spotlight featuring dedicated teacher', 101),
(49, 38, '1768325379_1_DSC_3083.jpg', NULL, '2025 Annual Impact Report: A Year of Growth and Resilience', '2025-annual-impact-report:-a-year-of-growth-and-resilience', 'Annual Report, Impact, Transparency', 'Mary Njeru', 'published', '2026-01-10 05:00:00', '<p>As we step into 2026, I am filled with profound gratitude as I reflect on everything we accomplished together in 2025. Despite economic challenges and global uncertainties, our community showed remarkable resilience, and our programs reached more people than ever before.</p>\r\n\r\n<h4>By the Numbers: 2025 Impact</h4>\r\n\r\n<p>Here are the highlights of what we achieved together:</p>\r\n<ul>\r\n<li><strong>Education:</strong> 356 children enrolled in our Education Centre, with a 94% retention rate</li>\r\n<li><strong>Feeding Program:</strong> 152,400 nutritious meals served throughout the year</li>\r\n<li><strong>Women Empowerment:</strong> 312 women participating in table banking groups, with KES 2.4 million in collective savings</li>\r\n<li><strong>Mental Health:</strong> 847 individuals received MHPSS services, including 234 specialized counseling referrals</li>\r\n<li><strong>Child Rescue:</strong> 18 new children brought into our residential care, 7 successfully reintegrated with families</li>\r\n<li><strong>Community Outreach:</strong> 2,440 individuals served across all programs</li>\r\n</ul>\r\n\r\n<h4>Financial Transparency</h4>\r\n\r\n<p>We remain committed to transparency and accountability. In 2025:</p>\r\n<ul>\r\n<li>87% of all funds went directly to program implementation</li>\r\n<li>8% supported administrative operations</li>\r\n<li>5% went to fundraising and development</li>\r\n</ul>\r\n\r\n<p>Our full audited financial report is available upon request for donors and partners.</p>\r\n\r\n<h4>Challenges We Faced</h4>\r\n\r\n<p>2025 was not without difficulties. Rising food costs strained our feeding program budget. We also faced staff transitions that required significant onboarding and training investment. Despite these challenges, we maintained program quality through careful budget management and the dedication of our team.</p>\r\n\r\n<h4>Looking Ahead to 2026</h4>\r\n\r\n<p>In the coming year, we plan to:</p>\r\n<ul>\r\n<li>Expand our Education Centre capacity to serve 400 children</li>\r\n<li>Launch a vocational training program for youth aged 18-24</li>\r\n<li>Strengthen our mental health services with additional trained counselors</li>\r\n<li>Establish a small business incubator for women in our empowerment program</li>\r\n</ul>\r\n\r\n<h4>A Message of Thanks</h4>\r\n\r\n<p>None of this would be possible without you—our donors, volunteers, partners, and well-wishers. You are the foundation upon which we build hope for the Mathare community.</p>\r\n\r\n<p>As I often say, \"Pendo\" means love in Swahili. And it is love—your love—that powers everything we do.</p>\r\n\r\n<p>With deepest gratitude,<br><strong>Mary Njeru</strong><br>Founder &amp; Executive Director<br>Mama Africa Pendo</p>', '<p>Download our complete 2025 Annual Report or schedule a call with our team to learn more about our impact and future plans.</p>', 0, '2025 Annual Report and Impact Summary', 433);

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
-- Table structure for table `post_categories`
--

CREATE TABLE `post_categories` (
  `category_id` int NOT NULL,
  `category_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category_slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `category_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `category_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `category_author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post_categories`
--

INSERT INTO `post_categories` (`category_id`, `category_name`, `category_slug`, `category_description`, `category_image`, `category_author`, `created_at`) VALUES
(1, 'Success Stories', 'success-stories', 'Inspiring stories of transformation from our beneficiaries and community members', NULL, 'joshujohn03@gmail.com', '2026-01-13 17:10:51'),
(2, 'Mental Health', 'mental-health', 'Articles about mental health awareness, MHPSS programs, and psychosocial support', NULL, 'joshujohn03@gmail.com', '2026-01-13 17:10:51'),
(3, 'Child Welfare', 'child-welfare', 'Stories and updates about our child rescue, education, and protection programs', NULL, 'joshujohn03@gmail.com', '2026-01-13 17:10:51'),
(4, 'Community News', 'community-news', 'Updates from Mathare community, local partnerships, and grassroots initiatives', NULL, 'joshujohn03@gmail.com', '2026-01-13 17:10:51'),
(5, 'Volunteer Spotlight', 'volunteer-spotlight', 'Featuring our dedicated volunteers and their impact in the community', NULL, 'joshujohn03@gmail.com', '2026-01-13 17:10:51'),
(6, 'Organization Updates', 'organization-updates', 'Official announcements, annual reports, and organizational milestones', NULL, 'joshujohn03@gmail.com', '2026-01-13 17:10:51');

--
-- Triggers `post_categories`
--
DELIMITER $$
CREATE TRIGGER `auto_post_category_slug` BEFORE INSERT ON `post_categories` FOR EACH ROW BEGIN
    SET NEW.category_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.category_name), ' ', '-'), '&', 'and'), '?', ''));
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
(44, 21, '2026-01-13 17:46:50'),
(44, 22, '2026-01-13 17:46:50'),
(44, 23, '2026-01-13 17:46:50'),
(45, 24, '2026-01-13 17:32:34'),
(45, 25, '2026-01-13 17:32:34'),
(45, 26, '2026-01-13 17:32:34'),
(45, 27, '2026-01-13 17:32:34'),
(46, 22, '2026-01-13 17:31:12'),
(46, 28, '2026-01-13 17:31:12'),
(46, 29, '2026-01-13 17:31:12'),
(46, 30, '2026-01-13 17:31:12'),
(47, 27, '2026-01-13 17:29:18'),
(47, 31, '2026-01-13 17:29:18'),
(47, 32, '2026-01-13 17:29:18'),
(48, 27, '2026-01-13 17:27:49'),
(48, 33, '2026-01-13 17:27:49'),
(48, 34, '2026-01-13 17:27:49'),
(48, 35, '2026-01-13 17:27:49'),
(49, 35, '2026-01-13 17:29:39'),
(49, 36, '2026-01-13 17:29:39'),
(49, 37, '2026-01-13 17:29:39');

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `tag_id` int NOT NULL,
  `tag_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tag_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`tag_id`, `tag_name`, `tag_slug`, `created_at`) VALUES
(21, 'Success Story', 'success-story', '2026-01-13 17:10:51'),
(22, 'Education', 'education', '2026-01-13 17:10:51'),
(23, 'Transformation', 'transformation', '2026-01-13 17:10:51'),
(24, 'Mental Health', 'mental-health', '2026-01-13 17:10:51'),
(25, 'MHPSS', 'mhpss', '2026-01-13 17:10:51'),
(26, 'Awareness', 'awareness', '2026-01-13 17:10:51'),
(27, 'Community', 'community', '2026-01-13 17:10:51'),
(28, 'Children', 'children', '2026-01-13 17:10:51'),
(29, 'School', 'school', '2026-01-13 17:10:51'),
(30, 'Daily Life', 'daily-life', '2026-01-13 17:10:51'),
(31, 'Partnership', 'partnership', '2026-01-13 17:10:51'),
(32, 'Health', 'health', '2026-01-13 17:10:51'),
(33, 'Volunteer', 'volunteer', '2026-01-13 17:10:51'),
(34, 'Teaching', 'teaching', '2026-01-13 17:10:51'),
(35, 'Impact', 'impact', '2026-01-13 17:10:51'),
(36, 'Annual Report', 'annual-report', '2026-01-13 17:10:51'),
(37, 'Transparency', 'transparency', '2026-01-13 17:10:51'),
(38, 'Women Empowerment', 'women-empowerment', '2026-01-13 17:10:51'),
(39, 'Child Rescue', 'child-rescue', '2026-01-13 17:10:51'),
(40, 'Counseling', 'counseling', '2026-01-13 17:10:51');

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
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_firstname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `reset_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_profile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `user_firstname`, `user_lastname`, `user_email`, `user_password`, `user_token`, `reset_token`, `created_at`, `user_phone`, `user_profile`) VALUES
(15, 'joshujohn', '', '', 'joshujohn03@gmail.com', '$2y$10$FXRRpRvs4SEq3e0SU6HW/u3Qfbtf6H7rVU.avOcQ2Vq8gV7KatxxW', '', 'af2bc7e1223a0179da4f883eb17ba7f99fd482fe0c4e0b776d95950fdc7efe2f712430c9f5fca1f725f2824e83f880cd38ce', '2024-02-16 21:06:54', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `volunteers`
--

CREATE TABLE `volunteers` (
  `volunteer_id` int NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `occupation` varchar(150) DEFAULT NULL,
  `message` text,
  `status` enum('pending','approved','rejected','contacted') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `volunteers`
--

INSERT INTO `volunteers` (`volunteer_id`, `first_name`, `last_name`, `email`, `phone`, `occupation`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 'joshua', 'ngumbau', 'joshujohn03@gmail.com', '0757140682', 'engineer', 'im a graduate can i comeand practicse', 'contacted', '2026-01-19 07:12:47', '2026-01-19 12:56:33'),
(2, 'joshua', 'john', 'ngumbaujohn05@gmail.com', '0757140682', 'teacher', 'teacher', 'approved', '2026-01-19 07:21:56', '2026-01-19 12:53:21');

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
-- Indexes for table `case_studies`
--
ALTER TABLE `case_studies`
  ADD PRIMARY KEY (`case_study_id`);

--
-- Indexes for table `case_study_categories`
--
ALTER TABLE `case_study_categories`
  ADD PRIMARY KEY (`category_id`);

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
-- Indexes for table `donations`
--
ALTER TABLE `donations`
  ADD PRIMARY KEY (`donation_id`),
  ADD KEY `idx_email` (`donor_email`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `idx_event_category` (`event_category_id`),
  ADD KEY `idx_event_date` (`event_date`),
  ADD KEY `idx_event_status` (`event_status`),
  ADD KEY `fk_event_type` (`event_type_id`);

--
-- Indexes for table `event_categories`
--
ALTER TABLE `event_categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `event_types`
--
ALTER TABLE `event_types`
  ADD PRIMARY KEY (`type_id`),
  ADD UNIQUE KEY `type_slug` (`type_slug`);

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
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `payment_reference` (`payment_reference`),
  ADD UNIQUE KEY `paystack_reference` (`paystack_reference`),
  ADD KEY `idx_donation` (`donation_id`),
  ADD KEY `idx_reference` (`payment_reference`),
  ADD KEY `idx_paystack` (`paystack_reference`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`post_id`);

--
-- Indexes for table `post_categories`
--
ALTER TABLE `post_categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `post_tags`
--
ALTER TABLE `post_tags`
  ADD PRIMARY KEY (`post_id`,`tag_id`),
  ADD KEY `tag_id` (`tag_id`);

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
-- Indexes for table `volunteers`
--
ALTER TABLE `volunteers`
  ADD PRIMARY KEY (`volunteer_id`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_status` (`status`);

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
  MODIFY `Admin_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `case_studies`
--
ALTER TABLE `case_studies`
  MODIFY `case_study_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `case_study_categories`
--
ALTER TABLE `case_study_categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `donations`
--
ALTER TABLE `donations`
  MODIFY `donation_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `event_categories`
--
ALTER TABLE `event_categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `event_types`
--
ALTER TABLE `event_types`
  MODIFY `type_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `message_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `subscriber_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `post_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `post_categories`
--
ALTER TABLE `post_categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `tag_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `volunteers`
--
ALTER TABLE `volunteers`
  MODIFY `volunteer_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `fk_event_type` FOREIGN KEY (`event_type_id`) REFERENCES `event_types` (`type_id`) ON DELETE SET NULL;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`donation_id`) REFERENCES `donations` (`donation_id`) ON DELETE CASCADE;

--
-- Constraints for table `post_tags`
--
ALTER TABLE `post_tags`
  ADD CONSTRAINT `post_tags_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`post_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`tag_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
