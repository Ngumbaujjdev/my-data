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
-- Database: `kusoya`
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
(26, '', '$2y$10$vkFhXtAImttrhpO28fLM2.G9B81wzHvcwtPb0.MdzE0GcGcK3Vuca', 'joshujohn03@gmail.com', '2024-03-11 21:43:29', 'male', 'Joshua', 'Ngumbau', '19cc233bec1ae9e166d8dc293c968779b4b4944cbcc56989b5e75cf276a4f39a380c5fc27f09c8e5c8f8a18a08b86ee6e96d', 'Nairobi', '0759707049', 'My bio', '', ''),
(27, '', '$2y$10$2BFND7W2USup4fQfgMjNDumeoz3XujmkeAHf0wKfVwtDxI7JuaraK', 'techfinitysoftwares@gmail.com', '2024-02-19 12:46:15', 'male', 'Techfinity', 'Softwares', '', '', '', '', '', ''),
(30, '', '$2y$10$s45fqnvASL3IQ5kriXEJnOnRRGuYkUw/5J1E9.CeoDWtl4vOXeeNC', 'lumbasigwaro@gmail.com', '2024-03-14 22:33:50', 'male', 'Lumbasi ', 'Gwaro', '', '', '', '', '', ''),
(31, '', '$2y$10$rSHutlZk50QcjEwS4qvGp.B7q7rOB3XE2ely6H8TlJ/vvPOi/1Vt6', 'tonyodolo@gmail.com', '2024-03-14 22:36:21', 'male', 'Tony ', 'Odolo', '', '', '', '', '', ''),
(32, '', '$2y$10$/ucO6AZRHZ5pHKjmGwRQge2zUR3eOyPIw2a4WgjLIrUHVO.kgQCvK', 'ezrakathurima@gmail.com', '2024-03-14 22:38:57', 'male', 'Ezra ', 'Kathurima', '', '', '', '', '', ''),
(33, '', '$2y$10$LzLyisg2Ssd.5EOm4s.vPuEsuuZ.hr1ZnhZOwGcp.kRVV2jWhDwt6', 'loungetuvere@gmail.com', '2024-03-14 22:45:08', 'male', 'Lounge', 'Tuvere', '', '', '', '', '', '');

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
  `category_title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category_slug` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category_author` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_title`, `category_slug`, `category_author`, `created_at`) VALUES
(28, 'Data Management', 'data-management', 'joshujohn03@gmail.com', '2024-02-16 14:15:53'),
(29, 'Technology Integration', 'technology-integration', 'joshujohn03@gmail.com', '2024-02-16 14:16:19'),
(30, 'Facilities Management Strategies', 'facilities-management-strategies', 'joshujohn03@gmail.com', '2024-02-16 14:16:43'),
(31, 'Energy and Sustainability Solutions', 'energy-and-sustainability-solutions', 'joshujohn03@gmail.com', '2024-02-16 14:18:27'),
(32, 'Project Management Excellence', 'project-management-excellence', 'joshujohn03@gmail.com', '2024-02-16 14:18:49');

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

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`comment_id`, `comment_post_id`, `comment_author`, `comment_content`, `comment_status`, `created_at`, `comment_email`) VALUES
(18, 42, '', 'var userposition=location.href.indexOf(\"user=\");\r\nvar user=location.href.substring(userposition+5);\r\ndocument.write(\"<h1>Hello, \" + user +\"</h1>\");', 'pending', '2024-06-16 17:35:46', '');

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
-- Table structure for table `demo_requests`
--

CREATE TABLE `demo_requests` (
  `id` int NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `company_email` varchar(255) NOT NULL,
  `role` enum('Facility Manager','Operations Director','C-Level Executive','IT Manager','Other') NOT NULL,
  `comment` text,
  `privacy_consent` tinyint(1) NOT NULL DEFAULT '0',
  `request_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('new','contacted','demo_scheduled','demo_completed','converted','declined') DEFAULT 'new',
  `assigned_to` varchar(100) DEFAULT NULL,
  `demo_scheduled_date` datetime DEFAULT NULL,
  `follow_up_date` datetime DEFAULT NULL,
  `lead_source` varchar(50) DEFAULT 'website_form',
  `company_name` varchar(200) DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `industry` varchar(100) DEFAULT NULL,
  `facility_count` int DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `demo_requests`
--

INSERT INTO `demo_requests` (`id`, `first_name`, `last_name`, `company_email`, `role`, `comment`, `privacy_consent`, `request_date`, `status`, `assigned_to`, `demo_scheduled_date`, `follow_up_date`, `lead_source`, `company_name`, `phone_number`, `industry`, `facility_count`, `notes`, `created_at`, `updated_at`) VALUES
(1, 'Joshua', 'John', 'joshujohn03@gmail.com', 'C-Level Executive', 'we want to see the system', 1, '2025-09-23 14:32:11', 'new', NULL, NULL, NULL, 'website_form', NULL, NULL, NULL, NULL, NULL, '2025-09-23 14:32:11', '2025-09-23 14:32:11'),
(2, 'Joshua', 'John', 'lounge@gmail.com', 'Facility Manager', 'i want to view it', 1, '2025-09-24 07:05:48', 'new', NULL, NULL, NULL, 'website_form', NULL, NULL, NULL, NULL, NULL, '2025-09-24 07:05:48', '2025-09-24 07:05:48'),
(3, 'kinanga', 'engineer', 'kinanga@kusoya.com', 'Facility Manager', 'i want to see the system', 1, '2025-09-24 12:52:39', 'new', NULL, NULL, NULL, 'website_form', NULL, NULL, NULL, NULL, NULL, '2025-09-24 12:52:39', '2025-09-24 12:52:39');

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
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int NOT NULL,
  `event_category_id` int NOT NULL,
  `event_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `event_slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `event_type` enum('webinar','workshop','conference','seminar','training') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'webinar',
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

INSERT INTO `events` (`event_id`, `event_category_id`, `event_title`, `event_slug`, `event_type`, `event_description`, `event_content`, `event_image`, `event_date`, `event_duration`, `event_location`, `is_online`, `registration_link`, `max_attendees`, `current_attendees`, `event_speaker`, `speaker_title`, `speaker_bio`, `event_status`, `is_featured`, `event_views`, `created_at`, `updated_at`) VALUES
(4, 1, 'kusoya event', 'kusoya-event', 'webinar', '<p data-start=\"336\" data-end=\"728\">Join industry leaders, innovators, and professionals at the <strong data-start=\"415\" data-end=\"450\">Facility Management Summit 2025</strong>, a premier event dedicated to exploring the evolving landscape of facilities management. This year\'s theme, <em data-start=\"559\" data-end=\"594\">“Smart Solutions for the Future,”</em> focuses on leveraging technology, sustainability, and strategic planning to optimize building performance and operational efficiency.</p><p data-start=\"730\" data-end=\"803\">Over the course of the event, attendees will gain valuable insights into:</p><ul data-start=\"805\" data-end=\"1080\">\r\n<li data-start=\"805\" data-end=\"854\">\r\n<p data-start=\"807\" data-end=\"854\">Integrated Facility Management Systems (IFMS)</p>\r\n</li>\r\n<li data-start=\"855\" data-end=\"911\">\r\n<p data-start=\"857\" data-end=\"911\">Energy efficiency and sustainable building practices</p>\r\n</li>\r\n<li data-start=\"912\" data-end=\"951\">\r\n<p data-start=\"914\" data-end=\"951\">IoT and smart building technologies</p>\r\n</li>\r\n<li data-start=\"952\" data-end=\"989\">\r\n<p data-start=\"954\" data-end=\"989\">Preventive maintenance strategies</p>\r\n</li>\r\n<li data-start=\"990\" data-end=\"1033\">\r\n<p data-start=\"992\" data-end=\"1033\">Safety, compliance, and risk management</p>\r\n</li>\r\n<li data-start=\"1034\" data-end=\"1080\">\r\n<p data-start=\"1036\" data-end=\"1080\">Vendor and asset management best practices</p>\r\n</li>\r\n</ul><p data-start=\"1082\" data-end=\"1270\">The summit includes keynote presentations, panel discussions, live demonstrations, and networking opportunities designed to foster collaboration and professional growth in the FM industry.</p><p style=\"margin-right: 0px; margin-bottom: 20px; margin-left: 0px; padding: 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-variant-emoji: inherit; font-stretch: inherit; font-size: 1.8em; line-height: 1.5; font-family: \" source=\"\" sans=\"\" pro\",=\"\" sans-serif;=\"\" font-optical-sizing:=\"\" inherit;=\"\" font-size-adjust:=\"\" font-kerning:=\"\" font-feature-settings:=\"\" font-variation-settings:=\"\" vertical-align:=\"\" baseline;=\"\" letter-spacing:=\"\" -0.003em;=\"\" color:=\"\" rgba(0,=\"\" 0,=\"\" 0.8);=\"\" text-align:=\"\" justify;\"=\"\">\r\n\r\n\r\n\r\n</p><p data-start=\"1272\" data-end=\"1443\">Whether you\'re a facility manager, operations lead, property owner, or service provider, this event offers tools and inspiration to stay ahead in a rapidly changing field.</p>', '<p data-start=\"336\" data-end=\"728\">Join industry leaders, innovators, and professionals at the <strong data-start=\"415\" data-end=\"450\">Facility Management Summit 2025</strong>, a premier event dedicated to exploring the evolving landscape of facilities management. This year\'s theme, <em data-start=\"559\" data-end=\"594\">“Smart Solutions for the Future,”</em> focuses on leveraging technology, sustainability, and strategic planning to optimize building performance and operational efficiency.</p><p data-start=\"730\" data-end=\"803\">Over the course of the event, attendees will gain valuable insights into:</p><ul data-start=\"805\" data-end=\"1080\">\r\n<li data-start=\"805\" data-end=\"854\">\r\n<p data-start=\"807\" data-end=\"854\">Integrated Facility Management Systems (IFMS)</p>\r\n</li>\r\n<li data-start=\"855\" data-end=\"911\">\r\n<p data-start=\"857\" data-end=\"911\">Energy efficiency and sustainable building practices</p>\r\n</li>\r\n<li data-start=\"912\" data-end=\"951\">\r\n<p data-start=\"914\" data-end=\"951\">IoT and smart building technologies</p>\r\n</li>\r\n<li data-start=\"952\" data-end=\"989\">\r\n<p data-start=\"954\" data-end=\"989\">Preventive maintenance strategies</p>\r\n</li>\r\n<li data-start=\"990\" data-end=\"1033\">\r\n<p data-start=\"992\" data-end=\"1033\">Safety, compliance, and risk management</p>\r\n</li>\r\n<li data-start=\"1034\" data-end=\"1080\">\r\n<p data-start=\"1036\" data-end=\"1080\">Vendor and asset management best practices</p>\r\n</li>\r\n</ul><p data-start=\"1082\" data-end=\"1270\">The summit includes keynote presentations, panel discussions, live demonstrations, and networking opportunities designed to foster collaboration and professional growth in the FM industry.</p><p style=\"margin-right: 0px; margin-bottom: 20px; margin-left: 0px; padding: 0px; border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-variant-emoji: inherit; font-stretch: inherit; font-size: 1.8em; line-height: 1.5; font-family: \" source=\"\" sans=\"\" pro\",=\"\" sans-serif;=\"\" font-optical-sizing:=\"\" inherit;=\"\" font-size-adjust:=\"\" font-kerning:=\"\" font-feature-settings:=\"\" font-variation-settings:=\"\" vertical-align:=\"\" baseline;=\"\" letter-spacing:=\"\" -0.003em;=\"\" color:=\"\" rgba(0,=\"\" 0,=\"\" 0.8);=\"\" text-align:=\"\" justify;\"=\"\">\r\n\r\n\r\n\r\n</p><p data-start=\"1272\" data-end=\"1443\">Whether you\'re a facility manager, operations lead, property owner, or service provider, this event offers tools and inspiration to stay ahead in a rapidly changing field.</p>', '1758567269_tenwek-1.jpg', '2025-09-26 21:00:00', '2h 55m', 'nairobi', 0, 'http://localhost:8080/kusoya/dashboard/event-controller/add-data', 50, 0, 'kinanga', 'ceo-kusoya', '<p data-start=\"336\" data-end=\"728\">Join industry leaders, innovators, and professionals at the <strong data-start=\"415\" data-end=\"450\">Facility Management Summit 2025</strong>, a premier event dedicated to exploring the evolving landscape of facilities management. This year\'s theme, <em data-start=\"559\" data-end=\"594\">“Smart Solutions for the Future,”</em> focuses on leveraging technology, sustainability, and strategic planning to optimize building performance and operational efficiency.</p><p data-start=\"730\" data-end=\"803\"><br></p>', 'cancelled', 1, 11, '2025-09-22 18:54:29', '2025-09-30 06:14:44'),
(5, 2, 'KPDA kusoya Meeting', 'kpda-kusoya-meeting', 'conference', '<p><span style=\"color: rgba(0, 0, 0, 0.8); font-family: &quot;Source Sans Pro&quot;, sans-serif; font-size: 16.2px; letter-spacing: -0.0486px; text-align: justify;\">Lorem ipsum dolor sit amet consectetur adipiscing, elit consequat etiam facilisis gravida fermentum purus, natoque dapibus eleifend ultricies eget risus, proin nascetur diam urna lobortis. Conubia a pharetra platea pulvinar dis viverra habitasse, fermentum tempus egestas elementum orci lacus posuere potenti, blandit risus lectus netus at sagittis. Cursus velit proin aliquam quis integer faucibus porta interdum mus ornare suspendisse, dapibus hendrerit&nbsp;</span></p>', '<p><span style=\"color: rgba(0, 0, 0, 0.8); font-family: &quot;Source Sans Pro&quot;, sans-serif; font-size: 16.2px; letter-spacing: -0.0486px; text-align: justify;\">Lorem ipsum dolor sit amet consectetur adipiscing, elit consequat etiam facilisis gravida fermentum purus, natoque dapibus eleifend ultricies eget risus, proin nascetur diam urna lobortis. Conubia a pharetra platea pulvinar dis viverra habitasse, fermentum tempus egestas elementum orci lacus posuere potenti, blandit risus lectus netus at sagittis. Cursus velit proin aliquam quis integer faucibus porta interdum mus ornare suspendisse, dapibus hendrerit&nbsp;</span></p>', '1758884845_iot.jpg', '2025-10-02 14:05:00', '4h 30m', 'GTC ,Nairobi', 0, 'http://localhost:8080/kusoya/dashboard/event-controller/add-data', 100, 0, 'Precious Alego', 'Kusoya Executive Assistant', '<p><span style=\"color: rgba(0, 0, 0, 0.8); font-family: &quot;Source Sans Pro&quot;, sans-serif; font-size: 16.2px; letter-spacing: -0.0486px; text-align: justify;\">Lorem ipsum dolor sit amet consectetur adipiscing, elit consequat etiam facilisis gravida fermentum purus, natoque dapibus eleifend ultricies eget risus, proin nascetur diam urna lobortis. Conubia a pharetra platea pulvinar dis viverra habitasse, fermentum tempus egestas elementum orci lacus posuere potenti, blandit risus lectus netus at sagittis. Cursus velit proin aliquam quis integer faucibus porta interdum mus ornare suspendisse, dapibus hendrerit&nbsp;</span></p>', 'cancelled', 1, 2, '2025-09-26 11:07:25', '2025-09-30 06:14:35');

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
(1, 'Facility Management', 'facility-management', '2025-09-22 18:16:55'),
(2, 'Technology & Innovation', 'technology-and-innovation', '2025-09-22 18:16:55'),
(3, 'Sustainability & ESG', 'sustainability-and-esg', '2025-09-22 18:16:55'),
(4, 'Healthcare Facilities', 'healthcare-facilities', '2025-09-22 18:16:55'),
(5, 'Educational Institutions', 'educational-institutions', '2025-09-22 18:16:55'),
(6, 'Industry Insights', 'industry-insights', '2025-09-22 18:16:55'),
(7, 'Training & Certification', 'training-and-certification', '2025-09-22 18:16:55');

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
(31, 'Techfinity softwares', 'joshua', 'techfinitysoftwares@gmail.com', 'something new', '2025-09-18 19:10:29', '0748318032'),
(32, 'Techfinity softwares', 'testing', 'techfinitysoftwares@gmail.com', 'test email', '2025-09-24 06:57:34', '0748318032'),
(33, 'Joshua John', 'ddd', 'joshujohn03@gmail.com', 'something new', '2025-09-24 06:57:58', '0757140682'),
(34, 'kinanga', 'about kusoya real estate', 'kinanga@gmail.com', 'i wnat to know', '2025-09-24 12:45:08', '0757140682');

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
(37, 31, '1710188163_1708095708_energy-solution1.jpg', NULL, ' Sustainability and Technology: Towards a Greener Tomorrow', 'sustainability-and-technology:-towards-a-greener-tomorrow', 'Sustainability Solutions', 'lumbasigwaro@gmail.com', 'published', '2024-03-11 20:16:03', '<p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">In the fast-paced world of facilities management, sustainability is not merely a goal; it\'s a dynamic journey toward a greener and more conscientious built environment. At Kusoya Limited, we are at the forefront of this transformative expedition, steering the industry toward sustainable practices that harmonize with the needs of today and safeguard the world for generations to come.</span></font></p><p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">In our pursuit of sustainability, technology serves as a powerful ally. Kusoya has seamlessly integrated cutting-edge data and technology solutions into our sustainability initiatives, revolutionizing how we conceive, construct, and manage facilities.</span></font></p><p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Central to our sustainable mission is the incorporation of Smart Building Management Systems (BMS). These systems enable real-time monitoring, analysis, and optimization of energy usage. By leveraging data-driven insights, we ensure that facilities operate at peak efficiency, minimizing energy wastage and environmental impact.</span></font></p><p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">The Internet of Things (IoT) is a cornerstone in our sustainability efforts. Through the deployment of IoT devices, we capture real-time environmental metrics – from air quality to water usage. This data empowers us to make informed decisions, proactively identify areas for improvement, and continuously refine our sustainability strategies.</span></font></p><p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Kusoya employs advanced analytics to predict and mitigate potential inefficiencies in the built environment. By analyzing historical data and trends, we identify opportunities for resource optimization, waste reduction, and enhanced sustainability, ensuring our practices are always at the forefront of environmental responsibility.</span></font></p><p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">Our commitment to sustainability extends to the materials we use in construction and maintenance. Technology aids us in the selection process by assessing the life cycle and environmental impact of materials. This ensures that our projects not only meet high sustainability standards but also contribute to a circular economy.</span></font></p><p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">In an era where remote capabilities are increasingly valuable, our digital platforms enable clients to monitor the environmental performance of their facilities from anywhere. This transparency not only fosters accountability but also enhances collaboration for sustained sustainability.</span></font></p><p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: &quot;Times New Roman&quot;; background-color: var(--custom-white); color: var(--bs-body-color); font-weight: var(--default-font-weight);\">Kusoya goes beyond technology integration by empowering our workforce with comprehensive training programs. Our initiatives educate staff on the effective utilization of green technologies, ensuring that sustainability is ingrained in every aspect of facility management.</span></p><p class=\"MsoNormal\"><font face=\"Times New Roman\"><span style=\"font-size: 16px;\">As we journey towards a greener tomorrow, Kusoya Limited stands as a beacon of innovation, where technology and sustainability converge to shape the future of facilities management. Our commitment to integrating data-driven solutions ensures that every decision we make today resonates with the eco-conscious demands of tomorrow.</span></font></p><p class=\"MsoNormal\"><span style=\"font-size: 16px; font-family: &quot;Times New Roman&quot;; background-color: var(--custom-white); color: var(--bs-body-color); font-weight: var(--default-font-weight);\">Join us in this technological and sustainable odyssey, where each advancement takes us one step closer to a greener, more resilient built environment.</span><br></p>', NULL, 0, '\"In facilities management, sustainability isn\'t a destination; it\'s our ongoing journey. At Kusoya Limited, we lead this expedition toward a greener future\"', 0),
(40, 30, '1710189866_1708092595_privacy.jpg', NULL, 'Strategies for Success Facilities Management', 'strategies-for-success-facilities-management', 'FacilitiesManagement ,Efficiency ,Operations', 'joshujohn03@gmail.com', 'published', '2024-03-11 20:44:26', '<p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Facilities management is a multifaceted discipline that involves overseeing various aspects of a building\'s operations to ensure optimal functionality, safety, and cost-effectiveness. Effective facilities management strategies are essential for organizations to maintain high standards of operation while optimizing resources and enhancing the overall user experience.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">In the realm of facilities management, success hinges on the ability to implement efficient strategies across key areas such as service design, construction, asset management, maintenance, and replacement. By adopting a proactive approach, organizations can identify potential inefficiencies and address them before they escalate into larger problems.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">A crucial aspect of efficient facilities management is the meticulous identification of specific requirements unique to each facility. This involves conducting thorough assessments to gain insights into the challenges, goals, and operational intricacies of the organization. By understanding these factors, facility managers can tailor their strategies to meet the specific needs of their facilities.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Furthermore, effective facilities management requires a deep dive into the core of an organization\'s processes and systems. Through detailed analysis, facility managers can identify areas for improvement, streamline workflows, and enhance operational efficiency. By optimizing internal processes, organizations can maximize productivity and minimize wasteful practices.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Strategic planning plays a pivotal role in successful facilities management. Developing comprehensive plans for change management ensures that improvements are implemented efficiently, with minimal disruptions to daily operations. By outlining clear steps and objectives, organizations can navigate transitions smoothly and achieve their desired outcomes effectively.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Ultimately, efficient facilities management is about delivering real value to stakeholders while maintaining a high standard of service. By implementing proactive strategies, leveraging technology, and prioritizing sustainability, organizations can optimize their facilities to meet the evolving needs of their users and stakeholders.</p>', NULL, 0, 'Efficient facilities management is the cornerstone of success. With proactive strategies and technology, organizations can optimize operations and deliver real value.', 0),
(41, 32, '1710190428_1708098722_project-management.jpg', NULL, 'Mastering Project Management: Strategies for Success', 'mastering-project-management:-strategies-for-success', 'Project Management ,Strategies ,Efficiency', 'tonyodolo@gmail.com', 'published', '2024-03-11 20:53:48', '<p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">In today\'s dynamic business landscape, effective project management is essential for success. Whether it\'s overseeing a construction project, implementing a new system, or organizing an event, mastering project management principles can make the difference between success and failure.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">At the heart of project management excellence lies a tailored approach that meets the diverse requirements of various industries. From initiation to completion, projects require seamless coordination, adherence to budgetary constraints, and meticulous planning. Integrating data and technology solutions adds precision and success throughout project phases, ensuring optimal outcomes.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Transformative fit-out and renovation management, for instance, involves handling every aspect from planning to completion. Compliance with regulations and delivery of exceptional results are vital, supported by data-driven insights and technology solutions. Similarly, efficient space utilization analysis is critical for optimizing functionality, recommending improvements that maximize efficiency and comfort.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Beyond physical transformations, managing the logistics of office moves is equally important. A smooth transition minimizes disruptions, enhancing operational continuity. Collaboration with architects, designers, and engineers brings workspace ideas to life, integrating data and technology for seamless project delivery.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Comprehensive project management evaluation ensures the financial viability and success of endeavors. Financial feasibility assessments, risk mitigation strategies, and robust performance metrics are imperative. Transparent insights into project progress, budget adherence, and outcomes facilitate informed decision-making and risk management.</p><p style=\"border: 0px solid rgb(227, 227, 227); --tw-border-spacing-x: 0; --tw-border-spacing-y: 0; --tw-translate-x: 0; --tw-translate-y: 0; --tw-rotate: 0; --tw-skew-x: 0; --tw-skew-y: 0; --tw-scale-x: 1; --tw-scale-y: 1; --tw-pan-x: ; --tw-pan-y: ; --tw-pinch-zoom: ; --tw-scroll-snap-strictness: proximity; --tw-gradient-from-position: ; --tw-gradient-via-position: ; --tw-gradient-to-position: ; --tw-ordinal: ; --tw-slashed-zero: ; --tw-numeric-figure: ; --tw-numeric-spacing: ; --tw-numeric-fraction: ; --tw-ring-inset: ; --tw-ring-offset-width: 0px; --tw-ring-offset-color: #fff; --tw-ring-color: rgba(69,89,164,.5); --tw-ring-offset-shadow: 0 0 transparent; --tw-ring-shadow: 0 0 transparent; --tw-shadow: 0 0 transparent; --tw-shadow-colored: 0 0 transparent; --tw-blur: ; --tw-brightness: ; --tw-contrast: ; --tw-grayscale: ; --tw-hue-rotate: ; --tw-invert: ; --tw-saturate: ; --tw-sepia: ; --tw-drop-shadow: ; --tw-backdrop-blur: ; --tw-backdrop-brightness: ; --tw-backdrop-contrast: ; --tw-backdrop-grayscale: ; --tw-backdrop-hue-rotate: ; --tw-backdrop-invert: ; --tw-backdrop-opacity: ; --tw-backdrop-saturate: ; --tw-backdrop-sepia: ; margin: 1.25em 0px; color: rgb(13, 13, 13); font-family: Söhne, ui-sans-serif, system-ui, -apple-system, \"Segoe UI\", Roboto, Ubuntu, Cantarell, \"Noto Sans\", sans-serif, \"Helvetica Neue\", Arial, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; white-space-collapse: preserve;\">Reviewing project budgets, adherence to timelines, and advisory services on project completion ensure quality and compliance. Incorporating data and technology solutions streamlines processes, enhancing efficiency and effectiveness.</p>', NULL, 0, 'Project management mastery isn\'t just about meeting deadlines; it\'s about seamless coordination, meticulous planning, and leveraging data-driven insights for optimal outcomes.', 0),
(42, 28, '1711114375_data-management2.jpg', NULL, 'Enhancing Facility Management Efficiency Through Data Management in IFMS', 'enhancing-facility-management-efficiency-through-data-management-in-ifms', 'Enhancing Facility Management Efficiency Through Data Management in IFMS', 'loungetuvere@gmail.com', 'published', '2024-03-17 20:58:36', '<p>In the vast world of modern facility management, effective use of data can be the key difference between a reactive and proactive approach. Integrated Facility Management Systems (IFMS) like KUSOYA have revolutionized the way organizations manage their facilities, offering end-to-end solutions to optimize operations, improve efficiency and ensure compliance. At the core of these systems are robust data management capabilities that enable building managers to leverage valuable insights for informed decision-making and strategic planning.</p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">KUSOYA\'s IFMS provides a centralized platform for collecting, analyzing and visualizing data across various aspects of facility management, including maintenance, energy consumption, space management, health and safety, asset management and more. By consolidating data from various sources into one repository, KUSOYA enables building managers to gain a holistic view of their operations and easily identify areas for improvement</span></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">One of the main benefits of effective data management in an IFMS is enhanced predictive maintenance capabilities. By leveraging historical maintenance data, real-time sensor data and advanced analytics, KUSOYA can predict equipment breakdowns and maintenance needs before they occur. This proactive approach minimizes downtime, extends equipment life and lowers maintenance costs, ultimately improving overall operational efficiency.</span><br></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">In addition, data management in IFMS facilitates optimized use of space within the facility. By analyzing occupancy patterns, utilization trends, and space allocation metrics, KUSOYA helps facility managers identify underutilized areas and opportunities for space optimization. This enables organizations to maximize the efficiency of their workspace, reduce real estate costs and create a more productive environment for employees</span><br></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">In addition to increasing operational efficiency, effective data management in an IFMS improves compliance and risk management efforts. KUSOYA enables organizations to track compliance with health, safety, environmental and quality standards, maintain audit trails and effortlessly generate compliance reports. By proactively identifying and mitigating risks, organizations can minimize liabilities, ensure workplace safety and protect their reputation.</span><br></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">Overall, data management in an IFMS plays a key role in the continuous improvement and innovation of building management practices. By harnessing the power of data, organizations can gain valuable insights, optimize resource allocation, and stay ahead of evolving market trends. With KUSOYA\'s robust data management capabilities, facility managers can transform their operations, increase customer satisfaction and achieve long-term sustainability goals.</span><br></p>', NULL, 0, '\"Enhancing Facility Management Efficiency Through Data Management in IFMS\"', 0),
(43, 29, '1710709603_1708093780_data-management.jpg', NULL, 'Empowering Facility Managers with Data-Driven Insights: A Closer Look at KUSOYA', 'empowering-facility-managers-with-data-driven-insights:-a-closer-look-at-kusoya', 'Data Management, Technology, Facilities Management', 'ezrakathurima@gmail.com', 'published', '2024-03-17 21:06:43', '<p><br></p><p>In today\'s fast-paced business environment, facility managers face a myriad of challenges, from rising operating costs to increasing regulatory requirements. To effectively navigate these complexities, building managers need access to timely and actionable insights derived from comprehensive data management solutions. KUSOYA\'s Integrated Building Management System (IFMS) provides building managers with the tools they need to harness the power of data and drive strategic decision-making in all aspects of building management.</p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">At the core of KUSOYA\'s IFMS is a sophisticated data management infrastructure that aggregates, analyzes and visualizes data from multiple sources in real time. Whether it\'s maintenance records, energy consumption data, space management metrics, or compliance reports, KUSOYA provides facility managers with a holistic view of their operations, enabling them to identify trends, uncover anomalies, and make data-driven decisions with confidence.</span><br></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">One of the key features of KUSOYA\'s IFMS is its predictive maintenance capabilities, which use advanced analytics and machine learning algorithms to predict equipment failures before they occur. By analyzing historical maintenance data, equipment performance metrics and environmental factors, KUSOYA can identify early warning signs of potential problems, allowing building managers to take proactive measures to prevent costly downtime and breakdowns.</span><br></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">Furthermore, KUSOYA\'s IFMS enables building managers to optimize the use of space in their facilities, thereby maximizing operational efficiency and reducing overhead costs. By analyzing occupancy patterns, traffic flows, and space allocation metrics, facility managers can identify opportunities to reconfigure workspace layouts, consolidate resources, and create a more productive environment for employees.</span><br></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">In addition to operational insights, IFMS provides KUSOYA with robust compliance management and risk mitigation tools. With features like audit tracking, incident reporting, and compliance dashboards, facility managers can ensure compliance with health, safety, environmental, and quality standards, minimize liabilities, and maintain a safe and compliant work environment.</span><br></p><p><span style=\"background-color: var(--custom-white); color: var(--bs-body-color); font-family: var(--default-font-family); font-size: 0.813rem; font-weight: var(--default-font-weight);\">Moreover, KUSOYA\'s IFMS offers customizable reporting and analysis capabilities, allowing facility managers to create custom reports, dashboards, and visualizations to meet their specific needs. Whether monitoring key performance indicators, monitoring service levels, or analyzing cost trends, KUSOYA\'s IFMS provides facility managers with the insight they need to continuously improve and innovate.</span><br></p><div><br></div>', NULL, 0, '\"\r\nKUSOYA\'s IFMS: Empowering facility managers with data-driven insights for seamless operations and compliance, where the future of facility management begins.\"', 0);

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
(37, 3, '2025-08-13 09:19:18'),
(37, 4, '2025-08-13 09:19:18'),
(37, 5, '2025-08-13 09:19:18'),
(37, 7, '2025-08-13 09:19:18'),
(37, 8, '2025-08-13 09:19:18'),
(37, 13, '2025-08-13 09:19:18'),
(37, 17, '2025-08-13 09:19:18'),
(40, 1, '2025-08-13 09:19:18'),
(40, 11, '2025-08-13 09:19:18'),
(40, 12, '2025-08-13 09:19:18'),
(40, 14, '2025-08-13 09:19:18'),
(40, 16, '2025-08-13 09:19:18'),
(40, 19, '2025-08-13 09:19:18'),
(40, 20, '2025-08-13 09:19:18'),
(41, 6, '2025-08-13 09:19:18'),
(41, 12, '2025-08-13 09:19:18'),
(41, 16, '2025-08-13 09:19:18'),
(41, 17, '2025-08-13 09:19:18'),
(41, 18, '2025-08-13 09:19:18'),
(41, 19, '2025-08-13 09:19:18'),
(41, 20, '2025-08-13 09:19:18'),
(42, 1, '2025-08-13 09:19:18'),
(42, 2, '2025-08-13 09:19:18'),
(42, 3, '2025-08-13 09:19:18'),
(42, 11, '2025-08-13 09:19:18'),
(42, 12, '2025-08-13 09:19:18'),
(42, 14, '2025-08-13 09:19:18'),
(42, 15, '2025-08-13 09:19:18'),
(42, 18, '2025-08-13 09:19:18'),
(42, 20, '2025-08-13 09:19:18'),
(43, 1, '2025-08-13 09:19:18'),
(43, 2, '2025-08-13 09:19:18'),
(43, 3, '2025-08-13 09:19:18'),
(43, 9, '2025-08-13 09:19:18'),
(43, 10, '2025-08-13 09:19:18'),
(43, 11, '2025-08-13 09:19:18'),
(43, 15, '2025-08-13 09:19:18'),
(43, 17, '2025-08-13 09:19:18'),
(43, 18, '2025-08-13 09:19:18');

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
(1, 'Facility Management', 'facility-management', '2025-08-13 09:14:31'),
(2, 'Data Management', 'data-management', '2025-08-13 09:14:31'),
(3, 'Technology Integration', 'technology-integration', '2025-08-13 09:14:31'),
(4, 'Energy Solutions', 'energy-solutions', '2025-08-13 09:14:31'),
(5, 'Sustainability', 'sustainability', '2025-08-13 09:14:31'),
(6, 'Project Management', 'project-management', '2025-08-13 09:14:31'),
(7, 'Smart Buildings', 'smart-buildings', '2025-08-13 09:14:31'),
(8, 'IoT Solutions', 'iot-solutions', '2025-08-13 09:14:31'),
(9, 'Building Automation', 'building-automation', '2025-08-13 09:14:31'),
(10, 'Facilities Optimization', 'facilities-optimization', '2025-08-13 09:14:31'),
(11, 'Maintenance Management', 'maintenance-management', '2025-08-13 09:14:31'),
(12, 'Space Management', 'space-management', '2025-08-13 09:14:31'),
(13, 'Environmental Control', 'environmental-control', '2025-08-13 09:14:31'),
(14, 'Asset Management', 'asset-management', '2025-08-13 09:14:31'),
(15, 'Compliance Management', 'compliance-management', '2025-08-13 09:14:31'),
(16, 'Business Strategy', 'business-strategy', '2025-08-13 09:14:31'),
(17, 'Innovation', 'innovation', '2025-08-13 09:14:31'),
(18, 'Digital Transformation', 'digital-transformation', '2025-08-13 09:14:31'),
(19, 'Cost Optimization', 'cost-optimization', '2025-08-13 09:14:31'),
(20, 'Operational Excellence', 'operational-excellence', '2025-08-13 09:14:31');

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
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`consultation_id`),
  ADD KEY `idx_service` (`consultation_service`),
  ADD KEY `idx_status` (`consultation_status`),
  ADD KEY `idx_email` (`consultation_email`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `demo_requests`
--
ALTER TABLE `demo_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email` (`company_email`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_request_date` (`request_date`),
  ADD KEY `idx_assigned_to` (`assigned_to`);

--
-- Indexes for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD PRIMARY KEY (`enquiry_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `idx_event_category` (`event_category_id`),
  ADD KEY `idx_event_date` (`event_date`),
  ADD KEY `idx_event_status` (`event_status`);

--
-- Indexes for table `event_categories`
--
ALTER TABLE `event_categories`
  ADD PRIMARY KEY (`category_id`);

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
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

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
-- AUTO_INCREMENT for table `demo_requests`
--
ALTER TABLE `demo_requests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `enquiry_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `event_categories`
--
ALTER TABLE `event_categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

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
  MODIFY `post_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `tag_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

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
