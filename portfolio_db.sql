-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Apr 26, 2026 at 06:31 PM
-- Server version: 11.8.3-MariaDB-0+deb13u1 from Debian
-- PHP Version: 8.5.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `portfolio_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `subject`, `message`, `is_read`, `created_at`) VALUES
(1, 't', 'toukirahmed871@gmail.com', 'devoloper', 'Hey Toukir, I am looking for a new job opportunity.', 0, '2026-04-23 07:29:26');

-- --------------------------------------------------------

--
-- Table structure for table `experience`
--

CREATE TABLE `experience` (
  `id` int(11) NOT NULL,
  `type` enum('work','education','certification') NOT NULL,
  `title` varchar(150) NOT NULL,
  `organization` varchar(150) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `current` tinyint(1) DEFAULT 0,
  `description` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `experience`
--

INSERT INTO `experience` (`id`, `type`, `title`, `organization`, `location`, `start_date`, `end_date`, `current`, `description`, `sort_order`) VALUES
(1, 'work', 'Frontend Developer Intern', 'Iching Software Lab', 'Bangladesh', '2025-11-17', '2025-12-24', 0, 'Worked with Vue.js and the Quasar framework to build enterprise-grade frontend features.', 1),
(2, 'education', 'BSc in Computer Science & Engineering', 'Green University of Bangladesh', 'Dhaka', '2022-01-01', '2026-01-30', 0, 'Relevant coursework: Data Structures, Algorithms, OOP, Database Management, Project Management.', 2),
(3, 'certification', 'Java Training Program', 'IIT, Jahangirnagar University (EDGE Project)', 'Dhaka', '2024-11-01', '2025-02-28', 0, '80-hour intensive training on Java programming and software development fundamentals under Bangladesh Computer Council.', 3),
(4, 'education', 'Higher Secondary Certificate', 'Islami University Technical College', 'Tangail', '2018-01-01', '2020-12-31', 0, 'GPA: 4.68', 4),
(5, 'education', 'Secondary School Certificate', 'Anuhala High School', 'Tangail', '2015-01-01', '2017-12-31', 0, 'GPA: 4.67', 5);

-- --------------------------------------------------------

--
-- Table structure for table `page_views`
--

CREATE TABLE `page_views` (
  `id` int(11) NOT NULL,
  `page` varchar(100) NOT NULL,
  `ip_hash` varchar(64) DEFAULT NULL,
  `viewed_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `page_views`
--

INSERT INTO `page_views` (`id`, `page`, `ip_hash`, `viewed_at`) VALUES
(1, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:26:42'),
(2, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:26:42'),
(3, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:41:40'),
(4, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:41:40'),
(5, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:50:34'),
(6, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:50:34'),
(7, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:53:12'),
(8, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:53:12'),
(9, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:58:45'),
(10, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 07:58:45'),
(11, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:01:43'),
(12, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:01:43'),
(13, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:03:42'),
(14, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:03:42'),
(15, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:15:47'),
(16, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:15:47'),
(17, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:16:29'),
(18, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:16:29'),
(19, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:17:00'),
(20, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:17:00'),
(21, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:17:11'),
(22, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:17:11'),
(23, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:20:53'),
(24, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:20:53'),
(25, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:20:55'),
(26, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:20:55'),
(27, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:21:52'),
(28, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:21:52'),
(29, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:24:13'),
(30, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:24:13'),
(31, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:25:44'),
(32, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:25:44'),
(33, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:26:03'),
(34, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:26:03'),
(35, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:28:42'),
(36, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:28:42'),
(37, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:29:36'),
(38, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:29:36'),
(39, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:29:38'),
(40, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:29:38'),
(41, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:31:13'),
(42, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:31:13'),
(43, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:31:45'),
(44, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:31:45'),
(45, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:32:20'),
(46, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 08:32:20'),
(47, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 09:13:40'),
(48, 'home', 'd8b2739e2643e41a7f9cad4e56a4dc7f95f2515e541cd16317ff8a61a40b4a46', '2026-04-23 09:13:40'),
(49, 'home', 'e449700d863ea0626fe820ca38463a1f568b07543aa8a98bab3744f02e832be0', '2026-04-24 18:11:19'),
(50, 'home', 'e449700d863ea0626fe820ca38463a1f568b07543aa8a98bab3744f02e832be0', '2026-04-24 18:11:19'),
(51, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:39:57'),
(52, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:39:57'),
(53, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:47:20'),
(54, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:47:34'),
(55, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:47:34'),
(56, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:50:03'),
(57, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:50:03'),
(58, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:57:34'),
(59, 'home', '7e8f98e24f0048d4b020330559846945f6f1e94deb00ffee99908a15eac944e0', '2026-04-24 22:57:34'),
(60, 'home', '75f47857cdfbef4490781459af6ba5c27ddb497249b9ca62daff91991c5cb177', '2026-04-26 18:01:06'),
(61, 'home', '75f47857cdfbef4490781459af6ba5c27ddb497249b9ca62daff91991c5cb177', '2026-04-26 18:01:06'),
(62, 'home', '75f47857cdfbef4490781459af6ba5c27ddb497249b9ca62daff91991c5cb177', '2026-04-26 18:29:06'),
(63, 'home', '75f47857cdfbef4490781459af6ba5c27ddb497249b9ca62daff91991c5cb177', '2026-04-26 18:29:07');

-- --------------------------------------------------------

--
-- Table structure for table `profile`
--

CREATE TABLE `profile` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `title` varchar(150) NOT NULL,
  `bio` text NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `github` varchar(255) DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `resume_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `profile`
--

INSERT INTO `profile` (`id`, `name`, `title`, `bio`, `email`, `phone`, `address`, `linkedin`, `github`, `avatar_url`, `resume_url`, `created_at`, `updated_at`) VALUES
(1, 'Md Toukir Ahmed', 'Software Developer', 'BSc in Computer Science & Engineering from Green University of Bangladesh. Passionate about building modern web applications. Experienced with React, Spring Boot, PHP, and Vue.js. Completed an internship at Iching Software Lab working with the Quasar framework.', 'toukirahmed876@gmail.com', '01679672058', 'Khanchan, Rupgonj, Narayangonj, Bangladesh', 'https://bd.linkedin.com/in/toukir-ahmed-tousher', 'https://github.com/toukir0x', NULL, NULL, '2026-04-22 10:38:11', '2026-04-23 08:21:47');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `live_url` varchar(255) DEFAULT NULL,
  `github_url` varchar(255) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT 0,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `title`, `description`, `thumbnail`, `live_url`, `github_url`, `featured`, `sort_order`, `created_at`) VALUES
(1, 'MyProfileHub', 'Full-stack skill & project tracker with complete authentication (registration, login, session management) using PHP & MySQL. Dynamic dashboard for managing skills and projects via REST APIs.', NULL, '#', 'https://github.com/toukir0x', 1, 1, '2026-04-22 10:38:11'),
(2, 'Food Delivery App', 'E-commerce food delivery platform with modern responsive UI, cart management, and order flow built entirely in React JS.', NULL, '#', 'https://github.com/toukir0x/Food-Delivary-Sites-React.js-.git', 1, 2, '2026-04-22 10:38:11'),
(3, 'Pabna Bazar', 'Organic products e-commerce shop with clean interface, product filtering, and smooth navigation built with React and TailwindCSS.', NULL, 'https://pabna-bazar.vercel.app/', 'https://github.com/toukir0x/pabna-bazar.git', 1, 3, '2026-04-22 10:38:11'),
(4, 'E-Commerce Clothes Shop', 'Online clothing store with product listing, filtering, and cart functionality using vanilla JavaScript and TailwindCSS.', NULL, 'https://cara-clothes.vercel.app/', 'https://github.com/toukir0x/clothes-E-commarce.git', 0, 4, '2026-04-22 10:38:11'),
(5, 'Weather App', 'Real-time weather application integrating OpenWeather API with a user-friendly responsive interface.', NULL, '#', 'https://github.com/toukir0x/React/tree/React', 0, 5, '2026-04-22 10:38:11'),
(6, 'Health Tracer App', 'Health tracking application with accessible, responsive UI built with HTML, CSS, and Bootstrap.', NULL, 'https://health-tracer.vercel.app/', 'https://github.com/toukir0x/Health-Tracer-App-using-Bootstrap.git', 0, 6, '2026-04-22 10:38:11');

-- --------------------------------------------------------

--
-- Table structure for table `project_tags`
--

CREATE TABLE `project_tags` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `tag` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `project_tags`
--

INSERT INTO `project_tags` (`id`, `project_id`, `tag`) VALUES
(1, 1, 'React JS'),
(2, 1, 'PHP'),
(3, 1, 'MySQL'),
(4, 1, 'nginx'),
(5, 2, 'React JS'),
(6, 2, 'CSS'),
(7, 3, 'React JS'),
(8, 3, 'TailwindCSS'),
(9, 4, 'HTML'),
(10, 4, 'CSS'),
(11, 4, 'JavaScript'),
(12, 4, 'TailwindCSS'),
(13, 5, 'React'),
(14, 5, 'JavaScript'),
(15, 5, 'Weather API'),
(16, 6, 'HTML'),
(17, 6, 'CSS'),
(18, 6, 'Bootstrap');

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `level` tinyint(4) DEFAULT 80 COMMENT '0-100 proficiency',
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`id`, `category_id`, `name`, `level`, `sort_order`) VALUES
(1, 1, 'Java', 85, 1),
(2, 1, 'JavaScript', 90, 2),
(3, 1, 'PHP', 80, 3),
(4, 1, 'Python', 60, 4),
(5, 1, 'C', 70, 5),
(6, 2, 'React JS', 90, 1),
(7, 2, 'Spring Boot', 75, 2),
(8, 2, 'Vue.js', 80, 3),
(9, 2, 'Quasar', 75, 4),
(10, 3, 'HTML', 95, 1),
(11, 3, 'CSS', 90, 2),
(12, 3, 'Bootstrap', 85, 3),
(13, 3, 'TailwindCSS', 88, 4),
(14, 4, 'MySQL', 85, 1),
(15, 4, 'Git', 88, 2),
(16, 4, 'VS Code', 95, 3),
(17, 4, 'LaTeX', 70, 4),
(18, 5, 'Communication', 90, 1),
(19, 5, 'Teamwork', 92, 2),
(20, 5, 'Problem-Solving', 88, 3);

-- --------------------------------------------------------

--
-- Table structure for table `skill_categories`
--

CREATE TABLE `skill_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `icon` varchar(10) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `skill_categories`
--

INSERT INTO `skill_categories` (`id`, `name`, `icon`, `sort_order`) VALUES
(1, 'Languages', '⌨', 1),
(2, 'Frameworks', '⚙', 2),
(3, 'Web', '🌐', 3),
(4, 'Database & Tools', '🗄', 4),
(5, 'Soft Skills', '💡', 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `experience`
--
ALTER TABLE `experience`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `page_views`
--
ALTER TABLE `page_views`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profile`
--
ALTER TABLE `profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `project_tags`
--
ALTER TABLE `project_tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `skill_categories`
--
ALTER TABLE `skill_categories`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `experience`
--
ALTER TABLE `experience`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `page_views`
--
ALTER TABLE `page_views`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `profile`
--
ALTER TABLE `profile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `project_tags`
--
ALTER TABLE `project_tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `skill_categories`
--
ALTER TABLE `skill_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `project_tags`
--
ALTER TABLE `project_tags`
  ADD CONSTRAINT `project_tags_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `skills`
--
ALTER TABLE `skills`
  ADD CONSTRAINT `skills_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `skill_categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
