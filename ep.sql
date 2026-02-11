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
-- Database: `ep`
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
(41, '$2y$10$FL1eZFf3VPhYYcEA9XXEvOHocYfJho.2l6jH.uQfvbprMcjvmkjAO', 'tbuleti@gmail.com', '2025-05-02 10:23:09', 'male', 'Titus', 'Buleti', '', '', '', ''),
(42, '$2y$10$oE1Qckvb8RT4rMB9dekTMuQHeU31rmLnw/YYFqA1FWdbDnZH8Ucmu', 'joshujohn04@gmail.com', '2025-07-30 14:25:04', 'male', 'Joshua', 'John', '', '', '', '');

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
(11, 'Business Financing', 'business-financing', 'joshujohn03@gmail.com', '2025-07-24 20:04:31'),
(12, 'Personal Finance', 'personal-finance', 'joshujohn03@gmail.com', '2025-07-24 20:04:31'),
(13, 'Investment Strategies', 'investment-strategies', 'joshujohn03@gmail.com', '2025-07-24 20:04:31'),
(14, 'Wealth Management', 'wealth-management', 'joshujohn03@gmail.com', '2025-07-24 20:04:31'),
(15, 'Financial Planning', 'financial-planning', 'joshujohn03@gmail.com', '2025-07-24 20:04:31'),
(16, 'Market Insights', 'market-insights', 'joshujohn03@gmail.com', '2025-07-24 20:04:31'),
(17, 'Success Stories', 'success-stories', 'joshujohn03@gmail.com', '2025-07-24 20:04:31'),
(18, 'Financial Education', 'financial-education', 'joshujohn03@gmail.com', '2025-07-24 20:04:31');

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
(1, 'Joshua John', 'joshujohn03@gmail.com', '0757140682', 'Wealth Management', 'show', 'pending', 'medium', NULL, NULL, NULL, '2025-07-24 18:47:14', '2025-07-24 18:47:14', NULL, NULL),
(2, 'Joshua John', 'joshujohn03@gmail.com', '0757140682', 'Wealth Management', 'can i come to the office', 'pending', 'medium', NULL, NULL, NULL, '2025-07-24 19:00:03', '2025-07-24 19:00:03', NULL, NULL),
(3, 'Techfinity softwares', 'techfinitysoftwares@gmail.com', '0759707049', 'Business Consulting', 'business consulting', 'pending', 'medium', NULL, NULL, NULL, '2025-07-24 19:16:46', '2025-07-24 19:16:46', NULL, NULL),
(4, 'Joshua John', 'joshujohn03@gmail.com', '0757140682', 'Financial Planning', 'financial planing testing', 'pending', 'medium', NULL, NULL, NULL, '2025-07-24 19:27:55', '2025-07-24 19:27:55', NULL, NULL);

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
(21, 'Techfinity softwares', 'test', 'techfinitysoftwares@gmail.com', 'testinnggg', '2025-07-25 07:00:42', '0748318032');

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
(9, 11, '1753870063_1_1753388375_1_two-women-viewing-content-phone-local-african-market copy.webp', '1753870063_2_1753388375_1_two-women-viewing-content-phone-local-african-market copy.webp', 'How Small Business Loans Are Transforming Kenya\'s Economy in 2025', 'how-small-business-loans-are-transforming-kenyas-economy-in-2025', 'joshujohn03@gmail.com', 'published', '2025-07-24 20:12:13', '<p>Kenya\'s <b>small and medium enterprises (SMEs)</b> are the backbone of our economy, contributing over 40% of the country\'s GDP and employing millions of Kenyans<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\"> However, access to affordable financing has remained one of the biggest challenges facing entrepreneurs across the country.\r\n\r\nAt EP Capital, we\'ve witnessed firsthand how the right financial support can transform a struggling business into a thriving enterprise. Take Mary Wanjiku, a vegetable vendor from Kiambu County, who approached us last year with a dream to expand her business. With a modest loan of KSh 150,000, she was able to rent a larger stall, diversify her products, and hire two additional employees.</span></p><p><span style=\"font-size: 0.813rem;\"> Today, her monthly revenue has tripled, and she\'s planning to open a second location.\r\n\r\nThe landscape of business financing in Kenya has evolved significantly over the past few years.</span></p><p><span style=\"font-size: 0.813rem;\"> Traditional banks, which once dominated the lending space, are now competing with innovative microfinance institutions, SACCOs, and fintech companies. This competition has led to more flexible loan terms, faster approval processes, and better interest rates for borrowers.\r\n\r\nOne of the most significant changes we\'ve observed is the shift towards collateral-free lending. Many lenders now use alternative credit scoring methods, including mobile money transaction history, business cash flows, and even social media activity to assess creditworthiness. This has opened doors for many entrepreneurs who previously couldn\'t access formal credit due to lack of traditional collateral.\r\n\r\nDigital lending platforms have also revolutionized the industry. What used to take weeks or months for loan approval can now be completed in hours or days. Mobile money integration has made loan disbursement and repayment seamless, with borrowers able to receive funds directly to their M-Pesa accounts.</span></p>', '<p>The government\'s support through initiatives like the Youth Enterprise Development Fund, Women Enterprise Fund, and Uwezo Fund has also played a crucial role in promoting entrepreneurship. These programs offer subsidized interest rates and flexible repayment terms, making it easier for young entrepreneurs and women to start and grow their businesses.\r\n\r\nHowever, challenges remain. High interest rates, especially from digital lenders, continue to burden borrowers. </p><p>Financial literacy levels are still low, with many entrepreneurs struggling to understand loan terms and manage their finances effectively. At EP Capital, we believe in not just providing capital, but also offering financial education and business advisory services to ensure our clients succeed.\r\n\r\nLooking ahead, we\'re optimistic about the future of SME financing in Kenya. The ongoing digital transformation, coupled with supportive government policies and increased competition among lenders, is creating an environment where more entrepreneurs can access the capital they need to grow their businesses.\r\n\r\nIf you\'re a business owner looking to expand, don\'t let lack of capital hold you back. Research your options, understand the terms, and choose a lender who views you as a partner in your success journey. Remember, the right loan at the right time can be the catalyst your business needs to reach the next level.</p>', 0, 'This post highlights EP Capital\'s commitment to supporting Kenyan SMEs through accessible financing solutions and comprehensive business support.', 0),
(10, 12, '1753870017_1_1753389215_1_shallow-focus-woman-with-facemask-holding-pos-machine-market copy.webp', '1753870017_2_1753389215_1_shallow-focus-woman-with-facemask-holding-pos-machine-market copy.webp', 'Smart Budgeting Tips Every Kenyan Family Should Know in 2025', 'smart-budgeting-tips-every-kenyan-family-should-know-in-2025', 'oshujohn03@gmail.com', 'published', '2025-07-24 20:22:05', '<p>Managing family finances in Kenya today requires more than just tracking your expenses<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\">With the rising cost of living, fluctuating fuel prices, and unpredictable economic conditions, many Kenyan families are struggling to make ends meet while still saving for the future.</span></p><p><span style=\"font-size: 0.813rem;\">Consider this common scenario: A father of three from Nakuru, working as a teacher, used to live paycheck to paycheck despite earning a decent salary. \"Every month, I wondered where my money went,\" he would say. \"By the third week, we were borrowing money for basic needs.\"</span></p><p><span style=\"font-size: 0.813rem;\">This story is familiar to many Kenyan households. The solution wasn\'t earning more money - it was <b>managing what he already had more effectively</b>. Through proper budgeting and financial discipline, this family transformed their financial situation within six months.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Track Every Shilling</b></span></p><p><span style=\"font-size: 0.813rem;\">The first step is understanding your actual income and expenses. Many Kenyans underestimate how much they spend on \"small\" things like daily tea, transport, or mobile data.</span></p><p><span style=\"font-size: 0.813rem;\">Start by tracking every shilling for one month. Use a simple notebook or your phone\'s notes app - write down everything from the KSh 10 for sugar to the KSh 500 for matatu fare.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Separate Needs from Wants</b></span></p><p><span style=\"font-size: 0.813rem;\">Next, categorize your expenses into needs and wants. Needs include rent, food, school fees, and medical expenses. Wants include entertainment, eating out, and that extra pair of shoes. You might be surprised to discover that wants often consume 30-40% of your income.</span></p>', '<p><span style=\"font-size: 0.813rem;\"><b>The 50-30-20 Rule for Kenyans</b></span></p><p><span style=\"font-size: 0.813rem;\">The 50-30-20 rule, adapted for Kenyan realities, can guide your budgeting. Allocate 50% of your income to essential needs, 30% to discretionary spending (including some entertainment - life shouldn\'t be all work!), and 20% to savings and investments.</span></p><p><span style=\"font-size: 0.813rem;\">If you\'re struggling to save 20%, start with 10% and gradually increase it.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Use Mobile Money Wisely</b></span></p><p><span style=\"font-size: 0.813rem;\">Mobile money platforms like M-Pesa have made saving easier for Kenyans. Set up automatic transfers to your savings account immediately after receiving your salary. Many banks now offer goal-based savings accounts where you can save for specific objectives like school fees, emergency funds, or that plot of land you\'ve been eyeing.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Protect Against Inflation</b></span></p><p><span style=\"font-size: 0.813rem;\">Don\'t forget about inflation and currency fluctuation. Keep some of your long-term savings in assets that appreciate over time, such as unit trusts, SACCOs, or even small real estate investments. Even buying a few bags of maize when prices are low can be a form of saving for many rural families.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Build Your Emergency Fund</b></span></p><p><span style=\"font-size: 0.813rem;\">Emergency funds are crucial in Kenya, where job security isn\'t guaranteed and medical emergencies can quickly drain savings. Aim to save at least three months\' worth of expenses. Start small - even KSh 1,000 per month adds up over time.</span></p><p><span style=\"font-size: 0.813rem;\">Remember, budgeting isn\'t about depriving yourself of all pleasures. It\'s about being intentional with your money so you can afford the things that truly matter to your family\'s well-being and future.</span></p>', 0, 'This post provides practical budgeting advice tailored specifically for Kenyan families dealing with local economic realities.', 0),
(11, 14, '1753869983_1_1753389013_2_businessman-working-tablet copy.webp', '1753869983_2_1753389013_2_businessman-working-tablet copy.webp', 'Wealth Management Strategies for Kenya\'s Growing Middle Class', 'wealth-management-strategies-for-kenyas-growing-middle-class', 'oshujohn03@gmail.com', 'published', '2025-07-24 20:27:33', '<p>Kenya\'s <b>middle class is expanding rapidly</b>, with more professionals earning salaries above KSh 100,000 monthly<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\">However, many of these high earners still struggle with effective wealth management, often living paycheck to paycheck despite their substantial incomes.</span></p><p><span style=\"font-size: 0.813rem;\">Consider this scenario: A marketing manager in Nairobi earns KSh 180,000 monthly but has less than KSh 50,000 in savings after five years of work. This situation is more common than you might think, and it highlights the difference between earning money and building wealth.</span></p><p><span style=\"font-size: 0.813rem;\">Wealth management isn\'t just about having money - it\'s about <b>making your money work for you</b>. The wealthy don\'t just save; they invest, diversify, and create multiple income streams that generate passive income over time.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Start with Clear Financial Goals</b></span></p><p><span style=\"font-size: 0.813rem;\">Effective wealth management begins with defining what wealth means to you. Is it owning a home in Karen? Having KSh 10 million in investments by age 45? Funding your children\'s university education without stress?</span></p><p><span style=\"font-size: 0.813rem;\">Write down specific, measurable goals with timelines. Instead of \"I want to be rich,\" set a goal like \"I want to have KSh 5 million in diversified investments within 10 years.\"</span></p>', '<p><span style=\"font-size: 0.813rem;\"><b>The 70-20-10 Wealth Building Rule</b></span></p><p><span style=\"font-size: 0.813rem;\">A practical approach for Kenya\'s middle class is the 70-20-10 rule: Live on 70% of your income, invest 20% for long-term wealth building, and keep 10% for emergencies and opportunities.</span></p><p><span style=\"font-size: 0.813rem;\">This might seem aggressive, but remember that lifestyle inflation is wealth\'s biggest enemy. Just because you can afford a more expensive car doesn\'t mean you should buy it if it derails your wealth-building goals.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Diversify Beyond Traditional Savings</b></span></p><p><span style=\"font-size: 0.813rem;\">While SACCOs and fixed deposits are safe, they won\'t create significant wealth over time. Consider spreading your investments across stocks, real estate, government securities, unit trusts, and even international markets.</span></p><p><span style=\"font-size: 0.813rem;\">Many wealthy Kenyans have significant portions of their wealth in real estate, stocks, and businesses rather than cash savings.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Automate Your Wealth Building</b></span></p><p><span style=\"font-size: 0.813rem;\">Set up automatic transfers to move money from your salary account to investment accounts before you\'re tempted to spend it. Treat wealth building like a non-negotiable expense, similar to rent or loan payments.</span></p><p><span style=\"font-size: 0.813rem;\">Remember, wealth building is a marathon, not a sprint. The habits you build today will determine your financial freedom tomorrow.</span></p>', 0, 'This post provides actionable wealth management strategies specifically designed for Kenya\'s growing middle-class professionals.', 0),
(12, 15, '1753869791_1_1753389526_2_unhappy-depressed-young-african-american-couple-calculating-family-budget copy.webp', '1753869791_2_1753389526_2_unhappy-depressed-young-african-american-couple-calculating-family-budget copy.webp', 'Creating a Financial Plan That Works for Kenyan Families', 'creating-a-financial-plan-that-works-for-kenyan-families', 'oshujohn03@gmail.com', 'published', '2025-07-24 20:33:53', '<p>Most Kenyans plan their daily meals, weekend activities, and even holiday trips<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\">Yet when it comes to money, many families operate without a clear financial plan, living from one paycheck to the next without considering their long-term financial future.</span></p><p><span style=\"font-size: 0.813rem;\">Consider this scenario: A couple in their early thirties both work in Nairobi, earning a combined income of KSh 250,000 monthly. They have two young children and dreams of owning a home, funding their children\'s education, and eventually retiring comfortably.</span></p><p><span style=\"font-size: 0.813rem;\">Without a financial plan, these remain just dreams. With proper planning, they become achievable goals with clear timelines and actionable steps.</span></p><p><span style=\"font-size: 0.813rem;\"><b>What is Financial Planning?</b></span></p><p><span style=\"font-size: 0.813rem;\">Financial planning is simply creating a roadmap for your money. It involves setting specific financial goals, understanding your current financial situation, and developing strategies to bridge the gap between where you are and where you want to be.</span></p><p><span style=\"font-size: 0.813rem;\">Think of it as a GPS for your financial journey - it shows you exactly where you\'re going and the best route to get there.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Step 1: Know Your Financial Position</b></span></p><p><span style=\"font-size: 0.813rem;\">Before planning where to go, you need to know where you are. Calculate your net worth by listing all your assets (savings, investments, property) and subtracting all your debts (loans, credit cards, pending bills).</span></p>', '<p><span style=\"font-size: 0.813rem;\"><b>Step 2: Set SMART Financial Goals</b></span></p><p><span style=\"font-size: 0.813rem;\">Your goals should be Specific, Measurable, Achievable, Relevant, and Time-bound. Instead of \"I want to buy a house,\" set a goal like \"I want to save KSh 2 million for a house deposit within 4 years.\"</span></p><p><span style=\"font-size: 0.813rem;\">Prioritize your goals: emergency fund first, then medium-term goals like house deposit, and finally long-term goals like retirement.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Step 3: Create Multiple Income Streams</b></span></p><p><span style=\"font-size: 0.813rem;\">Relying on a single salary in Kenya\'s volatile economy is risky. Consider developing side businesses, investing in rental property, or creating passive income through investments.</span></p><p><span style=\"font-size: 0.813rem;\">Many successful Kenyans have combined employment income with business income and investment returns to accelerate their wealth building.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Step 4: Plan for the Unexpected</b></span></p><p><span style=\"font-size: 0.813rem;\">Life in Kenya can be unpredictable. Job losses, medical emergencies, or economic downturns can derail even the best financial plans. Build buffers into your plan through emergency funds and adequate insurance coverage.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Review and Adjust Regularly</b></span></p><p><span style=\"font-size: 0.813rem;\">Your financial plan isn\'t set in stone. Review it at least annually and adjust based on life changes, economic conditions, and goal progress.</span></p><p><span style=\"font-size: 0.813rem;\">Remember, the best time to start financial planning was yesterday. The second-best time is today.</span></p>', 0, 'This post provides a comprehensive guide to creating effective financial plans tailored for Kenyan families and their unique economic challenges.', 0),
(13, 16, '1753869703_1_1753389847_1_beautiful-city-with-lights-close-its-busiest-highway-night copy.webp', '1753869703_2_1753389847_1_beautiful-city-with-lights-close-its-busiest-highway-night copy.webp', 'Kenya Economic Outlook 2025: Opportunities and Challenges for Investors', 'kenya-economic-outlook-2025-opportunities-and-challenges-for-investors', 'oshujohn03@gmail.com', 'published', '2025-07-24 20:39:49', '<p>Kenya\'s economy is at a <b>critical juncture in 2025</b>, with several factors shaping the investment landscape<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\">From infrastructure developments to digital transformation, understanding these trends is crucial for making informed investment decisions.</span></p><p><span style=\"font-size: 0.813rem;\">The country\'s GDP growth has shown resilience, with projections indicating steady expansion driven by key sectors including technology, agriculture, and manufacturing.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Digital Economy Leading Growth</b></span></p><p><span style=\"font-size: 0.813rem;\">Kenya\'s digital economy continues to be a major growth driver. The success of mobile money platforms has positioned the country as a fintech hub for East Africa.</span></p><p><span style=\"font-size: 0.813rem;\">Investment opportunities in digital banking, e-commerce, and tech startups are expanding rapidly. Companies focusing on digital solutions for traditional industries are particularly attractive to investors.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Infrastructure Development Opportunities</b></span></p><p><span style=\"font-size: 0.813rem;\">Major infrastructure projects including the Standard Gauge Railway extensions, new highways, and port developments are creating ripple effects across the economy.</span></p><p><span style=\"font-size: 0.813rem;\">These projects are boosting demand for construction materials, logistics services, and creating new business hubs outside traditional centers like Nairobi and Mombasa.</span></p>', '<p><span style=\"font-size: 0.813rem;\"><b>Agricultural Transformation</b></span></p><p><span style=\"font-size: 0.813rem;\">Kenya\'s agriculture sector is undergoing modernization with increased adoption of technology, improved irrigation systems, and value-addition processes.</span></p><p><span style=\"font-size: 0.813rem;\">Agritech companies, food processing businesses, and export-oriented agricultural ventures present significant investment opportunities.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Challenges to Consider</b></span></p><p><span style=\"font-size: 0.813rem;\">Despite the positive outlook, investors should be aware of potential challenges including currency fluctuations, regulatory changes, and global economic pressures.</span></p><p><span style=\"font-size: 0.813rem;\">Interest rate volatility and inflation concerns require careful portfolio management and diversification strategies.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Strategic Investment Approach</b></span></p><p><span style=\"font-size: 0.813rem;\">Successful investing in Kenya\'s current environment requires a balanced approach - capitalizing on growth opportunities while managing risks through diversification.</span></p><p><span style=\"font-size: 0.813rem;\">Focus on sectors with strong fundamentals, companies with solid management teams, and businesses that can adapt to changing market conditions.</span></p><p><span style=\"font-size: 0.813rem;\">The key is staying informed about market trends while maintaining a long-term investment perspective.</span></p>', 0, 'This post analyzes current economic trends and investment opportunities in Kenya\'s evolving market landscape.', 0),
(14, 17, '1753869192_1_1753389877_2_african-american-business-woman-working-cafe copy.webp', '1753869192_2_1753389877_2_african-american-business-woman-working-cafe copy.webp', 'From Struggle to Success: How Proper Financial Planning Changed Everything', 'from-struggle-to-success-how-proper-financial-planning-changed-everything', 'oshujohn03@gmail.com', 'published', '2025-07-24 20:40:37', '<p><b>Success stories inspire us</b> and show what\'s possible when determination meets proper financial guidance<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\">Today we share the journey of a young entrepreneur who transformed her family\'s financial situation through strategic planning and smart investment choices.</span></p><p><span style=\"font-size: 0.813rem;\">Three years ago, this single mother of two from Kisumu was working as a secretary earning KSh 35,000 monthly. Despite her modest income, she had big dreams - owning a business, providing quality education for her children, and achieving financial independence.</span></p><p><span style=\"font-size: 0.813rem;\">The challenge was clear: her salary barely covered basic expenses, leaving little room for savings or investment. Many people in similar situations give up on their dreams, accepting their current circumstances as permanent.</span></p><p><span style=\"font-size: 0.813rem;\"><b>The Turning Point</b></span></p><p><span style=\"font-size: 0.813rem;\">The transformation began when she decided to educate herself about financial management. She attended free financial literacy seminars, read business books, and most importantly, created a detailed financial plan.</span></p><p><span style=\"font-size: 0.813rem;\">Her first step was radical but necessary - she moved to a smaller apartment to reduce rent from KSh 18,000 to KSh 12,000 monthly. This simple decision freed up KSh 6,000 for her investment fund.</span></p>', '<p><span style=\"font-size: 0.813rem;\"><b>Building the Foundation</b></span></p><p><span style=\"font-size: 0.813rem;\">With her newfound savings, she started a small catering business targeting office workers during lunch hours. She began with just KSh 10,000 capital, preparing meals at home and delivering them personally.</span></p><p><span style=\"font-size: 0.813rem;\">The business grew slowly but steadily. Instead of increasing her lifestyle, she reinvested every profit back into the business, expanding her menu and customer base.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Smart Growth Strategy</b></span></p><p><span style=\"font-size: 0.813rem;\">After 18 months, her catering business was generating KSh 25,000 monthly profit. She then made another strategic decision - using this profit to invest in a small SACCO and start a unit trust investment plan.</span></p><p><span style=\"font-size: 0.813rem;\">She also leveraged her business success to secure a small business loan, which she used to rent a proper kitchen space and hire an assistant.</span></p><p><span style=\"font-size: 0.813rem;\"><b>The Results Today</b></span></p><p><span style=\"font-size: 0.813rem;\">Today, her catering business serves multiple offices and events, generating over KSh 80,000 monthly. Combined with her salary and investment returns, her total monthly income exceeds KSh 120,000.</span></p><p><span style=\"font-size: 0.813rem;\">More importantly, she has built a solid foundation for her children\'s future and proven that financial transformation is possible with the right mindset and consistent action.</span></p>', 0, 'This success story demonstrates how strategic financial planning and consistent action can transform even modest incomes into substantial wealth.', 0),
(15, 18, '1753869134_1_1753390197_2_study-group-african-people copy.webp', '1753869134_2_1753390197_2_study-group-african-people copy.webp', 'Financial Literacy: The Foundation of Wealth Building in Kenya', 'financial-literacy-the-foundation-of-wealth-building-in-kenya', 'oshujohn03@gmail.com', 'published', '2025-07-24 20:45:11', '<p><b>Financial literacy is the cornerstone</b> of every successful wealth-building journey<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\">Yet studies show that over 60% of Kenyan adults lack basic financial knowledge, leading to poor money decisions that keep them in cycles of debt and financial stress.</span></p><p><span style=\"font-size: 0.813rem;\">Consider this common scenario: A university graduate lands their first job earning KSh 60,000 monthly. Excited about their newfound income, they immediately upgrade their lifestyle - new apartment, car loan, expensive gadgets, and frequent social outings.</span></p><p><span style=\"font-size: 0.813rem;\">Within months, they\'re living paycheck to paycheck, wondering where all the money went. The problem isn\'t the income level - it\'s the lack of financial education about money management.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Understanding the Basics</b></span></p><p><span style=\"font-size: 0.813rem;\">Financial literacy starts with understanding fundamental concepts: the difference between assets and liabilities, how compound interest works, the importance of emergency funds, and basic investment principles.</span></p><p><span style=\"font-size: 0.813rem;\">An asset puts money in your pocket (like rental property or dividend-paying stocks), while a liability takes money out (like car loans or expensive gadgets that depreciate).</span></p><p><span style=\"font-size: 0.813rem;\"><b>The Power of Compound Interest</b></span></p><p><span style=\"font-size: 0.813rem;\">Einstein allegedly called compound interest the eighth wonder of the world. Understanding this concept can dramatically change your financial trajectory.</span></p>', '<p><span style=\"font-size: 0.813rem;\">If you invest KSh 5,000 monthly at 12% annual return, after 20 years you\'ll have contributed KSh 1.2 million but your total will be over KSh 4 million. The extra KSh 2.8 million comes from compound interest.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Avoiding Common Financial Mistakes</b></span></p><p><span style=\"font-size: 0.813rem;\">Many Kenyans fall into predictable financial traps: borrowing for lifestyle expenses, not having emergency funds, putting all money in savings accounts, or falling for get-rich-quick schemes.</span></p><p><span style=\"font-size: 0.813rem;\">Financial education helps you recognize and avoid these pitfalls before they derail your financial progress.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Building Your Financial IQ</b></span></p><p><span style=\"font-size: 0.813rem;\">Start by reading one financial book per month, following credible financial news sources, and attending financial literacy seminars. Many banks and investment firms offer free educational workshops.</span></p><p><span style=\"font-size: 0.813rem;\">Practice what you learn by starting small - track your expenses, create a budget, open an investment account with a small amount.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Teaching the Next Generation</b></span></p><p><span style=\"font-size: 0.813rem;\">Financial education shouldn\'t stop with you. Teach your children about money management from an early age. Help them understand the value of money, the importance of saving, and basic investment concepts.</span></p><p><span style=\"font-size: 0.813rem;\">Remember, financial literacy is not a destination but a journey. The more you learn, the better equipped you become to build lasting wealth and financial security.</span></p>', 0, 'This post emphasizes the critical importance of financial education as the foundation for making smart money decisions and building wealth.', 0),
(16, 11, '1753868987_1_1753390153_1_cellphone-with-green-screen-food-bank copy.webp', '1753868987_2_1753390153_1_cellphone-with-green-screen-food-bank copy.webp', 'Digital Lending Revolution: How Technology is Changing Business Financing in Kenya', 'digital-lending-revolution-how-technology-is-changing-business-financing-in-kenya', 'oshujohn03@gmail.com', 'published', '2025-07-24 20:45:23', '<p>The landscape of <b>business financing in Kenya</b> has been revolutionized by digital lending platforms<span style=\"font-size: 0.813rem;\">.</span></p><p><span style=\"font-size: 0.813rem;\">What once required weeks of paperwork, collateral, and bank visits can now be completed in minutes through a smartphone app.</span></p><p><span style=\"font-size: 0.813rem;\">Consider this transformation: A small shop owner in Nakuru needs KSh 50,000 to restock inventory. Five years ago, this would have meant multiple bank visits, extensive documentation, and potentially weeks of waiting for approval.</span></p><p><span style=\"font-size: 0.813rem;\">Today, the same entrepreneur can apply for a loan during lunch break and receive funds within hours, all through their mobile phone.</span></p><p><span style=\"font-size: 0.813rem;\"><b>The Technology Behind Digital Lending</b></span></p><p><span style=\"font-size: 0.813rem;\">Digital lenders use sophisticated algorithms to assess creditworthiness without traditional collateral. They analyze mobile money transaction history, airtime purchase patterns, social media activity, and even smartphone usage data.</span></p><p><span style=\"font-size: 0.813rem;\">This approach has opened credit access to millions of Kenyans who were previously excluded from formal financial services due to lack of traditional credit history or collateral.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Speed and Convenience</b></span></p><p><span style=\"font-size: 0.813rem;\">The primary advantage of digital lending is speed. Loan applications that once took weeks now process in real-time. Disbursement happens instantly to M-Pesa accounts, and repayment is automated through mobile money platforms.</span></p>', '<p><span style=\"font-size: 0.813rem;\"><b>Understanding the Costs</b></span></p><p><span style=\"font-size: 0.813rem;\">While digital lending offers convenience, it\'s crucial to understand the cost implications. Many digital loans have higher interest rates than traditional bank loans, reflecting the higher risk and operational model.</span></p><p><span style=\"font-size: 0.813rem;\">Always calculate the total cost of borrowing and ensure your business can generate enough cash flow to service the debt comfortably.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Building Your Digital Credit Profile</b></span></p><p><span style=\"font-size: 0.813rem;\">To access better rates and higher loan limits, focus on building a positive digital credit profile. This means making timely repayments, maintaining consistent mobile money activity, and gradually increasing your borrowing amounts.</span></p><p><span style=\"font-size: 0.813rem;\">Many platforms offer credit limit increases and better terms to customers who demonstrate responsible borrowing behavior.</span></p><p><span style=\"font-size: 0.813rem;\"><b>Best Practices for Digital Borrowing</b></span></p><p><span style=\"font-size: 0.813rem;\">Only borrow for productive purposes that generate income to repay the loan. Avoid borrowing for consumption or lifestyle expenses that don\'t contribute to your business\'s cash flow.</span></p><p><span style=\"font-size: 0.813rem;\">Compare different platforms before borrowing, read terms carefully, and always have a clear repayment plan before taking any loan.</span></p><p><span style=\"font-size: 0.813rem;\">Digital lending is a powerful tool for business growth when used wisely, but it requires discipline and understanding to avoid debt traps.</span></p>', 0, 'This post explores how digital lending platforms are transforming business financing accessibility for Kenyan entrepreneurs.', 0);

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
(9, 28, '2025-07-30 10:07:43'),
(9, 33, '2025-07-30 10:07:43'),
(9, 51, '2025-07-30 10:07:43'),
(10, 59, '2025-07-30 10:06:57'),
(10, 60, '2025-07-30 10:06:57'),
(10, 63, '2025-07-30 10:06:57'),
(11, 41, '2025-07-30 10:06:23'),
(11, 42, '2025-07-30 10:06:23'),
(11, 46, '2025-07-30 10:06:23'),
(12, 46, '2025-07-30 10:03:11'),
(12, 49, '2025-07-30 10:03:11'),
(12, 62, '2025-07-30 10:03:11'),
(13, 51, '2025-07-30 10:01:43'),
(13, 65, '2025-07-30 10:01:43'),
(13, 66, '2025-07-30 10:01:43'),
(14, 37, '2025-07-30 09:53:12'),
(14, 38, '2025-07-30 09:53:12'),
(14, 73, '2025-07-30 09:53:12'),
(15, 48, '2025-07-30 09:52:14'),
(15, 59, '2025-07-30 09:52:14'),
(15, 67, '2025-07-30 09:52:14'),
(16, 28, '2025-07-30 09:49:47'),
(16, 70, '2025-07-30 09:49:47'),
(16, 80, '2025-07-30 09:49:47');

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
(28, 'business loans', 'business-loans', '2025-07-24 20:05:29'),
(29, 'livestock loans', 'livestock-loans', '2025-07-24 20:05:29'),
(30, 'emergency loans', 'emergency-loans', '2025-07-24 20:05:29'),
(31, 'personal loans', 'personal-loans', '2025-07-24 20:05:29'),
(32, 'microfinance', 'microfinance', '2025-07-24 20:05:29'),
(33, 'small business', 'small-business', '2025-07-24 20:05:29'),
(34, 'startup funding', 'startup-funding', '2025-07-24 20:05:29'),
(35, 'loan application', 'loan-application', '2025-07-24 20:05:29'),
(36, 'credit score', 'credit-score', '2025-07-24 20:05:29'),
(37, 'business growth', 'business-growth', '2025-07-24 20:05:29'),
(38, 'entrepreneurship', 'entrepreneurship', '2025-07-24 20:05:29'),
(39, 'sme financing', 'sme-financing', '2025-07-24 20:05:29'),
(40, 'investment tips', 'investment-tips', '2025-07-24 20:05:29'),
(41, 'wealth building', 'wealth-building', '2025-07-24 20:05:29'),
(42, 'portfolio management', 'portfolio-management', '2025-07-24 20:05:29'),
(43, 'retirement planning', 'retirement-planning', '2025-07-24 20:05:29'),
(44, 'savings strategies', 'savings-strategies', '2025-07-24 20:05:29'),
(45, 'investment advisory', 'investment-advisory', '2025-07-24 20:05:29'),
(46, 'financial goals', 'financial-goals', '2025-07-24 20:05:29'),
(47, 'passive income', 'passive-income', '2025-07-24 20:05:29'),
(48, 'compound interest', 'compound-interest', '2025-07-24 20:05:29'),
(49, 'risk management', 'risk-management', '2025-07-24 20:05:29'),
(50, 'asset allocation', 'asset-allocation', '2025-07-24 20:05:29'),
(51, 'kenya economy', 'kenya-economy', '2025-07-24 20:05:29'),
(52, 'east africa', 'east-africa', '2025-07-24 20:05:29'),
(53, 'nairobi business', 'nairobi-business', '2025-07-24 20:05:29'),
(54, 'kenyan market', 'kenyan-market', '2025-07-24 20:05:29'),
(55, 'african finance', 'african-finance', '2025-07-24 20:05:29'),
(56, 'local investment', 'local-investment', '2025-07-24 20:05:29'),
(57, 'agricultural finance', 'agricultural-finance', '2025-07-24 20:05:29'),
(58, 'rural banking', 'rural-banking', '2025-07-24 20:05:29'),
(59, 'financial literacy', 'financial-literacy', '2025-07-24 20:05:29'),
(60, 'budgeting', 'budgeting', '2025-07-24 20:05:29'),
(61, 'debt management', 'debt-management', '2025-07-24 20:05:29'),
(62, 'financial planning', 'financial-planning', '2025-07-24 20:05:29'),
(63, 'money management', 'money-management', '2025-07-24 20:05:29'),
(64, 'financial freedom', 'financial-freedom', '2025-07-24 20:05:29'),
(65, 'economic trends', 'economic-trends', '2025-07-24 20:05:29'),
(66, 'market analysis', 'market-analysis', '2025-07-24 20:05:29'),
(67, 'financial tips', 'financial-tips', '2025-07-24 20:05:29'),
(68, 'agriculture', 'agriculture', '2025-07-24 20:05:29'),
(69, 'retail business', 'retail-business', '2025-07-24 20:05:29'),
(70, 'technology', 'technology', '2025-07-24 20:05:29'),
(71, 'manufacturing', 'manufacturing', '2025-07-24 20:05:29'),
(72, 'services sector', 'services-sector', '2025-07-24 20:05:29'),
(73, 'women entrepreneurs', 'women-entrepreneurs', '2025-07-24 20:05:29'),
(74, 'youth empowerment', 'youth-empowerment', '2025-07-24 20:05:29'),
(75, 'emergency fund', 'emergency-fund', '2025-07-24 20:05:29'),
(76, 'business expansion', 'business-expansion', '2025-07-24 20:05:29'),
(77, 'working capital', 'working-capital', '2025-07-24 20:05:29'),
(78, 'equipment financing', 'equipment-financing', '2025-07-24 20:05:29'),
(79, 'trade finance', 'trade-finance', '2025-07-24 20:05:29'),
(80, 'digital banking', 'digital-banking', '2025-07-24 20:05:29'),
(81, 'mobile money', 'mobile-money', '2025-07-24 20:05:29'),
(82, 'cashless payments', 'cashless-payments', '2025-07-24 20:05:29');

--
-- Triggers `tags`
--
DELIMITER $$
CREATE TRIGGER `auto_tag_slug` BEFORE INSERT ON `tags` FOR EACH ROW BEGIN
    SET NEW.tag_slug = LOWER(REPLACE(REPLACE(REPLACE(TRIM(NEW.tag_name), ' ', '-'), '&', 'and'), '?', ''));
END
$$
DELIMITER ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`Admin_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `comment_post_id` (`comment_post_id`);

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
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`message_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`post_id`),
  ADD KEY `post_category_id` (`post_category_id`);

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
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `Admin_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `comment_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `consultation_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `message_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `post_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `tag_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`comment_post_id`) REFERENCES `posts` (`post_id`) ON DELETE CASCADE;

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
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
