-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 15, 2026 at 02:23 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `school_management-system`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `route` varchar(255) DEFAULT NULL,
  `method` varchar(255) DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(1, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:10:23'),
(2, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:10:24'),
(3, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:10:25'),
(4, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-02 09:10:35'),
(5, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:10:45'),
(6, 20, 'post_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'POST', '{\"status\":302}', '2026-06-02 09:10:55'),
(7, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:10:55'),
(8, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:11:09'),
(9, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-02 09:11:10'),
(10, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-02 09:11:21'),
(11, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:11:30'),
(12, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:11:33'),
(13, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:11:35'),
(14, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:11:38'),
(15, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:11:43'),
(16, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:11:46'),
(17, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 09:12:11'),
(18, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:12:11'),
(19, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 09:12:37'),
(20, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:12:38'),
(21, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:12:41'),
(22, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:12:43'),
(23, 20, 'post_request', 'chat/start', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/start', 'POST', '{\"status\":302}', '2026-06-02 09:13:02'),
(24, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:13:03'),
(25, 20, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-06-02 09:13:19'),
(26, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:13:20'),
(27, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:13:29'),
(28, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:13:31'),
(29, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:13:43'),
(30, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:13:43'),
(31, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:13:44'),
(32, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:13:47'),
(33, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:13:47'),
(34, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:13:48'),
(35, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-02 09:13:51'),
(36, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-02 09:13:52'),
(37, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:13:54'),
(38, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:13:55'),
(39, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:13:57'),
(40, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:14:01'),
(41, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:14:06'),
(42, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:14:07'),
(43, 1, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-06-02 09:14:24'),
(44, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:14:24'),
(45, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:14:27'),
(46, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:14:31'),
(47, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:14:31'),
(48, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:15:00'),
(49, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:15:00'),
(50, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:15:01'),
(51, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-02 09:15:06'),
(52, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-02 09:15:10'),
(53, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:15:14'),
(54, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:15:16'),
(55, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:15:20'),
(56, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:15:22'),
(57, 3, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:15:38'),
(58, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:15:38'),
(59, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:15:39'),
(60, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:15:41'),
(61, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:15:41'),
(62, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-06-02 09:15:45'),
(63, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:15:48'),
(64, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-06-02 09:15:50'),
(65, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-06-02 09:15:51'),
(66, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-02 09:15:53'),
(67, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:15:59'),
(68, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-02 09:16:01'),
(69, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:16:04'),
(70, 3, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 09:18:23'),
(71, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:18:23'),
(72, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:18:53'),
(73, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:18:53'),
(74, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:18:53'),
(75, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-02 09:18:59'),
(76, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-02 09:19:00'),
(77, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-02 09:19:02'),
(78, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:19:07'),
(79, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-02 09:19:09'),
(80, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:19:10'),
(81, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:19:11'),
(82, 2, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:19:13'),
(83, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:19:21'),
(84, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:19:21'),
(85, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-02 09:19:23'),
(86, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-02 09:19:23'),
(87, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-02 09:19:25'),
(88, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-02 09:19:26'),
(89, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-02 09:19:27'),
(90, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-02 09:19:28'),
(91, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-02 09:19:29'),
(92, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 09:19:31'),
(93, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:19:36'),
(94, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:19:37'),
(95, 2, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:19:44'),
(96, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:20:04'),
(97, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:20:04'),
(98, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:20:04'),
(99, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-02 09:20:18'),
(100, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:20:20'),
(101, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:20:25'),
(102, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:20:32'),
(103, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-02 09:20:33'),
(104, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-02 09:20:35'),
(105, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:20:38'),
(106, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:20:40'),
(107, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:20:43'),
(108, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 09:21:02'),
(109, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:21:02'),
(110, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:39:00'),
(111, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-02 09:39:05'),
(112, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:39:13'),
(113, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:43:44'),
(114, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:43:47'),
(115, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:43:50'),
(116, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:43:56'),
(117, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 09:44:06'),
(118, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:44:06'),
(119, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:44:23'),
(120, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:44:32'),
(121, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:44:32'),
(122, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:44:33'),
(123, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:44:35'),
(124, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:44:36'),
(125, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-02 09:44:40'),
(126, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-02 09:44:42'),
(127, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-02 09:44:43'),
(128, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:44:44'),
(129, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:44:45'),
(130, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:44:47'),
(131, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:44:48'),
(132, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 09:44:49'),
(133, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:44:53'),
(134, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 09:44:54'),
(135, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:44:59'),
(136, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 09:45:29'),
(137, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:45:29'),
(138, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 09:46:16'),
(139, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:46:17'),
(140, 22, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:53:09'),
(141, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:53:09'),
(142, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:53:09'),
(143, 22, 'get_request', 'super-admin/chatbot-conversations', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/chatbot-conversations', 'GET', '{\"status\":200}', '2026-06-02 09:53:22'),
(144, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:53:43'),
(145, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:53:44'),
(146, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:53:45'),
(147, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:53:45'),
(148, 22, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-02 09:53:47'),
(149, 22, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-02 09:53:49'),
(150, 22, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-02 09:53:50'),
(151, 22, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-02 09:53:55'),
(152, 22, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-02 09:53:59'),
(153, 22, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-02 09:54:01'),
(154, 22, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-02 09:54:04'),
(155, 22, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-02 09:54:05'),
(156, 22, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-02 09:54:07'),
(157, 22, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-02 09:54:24'),
(158, 22, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-02 09:54:25'),
(159, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 09:54:26'),
(160, 22, 'get_request', 'fees/summary', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/summary', 'GET', '{\"status\":200}', '2026-06-02 09:54:30'),
(161, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 09:54:37'),
(162, 22, 'get_request', 'fees/defaulters', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/defaulters', 'GET', '{\"status\":200}', '2026-06-02 09:54:38'),
(163, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 09:54:46'),
(164, 22, 'get_request', 'fees/generate', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/generate', 'GET', '{\"status\":200}', '2026-06-02 09:54:48'),
(165, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 09:54:53'),
(166, 22, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 09:55:03'),
(167, 22, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-06-02 09:55:05'),
(168, 22, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 09:55:12'),
(169, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 09:55:15'),
(170, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:56:03'),
(171, 13, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:56:18'),
(172, 13, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:56:19'),
(173, 13, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:56:19'),
(174, 13, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-06-02 09:56:57'),
(175, 22, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 09:59:33'),
(176, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 09:59:33'),
(177, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 09:59:34'),
(178, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 09:59:37'),
(179, 22, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-02 09:59:53'),
(180, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 10:00:02'),
(181, 22, 'delete_request', 'super-admin/users/15', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users/15', 'DELETE', '{\"status\":302}', '2026-06-02 10:00:12'),
(182, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 10:00:12'),
(183, 22, 'delete_request', 'super-admin/users/14', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users/14', 'DELETE', '{\"status\":302}', '2026-06-02 10:00:18'),
(184, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 10:00:18'),
(185, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 10:00:27'),
(186, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 10:00:33'),
(187, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 10:00:37'),
(188, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:00:40'),
(189, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:02:18'),
(190, 22, 'get_request', 'super-admin/chatbot-conversations', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/chatbot-conversations', 'GET', '{\"status\":200}', '2026-06-02 10:02:19'),
(191, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 10:18:45'),
(192, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:18:45'),
(193, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:18:46'),
(194, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 10:18:48'),
(195, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:18:51'),
(196, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:19:08'),
(197, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:19:09'),
(198, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:19:43'),
(199, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:19:44'),
(200, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:20:13'),
(201, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:20:13'),
(202, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:26:41'),
(203, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:26:59'),
(204, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:26:59'),
(205, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:27:37'),
(206, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:27:54'),
(207, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:27:55'),
(208, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:28:10'),
(209, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:28:10'),
(210, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:28:25'),
(211, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:28:25'),
(212, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:28:32'),
(213, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:28:32'),
(214, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-02 10:28:34');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(215, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-02 10:28:35'),
(216, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-02 10:28:37'),
(217, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-02 10:28:38'),
(218, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 10:28:40'),
(219, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:28:42'),
(220, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 10:28:45'),
(221, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-02 10:28:48'),
(222, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:28:53'),
(223, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:28:53'),
(224, 22, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 10:29:18'),
(225, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:29:19'),
(226, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:29:19'),
(227, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-02 10:29:23'),
(228, 22, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-02 10:29:30'),
(229, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 10:29:31'),
(230, 22, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 10:29:32'),
(231, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 10:29:35'),
(232, 22, 'get_request', 'fees/generate', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/generate', 'GET', '{\"status\":200}', '2026-06-02 10:29:38'),
(233, 22, 'post_request', 'fees/generate', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/generate', 'POST', '{\"status\":302}', '2026-06-02 10:31:12'),
(234, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-02 10:31:12'),
(235, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:31:24'),
(236, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:31:24'),
(237, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 10:31:35'),
(238, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:31:35'),
(239, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:31:36'),
(240, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:31:42'),
(241, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:31:42'),
(242, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-02 10:31:43'),
(243, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-02 10:31:44'),
(244, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-02 10:31:45'),
(245, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-02 10:31:46'),
(246, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-02 10:31:47'),
(247, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 10:31:48'),
(248, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:31:50'),
(249, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 10:31:52'),
(250, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:31:53'),
(251, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:31:53'),
(252, 3, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-02 10:32:17'),
(253, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:32:17'),
(254, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:32:17'),
(255, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-02 10:32:20'),
(256, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-02 10:32:30'),
(257, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-06-02 10:32:32'),
(258, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-02 10:32:34'),
(259, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 10:32:36'),
(260, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:32:38'),
(261, 3, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 10:32:39'),
(262, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-06-02 10:32:40'),
(263, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-06-02 10:32:42'),
(264, 3, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-02 10:32:43'),
(265, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:33:02'),
(266, 3, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:33:09'),
(267, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:33:09'),
(268, 3, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-02 10:33:31'),
(269, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-02 10:33:31'),
(270, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-02 10:33:38'),
(271, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-02 10:33:39'),
(272, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-02 10:33:44'),
(273, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-06-02 10:33:44'),
(274, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-06-02 10:33:47'),
(275, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-06-02 10:33:49'),
(276, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 06:08:01'),
(277, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 06:08:02'),
(278, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 06:08:03'),
(279, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 06:08:05'),
(280, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 06:08:05'),
(281, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-03 06:08:07'),
(282, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-03 06:08:08'),
(283, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-03 06:08:11'),
(284, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-03 06:08:13'),
(285, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-03 06:08:15'),
(286, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 06:08:16'),
(287, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 06:08:31'),
(288, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 06:08:31'),
(289, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 06:09:11'),
(290, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 06:09:12'),
(291, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 06:39:27'),
(292, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 06:39:27'),
(293, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 06:39:28'),
(294, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-03 06:39:31'),
(295, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-03 06:39:32'),
(296, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-03 06:39:34'),
(297, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-03 06:39:35'),
(298, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-03 06:39:36'),
(299, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 06:39:37'),
(300, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":500}', '2026-06-03 06:40:19'),
(301, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":500}', '2026-06-03 06:40:21'),
(302, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":500}', '2026-06-03 06:42:32'),
(303, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 06:46:35'),
(304, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-03 06:56:02'),
(305, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 06:56:04'),
(306, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 06:56:04'),
(307, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 06:56:08'),
(308, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 06:56:50'),
(309, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:03:49'),
(310, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:03:59'),
(311, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-03 07:05:00'),
(312, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:05:03'),
(313, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:05:03'),
(314, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:05:07'),
(315, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:05:20'),
(316, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:05:20'),
(317, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:05:43'),
(318, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:05:43'),
(319, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:06:27'),
(320, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:06:27'),
(321, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:07:00'),
(322, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:07:00'),
(323, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:07:10'),
(324, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:07:10'),
(325, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 07:07:43'),
(326, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:07:44'),
(327, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:07:44'),
(328, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-03 07:07:52'),
(329, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-03 07:07:57'),
(330, 2, 'get_request', 'tickets/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/1', 'GET', '{\"status\":200}', '2026-06-03 07:08:01'),
(331, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-03 07:08:17'),
(332, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-03 07:08:28'),
(333, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-03 07:08:31'),
(334, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-03 07:08:38'),
(335, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-03 07:08:40'),
(336, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-03 07:08:52'),
(337, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-03 07:08:57'),
(338, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-03 07:09:00'),
(339, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-03 07:09:03'),
(340, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:09:04'),
(341, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:09:04'),
(342, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-03 07:09:06'),
(343, 2, 'post_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'POST', '{\"status\":302}', '2026-06-03 07:10:13'),
(344, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-03 07:10:13'),
(345, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:10:17'),
(346, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:10:17'),
(347, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 07:10:46'),
(348, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:10:46'),
(349, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:10:46'),
(350, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:10:53'),
(351, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:11:17'),
(352, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:11:17'),
(353, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:12:03'),
(354, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:12:03'),
(355, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:13:43'),
(356, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:13:43'),
(357, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:13:54'),
(358, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:13:55'),
(359, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 07:15:23'),
(360, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:15:23'),
(361, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:15:23'),
(362, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:15:31'),
(363, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:15:42'),
(364, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:15:42'),
(365, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:15:53'),
(366, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:15:53'),
(367, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:17:16'),
(368, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:17:37'),
(369, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:19:08'),
(370, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:19:08'),
(371, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:19:20'),
(372, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:19:20'),
(373, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-03 07:58:11'),
(374, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 07:58:15'),
(375, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 07:58:15'),
(376, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:58:18'),
(377, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 07:58:34'),
(378, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 07:58:34'),
(379, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:00:04'),
(380, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:00:04'),
(381, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:00:34'),
(382, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:00:35'),
(383, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:00:54'),
(384, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:00:54'),
(385, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:01:22'),
(386, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:01:22'),
(387, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:05:46'),
(388, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-03 08:06:29'),
(389, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 08:06:31'),
(390, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 08:06:31'),
(391, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:06:33'),
(392, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:06:51'),
(393, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:06:51'),
(394, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:07:25'),
(395, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:07:26'),
(396, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:07:43'),
(397, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:07:44'),
(398, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:08:00'),
(399, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:08:01'),
(400, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:26:11'),
(401, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:26:12'),
(402, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-03 08:27:55'),
(403, 1, 'get_request', 'test-key', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-key', 'GET', '{\"status\":200}', '2026-06-03 08:28:09'),
(404, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-03 08:28:18'),
(405, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 08:28:24'),
(406, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 08:28:24'),
(407, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:28:27'),
(408, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 08:28:27'),
(409, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:28:29'),
(410, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:28:42'),
(411, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:28:43'),
(412, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:29:04'),
(413, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:29:04'),
(414, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:29:23'),
(415, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:29:23'),
(416, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:30:00'),
(417, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:30:10'),
(418, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:30:10'),
(419, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:30:48'),
(420, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:30:48'),
(421, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:31:16'),
(422, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:31:40'),
(423, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:31:40'),
(424, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:34:16'),
(425, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:34:17'),
(426, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:34:18'),
(427, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:46:40'),
(428, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:55:51'),
(429, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:55:54'),
(430, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:57:00'),
(431, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:57:08');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(432, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:57:08'),
(433, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:57:20'),
(434, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:57:20'),
(435, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:57:30'),
(436, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:57:30'),
(437, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-03 08:58:26'),
(438, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 08:58:29'),
(439, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 08:58:29'),
(440, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:58:33'),
(441, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:58:59'),
(442, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:58:59'),
(443, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:59:13'),
(444, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:59:13'),
(445, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 08:59:27'),
(446, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 08:59:28'),
(447, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 09:00:24'),
(448, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 09:00:24'),
(449, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 09:00:35'),
(450, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 09:00:35'),
(451, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 09:00:48'),
(452, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 09:00:49'),
(453, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 11:27:41'),
(454, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 11:27:41'),
(455, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 11:27:42'),
(456, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:27:44'),
(457, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:27:59'),
(458, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:27:59'),
(459, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:28:20'),
(460, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:28:20'),
(461, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:30:30'),
(462, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:30:30'),
(463, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-03 11:30:56'),
(464, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-03 11:30:58'),
(465, 1, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-06-03 11:31:37'),
(466, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-03 11:31:37'),
(467, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:32:26'),
(468, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:33:03'),
(469, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:33:03'),
(470, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-03 11:35:14'),
(471, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 11:35:45'),
(472, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 11:35:45'),
(473, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-03 11:35:46'),
(474, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-03 11:35:58'),
(475, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-03 11:36:04'),
(476, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-03 11:36:07'),
(477, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-03 11:36:08'),
(478, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-03 11:36:12'),
(479, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-03 11:36:24'),
(480, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-03 11:36:27'),
(481, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:36:29'),
(482, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:36:42'),
(483, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:36:42'),
(484, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:37:42'),
(485, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:37:43'),
(486, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:39:32'),
(487, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:39:32'),
(488, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:40:02'),
(489, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:40:02'),
(490, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-03 11:40:21'),
(491, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-03 11:40:22'),
(492, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-03 11:40:22'),
(493, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:40:24'),
(494, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-03 11:40:25'),
(495, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:40:26'),
(496, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:41:16'),
(497, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:41:17'),
(498, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:42:44'),
(499, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:42:44'),
(500, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:43:47'),
(501, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:43:47'),
(502, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-03 11:44:16'),
(503, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:44:25'),
(504, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-03 11:44:27'),
(505, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:44:39'),
(506, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-03 11:44:45'),
(507, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:44:50'),
(508, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:45:01'),
(509, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:45:01'),
(510, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:45:08'),
(511, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:45:08'),
(512, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:45:43'),
(513, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:45:43'),
(514, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-03 11:45:59'),
(515, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:46:07'),
(516, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:46:12'),
(517, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:46:13'),
(518, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-03 11:47:05'),
(519, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-03 11:47:05'),
(520, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 06:31:23'),
(521, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 06:31:24'),
(522, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-04 06:31:24'),
(523, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 06:31:28'),
(524, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:31:58'),
(525, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:31:59'),
(526, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:01'),
(527, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:02'),
(528, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:03'),
(529, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:05'),
(530, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:07'),
(531, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:10'),
(532, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:12'),
(533, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:13'),
(534, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:14'),
(535, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:15'),
(536, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:16'),
(537, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:17'),
(538, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:18'),
(539, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:19'),
(540, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:20'),
(541, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:21'),
(542, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:22'),
(543, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:23'),
(544, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:24'),
(545, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:25'),
(546, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:25'),
(547, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:27'),
(548, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:27'),
(549, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:28'),
(550, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:30'),
(551, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:31'),
(552, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:31'),
(553, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:32'),
(554, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:33'),
(555, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:34'),
(556, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:35'),
(557, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:36'),
(558, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:37'),
(559, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:38'),
(560, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:39'),
(561, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:40'),
(562, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:41'),
(563, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:42'),
(564, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:43'),
(565, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:44'),
(566, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:45'),
(567, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:46'),
(568, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:46'),
(569, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:32:47'),
(570, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-04 06:32:55'),
(571, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 06:32:57'),
(572, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-04 06:32:57'),
(573, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 06:33:00'),
(574, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:33:19'),
(575, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 06:33:19'),
(576, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:33:42'),
(577, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 06:33:43'),
(578, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 06:34:14'),
(579, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-04 06:34:14'),
(580, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 06:34:39'),
(581, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 06:34:39'),
(582, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-04 06:34:40'),
(583, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 06:35:01'),
(584, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 06:35:11'),
(585, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 06:35:11'),
(586, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 11:34:05'),
(587, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:34:06'),
(588, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:34:07'),
(589, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:34:12'),
(590, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:34:12'),
(591, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-04 11:34:15'),
(592, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-04 11:34:17'),
(593, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-04 11:34:21'),
(594, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-04 11:34:22'),
(595, 2, 'post_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'POST', '{\"status\":302}', '2026-06-04 11:34:35'),
(596, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-04 11:34:35'),
(597, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-04 11:34:38'),
(598, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-04 11:34:48'),
(599, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-04 11:34:51'),
(600, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-04 11:34:59'),
(601, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-04 11:35:09'),
(602, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-04 11:35:12'),
(603, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-04 11:35:16'),
(604, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-04 11:35:24'),
(605, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-04 11:35:27'),
(606, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-04 11:35:30'),
(607, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-06-04 11:35:33'),
(608, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:35:36'),
(609, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:35:36'),
(610, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-04 11:35:38'),
(611, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 11:35:53'),
(612, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:35:54'),
(613, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:35:54'),
(614, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-04 11:35:56'),
(615, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-04 11:36:01'),
(616, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-04 11:36:02'),
(617, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-04 11:36:06'),
(618, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-04 11:36:08'),
(619, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-04 11:36:10'),
(620, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:36:11'),
(621, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-04 11:36:21'),
(622, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:36:26'),
(623, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 11:36:41'),
(624, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:36:42'),
(625, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 11:37:25'),
(626, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:37:26'),
(627, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-04 11:37:42'),
(628, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-04 11:37:44'),
(629, 1, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-06-04 11:37:56'),
(630, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-04 11:37:56'),
(631, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-04 11:38:06'),
(632, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 11:38:24'),
(633, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:38:24'),
(634, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:38:24'),
(635, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-04 11:38:29'),
(636, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-04 11:38:33'),
(637, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-04 11:38:40'),
(638, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-04 11:38:44'),
(639, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-04 11:38:46'),
(640, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-04 11:38:48'),
(641, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-04 11:38:50'),
(642, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-04 11:38:53'),
(643, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:38:55'),
(644, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 11:39:08'),
(645, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:39:08'),
(646, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-04 11:39:16'),
(647, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-04 11:39:17');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(648, 20, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-06-04 11:39:41'),
(649, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-04 11:39:41'),
(650, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:39:45'),
(651, 3, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 11:40:06'),
(652, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:40:06'),
(653, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:40:07'),
(654, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-06-04 11:40:14'),
(655, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-06-04 11:40:16'),
(656, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-06-04 11:40:19'),
(657, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-06-04 11:40:21'),
(658, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-04 11:40:23'),
(659, 3, 'post_request', 'parent/fees/1/receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees/1/receipts', 'POST', '{\"status\":302}', '2026-06-04 11:40:27'),
(660, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-06-04 11:40:28'),
(661, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-04 11:40:35'),
(662, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:40:36'),
(663, 3, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-04 11:40:49'),
(664, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-04 11:40:49'),
(665, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 11:41:17'),
(666, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:41:17'),
(667, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:41:18'),
(668, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-04 11:41:21'),
(669, 20, 'get_request', 'tickets/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/2', 'GET', '{\"status\":200}', '2026-06-04 11:41:26'),
(670, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:41:38'),
(671, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:41:41'),
(672, 22, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-04 11:42:29'),
(673, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-04 11:42:29'),
(674, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:42:30'),
(675, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-04 11:42:33'),
(676, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-04 11:42:49'),
(677, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-04 11:42:55'),
(678, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:42:59'),
(679, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:43:09'),
(680, 22, 'get_request', 'super-admin/chatbot-conversations', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/chatbot-conversations', 'GET', '{\"status\":200}', '2026-06-04 11:43:11'),
(681, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:43:28'),
(682, 22, 'get_request', 'super-admin/tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/tickets', 'GET', '{\"status\":200}', '2026-06-04 11:43:29'),
(683, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-04 11:43:31'),
(684, 22, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-04 11:43:36'),
(685, 22, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-04 11:43:41'),
(686, 22, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-04 11:43:44'),
(687, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-06 05:09:02'),
(688, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-06 05:09:03'),
(689, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-06 05:09:03'),
(690, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-06 05:09:09'),
(691, 2, 'get_request', 'notices/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices/create', 'GET', '{\"status\":200}', '2026-06-06 05:09:26'),
(692, 2, 'post_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'POST', '{\"status\":302}', '2026-06-06 05:13:07'),
(693, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-06 05:13:07'),
(694, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-06 05:13:15'),
(695, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-06 05:13:16'),
(696, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-06 05:13:18'),
(697, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-06 05:13:46'),
(698, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-06 05:13:46'),
(699, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-06 05:13:47'),
(700, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-06 05:13:49'),
(701, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-06 05:13:54'),
(702, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-06 05:14:33'),
(703, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-06 05:14:33'),
(704, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-06 05:14:37'),
(705, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-06 05:15:29'),
(706, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-06 05:15:29'),
(707, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-08 12:54:15'),
(708, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-08 12:54:15'),
(709, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-08 12:54:16'),
(710, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-08 12:54:18'),
(711, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-08 12:54:52'),
(712, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-08 12:54:53'),
(713, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-08 12:55:49'),
(714, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-08 12:55:49'),
(715, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-08 12:56:08'),
(716, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-08 12:56:08'),
(717, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-17 11:16:09'),
(718, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-17 11:16:09'),
(719, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-17 11:16:10'),
(720, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-17 11:16:16'),
(721, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'login', 'POST', '{\"status\":302}', '2026-06-18 06:26:05'),
(722, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'dashboard', 'GET', '{\"status\":302}', '2026-06-18 06:26:06'),
(723, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:26:07'),
(724, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-18 06:26:10'),
(725, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/homework', 'GET', '{\"status\":200}', '2026-06-18 06:26:14'),
(726, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/results', 'GET', '{\"status\":200}', '2026-06-18 06:26:20'),
(727, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-18 06:26:23'),
(728, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'notices', 'GET', '{\"status\":200}', '2026-06-18 06:26:25'),
(729, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'chatbot', 'GET', '{\"status\":200}', '2026-06-18 06:26:28'),
(730, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-18 06:31:46'),
(731, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-18 06:31:47'),
(732, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:31:47'),
(733, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:35:15'),
(734, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:37:39'),
(735, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:37:53'),
(736, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:37:56'),
(737, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:37:59'),
(738, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-18 06:38:01'),
(739, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-18 06:38:25'),
(740, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-18 06:38:40'),
(741, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:38:40'),
(742, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-18 06:38:41'),
(743, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-18 06:38:43'),
(744, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-18 06:38:45'),
(745, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-18 06:38:50'),
(746, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-18 06:39:17'),
(747, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-18 06:39:20'),
(748, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-18 06:39:21'),
(749, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-19 04:32:39'),
(750, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-19 04:32:40'),
(751, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-19 04:32:41'),
(752, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-19 04:32:54'),
(753, 2, 'get_request', 'notices/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices/create', 'GET', '{\"status\":200}', '2026-06-19 04:32:57'),
(754, 2, 'post_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'POST', '{\"status\":302}', '2026-06-19 04:35:08'),
(755, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-19 04:35:10'),
(756, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-19 04:35:36'),
(757, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-19 04:35:37'),
(758, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-19 04:35:44'),
(759, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-19 04:35:44'),
(760, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-19 04:35:46'),
(761, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-19 04:35:50'),
(762, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-19 04:35:51'),
(763, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-19 04:36:05'),
(764, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-19 04:36:05'),
(765, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-19 04:36:06'),
(766, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-19 04:36:10'),
(767, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-23 07:06:08'),
(768, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:06:09'),
(769, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":500}', '2026-06-23 07:06:31'),
(770, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:07:04'),
(771, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:07:20'),
(772, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:07:20'),
(773, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:07:22'),
(774, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:07:23'),
(775, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:07:46'),
(776, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:08:10'),
(777, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-23 07:08:15'),
(778, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:08:26'),
(779, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:08:26'),
(780, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-06-23 07:08:53'),
(781, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:08:59'),
(782, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:09:00'),
(783, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:10:20'),
(784, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-23 07:10:27'),
(785, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-23 07:10:32'),
(786, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-23 07:10:44'),
(787, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-23 07:10:51'),
(788, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-23 07:10:54'),
(789, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-23 07:10:58'),
(790, 1, 'get_request', 'profile', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'profile', 'GET', '{\"status\":200}', '2026-06-23 07:11:07'),
(791, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:11:18'),
(792, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:11:20'),
(793, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:11:40'),
(794, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:11:41'),
(795, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-23 07:12:29'),
(796, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:12:30'),
(797, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:12:31'),
(798, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-23 07:12:34'),
(799, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:13:11'),
(800, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:13:12'),
(801, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:13:13'),
(802, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:13:13'),
(803, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:13:21'),
(804, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:13:21'),
(805, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-23 07:13:46'),
(806, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:13:47'),
(807, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:13:48'),
(808, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-23 07:14:04'),
(809, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-23 07:14:18'),
(810, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-23 07:14:35'),
(811, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-23 07:14:39'),
(812, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-23 07:14:43'),
(813, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-23 07:14:45'),
(814, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-23 07:14:48'),
(815, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-23 07:14:55'),
(816, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-23 07:14:56'),
(817, 20, 'get_request', 'tickets/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/2', 'GET', '{\"status\":200}', '2026-06-23 07:15:00'),
(818, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-23 07:15:10'),
(819, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-23 07:15:17'),
(820, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-23 07:15:43'),
(821, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-23 07:15:44'),
(822, 20, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-23 07:16:27'),
(823, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-23 07:16:28'),
(824, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-23 07:16:41'),
(825, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-23 07:16:44'),
(826, 20, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-06-23 07:17:00'),
(827, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-23 07:17:01'),
(828, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:17:06'),
(829, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-23 07:17:49'),
(830, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:17:49'),
(831, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:17:50'),
(832, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-23 07:17:57'),
(833, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-23 07:18:02'),
(834, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-23 07:18:04'),
(835, 22, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-23 07:18:46'),
(836, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:18:47'),
(837, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:18:47'),
(838, 22, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-23 07:18:55'),
(839, 22, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-23 07:18:57'),
(840, 22, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-23 07:19:00'),
(841, 22, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-23 07:19:03'),
(842, 22, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-23 07:19:05'),
(843, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:19:14'),
(844, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:19:15'),
(845, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'super-admin/users', 'GET', '{\"status\":200}', '2026-06-23 07:19:31'),
(846, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:19:40'),
(847, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:19:41'),
(848, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-23 07:20:19'),
(849, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-23 07:20:20'),
(850, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-23 07:20:20'),
(851, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-23 07:20:26'),
(852, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-23 07:20:30'),
(853, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-23 07:20:32'),
(854, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-23 07:20:34'),
(855, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-23 07:20:35'),
(856, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-23 07:20:42'),
(857, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-23 07:20:44'),
(858, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-23 07:20:46'),
(859, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-23 07:20:50'),
(860, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-23 07:20:54');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(861, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-23 07:22:17'),
(862, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 05:42:16'),
(863, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:42:16'),
(864, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:42:17'),
(865, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:42:26'),
(866, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-25 05:42:28'),
(867, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-25 05:42:30'),
(868, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-25 05:42:34'),
(869, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:42:36'),
(870, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-25 05:42:38'),
(871, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:42:40'),
(872, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-25 05:42:59'),
(873, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:43:06'),
(874, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:43:24'),
(875, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:43:29'),
(876, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:43:33'),
(877, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-25 05:43:42'),
(878, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-25 05:43:44'),
(879, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-25 05:43:46'),
(880, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:43:47'),
(881, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 05:43:48'),
(882, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-25 05:43:51'),
(883, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-06-25 05:43:53'),
(884, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:44:06'),
(885, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:44:07'),
(886, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:44:24'),
(887, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-25 05:44:35'),
(888, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:44:37'),
(889, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:44:44'),
(890, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:44:44'),
(891, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:44:50'),
(892, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-25 05:44:51'),
(893, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-25 05:45:19'),
(894, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-25 05:45:23'),
(895, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 05:45:25'),
(896, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:45:25'),
(897, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 05:45:31'),
(898, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-25 05:45:34'),
(899, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:45:36'),
(900, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:45:36'),
(901, 1, 'get_request', 'profile', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'profile', 'GET', '{\"status\":200}', '2026-06-25 05:45:42'),
(902, 1, 'get_request', 'profile', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'profile', 'GET', '{\"status\":200}', '2026-06-25 05:45:53'),
(903, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:45:58'),
(904, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:45:58'),
(905, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 05:46:02'),
(906, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:46:04'),
(907, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:46:04'),
(908, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 05:46:25'),
(909, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:46:25'),
(910, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:46:25'),
(911, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:46:29'),
(912, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 05:47:54'),
(913, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:47:54'),
(914, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:47:55'),
(915, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:47:58'),
(916, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:48:53'),
(917, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:51:50'),
(918, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:51:53'),
(919, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:51:56'),
(920, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:51:58'),
(921, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:52:09'),
(922, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:53:12'),
(923, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 05:53:34'),
(924, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:53:36'),
(925, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:53:39'),
(926, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:53:40'),
(927, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-25 05:53:41'),
(928, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:53:42'),
(929, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-06-25 05:53:43'),
(930, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-06-25 05:53:44'),
(931, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 05:53:45'),
(932, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 05:53:47'),
(933, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-06-25 05:53:48'),
(934, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 05:54:11'),
(935, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 05:54:12'),
(936, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:54:12'),
(937, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-25 05:54:15'),
(938, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:54:18'),
(939, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:54:57'),
(940, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:55:37'),
(941, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:55:39'),
(942, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:55:41'),
(943, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:55:55'),
(944, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:55:57'),
(945, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:56:02'),
(946, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:56:09'),
(947, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-25 05:56:13'),
(948, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-25 05:56:17'),
(949, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:23'),
(950, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:39'),
(951, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:41'),
(952, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:43'),
(953, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:45'),
(954, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:47'),
(955, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:50'),
(956, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:52'),
(957, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 05:56:56'),
(958, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:57:13'),
(959, 20, 'get_request', 'tickets/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/2', 'GET', '{\"status\":200}', '2026-06-25 05:57:51'),
(960, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:58:06'),
(961, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:58:14'),
(962, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:58:16'),
(963, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:58:19'),
(964, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:58:23'),
(965, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:58:27'),
(966, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 05:58:29'),
(967, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 05:58:50'),
(968, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-25 05:58:52'),
(969, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 05:58:53'),
(970, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-25 06:00:42'),
(971, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-25 06:00:43'),
(972, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-25 06:00:45'),
(973, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:00:46'),
(974, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 06:00:48'),
(975, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 06:02:30'),
(976, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-25 06:02:38'),
(977, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:02:39'),
(978, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 06:02:41'),
(979, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:02:46'),
(980, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 06:03:28'),
(981, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:03:33'),
(982, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-25 06:03:34'),
(983, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-25 06:03:35'),
(984, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-25 06:03:37'),
(985, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 06:03:38'),
(986, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 06:04:12'),
(987, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 06:04:14'),
(988, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 06:04:15'),
(989, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 06:04:35'),
(990, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 06:05:30'),
(991, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:05:38'),
(992, 20, 'get_request', 'notices/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices/create', 'GET', '{\"status\":200}', '2026-06-25 06:06:24'),
(993, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:06:30'),
(994, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:06:44'),
(995, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:07:09'),
(996, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 06:07:10'),
(997, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:07:16'),
(998, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-25 06:07:20'),
(999, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 06:07:25'),
(1000, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:07:32'),
(1001, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-25 06:07:34'),
(1002, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-25 06:07:36'),
(1003, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-06-25 06:07:39'),
(1004, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-06-25 06:07:41'),
(1005, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 06:07:43'),
(1006, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:07:45'),
(1007, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:07:55'),
(1008, 20, 'get_request', 'notices/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices/create', 'GET', '{\"status\":200}', '2026-06-25 06:07:56'),
(1009, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:08:09'),
(1010, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 06:08:43'),
(1011, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:08:43'),
(1012, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:08:44'),
(1013, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-25 06:08:48'),
(1014, 2, 'post_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'POST', '{\"status\":302}', '2026-06-25 06:08:51'),
(1015, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-25 06:08:52'),
(1016, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-25 06:08:53'),
(1017, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-25 06:08:58'),
(1018, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-25 06:09:01'),
(1019, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-25 06:09:02'),
(1020, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-25 06:09:03'),
(1021, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-25 06:09:05'),
(1022, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:09:07'),
(1023, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-25 06:09:08'),
(1024, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-25 06:09:10'),
(1025, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-25 06:09:16'),
(1026, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:09:18'),
(1027, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-25 06:09:20'),
(1028, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 06:09:23'),
(1029, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:09:25'),
(1030, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-06-25 06:09:36'),
(1031, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-06-25 06:09:41'),
(1032, 2, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 06:09:44'),
(1033, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-25 06:09:48'),
(1034, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:09:52'),
(1035, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:09:52'),
(1036, 2, 'get_request', 'profile', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'profile', 'GET', '{\"status\":200}', '2026-06-25 06:09:56'),
(1037, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:10:04'),
(1038, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:10:04'),
(1039, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-25 06:10:06'),
(1040, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-25 06:10:07'),
(1041, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:10:11'),
(1042, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:10:12'),
(1043, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-25 06:10:16'),
(1044, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-25 06:10:40'),
(1045, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-25 06:11:37'),
(1046, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-25 06:11:45'),
(1047, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 06:12:07'),
(1048, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:12:07'),
(1049, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:12:07'),
(1050, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-06-25 06:12:19'),
(1051, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:12:20'),
(1052, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-06-25 06:12:21'),
(1053, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-06-25 06:12:23'),
(1054, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:12:34'),
(1055, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 06:12:55'),
(1056, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:12:55'),
(1057, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:12:55'),
(1058, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-25 06:13:09'),
(1059, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-25 06:13:12'),
(1060, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-25 06:13:13'),
(1061, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-25 06:14:24'),
(1062, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-25 06:14:32'),
(1063, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-25 06:15:09'),
(1064, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-25 06:15:14'),
(1065, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-25 06:15:16'),
(1066, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-25 06:15:18'),
(1067, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-06-25 06:15:22'),
(1068, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-25 06:15:25'),
(1069, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-06-25 06:16:03'),
(1070, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-06-25 06:16:06'),
(1071, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:16:10'),
(1072, 2, 'get_request', 'fees/generate', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/generate', 'GET', '{\"status\":200}', '2026-06-25 06:16:37'),
(1073, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:16:41'),
(1074, 2, 'get_request', 'fees/defaulters', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/defaulters', 'GET', '{\"status\":200}', '2026-06-25 06:16:43');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(1075, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:16:47'),
(1076, 2, 'get_request', 'fees/defaulters', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/defaulters', 'GET', '{\"status\":200}', '2026-06-25 06:16:49'),
(1077, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:16:51'),
(1078, 2, 'get_request', 'fees/summary', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/summary', 'GET', '{\"status\":200}', '2026-06-25 06:16:52'),
(1079, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:16:57'),
(1080, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-25 06:16:59'),
(1081, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-25 06:17:01'),
(1082, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-25 06:17:06'),
(1083, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:17:07'),
(1084, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:17:19'),
(1085, 2, 'get_request', 'fees/generate', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/generate', 'GET', '{\"status\":200}', '2026-06-25 06:17:26'),
(1086, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:17:44'),
(1087, 2, 'get_request', 'fees/generate', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/generate', 'GET', '{\"status\":200}', '2026-06-25 06:17:51'),
(1088, 2, 'get_request', 'fees/generate', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/generate', 'GET', '{\"status\":200}', '2026-06-25 06:18:02'),
(1089, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:18:13'),
(1090, 2, 'get_request', 'fees/defaulters', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/defaulters', 'GET', '{\"status\":200}', '2026-06-25 06:18:14'),
(1091, 2, 'get_request', 'fees/defaulters', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/defaulters', 'GET', '{\"status\":200}', '2026-06-25 06:19:03'),
(1092, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:19:10'),
(1093, 2, 'get_request', 'fees/summary', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/summary', 'GET', '{\"status\":200}', '2026-06-25 06:19:12'),
(1094, 2, 'get_request', 'fees/summary', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/summary', 'GET', '{\"status\":200}', '2026-06-25 06:19:43'),
(1095, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:19:52'),
(1096, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-25 06:19:53'),
(1097, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-25 06:20:56'),
(1098, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-06-25 06:21:01'),
(1099, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-06-25 06:21:03'),
(1100, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-06-25 06:21:06'),
(1101, 2, 'get_request', 'tickets/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/2', 'GET', '{\"status\":200}', '2026-06-25 06:21:09'),
(1102, 2, 'get_request', 'tickets/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/2', 'GET', '{\"status\":200}', '2026-06-25 06:21:58'),
(1103, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:22:17'),
(1104, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-06-25 06:22:20'),
(1105, 2, 'get_request', 'admin/timetable/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable/create', 'GET', '{\"status\":200}', '2026-06-25 06:22:53'),
(1106, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-06-25 06:23:09'),
(1107, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-25 06:23:22'),
(1108, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-25 06:23:31'),
(1109, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-06-25 06:23:39'),
(1110, 2, 'post_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'POST', '{\"status\":302}', '2026-06-25 06:24:09'),
(1111, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-06-25 06:24:09'),
(1112, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-25 06:24:18'),
(1113, 2, 'post_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'POST', '{\"status\":302}', '2026-06-25 06:24:36'),
(1114, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-06-25 06:24:37'),
(1115, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-06-25 06:24:44'),
(1116, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:24:45'),
(1117, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:24:45'),
(1118, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 06:24:54'),
(1119, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:24:54'),
(1120, 1, 'get_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'GET', '{\"status\":302}', '2026-06-25 06:25:01'),
(1121, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:25:04'),
(1122, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:25:08'),
(1123, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:25:09'),
(1124, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-06-25 06:25:26'),
(1125, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:25:26'),
(1126, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:25:27'),
(1127, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-06-25 06:25:32'),
(1128, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-06-25 06:25:34'),
(1129, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 06:25:35'),
(1130, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-25 06:25:54'),
(1131, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 06:25:54'),
(1132, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-25 06:26:28'),
(1133, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 06:26:28'),
(1134, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-25 06:27:36'),
(1135, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 06:27:36'),
(1136, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-25 06:28:24'),
(1137, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 06:28:24'),
(1138, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-06-25 06:29:06'),
(1139, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-06-25 06:29:06'),
(1140, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-06-25 06:29:28'),
(1141, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-06-25 06:29:31'),
(1142, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-06-25 06:29:31'),
(1143, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-06 06:16:05'),
(1144, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:16:06'),
(1145, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:16:07'),
(1146, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-06 06:16:17'),
(1147, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-06 06:16:20'),
(1148, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-06 06:16:22'),
(1149, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-06 06:16:24'),
(1150, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-06 06:17:27'),
(1151, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:17:30'),
(1152, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-06 06:17:35'),
(1153, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:17:37'),
(1154, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:18:38'),
(1155, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-06 06:18:45'),
(1156, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:18:47'),
(1157, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-06 06:18:51'),
(1158, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:19:00'),
(1159, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:19:45'),
(1160, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-06 06:20:14'),
(1161, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:20:14'),
(1162, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-06 06:20:56'),
(1163, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:20:57'),
(1164, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-06 06:21:11'),
(1165, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-06 06:21:13'),
(1166, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-06 06:21:20'),
(1167, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:21:33'),
(1168, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:21:33'),
(1169, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-06 06:22:16'),
(1170, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:22:16'),
(1171, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:22:16'),
(1172, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:22:19'),
(1173, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:22:21'),
(1174, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:22:22'),
(1175, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:22:27'),
(1176, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:23:22'),
(1177, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:23:27'),
(1178, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-06 06:23:32'),
(1179, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-07-06 06:23:34'),
(1180, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:23:36'),
(1181, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:23:44'),
(1182, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:23:47'),
(1183, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-06 06:24:40'),
(1184, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-07-06 06:24:42'),
(1185, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-06 06:24:44'),
(1186, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-07-06 06:24:46'),
(1187, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-07-06 06:24:48'),
(1188, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:24:56'),
(1189, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:24:58'),
(1190, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-06 06:25:03'),
(1191, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-07-06 06:25:03'),
(1192, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-07-06 06:25:04'),
(1193, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-07-06 06:27:19'),
(1194, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:27:21'),
(1195, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-06 06:27:26'),
(1196, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:27:28'),
(1197, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-06 06:27:30'),
(1198, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-07-06 06:27:35'),
(1199, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-07-06 06:27:39'),
(1200, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-06 06:28:25'),
(1201, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:28:29'),
(1202, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:28:35'),
(1203, 2, 'get_request', 'admin/timetable/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable/create', 'GET', '{\"status\":200}', '2026-07-06 06:28:47'),
(1204, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:31:11'),
(1205, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:31:15'),
(1206, 2, 'get_request', 'admin/timetable/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable/create', 'GET', '{\"status\":200}', '2026-07-06 06:31:17'),
(1207, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:31:50'),
(1208, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:32:05'),
(1209, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:32:16'),
(1210, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:32:25'),
(1211, 2, 'get_request', 'teachers/2/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers/2/edit', 'GET', '{\"status\":200}', '2026-07-06 06:32:29'),
(1212, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:32:41'),
(1213, 2, 'get_request', 'students/14/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students/14/edit', 'GET', '{\"status\":200}', '2026-07-06 06:32:43'),
(1214, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:33:09'),
(1215, 2, 'get_request', 'admin/timetable/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable/create', 'GET', '{\"status\":200}', '2026-07-06 06:33:12'),
(1216, 2, 'get_request', 'admin/timetable/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable/create', 'GET', '{\"status\":200}', '2026-07-06 06:33:41'),
(1217, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:33:47'),
(1218, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:34:20'),
(1219, 2, 'post_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'POST', '{\"status\":302}', '2026-07-06 06:34:23'),
(1220, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:34:24'),
(1221, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:34:26'),
(1222, 2, 'delete_request', 'students/14', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students/14', 'DELETE', '{\"status\":302}', '2026-07-06 06:34:36'),
(1223, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:34:36'),
(1224, 2, 'get_request', 'students/13/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students/13/edit', 'GET', '{\"status\":200}', '2026-07-06 06:34:41'),
(1225, 2, 'get_request', 'students/13/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students/13/edit', 'GET', '{\"status\":200}', '2026-07-06 06:36:29'),
(1226, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-06 06:36:33'),
(1227, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:36:35'),
(1228, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-07-06 06:36:36'),
(1229, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-07-06 06:36:38'),
(1230, 2, 'get_request', 'test-marks/3/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks/3/edit', 'GET', '{\"status\":200}', '2026-07-06 06:36:40'),
(1231, 2, 'get_request', 'test-marks/3/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks/3/edit', 'GET', '{\"status\":200}', '2026-07-06 06:37:15'),
(1232, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-07-06 06:37:19'),
(1233, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:37:21'),
(1234, 2, 'get_request', 'teachers/2/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers/2/edit', 'GET', '{\"status\":200}', '2026-07-06 06:37:23'),
(1235, 2, 'get_request', 'teachers/2/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers/2/edit', 'GET', '{\"status\":200}', '2026-07-06 06:39:37'),
(1236, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-07-06 06:39:42'),
(1237, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:39:43'),
(1238, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-06 06:39:44'),
(1239, 2, 'patch_request', 'fees/1/paid', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/1/paid', 'PATCH', '{\"status\":302}', '2026-07-06 06:39:49'),
(1240, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-06 06:39:49'),
(1241, 2, 'patch_request', 'fees/1/unpaid', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/1/unpaid', 'PATCH', '{\"status\":302}', '2026-07-06 06:39:52'),
(1242, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-06 06:39:53'),
(1243, 2, 'get_request', 'fees/summary', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/summary', 'GET', '{\"status\":200}', '2026-07-06 06:39:56'),
(1244, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-07-06 06:40:04'),
(1245, 2, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-07-06 06:40:07'),
(1246, 2, 'get_request', 'tickets/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/2', 'GET', '{\"status\":200}', '2026-07-06 06:40:10'),
(1247, 2, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-06 06:41:32'),
(1248, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:41:34'),
(1249, 2, 'get_request', 'admin/timetable/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable/create', 'GET', '{\"status\":200}', '2026-07-06 06:41:38'),
(1250, 2, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:41:40'),
(1251, 2, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-06 06:42:12'),
(1252, 2, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:42:13'),
(1253, 2, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-06 06:42:34'),
(1254, 2, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:42:34'),
(1255, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-06 06:43:00'),
(1256, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:43:00'),
(1257, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:43:01'),
(1258, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-07-06 06:43:30'),
(1259, 20, 'get_request', 'teacher/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/attendance', 'GET', '{\"status\":200}', '2026-07-06 06:43:34'),
(1260, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-07-06 06:43:37'),
(1261, 20, 'get_request', 'teacher/marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/marks', 'GET', '{\"status\":200}', '2026-07-06 06:43:51'),
(1262, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:43:52'),
(1263, 20, 'get_request', 'teacher/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teacher/fees', 'GET', '{\"status\":200}', '2026-07-06 06:43:54'),
(1264, 20, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-07-06 06:44:03'),
(1265, 20, 'get_request', 'tickets/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets/2', 'GET', '{\"status\":200}', '2026-07-06 06:44:06'),
(1266, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-06 06:44:09'),
(1267, 20, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:44:12'),
(1268, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-06 06:44:23'),
(1269, 22, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-06 06:45:18'),
(1270, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:45:18'),
(1271, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:45:18'),
(1272, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:46:17'),
(1273, 22, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:46:25'),
(1274, 22, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-06 06:46:27'),
(1275, 22, 'get_request', 'students/13/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students/13/edit', 'GET', '{\"status\":200}', '2026-07-06 06:46:30'),
(1276, 22, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-06 06:46:32'),
(1277, 22, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-07-06 06:46:35'),
(1278, 22, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-07-06 06:46:38'),
(1279, 22, 'get_request', 'test-marks/3/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks/3/edit', 'GET', '{\"status\":200}', '2026-07-06 06:46:40'),
(1280, 22, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-07-06 06:46:42'),
(1281, 22, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-06 06:46:45'),
(1282, 22, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-06 06:46:50'),
(1283, 22, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-07-06 06:46:56'),
(1284, 22, 'get_request', 'tickets', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'tickets', 'GET', '{\"status\":200}', '2026-07-06 06:46:58'),
(1285, 22, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-06 06:47:00'),
(1286, 22, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-07-06 06:47:03'),
(1287, 22, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-06 06:47:05'),
(1288, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-07-06 06:47:08');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(1289, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-07-06 06:48:04'),
(1290, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:50:14'),
(1291, 22, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'add-student', 'GET', '{\"status\":200}', '2026-07-06 06:50:22'),
(1292, 22, 'get_request', 'profile', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'profile', 'GET', '{\"status\":200}', '2026-07-06 06:50:34'),
(1293, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:50:37'),
(1294, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:50:38'),
(1295, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:52:56'),
(1296, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-07-06 06:52:59'),
(1297, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-07-06 06:53:07'),
(1298, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-07-06 06:53:19'),
(1299, 22, 'get_request', 'super-admin/chatbot-conversations', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/chatbot-conversations', 'GET', '{\"status\":200}', '2026-07-06 06:54:58'),
(1300, 22, 'get_request', 'super-admin/chatbot-conversations', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/chatbot-conversations', 'GET', '{\"status\":200}', '2026-07-06 06:56:40'),
(1301, 22, 'get_request', 'super-admin/receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/receipts', 'GET', '{\"status\":200}', '2026-07-06 06:56:53'),
(1302, 22, 'get_request', 'super-admin/receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/receipts', 'GET', '{\"status\":200}', '2026-07-06 06:57:35'),
(1303, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 06:57:41'),
(1304, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:57:42'),
(1305, 22, 'get_request', 'super-admin/chatbot-conversations', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/chatbot-conversations', 'GET', '{\"status\":200}', '2026-07-06 06:57:48'),
(1306, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-07-06 06:57:50'),
(1307, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-06 12:07:43'),
(1308, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 12:07:44'),
(1309, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-06 12:07:44'),
(1310, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-06 12:08:15'),
(1311, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-06 12:08:15'),
(1312, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-06 12:08:15'),
(1313, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-07 06:32:58'),
(1314, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:32:58'),
(1315, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:32:59'),
(1316, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-07 06:33:24'),
(1317, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:33:24'),
(1318, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:33:25'),
(1319, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-07 06:45:53'),
(1320, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:45:54'),
(1321, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:45:55'),
(1322, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-07 06:46:17'),
(1323, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-07 06:46:25'),
(1324, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-07 06:46:37'),
(1325, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-07 06:46:45'),
(1326, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-07 06:46:47'),
(1327, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-07 06:46:53'),
(1328, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-07 06:46:54'),
(1329, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-07 06:46:57'),
(1330, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-07 06:48:13'),
(1331, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-07 06:48:15'),
(1332, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:48:36'),
(1333, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:48:37'),
(1334, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-07 06:48:58'),
(1335, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:48:58'),
(1336, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:48:59'),
(1337, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-07 06:49:11'),
(1338, 2, 'post_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'POST', '{\"status\":302}', '2026-07-07 06:49:21'),
(1339, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-07 06:49:22'),
(1340, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:49:25'),
(1341, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:49:25'),
(1342, 2, 'get_request', 'add-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-student', 'GET', '{\"status\":200}', '2026-07-07 06:49:42'),
(1343, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-07 06:49:43'),
(1344, 2, 'get_request', 'students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'students', 'GET', '{\"status\":200}', '2026-07-07 06:49:45'),
(1345, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-07-07 06:49:46'),
(1346, 2, 'get_request', 'add-test-mark', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-test-mark', 'GET', '{\"status\":200}', '2026-07-07 06:49:51'),
(1347, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-07-07 06:49:52'),
(1348, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-07-07 06:49:54'),
(1349, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-07 06:49:57'),
(1350, 2, 'get_request', 'add-homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'add-homework', 'GET', '{\"status\":200}', '2026-07-07 06:49:59'),
(1351, 2, 'get_request', 'test-marks', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'test-marks', 'GET', '{\"status\":200}', '2026-07-07 06:50:01'),
(1352, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-07-07 06:50:04'),
(1353, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-07 06:50:07'),
(1354, 2, 'patch_request', 'fees/1/paid', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees/1/paid', 'PATCH', '{\"status\":302}', '2026-07-07 06:50:12'),
(1355, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-07-07 06:50:12'),
(1356, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-07 06:50:24'),
(1357, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:50:24'),
(1358, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:50:25'),
(1359, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-07 06:50:31'),
(1360, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-07 06:50:38'),
(1361, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-07 06:50:42'),
(1362, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-07 06:50:43'),
(1363, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-07 06:50:45'),
(1364, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-07 06:50:46'),
(1365, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-07 06:50:47'),
(1366, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:50:48'),
(1367, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:50:48'),
(1368, 3, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-07 06:51:08'),
(1369, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:51:08'),
(1370, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:51:09'),
(1371, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-07 06:51:13'),
(1372, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-07 06:51:17'),
(1373, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:51:23'),
(1374, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:51:23'),
(1375, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-07 06:51:26'),
(1376, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-07 06:51:28'),
(1377, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-07-07 06:51:31'),
(1378, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-07 06:51:32'),
(1379, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-07 06:51:40'),
(1380, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-07 06:51:42'),
(1381, 3, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-07 06:51:44'),
(1382, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-07 06:51:45'),
(1383, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-07 06:51:46'),
(1384, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-07 06:51:48'),
(1385, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-07 06:51:51'),
(1386, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-07 06:52:30'),
(1387, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-07 06:52:34'),
(1388, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-07 06:53:15'),
(1389, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-07 06:53:21'),
(1390, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-07 06:54:23'),
(1391, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-07-07 06:54:49'),
(1392, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-07-07 06:55:26'),
(1393, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-07 06:55:33'),
(1394, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-07 06:56:23'),
(1395, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-07 06:56:26'),
(1396, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-07 06:56:29'),
(1397, 3, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-07 06:56:30'),
(1398, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:56:34'),
(1399, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:56:35'),
(1400, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-07 06:56:38'),
(1401, 3, 'post_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'POST', '{\"status\":302}', '2026-07-07 06:56:42'),
(1402, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-07 06:56:42'),
(1403, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-07 06:56:45'),
(1404, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-07 06:56:45'),
(1405, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-07 06:56:47'),
(1406, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-07 06:57:12'),
(1407, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-07 06:57:14'),
(1408, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 06:31:20'),
(1409, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 06:31:21'),
(1410, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 06:31:24'),
(1411, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-10 06:31:50'),
(1412, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-10 06:31:52'),
(1413, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-10 06:31:53'),
(1414, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-10 06:31:55'),
(1415, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-10 06:31:58'),
(1416, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-10 06:31:59'),
(1417, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-10 06:32:01'),
(1418, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 06:32:03'),
(1419, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 06:32:03'),
(1420, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-10 06:32:09'),
(1421, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-10 06:32:11'),
(1422, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-10 06:32:12'),
(1423, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 06:36:15'),
(1424, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 06:36:16'),
(1425, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 06:36:18'),
(1426, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 06:41:15'),
(1427, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 06:41:15'),
(1428, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 06:41:16'),
(1429, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 06:47:23'),
(1430, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 06:47:23'),
(1431, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 06:47:24'),
(1432, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 07:00:19'),
(1433, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:00:20'),
(1434, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:00:20'),
(1435, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 07:01:59'),
(1436, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:01:59'),
(1437, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:02:00'),
(1438, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 07:23:50'),
(1439, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:23:50'),
(1440, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:23:51'),
(1441, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 07:24:27'),
(1442, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:24:28'),
(1443, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:24:28'),
(1444, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:27:04'),
(1445, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 07:27:23'),
(1446, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:27:24'),
(1447, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:27:24'),
(1448, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-10 07:27:43'),
(1449, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:27:44'),
(1450, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:27:45'),
(1451, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-10 07:27:48'),
(1452, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-10 07:27:50'),
(1453, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-10 07:27:55'),
(1454, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-10 07:27:57'),
(1455, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-10 07:27:59'),
(1456, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-10 07:28:00'),
(1457, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-10 07:28:02'),
(1458, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-10 07:28:04'),
(1459, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:28:15'),
(1460, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:28:15'),
(1461, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-10 07:28:21'),
(1462, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-10 07:28:26'),
(1463, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-10 07:28:27'),
(1464, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-10 07:29:08'),
(1465, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-10 07:29:12'),
(1466, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-14 05:32:26'),
(1467, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:32:27'),
(1468, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:32:28'),
(1469, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:32:36'),
(1470, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:32:38'),
(1471, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:32:41'),
(1472, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:32:42'),
(1473, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:37:35'),
(1474, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:40:00'),
(1475, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:40:02'),
(1476, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:40:04'),
(1477, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:40:04'),
(1478, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:40:59'),
(1479, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:41:01'),
(1480, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-14 05:42:11'),
(1481, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:42:30'),
(1482, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-14 05:42:32'),
(1483, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:42:34'),
(1484, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:42:34'),
(1485, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:43:03'),
(1486, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:43:08'),
(1487, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-14 05:43:10'),
(1488, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:43:14'),
(1489, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:43:14'),
(1490, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:44:22'),
(1491, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:44:26'),
(1492, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:44:26'),
(1493, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:44:57'),
(1494, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:44:59'),
(1495, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:45:01'),
(1496, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:45:02'),
(1497, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:45:03'),
(1498, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:45:05');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(1499, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:45:32'),
(1500, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:45:33'),
(1501, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:45:35'),
(1502, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:45:38'),
(1503, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:45:40'),
(1504, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:45:41'),
(1505, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:45:43'),
(1506, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:46:15'),
(1507, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:48:29'),
(1508, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:48:29'),
(1509, 1, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-07-14 05:53:08'),
(1510, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:53:13'),
(1511, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:53:14'),
(1512, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:53:19'),
(1513, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:53:22'),
(1514, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:53:22'),
(1515, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:53:23'),
(1516, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:54:49'),
(1517, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:55:00'),
(1518, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:55:10'),
(1519, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:55:11'),
(1520, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:55:12'),
(1521, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:55:13'),
(1522, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:55:15'),
(1523, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 05:55:41'),
(1524, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 05:55:46'),
(1525, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 05:55:46'),
(1526, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 05:55:47'),
(1527, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-14 05:55:49'),
(1528, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-14 06:00:20'),
(1529, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-14 06:00:28'),
(1530, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-14 06:00:38'),
(1531, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-14 06:00:39'),
(1532, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 06:00:41'),
(1533, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 06:00:41'),
(1534, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-14 06:00:42'),
(1535, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-14 06:00:44'),
(1536, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-14 06:00:45'),
(1537, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-14 06:00:46'),
(1538, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-14 06:00:48'),
(1539, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-14 06:00:50'),
(1540, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-14 06:00:51'),
(1541, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-15 05:54:48'),
(1542, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-15 05:54:49'),
(1543, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-15 05:54:50'),
(1544, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-15 05:54:53'),
(1545, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-15 05:54:55'),
(1546, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-15 05:55:05'),
(1547, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-15 05:55:06'),
(1548, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-15 05:55:08'),
(1549, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-15 05:55:09'),
(1550, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-15 05:55:11'),
(1551, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-15 05:55:26'),
(1552, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-15 05:55:29'),
(1553, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-15 05:55:31'),
(1554, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-15 05:55:35'),
(1555, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-15 05:57:05'),
(1556, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-15 05:57:09'),
(1557, 1, 'get_request', 'profile', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'profile', 'GET', '{\"status\":200}', '2026-07-15 05:57:32'),
(1558, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-15 05:57:45'),
(1559, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-15 05:57:45'),
(1560, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-15 05:57:55'),
(1561, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-15 05:57:57'),
(1562, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-15 05:57:59'),
(1563, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-15 05:57:59'),
(1564, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-15 06:47:23'),
(1565, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-15 06:47:24'),
(1566, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-15 06:47:24'),
(1567, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-15 06:47:28'),
(1568, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-15 06:47:29'),
(1569, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-17 08:41:39'),
(1570, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-17 08:41:40'),
(1571, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-17 08:41:41'),
(1572, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-17 08:41:44'),
(1573, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-17 08:41:45'),
(1574, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-17 08:41:46'),
(1575, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-17 08:41:51'),
(1576, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-17 08:41:54'),
(1577, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-17 08:41:57'),
(1578, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-17 08:41:57'),
(1579, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-17 08:42:14'),
(1580, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-17 08:42:19'),
(1581, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-17 08:42:21'),
(1582, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-17 08:42:53'),
(1583, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-17 08:43:12'),
(1584, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-17 08:43:13'),
(1585, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-17 08:43:34'),
(1586, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-17 08:43:34'),
(1587, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-17 08:43:41'),
(1588, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-17 08:43:41'),
(1589, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-19 05:50:38'),
(1590, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 05:50:39'),
(1591, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 05:50:40'),
(1592, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-19 05:56:01'),
(1593, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 05:56:03'),
(1594, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 05:56:03'),
(1595, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 05:56:22'),
(1596, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 05:56:57'),
(1597, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-19 05:57:05'),
(1598, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 05:57:07'),
(1599, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 05:57:08'),
(1600, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-19 05:57:10'),
(1601, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 05:57:12'),
(1602, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 05:57:12'),
(1603, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-19 06:15:10'),
(1604, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:15:10'),
(1605, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:15:11'),
(1606, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:15:24'),
(1607, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:15:43'),
(1608, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:16:21'),
(1609, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:16:24'),
(1610, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:19:55'),
(1611, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-19 06:26:06'),
(1612, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:26:06'),
(1613, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:26:07'),
(1614, 1, 'get_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'GET', '{\"status\":302}', '2026-07-19 06:26:07'),
(1615, 1, 'get_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'GET', '{\"status\":302}', '2026-07-19 06:26:08'),
(1616, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:26:08'),
(1617, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:26:08'),
(1618, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:26:12'),
(1619, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:26:24'),
(1620, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:26:25'),
(1621, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:27:46'),
(1622, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:27:49'),
(1623, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-19 06:27:59'),
(1624, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:27:59'),
(1625, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:28:47'),
(1626, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:28:52'),
(1627, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-19 06:29:12'),
(1628, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:29:12'),
(1629, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:29:16'),
(1630, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:29:17'),
(1631, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-19 06:29:18'),
(1632, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-19 06:29:20'),
(1633, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:29:22'),
(1634, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:29:22'),
(1635, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-19 06:30:10'),
(1636, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:30:10'),
(1637, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:30:11'),
(1638, 20, 'get_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'GET', '{\"status\":302}', '2026-07-19 06:30:12'),
(1639, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:30:12'),
(1640, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:30:12'),
(1641, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-19 06:30:26'),
(1642, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:30:26'),
(1643, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-19 06:30:39'),
(1644, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-19 06:30:41'),
(1645, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-19 06:30:41'),
(1646, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-19 06:30:43'),
(1647, 20, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-07-19 06:31:09'),
(1648, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-19 06:31:10'),
(1649, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:31:13'),
(1650, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-19 06:31:28'),
(1651, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:31:29'),
(1652, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:31:29'),
(1653, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-19 06:31:41'),
(1654, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-19 06:31:44'),
(1655, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-19 06:31:48'),
(1656, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-19 06:31:50'),
(1657, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-19 06:34:15'),
(1658, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:34:15'),
(1659, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:34:16'),
(1660, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-19 06:34:19'),
(1661, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-19 06:34:34'),
(1662, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:34:38'),
(1663, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:34:39'),
(1664, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-19 06:34:41'),
(1665, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 06:35:03'),
(1666, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 06:35:03'),
(1667, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-19 09:20:57'),
(1668, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-19 09:20:58'),
(1669, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-19 09:21:00'),
(1670, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-19 09:21:03'),
(1671, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-19 09:21:07'),
(1672, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-19 09:21:12'),
(1673, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-19 09:21:14'),
(1674, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-19 09:21:15'),
(1675, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-19 09:21:50'),
(1676, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-19 09:21:51'),
(1677, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-19 09:47:44'),
(1678, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-19 09:47:56'),
(1679, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-19 09:47:56'),
(1680, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-19 09:48:34'),
(1681, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-19 09:48:34'),
(1682, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-19 09:49:00'),
(1683, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-19 09:49:01'),
(1684, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-20 05:56:30'),
(1685, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 05:56:32'),
(1686, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 05:56:34'),
(1687, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'login', 'POST', '{\"status\":302}', '2026-07-20 05:57:42'),
(1688, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-20 05:57:43'),
(1689, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/homework', 'GET', '{\"status\":200}', '2026-07-20 05:57:48'),
(1690, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-20 05:57:52'),
(1691, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 05:58:19'),
(1692, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 05:58:19'),
(1693, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-20 05:58:21'),
(1694, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-20 05:58:23'),
(1695, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-20 05:58:25'),
(1696, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 05:58:27'),
(1697, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 05:58:28'),
(1698, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-20 05:58:30'),
(1699, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-20 05:58:31'),
(1700, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-20 06:01:46'),
(1701, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-20 06:02:01'),
(1702, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-20 06:02:06'),
(1703, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-20 06:02:10'),
(1704, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-20 06:02:11'),
(1705, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-20 06:02:16'),
(1706, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-20 06:04:14'),
(1707, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-20 06:04:31'),
(1708, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-20 06:04:33');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(1709, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-20 06:04:35'),
(1710, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:04:40'),
(1711, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:04:44'),
(1712, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-20 06:05:28'),
(1713, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 06:05:28'),
(1714, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-20 06:05:29'),
(1715, 20, 'get_request', 'teacher/students', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/students', 'GET', '{\"status\":200}', '2026-07-20 06:05:43'),
(1716, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:05:58'),
(1717, 20, 'get_request', 'notices/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices/create', 'GET', '{\"status\":200}', '2026-07-20 06:06:10'),
(1718, 20, 'post_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'POST', '{\"status\":302}', '2026-07-20 06:06:45'),
(1719, 20, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:06:45'),
(1720, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-20 06:07:11'),
(1721, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 06:07:11'),
(1722, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 06:07:12'),
(1723, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:07:15'),
(1724, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-20 06:07:24'),
(1725, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:07:25'),
(1726, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:09:19'),
(1727, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:09:27'),
(1728, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:09:30'),
(1729, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:09:31'),
(1730, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:14:55'),
(1731, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-20 06:15:17'),
(1732, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:15:19'),
(1733, 16, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-20 06:15:58'),
(1734, 16, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 06:15:58'),
(1735, 16, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 06:15:59'),
(1736, 16, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-20 06:16:04'),
(1737, 16, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-20 06:16:08'),
(1738, 16, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:16:09'),
(1739, 16, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-20 06:16:26'),
(1740, 16, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:16:26'),
(1741, 16, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-20 06:16:43'),
(1742, 16, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:16:44'),
(1743, 16, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 06:16:58'),
(1744, 16, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 06:16:59'),
(1745, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-20 06:17:13'),
(1746, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 06:17:13'),
(1747, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 06:17:14'),
(1748, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:17:26'),
(1749, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-20 06:17:37'),
(1750, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-20 06:20:32'),
(1751, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-20 06:21:00'),
(1752, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-20 06:21:10'),
(1753, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-20 06:23:41'),
(1754, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-20 06:24:13'),
(1755, 1, 'post_request', 'chat/1/messages', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1/messages', 'POST', '{\"status\":302}', '2026-07-20 06:24:44'),
(1756, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-20 06:24:44'),
(1757, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-20 06:24:51'),
(1758, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-20 06:24:54'),
(1759, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-20 06:24:59'),
(1760, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-20 06:25:03'),
(1761, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-20 06:25:03'),
(1762, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-21 06:08:37'),
(1763, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-21 06:08:38'),
(1764, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:08:40'),
(1765, 1, 'get_request', 'student/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:08:59'),
(1766, 1, 'get_request', 'student/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/homework', 'GET', '{\"status\":200}', '2026-07-21 06:09:01'),
(1767, 1, 'get_request', 'student/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/results', 'GET', '{\"status\":200}', '2026-07-21 06:09:02'),
(1768, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-07-21 06:09:04'),
(1769, 1, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-21 06:09:07'),
(1770, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:09:12'),
(1771, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:09:34'),
(1772, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:09:35'),
(1773, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:10:05'),
(1774, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:10:05'),
(1775, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:10:29'),
(1776, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:10:29'),
(1777, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:11:29'),
(1778, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:11:30'),
(1779, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:13:09'),
(1780, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:13:09'),
(1781, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:13:30'),
(1782, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:13:30'),
(1783, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:14:18'),
(1784, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:14:18'),
(1785, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-07-21 06:15:19'),
(1786, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:15:19'),
(1787, 1, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-21 06:16:15'),
(1788, 1, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-07-21 06:16:17'),
(1789, 3, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-21 06:16:40'),
(1790, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-21 06:16:40'),
(1791, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:16:41'),
(1792, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-21 06:20:50'),
(1793, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:20:54'),
(1794, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-07-21 06:20:55'),
(1795, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-21 06:20:57'),
(1796, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:20:59'),
(1797, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-21 06:21:04'),
(1798, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:21:04'),
(1799, 3, 'get_request', 'parent/link-student', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/link-student', 'GET', '{\"status\":200}', '2026-07-21 06:21:12'),
(1800, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:21:13'),
(1801, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-21 06:21:16'),
(1802, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:21:16'),
(1803, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:22:25'),
(1804, 3, 'get_request', 'parent/student/1/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/student/1/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:22:42'),
(1805, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-21 06:22:44'),
(1806, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:22:44'),
(1807, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:27:36'),
(1808, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:28:00'),
(1809, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-21 06:28:03'),
(1810, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:28:04'),
(1811, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:28:06'),
(1812, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-21 06:28:11'),
(1813, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:28:13'),
(1814, 3, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-21 06:28:21'),
(1815, 3, 'get_request', 'parent/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/dashboard', 'GET', '{\"status\":200}', '2026-07-21 06:28:21'),
(1816, 3, 'get_request', 'parent/attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/attendance', 'GET', '{\"status\":200}', '2026-07-21 06:28:24'),
(1817, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-21 06:28:47'),
(1818, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-21 06:31:23'),
(1819, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-21 06:31:43'),
(1820, 3, 'get_request', 'parent/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/homework', 'GET', '{\"status\":200}', '2026-07-21 06:31:50'),
(1821, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-07-21 06:31:59'),
(1822, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-07-21 06:32:15'),
(1823, 3, 'get_request', 'parent/results', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/results', 'GET', '{\"status\":200}', '2026-07-21 06:35:53'),
(1824, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-21 06:36:15'),
(1825, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-21 06:40:54'),
(1826, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-21 06:40:59'),
(1827, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-21 06:41:05'),
(1828, 3, 'get_request', 'parent/fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'parent/fees', 'GET', '{\"status\":200}', '2026-07-21 06:41:14'),
(1829, 3, 'get_request', 'notices', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'notices', 'GET', '{\"status\":200}', '2026-07-21 06:41:36'),
(1830, 3, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-07-21 06:41:42'),
(1831, 3, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-21 06:41:44'),
(1832, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-31 08:06:43'),
(1833, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-31 08:06:44'),
(1834, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-07-31 08:06:44'),
(1835, 1, 'get_request', 'student/monthly-planners', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'student/monthly-planners', 'GET', '{\"status\":200}', '2026-07-31 08:06:50'),
(1836, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-07-31 08:07:26'),
(1837, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-07-31 08:07:27'),
(1838, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-31 08:07:27'),
(1839, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-07-31 08:07:37'),
(1840, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-07-31 08:07:41'),
(1841, 20, 'get_request', 'teacher/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/timetable', 'GET', '{\"status\":200}', '2026-07-31 08:07:45'),
(1842, 20, 'get_request', 'teacher/monthly-planners', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/monthly-planners', 'GET', '{\"status\":200}', '2026-07-31 08:07:54'),
(1843, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-07-31 08:08:01'),
(1844, 20, 'get_request', 'teacher/monthly-planners', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'teacher/monthly-planners', 'GET', '{\"status\":200}', '2026-07-31 08:08:22'),
(1845, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-08-15 06:21:20'),
(1846, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 06:21:21'),
(1847, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:21:23'),
(1848, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:21:31'),
(1849, 20, 'get_request', 'chat', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'chat', 'GET', '{\"status\":200}', '2026-08-15 06:21:36'),
(1850, 20, 'get_request', 'chat/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'chat/1', 'GET', '{\"status\":200}', '2026-08-15 06:21:38'),
(1851, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:21:43'),
(1852, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:21:51'),
(1853, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-08-15 06:26:26'),
(1854, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-08-15 06:27:24'),
(1855, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-08-15 06:27:30'),
(1856, 20, 'get_request', 'teacher/homework', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/homework', 'GET', '{\"status\":200}', '2026-08-15 06:27:37'),
(1857, 20, 'get_request', 'teacher/monthly-planners', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners', 'GET', '{\"status\":200}', '2026-08-15 06:27:48'),
(1858, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:27:52'),
(1859, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:27:58'),
(1860, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:29:11'),
(1861, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:31:56'),
(1862, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:37:13'),
(1863, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:37:19'),
(1864, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:37:32'),
(1865, 20, 'get_request', '/', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '/', 'GET', '{\"status\":200}', '2026-08-15 06:38:05'),
(1866, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 06:38:10'),
(1867, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:38:10'),
(1868, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:38:13'),
(1869, 2, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-08-15 06:43:34'),
(1870, 2, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 06:43:34'),
(1871, 2, 'get_request', 'admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'admin/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:43:35'),
(1872, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-08-15 06:43:44'),
(1873, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-08-15 06:43:57'),
(1874, 2, 'get_request', 'teachers/2/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teachers/2/edit', 'GET', '{\"status\":200}', '2026-08-15 06:44:02'),
(1875, 2, 'put_request', 'teachers/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teachers/2', 'PUT', '{\"status\":302}', '2026-08-15 06:44:24'),
(1876, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-08-15 06:44:24'),
(1877, 2, 'get_request', 'fees', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'fees', 'GET', '{\"status\":200}', '2026-08-15 06:44:48'),
(1878, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-08-15 06:44:53'),
(1879, 2, 'get_request', 'admin/timetable/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'admin/timetable/create', 'GET', '{\"status\":200}', '2026-08-15 06:45:16'),
(1880, 2, 'post_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'admin/timetable', 'POST', '{\"status\":302}', '2026-08-15 06:47:24'),
(1881, 2, 'get_request', 'admin/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'admin/timetable', 'GET', '{\"status\":200}', '2026-08-15 06:47:25'),
(1882, 2, 'get_request', 'receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'receipts', 'GET', '{\"status\":200}', '2026-08-15 06:47:35'),
(1883, 2, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-08-15 06:47:38'),
(1884, 2, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-08-15 06:47:44'),
(1885, 22, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-08-15 06:48:52'),
(1886, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 06:48:52'),
(1887, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:48:53'),
(1888, 22, 'get_request', 'attendance', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'attendance', 'GET', '{\"status\":200}', '2026-08-15 06:48:58'),
(1889, 22, 'get_request', 'teachers', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teachers', 'GET', '{\"status\":200}', '2026-08-15 06:49:06'),
(1890, 22, 'get_request', 'super-admin/receipts', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'super-admin/receipts', 'GET', '{\"status\":200}', '2026-08-15 06:49:17'),
(1891, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 06:49:21'),
(1892, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:49:21'),
(1893, 22, 'get_request', 'super-admin/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'super-admin/users', 'GET', '{\"status\":200}', '2026-08-15 06:49:27'),
(1894, 22, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 06:49:51'),
(1895, 22, 'get_request', 'super-admin/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'super-admin/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:49:52'),
(1896, 20, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-08-15 06:50:18'),
(1897, 20, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 06:50:18'),
(1898, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-08-15 06:50:19'),
(1899, 20, 'get_request', 'teacher/monthly-planners/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/create', 'GET', '{\"status\":200}', '2026-08-15 06:50:25'),
(1900, 20, 'post_request', 'teacher/monthly-planners', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners', 'POST', '{\"status\":302}', '2026-08-15 06:50:31'),
(1901, 20, 'get_request', 'teacher/monthly-planners/1/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/1/edit', 'GET', '{\"status\":200}', '2026-08-15 06:50:32'),
(1902, 20, 'put_request', 'teacher/monthly-planners/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/1', 'PUT', '{\"status\":302}', '2026-08-15 07:19:18'),
(1903, 20, 'get_request', 'teacher/monthly-planners/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/monthly-planners/1', 'GET', '{\"status\":200}', '2026-08-15 07:19:18'),
(1904, 20, 'get_request', 'teacher/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'teacher/dashboard', 'GET', '{\"status\":200}', '2026-08-15 07:19:39'),
(1905, 1, 'post_request', 'login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'login', 'POST', '{\"status\":302}', '2026-08-15 07:19:51'),
(1906, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 07:19:51'),
(1907, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-08-15 07:19:52'),
(1908, 1, 'get_request', 'student/monthly-planners', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/monthly-planners', 'GET', '{\"status\":200}', '2026-08-15 07:19:55'),
(1909, 1, 'get_request', 'student/monthly-planners/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/monthly-planners/1', 'GET', '{\"status\":200}', '2026-08-15 07:20:26'),
(1910, 1, 'get_request', 'student/timetable', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/timetable', 'GET', '{\"status\":200}', '2026-08-15 07:20:34'),
(1911, 1, 'get_request', 'student/monthly-planners', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/monthly-planners', 'GET', '{\"status\":200}', '2026-08-15 07:20:42'),
(1912, 1, 'get_request', 'student/monthly-planners/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/monthly-planners/1', 'GET', '{\"status\":200}', '2026-08-15 07:20:49'),
(1913, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 07:20:58'),
(1914, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-08-15 07:20:58'),
(1915, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-08-15 07:21:12'),
(1916, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-08-15 07:21:25'),
(1917, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-08-15 07:21:26'),
(1918, 1, 'post_request', 'chatbot/ask', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'chatbot/ask', 'POST', '{\"status\":302}', '2026-08-15 07:22:13');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `ip_address`, `user_agent`, `route`, `method`, `metadata`, `created_at`) VALUES
(1919, 1, 'get_request', 'chatbot', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'chatbot', 'GET', '{\"status\":200}', '2026-08-15 07:22:13'),
(1920, 1, 'get_request', 'dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'dashboard', 'GET', '{\"status\":302}', '2026-08-15 07:22:28'),
(1921, 1, 'get_request', 'student/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'student/dashboard', 'GET', '{\"status\":200}', '2026-08-15 07:22:28');

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `marked_by` bigint(20) UNSIGNED DEFAULT NULL,
  `date` date NOT NULL,
  `status` enum('present','absent') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `student_id`, `teacher_id`, `marked_by`, `date`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL, '2026-04-10', 'present', '2026-04-10 07:51:39', '2026-04-10 07:51:39'),
(2, 3, NULL, NULL, '2026-04-10', 'absent', '2026-04-10 07:51:39', '2026-04-10 07:51:39'),
(3, 1, NULL, NULL, '2026-04-14', 'present', '2026-04-14 05:21:44', '2026-04-14 05:21:44'),
(4, 3, NULL, NULL, '2026-04-14', 'present', '2026-04-14 05:21:44', '2026-04-14 05:21:44'),
(7, 4, NULL, NULL, '2026-04-14', 'present', '2026-04-14 05:52:38', '2026-04-14 05:52:38'),
(11, 5, NULL, NULL, '2026-04-14', 'present', '2026-04-14 12:00:18', '2026-04-14 12:00:18'),
(12, 1, NULL, NULL, '2026-04-15', 'present', '2026-04-15 06:41:53', '2026-04-15 06:41:53'),
(13, 3, NULL, NULL, '2026-04-15', 'present', '2026-04-15 06:41:53', '2026-04-15 06:41:53'),
(14, 4, NULL, NULL, '2026-04-15', 'present', '2026-04-15 06:41:53', '2026-04-15 06:41:53'),
(15, 5, NULL, NULL, '2026-04-15', 'present', '2026-04-15 06:41:53', '2026-04-15 06:41:53'),
(16, 6, NULL, NULL, '2026-04-15', 'present', '2026-04-15 06:41:53', '2026-04-15 06:41:53'),
(17, 7, NULL, NULL, '2026-04-15', 'present', '2026-04-15 07:05:02', '2026-04-15 07:05:02'),
(18, 1, NULL, NULL, '2026-04-20', 'present', '2026-04-20 10:44:32', '2026-04-20 10:44:32'),
(19, 3, NULL, NULL, '2026-04-20', 'present', '2026-04-20 10:44:32', '2026-04-20 10:44:32'),
(20, 4, NULL, NULL, '2026-04-20', 'present', '2026-04-20 10:44:32', '2026-04-20 10:44:32'),
(21, 5, NULL, NULL, '2026-04-20', 'present', '2026-04-20 10:44:32', '2026-04-20 10:44:32'),
(22, 6, NULL, NULL, '2026-04-20', 'absent', '2026-04-20 10:44:32', '2026-04-20 10:44:32'),
(23, 7, NULL, NULL, '2026-04-20', 'absent', '2026-04-20 10:44:32', '2026-04-20 10:44:32'),
(24, 1, NULL, NULL, '2026-05-05', 'present', '2026-05-05 05:13:16', '2026-05-05 05:13:16'),
(25, 3, NULL, NULL, '2026-05-05', 'present', '2026-05-05 05:13:16', '2026-05-05 05:13:16'),
(26, 4, NULL, NULL, '2026-05-05', 'absent', '2026-05-05 05:13:16', '2026-05-05 05:13:16'),
(27, 5, NULL, NULL, '2026-05-05', 'present', '2026-05-05 05:13:16', '2026-05-05 05:13:16'),
(28, 6, NULL, NULL, '2026-05-05', 'present', '2026-05-05 05:13:16', '2026-05-05 05:13:16'),
(29, 7, NULL, NULL, '2026-05-05', 'absent', '2026-05-05 05:13:16', '2026-05-05 05:13:16'),
(30, 9, NULL, NULL, '2026-05-05', 'present', '2026-05-05 05:35:31', '2026-05-05 05:35:31'),
(31, 10, NULL, NULL, '2026-05-05', 'present', '2026-05-05 05:48:57', '2026-05-05 05:48:57'),
(32, 1, NULL, NULL, '2026-05-06', 'present', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(33, 3, NULL, NULL, '2026-05-06', 'absent', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(34, 4, NULL, NULL, '2026-05-06', 'present', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(35, 5, NULL, NULL, '2026-05-06', 'present', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(36, 6, NULL, NULL, '2026-05-06', 'absent', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(37, 7, NULL, NULL, '2026-05-06', 'absent', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(38, 9, NULL, NULL, '2026-05-06', 'present', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(39, 10, NULL, NULL, '2026-05-06', 'present', '2026-05-06 02:58:28', '2026-05-06 02:58:28'),
(40, 1, NULL, NULL, '2026-05-08', 'absent', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(41, 3, NULL, NULL, '2026-05-08', 'present', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(42, 4, NULL, NULL, '2026-05-08', 'absent', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(43, 5, NULL, NULL, '2026-05-08', 'present', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(44, 6, NULL, NULL, '2026-05-08', 'present', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(45, 7, NULL, NULL, '2026-05-08', 'absent', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(46, 9, NULL, NULL, '2026-05-08', 'absent', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(47, 10, NULL, NULL, '2026-05-08', 'present', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(48, 13, NULL, NULL, '2026-05-08', 'present', '2026-05-08 07:09:32', '2026-05-08 07:09:32'),
(49, 1, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(50, 3, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(51, 4, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(52, 5, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(53, 6, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(54, 7, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(55, 9, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(56, 10, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(57, 13, NULL, NULL, '2026-05-09', 'present', '2026-05-09 07:30:59', '2026-05-09 07:30:59'),
(58, 1, 2, 20, '2026-06-02', 'present', '2026-06-02 06:40:22', '2026-06-02 09:10:55'),
(59, 3, 2, 20, '2026-06-02', 'present', '2026-06-02 06:40:22', '2026-06-02 09:10:55'),
(60, 4, 2, 20, '2026-06-02', 'absent', '2026-06-02 06:40:22', '2026-06-02 09:10:55'),
(61, 5, 2, 20, '2026-06-02', 'present', '2026-06-02 06:40:22', '2026-06-02 09:10:55'),
(62, 6, 2, 20, '2026-06-02', 'present', '2026-06-02 06:40:22', '2026-06-02 09:10:55'),
(63, 7, NULL, NULL, '2026-06-02', 'present', '2026-06-02 06:40:22', '2026-06-02 06:40:22'),
(64, 9, 2, 20, '2026-06-02', 'absent', '2026-06-02 06:40:22', '2026-06-02 09:10:55'),
(65, 10, 2, 20, '2026-06-02', 'present', '2026-06-02 06:40:22', '2026-06-02 09:10:55'),
(66, 13, NULL, NULL, '2026-06-02', 'absent', '2026-06-02 06:40:22', '2026-06-02 06:40:22'),
(67, 1, NULL, NULL, '2026-06-04', 'present', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(68, 3, NULL, NULL, '2026-06-04', 'present', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(69, 4, NULL, NULL, '2026-06-04', 'present', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(70, 5, NULL, NULL, '2026-06-04', 'present', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(71, 6, NULL, NULL, '2026-06-04', 'present', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(72, 7, NULL, NULL, '2026-06-04', 'absent', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(73, 9, NULL, NULL, '2026-06-04', 'absent', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(74, 10, NULL, NULL, '2026-06-04', 'present', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(75, 13, NULL, NULL, '2026-06-04', 'present', '2026-06-04 11:34:35', '2026-06-04 11:34:35'),
(76, 1, NULL, NULL, '2026-06-25', 'absent', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(77, 3, NULL, NULL, '2026-06-25', 'present', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(78, 4, NULL, NULL, '2026-06-25', 'present', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(79, 5, NULL, NULL, '2026-06-25', 'present', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(80, 6, NULL, NULL, '2026-06-25', 'present', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(81, 7, NULL, NULL, '2026-06-25', 'absent', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(82, 9, NULL, NULL, '2026-06-25', 'absent', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(83, 10, NULL, NULL, '2026-06-25', 'present', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(84, 13, NULL, NULL, '2026-06-25', 'present', '2026-06-25 06:24:36', '2026-06-25 06:24:36'),
(86, 1, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(87, 3, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(88, 4, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(89, 5, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(90, 6, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(91, 7, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(92, 9, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(93, 10, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21'),
(94, 13, NULL, NULL, '2026-07-07', 'present', '2026-07-07 06:49:21', '2026-07-07 06:49:21');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-ayaan@gmail.com|127.0.0.1', 'i:1;', 1784546204),
('laravel-cache-ayaan@gmail.com|127.0.0.1:timer', 'i:1784546204;', 1784546204),
('laravel-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:0:{}s:11:\"permissions\";a:0:{}s:5:\"roles\";a:0:{}}', 1786880855);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_conversations`
--

CREATE TABLE `chatbot_conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `mode` varchar(255) NOT NULL DEFAULT 'general',
  `title` varchar(255) DEFAULT NULL,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chatbot_conversations`
--

INSERT INTO `chatbot_conversations` (`id`, `user_id`, `mode`, `title`, `last_message_at`, `created_at`, `updated_at`) VALUES
(1, 20, 'teacher', 'School Assistant', '2026-06-23 07:16:27', '2026-06-02 09:11:46', '2026-06-23 07:16:27'),
(2, 1, 'student', 'School Assistant', '2026-08-15 07:22:13', '2026-06-02 09:13:57', '2026-08-15 07:22:13'),
(3, 3, 'parent', 'School Assistant', '2026-06-04 11:40:49', '2026-06-02 09:16:04', '2026-06-04 11:40:49'),
(4, 2, 'admin', 'School Assistant', '2026-07-06 06:42:34', '2026-06-02 09:19:13', '2026-07-06 06:42:34'),
(5, 22, 'super_admin', 'School Assistant', '2026-06-02 09:55:12', '2026-06-02 09:55:12', '2026-06-02 09:55:12'),
(6, 16, 'student', 'School Assistant', '2026-07-20 06:16:43', '2026-07-20 06:16:09', '2026-07-20 06:16:43');

-- --------------------------------------------------------

--
-- Table structure for table `chatbot_messages`
--

CREATE TABLE `chatbot_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` bigint(20) UNSIGNED NOT NULL,
  `sender` enum('user','bot','system') NOT NULL,
  `message` longtext NOT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chatbot_messages`
--

INSERT INTO `chatbot_messages` (`id`, `conversation_id`, `sender`, `message`, `metadata`, `created_at`, `updated_at`) VALUES
(1, 1, 'user', 'how many students in my class ?', NULL, '2026-06-02 09:12:11', '2026-06-02 09:12:11'),
(2, 1, 'bot', 'I could not find this in the school database. Configure OPENAI_API_KEY or GEMINI_API_KEY to enable general study-help fallback answers.', '{\"source\":\"ai_fallback\"}', '2026-06-02 09:12:11', '2026-06-02 09:12:11'),
(3, 1, 'user', 'how many students in 10 class ?', NULL, '2026-06-02 09:12:37', '2026-06-02 09:12:37'),
(4, 1, 'bot', 'I could not find this in the school database. Configure OPENAI_API_KEY or GEMINI_API_KEY to enable general study-help fallback answers.', '{\"source\":\"ai_fallback\"}', '2026-06-02 09:12:37', '2026-06-02 09:12:37'),
(5, 3, 'user', 'my complaint is that my child was harassed by some matric class boys and so scared and don\'t want to go school so please make a decision or other wise i complaint to the police and cut the fir', NULL, '2026-06-02 09:18:23', '2026-06-02 09:18:23'),
(6, 3, 'bot', 'I have created complaint ticket #1. The admin team can review the full conversation history.', '{\"source\":\"database\"}', '2026-06-02 09:18:23', '2026-06-02 09:18:23'),
(7, 1, 'user', 'to ap mujhe answer kaise karoge', NULL, '2026-06-02 09:21:02', '2026-06-02 09:21:02'),
(8, 1, 'bot', 'I could not find this in the school database. Configure OPENAI_API_KEY or GEMINI_API_KEY to enable general study-help fallback answers.', '{\"source\":\"ai_fallback\"}', '2026-06-02 09:21:02', '2026-06-02 09:21:02'),
(9, 1, 'user', 'how many students in my class ?', NULL, '2026-06-02 09:44:06', '2026-06-02 09:44:06'),
(10, 1, 'bot', 'I could not find this in the school database. Configure OPENAI_API_KEY or GEMINI_API_KEY to enable general study-help fallback answers.', '{\"source\":\"ai_fallback\"}', '2026-06-02 09:44:06', '2026-06-02 09:44:06'),
(11, 2, 'user', 'in which subject the homework assign for me?', NULL, '2026-06-02 09:45:29', '2026-06-02 09:45:29'),
(12, 2, 'bot', 'Latest homework for 10:\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals', '{\"source\":\"database\"}', '2026-06-02 09:45:29', '2026-06-02 09:45:29'),
(13, 2, 'user', 'so can you give me guide for completing this homework', NULL, '2026-06-02 09:46:16', '2026-06-02 09:46:16'),
(14, 2, 'bot', 'Latest homework for 10:\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals', '{\"source\":\"database\"}', '2026-06-02 09:46:16', '2026-06-02 09:46:16'),
(15, 2, 'user', 'mujhe homework batao', NULL, '2026-06-02 10:19:08', '2026-06-02 10:19:08'),
(16, 2, 'bot', 'Latest homework for 10:\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals', '{\"source\":\"database\"}', '2026-06-02 10:19:08', '2026-06-02 10:19:08'),
(17, 2, 'user', 'can you solve it', NULL, '2026-06-02 10:19:41', '2026-06-02 10:19:41'),
(18, 2, 'bot', 'I could not process your request right now.', '{\"source\":\"ai_fallback\"}', '2026-06-02 10:19:43', '2026-06-02 10:19:43'),
(19, 2, 'user', 'Photosynthesis explain karo', NULL, '2026-06-02 10:20:12', '2026-06-02 10:20:12'),
(20, 2, 'bot', 'I could not process your request right now.', '{\"source\":\"ai_fallback\"}', '2026-06-02 10:20:13', '2026-06-02 10:20:13'),
(21, 2, 'user', 'mera homework batao', NULL, '2026-06-02 10:26:59', '2026-06-02 10:26:59'),
(22, 2, 'bot', 'Latest homework for 10:\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals', '{\"source\":\"database\"}', '2026-06-02 10:26:59', '2026-06-02 10:26:59'),
(23, 2, 'user', 'Mera homework batao', NULL, '2026-06-02 10:27:54', '2026-06-02 10:27:54'),
(24, 2, 'bot', 'Latest homework for 10:\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals', '{\"source\":\"database\"}', '2026-06-02 10:27:54', '2026-06-02 10:27:54'),
(25, 2, 'user', 'Chemistry (2026-05-08): Do complete Chemistry Parctical Journals', NULL, '2026-06-02 10:28:09', '2026-06-02 10:28:09'),
(26, 2, 'bot', 'I could not process your request right now.', '{\"source\":\"ai_fallback\"}', '2026-06-02 10:28:10', '2026-06-02 10:28:10'),
(27, 2, 'user', 'isko solve karke do', NULL, '2026-06-02 10:28:24', '2026-06-02 10:28:24'),
(28, 2, 'bot', 'I could not process your request right now.', '{\"source\":\"ai_fallback\"}', '2026-06-02 10:28:25', '2026-06-02 10:28:25'),
(29, 3, 'user', 'Mera bacha kaisa perform kar raha hai?', NULL, '2026-06-02 10:33:08', '2026-06-02 10:33:08'),
(30, 3, 'bot', 'I could not process your request right now.', '{\"source\":\"ai_fallback\"}', '2026-06-02 10:33:09', '2026-06-02 10:33:09'),
(31, 3, 'user', 'my children progress report', NULL, '2026-06-02 10:33:30', '2026-06-02 10:33:30'),
(32, 3, 'bot', 'I could not process your request right now.', '{\"source\":\"ai_fallback\"}', '2026-06-02 10:33:31', '2026-06-02 10:33:31'),
(33, 2, 'user', 'mera homework batao', NULL, '2026-06-03 06:08:30', '2026-06-03 06:08:30'),
(34, 2, 'bot', 'Latest homework for 10:\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals', '{\"source\":\"database\"}', '2026-06-03 06:08:31', '2026-06-03 06:08:31'),
(35, 2, 'user', 'homework solve karne m help kar sakte ho', NULL, '2026-06-03 06:09:11', '2026-06-03 06:09:11'),
(36, 2, 'bot', 'Latest homework for 10:\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals', '{\"source\":\"database\"}', '2026-06-03 06:09:11', '2026-06-03 06:09:11'),
(37, 2, 'user', 'plaese help me to solve this', NULL, '2026-06-03 06:40:05', '2026-06-03 06:40:05'),
(38, 2, 'user', 'plaese help me to solve this', NULL, '2026-06-03 06:40:19', '2026-06-03 06:40:19'),
(39, 2, 'user', 'plaese help me to solve this', NULL, '2026-06-03 06:42:27', '2026-06-03 06:42:27'),
(40, 2, 'user', 'plaese help me to solve this', NULL, '2026-06-03 06:46:33', '2026-06-03 06:46:33'),
(41, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_fallback\"}', '2026-06-03 06:46:35', '2026-06-03 06:46:35'),
(42, 2, 'user', 'plaese help me to solve this', NULL, '2026-06-03 07:05:18', '2026-06-03 07:05:18'),
(43, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_fallback\"}', '2026-06-03 07:05:20', '2026-06-03 07:05:20'),
(44, 2, 'user', 'mujhe mera aj ka homework batao', NULL, '2026-06-03 07:05:43', '2026-06-03 07:05:43'),
(45, 2, 'bot', 'No homework has been assigned for today.', '{\"source\":\"database\"}', '2026-06-03 07:05:43', '2026-06-03 07:05:43'),
(46, 2, 'user', 'acha koyi bhi homework nhi mila mujhe abhi tk mujhe saare homework batao', NULL, '2026-06-03 07:06:27', '2026-06-03 07:06:27'),
(47, 2, 'bot', 'No homework has been assigned for today.', '{\"source\":\"database\"}', '2026-06-03 07:06:27', '2026-06-03 07:06:27'),
(48, 2, 'user', 'kia tum mujhe guide kar sakte ho', NULL, '2026-06-03 07:06:57', '2026-06-03 07:06:57'),
(49, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_fallback\"}', '2026-06-03 07:07:00', '2026-06-03 07:07:00'),
(50, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 07:11:17', '2026-06-03 07:11:17'),
(51, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 07:11:17', '2026-06-03 07:11:17'),
(52, 2, 'user', 'explain me and also solve it step-by-step', NULL, '2026-06-03 07:12:01', '2026-06-03 07:12:01'),
(53, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_tutor\"}', '2026-06-03 07:12:03', '2026-06-03 07:12:03'),
(54, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 07:13:43', '2026-06-03 07:13:43'),
(55, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 07:13:43', '2026-06-03 07:13:43'),
(56, 2, 'user', 'yes', NULL, '2026-06-03 07:13:52', '2026-06-03 07:13:52'),
(57, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_tutor\"}', '2026-06-03 07:13:54', '2026-06-03 07:13:54'),
(58, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 07:15:42', '2026-06-03 07:15:42'),
(59, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 07:15:42', '2026-06-03 07:15:42'),
(60, 2, 'user', 'yes', NULL, '2026-06-03 07:15:51', '2026-06-03 07:15:51'),
(61, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_tutor\"}', '2026-06-03 07:15:53', '2026-06-03 07:15:53'),
(62, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 07:19:08', '2026-06-03 07:19:08'),
(63, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 07:19:08', '2026-06-03 07:19:08'),
(64, 2, 'user', 'yes', NULL, '2026-06-03 07:19:18', '2026-06-03 07:19:18'),
(65, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_tutor\"}', '2026-06-03 07:19:20', '2026-06-03 07:19:20'),
(66, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 07:58:31', '2026-06-03 07:58:31'),
(67, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 07:58:34', '2026-06-03 07:58:34'),
(68, 2, 'user', 'homework', NULL, '2026-06-03 08:00:04', '2026-06-03 08:00:04'),
(69, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 08:00:04', '2026-06-03 08:00:04'),
(70, 2, 'user', 'solve karke do', NULL, '2026-06-03 08:00:31', '2026-06-03 08:00:31'),
(71, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:00:34', '2026-06-03 08:00:34'),
(72, 2, 'user', 'solve', NULL, '2026-06-03 08:00:52', '2026-06-03 08:00:52'),
(73, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-03 08:00:54', '2026-06-03 08:00:54'),
(74, 2, 'user', 'solution', NULL, '2026-06-03 08:01:20', '2026-06-03 08:01:20'),
(75, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-03 08:01:22', '2026-06-03 08:01:22'),
(76, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 08:06:47', '2026-06-03 08:06:47'),
(77, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:06:51', '2026-06-03 08:06:51'),
(78, 2, 'user', 'homework', NULL, '2026-06-03 08:07:43', '2026-06-03 08:07:43'),
(79, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 08:07:43', '2026-06-03 08:07:43'),
(80, 2, 'user', 'solve', NULL, '2026-06-03 08:07:58', '2026-06-03 08:07:58'),
(81, 2, 'bot', 'OpenAI rejected the configured API key. Please update OPENAI_API_KEY in the environment file and clear the Laravel config cache.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:08:00', '2026-06-03 08:08:00'),
(82, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 08:28:39', '2026-06-03 08:28:39'),
(83, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:28:42', '2026-06-03 08:28:42'),
(84, 2, 'user', 'homework', NULL, '2026-06-03 08:29:04', '2026-06-03 08:29:04'),
(85, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 08:29:04', '2026-06-03 08:29:04'),
(86, 2, 'user', 'solve', NULL, '2026-06-03 08:29:21', '2026-06-03 08:29:21'),
(87, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:29:23', '2026-06-03 08:29:23'),
(88, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 08:30:07', '2026-06-03 08:30:07'),
(89, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:30:09', '2026-06-03 08:30:09'),
(90, 2, 'user', 'please give me today homework', NULL, '2026-06-03 08:30:48', '2026-06-03 08:30:48'),
(91, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 08:30:48', '2026-06-03 08:30:48'),
(92, 2, 'user', 'please solve this', NULL, '2026-06-03 08:31:37', '2026-06-03 08:31:37'),
(93, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:31:40', '2026-06-03 08:31:40'),
(94, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 08:57:08', '2026-06-03 08:57:08'),
(95, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:57:08', '2026-06-03 08:57:08'),
(96, 2, 'user', 'homework', NULL, '2026-06-03 08:57:20', '2026-06-03 08:57:20'),
(97, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 08:57:20', '2026-06-03 08:57:20'),
(98, 2, 'user', 'solve', NULL, '2026-06-03 08:57:30', '2026-06-03 08:57:30'),
(99, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:57:30', '2026-06-03 08:57:30'),
(100, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 08:58:59', '2026-06-03 08:58:59'),
(101, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 08:58:59', '2026-06-03 08:58:59'),
(102, 2, 'user', 'all homework', NULL, '2026-06-03 08:59:13', '2026-06-03 08:59:13'),
(103, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 08:59:13', '2026-06-03 08:59:13'),
(104, 2, 'user', 'solution', NULL, '2026-06-03 08:59:27', '2026-06-03 08:59:27'),
(105, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-03 08:59:27', '2026-06-03 08:59:27'),
(106, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 09:00:24', '2026-06-03 09:00:24'),
(107, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 09:00:24', '2026-06-03 09:00:24'),
(108, 2, 'user', 'homework', NULL, '2026-06-03 09:00:35', '2026-06-03 09:00:35'),
(109, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 09:00:35', '2026-06-03 09:00:35'),
(110, 2, 'user', 'can you solve it', NULL, '2026-06-03 09:00:48', '2026-06-03 09:00:48'),
(111, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-06-03 09:00:48', '2026-06-03 09:00:48'),
(112, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 11:27:56', '2026-06-03 11:27:56'),
(113, 2, 'bot', 'Asad Raza, aaj ka homework yeh hai:\n- English (2026-06-03): \n 1. Noun ki definition likho apni grammar copy mein.\n 2. 12 tenses ke naam likho aur unhein 2 examples ke saath explain karo.\n\nMain aapki madad karne ke liye yahaan hoon. Kya aap chahte hain ki main is homework ko step-by-step solve karoon?', '{\"source\":\"ai_tutor\"}', '2026-06-03 11:27:59', '2026-06-03 11:27:59'),
(114, 2, 'user', 'g please', NULL, '2026-06-03 11:28:17', '2026-06-03 11:28:17'),
(115, 2, 'bot', 'Asad Raza, aaj ka English homework solve karte hain.\n\n**Noun ki definition:**\nNoun ek aisa shabd hai jo kisi vyakti, jagah, cheez, ya vichar ko darshata hai. Yeh ek basic word hai jo humare baatcheet mein upyog kiya jata hai.\n\n**12 Tenses:**\nYahaan 12 tenses ke naam hain, saath hi unke 2 examples:\n\n1. **Present Simple:**\n   - Main school jaata hoon.\n   - Mera dost cricket khelta hai.\n\n2. **Present Continuous:**\n   - Main abhi homework kar raha hoon.\n   - Mere dost abhi picture dekhte hain.\n\n3. **Present Perfect:**\n   - Main apna homework poora kar chuka hoon.\n   - Mere dost already khana kha chuke hain.\n\n4. **Present Perfect Continuous:**\n   - Main kuch samay se homework kar raha hoon.\n   - Mere dost kuch samay se TV dekhte aa rahe hain.\n\n5. **Past Simple:**\n   - Main kal school gaya tha.\n   - Mere dost kal cricket khelte the.\n\n6. **Past Continuous:**\n   - Main kal shaam ko homework kar raha tha.\n   - Mere dost kal shaam ko picture dekhte the.\n\n7. **Past Perfect:**\n   - Main apna homework poora kar chuka tha jab mera dost aaya.\n   - Mere dost already khana kha chuke the jab hum restaurant pahunchey.\n\n8. **Past Perfect Continuous:**\n   - Main kuch samay se homework kar raha tha jab mera dost aaya.\n   - Mere dost kuch samay se TV dekhte aa rahe the jab unke mata-pita ghar aaye.\n\n9. **Future Simple:**\n   - Main kal school jaunga.\n   - Mere dost kal cricket khelenge.\n\n10. **Future Continuous:**\n    - Main kal shaam ko homework kar raha hounga.\n    - Mere dost kal shaam ko picture dekhte honge.\n\n11. **Future Perfect:**\n    - Main apna homework poora kar chuka hounga jab exam aayega.\n    - Mere dost already khana kha chuke honge jab hum restaurant mein milengay.\n\n12. **Future Perfect Continuous:**\n    - Main kuch samay se homework kar raha hounga jab mera exam aayega.\n    - Mere dost kuch samay se TV dekhte aa rahe honge jab unke favorite show ka finale aayega.\n\nUmeed hai, yeh aapki madad karega. Agar aapko aur koi madad chahiye, to bataiye!', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:28:20', '2026-06-03 11:28:20'),
(116, 2, 'user', 'lekin apne jo mujhe tenses ki examples aur noun ki definition di hai wo roman urdu m di hia lekin mera homework english subject ka hai to please mujhe english m solve karke den', NULL, '2026-06-03 11:30:28', '2026-06-03 11:30:28'),
(117, 2, 'bot', 'Asad Raza, I apologize for the mistake earlier. Here\'s your English homework solved in English:\n\n**Definition of Noun:**\nA noun is a word that refers to a person, place, thing, or idea. It is a basic word that is used in our everyday conversation.\n\n**12 Tenses:**\nHere are the 12 tenses with 2 examples each:\n\n1. **Present Simple:**\n   - I go to school.\n   - My friend plays cricket.\n\n2. **Present Continuous:**\n   - I am doing my homework now.\n   - My friends are watching a movie.\n\n3. **Present Perfect:**\n   - I have finished my homework.\n   - My friends have already eaten dinner.\n\n4. **Present Perfect Continuous:**\n   - I have been doing my homework for some time.\n   - My friends have been watching TV for hours.\n\n5. **Past Simple:**\n   - I went to school yesterday.\n   - My friends played cricket yesterday.\n\n6. **Past Continuous:**\n   - I was doing my homework last night.\n   - My friends were watching a movie last night.\n\n7. **Past Perfect:**\n   - I had finished my homework before my friend came.\n   - My friends had already eaten dinner when we arrived.\n\n8. **Past Perfect Continuous:**\n   - I had been doing my homework for some time before my friend came.\n   - My friends had been watching TV for hours before their parents arrived.\n\n9. **Future Simple:**\n   - I will go to school tomorrow.\n   - My friends will play cricket tomorrow.\n\n10. **Future Continuous:**\n    - I will be doing my homework tomorrow evening.\n    - My friends will be watching a movie tomorrow evening.\n\n11. **Future Perfect:**\n    - I will have finished my homework by the time the exam starts.\n    - My friends will have already eaten dinner when we meet at the restaurant.\n\n12. **Future Perfect Continuous:**\n    - I will have been doing my homework for some time by the time the exam starts.\n    - My friends will have been watching TV for hours by the time their favorite show ends.\n\nI hope this helps you with your English homework, Asad Raza! If you need any further assistance, feel free to ask.', '{\"source\":\"ai_tutor\"}', '2026-06-03 11:30:30', '2026-06-03 11:30:30'),
(118, 2, 'user', 'acha kia ap mujhe kisi bhi sawaal ka jawab de sakte ho jo internet pr mojuud ho', NULL, '2026-06-03 11:33:01', '2026-06-03 11:33:01'),
(119, 2, 'bot', 'Asad Raza, ji haan! Main aapko kisi bhi sawaal ka jawab de sakta hoon jo internet par mojood ho. Aap mujhse koi bhi sawaal pooch sakte hain, chahe woh kisi bhi subject ya topic se related ho. Main aapko sahi aur accurate jawab dena ki koshish karunga.\n\nAap koi bhi sawaal pooch sakte hain, jaise ki:\n\n* Science, Math, History, ya kisi bhi subject se related sawaal\n* General knowledge sawaal\n* Current events ya news se related sawaal\n* Technology, programming, ya computer se related sawaal\n* Ya kisi bhi aur topic se related sawaal\n\nMain aapko jawab dena ki koshish karunga, aur agar main kisi sawaal ka jawab nahi jaanta, to main aapko us sawaal ke baare mein aur information dene ki koshish karunga.\n\nToh, aap kya sawaal poochhna chahte hain, Asad Raza?', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:33:03', '2026-06-03 11:33:03'),
(120, 1, 'user', 'how many students in my class ?', NULL, '2026-06-03 11:36:40', '2026-06-03 11:36:40'),
(121, 1, 'bot', 'मुझे खेद है, लेकिन मैं आपके क्लास में कितने छात्र हैं इसकी जानकारी नहीं दे सकता क्योंकि मेरे पास स्कूल के डेटाबेस तक पहुंच नहीं है। अगर आपको यह जानकारी चाहिए, तो कृपया अपने शिक्षक या स्कूल प्रशासन से संपर्क करें।', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:36:42', '2026-06-03 11:36:42'),
(122, 1, 'user', 'tumne answer mujhe hindi m dia hai mujhe anwer sirf english ya roman urdu m dena ainda sirf thk hai', NULL, '2026-06-03 11:37:41', '2026-06-03 11:37:41'),
(123, 1, 'bot', 'I apologize for the previous response in Hindi. I\'ll make sure to respond in English or Roman Urdu from now on. \n\nTo answer your question, I don\'t have the information about the number of students in your class as I don\'t have access to the school database. If you need this information, please contact your teacher or school administration.', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:37:42', '2026-06-03 11:37:42'),
(124, 1, 'user', 'acha mujhe ye batao 10 class ke kitne students hain /', NULL, '2026-06-03 11:39:31', '2026-06-03 11:39:31'),
(125, 1, 'bot', 'I don\'t have the specific information about the number of students in 10th class. The student enrollment can vary from school to school and from year to year. If you need to know the exact number of students in your 10th class, I suggest you contact your school administration or teacher for the most up-to-date information.', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:39:32', '2026-06-03 11:39:32'),
(126, 1, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-03 11:40:01', '2026-06-03 11:40:01'),
(127, 1, 'bot', 'I don\'t have the information about your homework for today. As a general assistant, I don\'t have access to your school\'s database or your personal assignments. I recommend checking your school\'s website, contacting your teacher, or looking at your assignment notebook to find out what your homework is for today.', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:40:02', '2026-06-03 11:40:02'),
(128, 2, 'user', 'acha ab mujhe sirf previous homework batao lekin aj ka homework mt batana wo to mene complete karlia hai', NULL, '2026-06-03 11:41:15', '2026-06-03 11:41:15'),
(129, 2, 'bot', 'Asad Raza, aapka previous homework yeh tha:\n- English (2026-06-02) ka homework nahi tha, lekin aapke previous marks yeh hain:\n  - Chemistry: 89/100 (2026-06-02)\n  - English: 97/100 (2026-05-14)\n  - Comp: 98/100 (2026-05-14)\n\nAur aapka previous English homework yeh tha:\n- English (2026-05-14) ka homework ki details mujhe nahi mili, lekin aapke marks 97/100 the.\n\nAapka previous homework ki details agar aap mujhe provide karengay, to main aapko aur bhi accurate information de sakta hoon.', '{\"source\":\"ai_tutor\"}', '2026-06-03 11:41:16', '2026-06-03 11:41:16'),
(130, 2, 'user', 'nhi tum samjhe nhi m tumse se aj ke ilawa mujhe aur jitne bhi homework mile hain wo mang rha hun', NULL, '2026-06-03 11:42:44', '2026-06-03 11:42:44'),
(131, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 11:42:44', '2026-06-03 11:42:44'),
(132, 2, 'user', 'aj ka homework nhi batao wo to mene complete karlia hai baki jo homework bacha hai wo batao', NULL, '2026-06-03 11:43:44', '2026-06-03 11:43:44'),
(133, 2, 'bot', 'Asad Raza, aapka previous homework yeh tha:\n- English (2026-05-14) ka homework ki details mujhe nahi mili, lekin aapke marks 97/100 the.\n- Comp (2026-05-14) ka homework ki details mujhe nahi mili, lekin aapke marks 98/100 the.\n\nAur aapke previous subject ke homework yeh the:\n- Chemistry (2026-06-02) ka homework ki details mujhe nahi mili, lekin aapke marks 89/100 the.\n\nAapke aur homework ki details mujhe nahi mili, lekin agar aap mujhe aur information provide karengay, to main aapko aur bhi accurate information de sakta hoon.\n\nNote: Aapka current homework (2026-06-03) English ka tha, jise aapne complete kar liya hai, isliye main uska mention nahi kar raha hoon.', '{\"source\":\"ai_tutor\"}', '2026-06-03 11:43:47', '2026-06-03 11:43:47'),
(134, 2, 'user', '2026-05-08', NULL, '2026-06-03 11:44:59', '2026-06-03 11:44:59'),
(135, 2, 'bot', 'Asad Raza, aapka previous homework yeh tha:\n- Chemistry (2026-05-08): Do complete Chemistry Practical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals\n\nYeh homework aapke 2026-05-08 ke liye tha. Agar aapko aur information chahiye, to main aapko provide kar sakta hoon.', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:45:01', '2026-06-03 11:45:01'),
(136, 2, 'user', '2026-05-08', NULL, '2026-06-03 11:45:07', '2026-06-03 11:45:07'),
(137, 2, 'bot', 'Asad Raza, aapka previous homework yeh tha:\n- Chemistry (2026-05-08): Do complete Chemistry Practical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals\n\nYeh homework aapke 2026-05-08 ke liye tha. Ab aapke pass yeh homework bacha hai:\n- Chemistry (2026-05-08): Do complete Chemistry Practical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals\n\nAur aapke English homework (2026-06-03) ke alawa, aapke pass koi aur homework nahi hai jo maine record kiya ho.', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:45:08', '2026-06-03 11:45:08'),
(138, 2, 'user', '2026-05-08 yrr in dates ko jo homework mile the computer aur chemistry ke m unki baat kar rha hun', NULL, '2026-06-03 11:45:43', '2026-06-03 11:45:43'),
(139, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 11:45:43', '2026-06-03 11:45:43'),
(140, 2, 'user', '2026-05-08	Chemistry	Do complete Chemistry Parctical Journals', NULL, '2026-06-03 11:46:12', '2026-06-03 11:46:12'),
(141, 2, 'bot', 'Asad Raza, aapka 2026-05-08 ke Chemistry ka homework yeh tha:\n- Do complete Chemistry Practical Journals\n\nAb aap mujhe batayein, ki aapne yeh homework complete kiya hai ya nahi? Agar nahi, to main aapko iska solution step-by-step provide kar sakta hoon.', '{\"source\":\"ai_fallback\"}', '2026-06-03 11:46:12', '2026-06-03 11:46:12'),
(142, 2, 'user', '\"Chemistry	Do complete Chemistry Parctical Journals\" kia mujhe aesa koyi homework nhi mila is dates ko 2026-05-08', NULL, '2026-06-03 11:47:04', '2026-06-03 11:47:04'),
(143, 2, 'bot', 'Today\'s homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-06-03 11:47:04', '2026-06-03 11:47:04'),
(144, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:31:55', '2026-06-04 06:31:55'),
(145, 2, 'bot', 'Asad Raza, aapke 2026-05-08 ke homework yeh the:\n- Chemistry: Do complete Chemistry Practical Journals\n- Comp: Do Complete Your Practical journals\n\nYeh dono subjects ke homework aapke 2026-05-08 ke liye the. Agar aapko aur information chahiye, to main aapko provide kar sakta hoon.', '{\"source\":\"ai_tutor\"}', '2026-06-04 06:31:58', '2026-06-04 06:31:58'),
(146, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:31:59', '2026-06-04 06:31:59'),
(147, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n- Chemistry (2026-05-08): Do complete Chemistry Practical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals\n\nYeh sabhi homework aapke liye hain. Agar aapko kisi bhi homework ka solution chahiye, to main aapko provide kar sakta hoon.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:31:59', '2026-06-04 06:31:59'),
(148, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:00', '2026-06-04 06:32:00'),
(149, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n1. English (2026-06-03): \n   - write a definition of noun in your grammer copy \n   - name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nYeh sabhi homework aapke liye hain. Agar aapko kisi bhi homework ka solution chahiye, to main aapko provide kar sakta hoon.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:01', '2026-06-04 06:32:01'),
(150, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:01', '2026-06-04 06:32:01'),
(151, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n1. English (2026-06-03): \n   - write a definition of noun in your grammer copy \n   - name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nYeh sabhi homework aapke liye hain. Agar aapko kisi bhi homework ka solution chahiye, to main aapko provide kar sakta hoon.\n\nKya aapko kisi specific homework ka solution chahiye? Ya phir main aapko kisi ek homework se shuru karne mein madad kar sakta hoon?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:02', '2026-06-04 06:32:02'),
(152, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:02', '2026-06-04 06:32:02'),
(153, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n1. English (2026-06-03): \n   - write a definition of noun in your grammer copy \n   - name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nAapke recent marks yeh hain:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nYeh sabhi homework aur marks aapke liye hain. Agar aapko kisi bhi homework ka solution chahiye, to main aapko provide kar sakta hoon.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:03', '2026-06-04 06:32:03'),
(154, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:04', '2026-06-04 06:32:04'),
(155, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n1. English (2026-06-03): \n   - write a definition of noun in your grammer copy \n   - name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nAapke recent marks yeh hain:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nYeh sabhi homework aur marks aapke liye hain. Ab aap kya karna chahte hain? Kya aapko kisi specific homework ka solution chahiye? Ya phir main aapko kisi ek homework se shuru karne mein madad kar sakta hoon?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:05', '2026-06-04 06:32:05'),
(156, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:05', '2026-06-04 06:32:05'),
(157, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n1. English (2026-06-03): \n   - write a definition of noun in your grammer copy \n   - name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nAapke recent marks yeh hain:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nChaliye, aapka pehla homework dekhte hain: English (2026-06-03). \nAapko noun ki definition likhni hai aur 12 tenses ke baare mein batana hai. \n\nNoun ki definition yeh hai: \"Noun ek aisa shabd hai jo kisi vyakti, jagah, cheez, ya vichar ko darshata hai.\"\n\nAb, 12 tenses ke baare mein batate hain:\n1. Present Simple\n2. Present Continuous\n3. Present Perfect\n4. Present Perfect Continuous\n5. Past Simple\n6. Past Continuous\n7. Past Perfect\n8. Past Perfect Continuous\n9. Future Simple\n10. Future Continuous\n11. Future Perfect\n12. Future Perfect Continuous\n\nKya aapko inme se kisi ek tense ke baare mein aur jaankari chahiye? Ya phir main aapko 2 examples ke saath explain kar sakta hoon?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:07', '2026-06-04 06:32:07'),
(158, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:07', '2026-06-04 06:32:07'),
(159, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n1. English (2026-06-03): \n   - write a definition of noun in your grammer copy \n   - name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nAapke recent marks yeh hain:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nChaliye, aapka pehla homework dekhte hain: English (2026-06-03). \nAapko noun ki definition likhni hai aur 12 tenses ke baare mein batana hai. \n\nNoun ki definition yeh hai: \"Noun ek aisa shabd hai jo kisi vyakti, jagah, cheez, ya vichar ko darshata hai.\"\n\nAb, 12 tenses ke baare mein batate hain:\n1. Present Simple\n2. Present Continuous\n3. Present Perfect\n4. Present Perfect Continuous\n5. Past Simple\n6. Past Continuous\n7. Past Perfect\n8. Past Perfect Continuous\n9. Future Simple\n10. Future Continuous\n11. Future Perfect\n12. Future Perfect Continuous\n\nYeh rahi 12 tenses ke examples:\n1. Present Simple:\n   - I go to school every day.\n   - My mother cooks dinner every evening.\n\n2. Present Continuous:\n   - I am studying for my exam.\n   - My brother is playing football.\n\n3. Present Perfect:\n   - I have finished my homework.\n   - My sister has eaten breakfast.\n\n4. Present Perfect Continuous:\n   - I have been studying for three hours.\n   - My father has been working for ten years.\n\n5. Past Simple:\n   - I went to school yesterday.\n   - My family visited Paris last year.\n\n6. Past Continuous:\n   - I was studying at 8 pm last night.\n   - My friends were playing cricket.\n\n7. Past Perfect:\n   - I had eaten breakfast before I went to school.\n   - My brother had finished his homework.\n\n8. Past Perfect Continuous:\n   - I had been studying for two hours before I took a break.\n   - My sister had been practicing piano for three years.\n\n9. Future Simple:\n   - I will go to school tomorrow.\n   - My family will visit India next year.\n\n10. Future Continuous:\n    - I will be studying at 8 pm tomorrow.\n    - My friends will be playing football.\n\n11. Future Perfect:\n    - I will have finished my homework by tomorrow.\n    - My brother will have eaten dinner by 7 pm.\n\n12. Future Perfect Continuous:\n    - I will have been studying for four hours by tomorrow.\n    - My sister will have been practicing piano for five years.\n\nAb, aapke doosre homework dekhte hain: Chemistry (2026-05-08) aur Comp (2026-05-08). \nAapko Chemistry aur Comp ke practical journals complete karne hain.\n\nKya aapko inme se kisi ek homework ke baare mein aur jaankari chahiye? Ya phir main aapko kisi ek homework se shuru karne mein madad kar sakta hoon?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:10', '2026-06-04 06:32:10'),
(160, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:10', '2026-06-04 06:32:10'),
(161, 2, 'bot', 'Asad Raza, aapke homework yeh hain:\n1. English (2026-06-03): \n   - write a definition of noun in your grammer copy \n   - name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nAapke recent marks yeh hain:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nChaliye, aapka pehla homework dekhte hain: English (2026-06-03). \nAapko noun ki definition likhni hai aur 12 tenses ke baare mein batana hai. \n\nNoun ki definition yeh hai: \"Noun ek aisa shabd hai jo kisi vyakti, jagah, cheez, ya vichar ko darshata hai.\"\n\nAb, 12 tenses ke baare mein batate hain:\n1. Present Simple:\n   - I go to school every day.\n   - My mother cooks dinner every evening.\n\n2. Present Continuous:\n   - I am studying for my exam.\n   - My brother is playing football.\n\n3. Present Perfect:\n   - I have finished my homework.\n   - My sister has eaten breakfast.\n\n4. Present Perfect Continuous:\n   - I have been studying for three hours.\n   - My father has been working for ten years.\n\n5. Past Simple:\n   - I went to school yesterday.\n   - My family visited Paris last year.\n\n6. Past Continuous:\n   - I was studying at 8 pm last night.\n   - My friends were playing cricket.\n\n7. Past Perfect:\n   - I had eaten breakfast before I went to school.\n   - My brother had finished his homework.\n\n8. Past Perfect Continuous:\n   - I had been studying for two hours before I took a break.\n   - My sister had been practicing piano for three years.\n\n9. Future Simple:\n   - I will go to school tomorrow.\n   - My family will visit India next year.\n\n10. Future Continuous:\n    - I will be studying at 8 pm tomorrow.\n    - My friends will be playing football.\n\n11. Future Perfect:\n    - I will have finished my homework by tomorrow.\n    - My brother will have eaten dinner by 7 pm.\n\n12. Future Perfect Continuous:\n    - I will have been studying for four hours by tomorrow.\n    - My sister will have been practicing piano for five years.\n\nAb, aapke doosre homework dekhte hain: Chemistry (2026-05-08) aur Comp (2026-05-08). \nAapko Chemistry aur Comp ke practical journals complete karne hain.\n\nChemistry Practical Journals mein aapko apne experiments ke baare mein likhna hai, jismein:\n- Experiment ka naam\n- Experiment ka uddeshya\n- Experiment ke liye avashyak saamagri\n- Experiment ke charan\n- Experiment ke parinaam\n- Experiment ke nishkarsh\n\nComp Practical Journals mein aapko apne programming projects ke baare mein likhna hai, jismein:\n- Project ka naam\n- Project ka uddeshya\n- Project ke liye avashyak software aur hardware\n- Project ke charan\n- Project ke parinaam\n- Project ke nishkarsh\n\nKya aapko inme se kisi ek homework ke baare mein aur jaankari chahiye? Ya phir main aapko kisi ek homework se shuru karne mein madad kar sakta hoon?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:12', '2026-06-04 06:32:12'),
(162, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:12', '2026-06-04 06:32:12'),
(163, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:13', '2026-06-04 06:32:13'),
(164, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:14', '2026-06-04 06:32:14'),
(165, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:14', '2026-06-04 06:32:14'),
(166, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:15', '2026-06-04 06:32:15'),
(167, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:15', '2026-06-04 06:32:15'),
(168, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:15', '2026-06-04 06:32:15'),
(169, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:16', '2026-06-04 06:32:16'),
(170, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:16', '2026-06-04 06:32:16'),
(171, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:17', '2026-06-04 06:32:17'),
(172, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:17', '2026-06-04 06:32:17'),
(173, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet\'s break down the English homework:\n\n* Definition of a noun: A noun is a word that refers to a person, place, thing, or idea.\n* 12 Tenses:\n  1. Present Simple\n  2. Present Continuous\n  3. Present Perfect\n  4. Present Perfect Continuous\n  5. Past Simple\n  6. Past Continuous\n  7. Past Perfect\n  8. Past Perfect Continuous\n  9. Future Simple\n  10. Future Continuous\n  11. Future Perfect\n  12. Future Perfect Continuous\n\nEach tense has its own rules and examples. Would you like me to explain each tense in detail?\n\nFor Chemistry and Comp, you need to complete your practical journals. Do you have any specific questions or areas of concern regarding these subjects?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:18', '2026-06-04 06:32:18'),
(174, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:19', '2026-06-04 06:32:19'),
(175, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:19', '2026-06-04 06:32:19'),
(176, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:19', '2026-06-04 06:32:19'),
(177, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:20', '2026-06-04 06:32:20'),
(178, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:20', '2026-06-04 06:32:20'),
(179, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet me know if you need help with any of these assignments. I can assist you in understanding the concepts and completing the tasks.\n\nAlso, don\'t forget to review your recent marks:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nWhich subject would you like to focus on first?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:21', '2026-06-04 06:32:21'),
(180, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:21', '2026-06-04 06:32:21'),
(181, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:22', '2026-06-04 06:32:22'),
(182, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:22', '2026-06-04 06:32:22'),
(183, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:23', '2026-06-04 06:32:23'),
(184, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:23', '2026-06-04 06:32:23'),
(185, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:24', '2026-06-04 06:32:24'),
(186, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:24', '2026-06-04 06:32:24'),
(187, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:24', '2026-06-04 06:32:24'),
(188, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:25', '2026-06-04 06:32:25'),
(189, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:25', '2026-06-04 06:32:25'),
(190, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:26', '2026-06-04 06:32:26'),
(191, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet me know if you need help with any of these assignments. I can assist you in understanding the concepts and completing the tasks.\n\nAlso, don\'t forget to review your recent marks:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nWhich subject would you like to focus on first?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:27', '2026-06-04 06:32:27'),
(192, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:27', '2026-06-04 06:32:27'),
(193, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:27', '2026-06-04 06:32:27'),
(194, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:28', '2026-06-04 06:32:28'),
(195, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:28', '2026-06-04 06:32:28'),
(196, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:28', '2026-06-04 06:32:28');
INSERT INTO `chatbot_messages` (`id`, `conversation_id`, `sender`, `message`, `metadata`, `created_at`, `updated_at`) VALUES
(197, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet\'s break down the English homework. A noun is a word that refers to a person, place, thing, or idea. For example, \"book\", \"city\", and \"teacher\" are all nouns.\n\nAs for the 12 tenses, they are:\n\n1. Present Simple\n2. Present Continuous\n3. Present Perfect\n4. Present Perfect Continuous\n5. Past Simple\n6. Past Continuous\n7. Past Perfect\n8. Past Perfect Continuous\n9. Future Simple\n10. Future Continuous\n11. Future Perfect\n12. Future Perfect Continuous\n\nWould you like me to explain each tense with examples? Or would you like to start with one of the other subjects, such as Chemistry or Comp?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:30', '2026-06-04 06:32:30'),
(198, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:30', '2026-06-04 06:32:30'),
(199, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:31', '2026-06-04 06:32:31'),
(200, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:31', '2026-06-04 06:32:31'),
(201, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:31', '2026-06-04 06:32:31'),
(202, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:32', '2026-06-04 06:32:32'),
(203, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:32', '2026-06-04 06:32:32'),
(204, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:33', '2026-06-04 06:32:33'),
(205, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:33', '2026-06-04 06:32:33'),
(206, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:34', '2026-06-04 06:32:34'),
(207, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet\'s start with the English homework. Would you like me to help you with the definition of a noun or the 12 tenses? Or would you like to start with one of the other subjects, such as Chemistry or Comp? \n\nAlso, I see that you recently got some good marks: \n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)\n\nKeep up the good work! Which subject would you like to focus on today?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:34', '2026-06-04 06:32:34'),
(208, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:35', '2026-06-04 06:32:35'),
(209, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:35', '2026-06-04 06:32:35'),
(210, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:36', '2026-06-04 06:32:36'),
(211, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:36', '2026-06-04 06:32:36'),
(212, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:36', '2026-06-04 06:32:36'),
(213, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:37', '2026-06-04 06:32:37'),
(214, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:37', '2026-06-04 06:32:37'),
(215, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet me know if you need help with any of these assignments. I\'m here to assist you. \n\nWould you like to start with one of these subjects, or is there something else I can help you with?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:38', '2026-06-04 06:32:38'),
(216, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:39', '2026-06-04 06:32:39'),
(217, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:39', '2026-06-04 06:32:39'),
(218, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:40', '2026-06-04 06:32:40'),
(219, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:40', '2026-06-04 06:32:40'),
(220, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:40', '2026-06-04 06:32:40'),
(221, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:41', '2026-06-04 06:32:41'),
(222, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:41', '2026-06-04 06:32:41'),
(223, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:42', '2026-06-04 06:32:42'),
(224, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:42', '2026-06-04 06:32:42'),
(225, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet me know if you need help with any of these assignments. I\'m here to assist you. \n\nWould you like to start with one of these subjects, or is there something else I can help you with?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:43', '2026-06-04 06:32:43'),
(226, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:43', '2026-06-04 06:32:43'),
(227, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:44', '2026-06-04 06:32:44'),
(228, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:44', '2026-06-04 06:32:44'),
(229, 2, 'bot', 'Asad Raza, you have the following homework:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet me know if you need help with any of these assignments. I\'m here to assist you. \n\nWould you like to start with one of these subjects, or is there something else I can help you with? \n\nAlso, don\'t forget to review your recent marks:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14) \n\nWhich subject would you like to focus on first?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:45', '2026-06-04 06:32:45'),
(230, 2, 'user', 'please give me all the homaewrok', NULL, '2026-06-04 06:32:45', '2026-06-04 06:32:45'),
(231, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:32:46', '2026-06-04 06:32:46'),
(232, 2, 'user', 'please give me all the homework', NULL, '2026-06-04 06:32:46', '2026-06-04 06:32:46'),
(233, 2, 'bot', 'No homework has been assigned for today.', '{\"source\":\"database\"}', '2026-06-04 06:32:46', '2026-06-04 06:32:46'),
(234, 2, 'user', 'please give me all the homework', NULL, '2026-06-04 06:32:47', '2026-06-04 06:32:47'),
(235, 2, 'bot', 'No homework has been assigned for today.', '{\"source\":\"database\"}', '2026-06-04 06:32:47', '2026-06-04 06:32:47'),
(236, 2, 'user', 'previous homewrok', NULL, '2026-06-04 06:33:18', '2026-06-04 06:33:18'),
(237, 2, 'bot', 'Asad Raza, here are your previous homework assignments:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLet me know if you need help with any of these assignments or if you have completed them. \n\nAlso, don\'t forget to review your recent marks:\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14) \n\nWhich subject would you like to focus on first?', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:33:19', '2026-06-04 06:33:19'),
(238, 2, 'user', 'comp', NULL, '2026-06-04 06:33:41', '2026-06-04 06:33:41'),
(239, 2, 'bot', 'You\'ve chosen to focus on Computer (Comp) first. \n\nYour homework for Comp is:\n- Do Complete Your Practical journals (assigned on 2026-05-08)\n\nTo help you with this, can you please tell me:\n1. What topics have you covered in your Comp practical classes so far?\n2. What kind of journals are you supposed to maintain (e.g., lab records, project notes, etc.)?\n3. Are there any specific experiments, projects, or activities that you need to document in your journals?\n\nOnce I have a better understanding of your requirements, I can assist you in completing your practical journals.\n\nAlso, don\'t forget that you recently scored 98/100 in Comp (on 2026-05-14). Keep up the good work!', '{\"source\":\"ai_fallback\"}', '2026-06-04 06:33:42', '2026-06-04 06:33:42'),
(240, 1, 'user', 'how many students in my class ?', NULL, '2026-06-04 06:35:11', '2026-06-04 06:35:11'),
(241, 1, 'bot', 'You have 7 students in your assigned class(es):\n- Class 10: 7 students', '{\"source\":\"database\"}', '2026-06-04 06:35:11', '2026-06-04 06:35:11'),
(242, 2, 'user', 'mujhe aj ka homework batao', NULL, '2026-06-04 11:36:38', '2026-06-04 11:36:38'),
(243, 2, 'bot', 'Asad Raza, mujhe aapke aj ke homework ke baare mein kuchh pata nahin hai. Aapke paas jo previous homework thi, woh yeh thi:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nLekin aaj ka homework mujhe pata nahin hai. Aap apne teacher se pooch sakte hain ki aaj ka homework kya hai.\n\nAap chahte hain ki main aapko kisi specific subject mein madad karun? Ya phir aap apne recent marks dekhte hain?\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)', '{\"source\":\"ai_tutor\"}', '2026-06-04 11:36:41', '2026-06-04 11:36:41'),
(244, 2, 'user', 'mujhe english ka homework solve karke do', NULL, '2026-06-04 11:37:23', '2026-06-04 11:37:23'),
(245, 2, 'bot', 'Asad Raza, aapke English ka homework yeh tha:\n- Write a definition of a noun in your grammar copy\n- Name all the 12 tenses and explain them with 2 examples\n\nMain aapko iska solution dete hoon:\n\n**Definition of a Noun:**\nEk noun ek aisa word hota hai jo kisi vyakti, jagah, cheez, jaanwar, ya vichar ko darshata hai. Noun ke do pramukh prakaar hote hain: proper noun aur common noun.\n\n**Example:**\n- Proper Noun: Asad Raza (aapka naam)\n- Common Noun: boy, city, dog\n\n**12 Tenses:**\nYeh rahi 12 tenses ki list, saath hi unke 2 examples:\n\n1. **Present Simple**: Main aaj school jaata hoon.\n   - Example 2: Mera dost cricket khelta hai.\n\n2. **Present Continuous**: Main abhi khana khata hoon.\n   - Example 2: Mere maata-pita abhi TV dekhte hain.\n\n3. **Present Perfect**: Main apna homework poora kar chuka hoon.\n   - Example 2: Mere dost ne apna project poora kar liya hai.\n\n4. **Present Perfect Continuous**: Main 2 ghante se padhai kar raha hoon.\n   - Example 2: Mere bhai 3 ghante se cricket khel rahe hain.\n\n5. **Past Simple**: Main kal school gaya tha.\n   - Example 2: Mere dost ne kal cricket khela tha.\n\n6. **Past Continuous**: Main kal shaam 7 baje padhai kar raha tha.\n   - Example 2: Mere maata-pita kal raat 10 baje TV dekhte the.\n\n7. **Past Perfect**: Main apna homework kal poora kar chuka tha.\n   - Example 2: Mere dost ne apna project kal poora kar liya tha.\n\n8. **Past Perfect Continuous**: Main 2 ghante tak kal padhai kar raha tha.\n   - Example 2: Mere bhai 3 ghante tak kal cricket khel rahe the.\n\n9. **Future Simple**: Main kal school jaunga.\n   - Example 2: Mere dost kal cricket khelenge.\n\n10. **Future Continuous**: Main kal shaam 5 baje padhai kar raha hoon.\n    - Example 2: Mere maata-pita kal raat 8 baje TV dekhte honge.\n\n11. **Future Perfect**: Main apna homework kal poora kar chuka hoon ga.\n    - Example 2: Mere dost ne apna project kal poora kar liya hoga.\n\n12. **Future Perfect Continuous**: Main 2 ghante tak kal padhai kar raha hoon ga.\n    - Example 2: Mere bhai 3 ghante tak kal cricket khel rahe honge.\n\nUmmeed hai, yeh aapke liye madadgar hoga. Agar aapko koi aur madad chahiye, to mujhe bataiye!', '{\"source\":\"ai_tutor\"}', '2026-06-04 11:37:25', '2026-06-04 11:37:25'),
(246, 1, 'user', 'how many students in my class ?', NULL, '2026-06-04 11:39:08', '2026-06-04 11:39:08'),
(247, 1, 'bot', 'You have 7 students in your assigned class(es):\n- Class 10: 7 students', '{\"source\":\"database\"}', '2026-06-04 11:39:08', '2026-06-04 11:39:08'),
(248, 3, 'user', 'my complaint is that my child was harassed by some matric class boys and so scared and don\'t want to go school so please make a decision or other wise i complaint to the police and cut the fir', NULL, '2026-06-04 11:40:49', '2026-06-04 11:40:49'),
(249, 3, 'bot', 'I have created complaint ticket #2. The admin team can review the full conversation history.', '{\"source\":\"database\"}', '2026-06-04 11:40:49', '2026-06-04 11:40:49'),
(250, 2, 'user', 'mujhe mere aj ka homework batao', NULL, '2026-06-08 12:54:49', '2026-06-08 12:54:49'),
(251, 2, 'bot', 'Asad Raza, mujhe aapke aj ke homework ke baare mein kuchh pata nahin hai. Aapke school ya teacher ki taraf se koi naya homework assign kiya gaya hai ya nahin, iske baare mein mujhe koi jaankari nahin hai.\n\nAap apne teacher se pooch sakte hain ki aaj ka homework kya hai. Ya phir aap apne classmates se bhi pooch sakte hain ki kya unhein koi naya homework mila hai.\n\nAgar aapko koi naya homework milta hai, to main aapki madad karne ke liye yahan hoon. Bas mujhe bataiye ki aapko kis subject mein madad chahiye aur main aapko uske baare mein jaankari dene ki koshish karunga.\n\nAap chahte hain ki main aapko kisi specific subject mein madad karun? Ya phir aap apne recent marks dekhte hain?\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)', '{\"source\":\"ai_tutor\"}', '2026-06-08 12:54:52', '2026-06-08 12:54:52'),
(252, 2, 'user', 'acha mujhe mere latest aur saare homework batao', NULL, '2026-06-08 12:55:47', '2026-06-08 12:55:47'),
(253, 2, 'bot', 'Asad Raza, mujhe aapke latest aur saare homework ke baare mein kuchh pata nahin hai. Aapke school ya teacher ki taraf se koi naya homework assign kiya gaya hai ya nahin, iske baare mein mujhe koi jaankari nahin hai.\n\nLekin main aapko yeh bata sakta hoon ki aapke previous homework kya tha:\n\n1. English (2026-06-03): \n   - Write a definition of a noun in your grammar copy\n   - Name all the 12 tenses and explain them with 2 examples\n\n2. Chemistry (2026-05-08): \n   - Do complete Chemistry Practical Journals\n\n3. Comp (2026-05-08): \n   - Do Complete Your Practical journals\n\nAap apne teacher se pooch sakte hain ki aaj ka homework kya hai. Ya phir aap apne classmates se bhi pooch sakte hain ki kya unhein koi naya homework mila hai.\n\nAgar aapko koi naya homework milta hai, to main aapki madad karne ke liye yahan hoon. Bas mujhe bataiye ki aapko kis subject mein madad chahiye aur main aapko uske baare mein jaankari dene ki koshish karunga.\n\nAap chahte hain ki main aapko kisi specific subject mein madad karun? Ya phir aap apne recent marks dekhte hain?\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)', '{\"source\":\"ai_tutor\"}', '2026-06-08 12:55:48', '2026-06-08 12:55:48'),
(254, 1, 'user', 'meri class m kitne students hain?', NULL, '2026-06-23 07:15:43', '2026-06-23 07:15:43'),
(255, 1, 'bot', 'You have 7 students in your assigned class(es):\n- Class 10: 7 students', '{\"source\":\"database\"}', '2026-06-23 07:15:43', '2026-06-23 07:15:43'),
(256, 1, 'user', 'mene tum se roman urdu m sawaal pucha hai to urdu m hi jawaab do', NULL, '2026-06-23 07:16:22', '2026-06-23 07:16:22'),
(257, 1, 'bot', 'Aapki class mein 7 students hain, jo Class 10 ki class mein padhte hain.', '{\"source\":\"ai_fallback\"}', '2026-06-23 07:16:27', '2026-06-23 07:16:27'),
(258, 2, 'user', 'can you tell me my name ?', NULL, '2026-06-25 06:25:51', '2026-06-25 06:25:51'),
(259, 2, 'bot', 'Asad Raza, aapka naam **Asad Raza** hai, aur aap 10th class mein padhte hain.', '{\"source\":\"ai_fallback\"}', '2026-06-25 06:25:54', '2026-06-25 06:25:54'),
(260, 2, 'user', 'acha meri class ki teacher ko assign ki gyi hai', NULL, '2026-06-25 06:26:26', '2026-06-25 06:26:26'),
(261, 2, 'bot', 'Asad Raza, aapki class ki teacher ko assign ki gayi hai, lekin mujhe unke baare mein koi jaankari nahin hai. Aapki class ki teacher ka naam, subject, ya contact information mujhe pata nahin hai.\n\nLekin agar aap apni teacher ke baare mein mujhe bataayein, to main aapki madad karne ki koshish karunga. Aap apni teacher se pooch sakte hain ki aaj ka homework kya hai, ya phir aap apne classmates se bhi pooch sakte hain ki kya unhein koi naya homework mila hai.\n\nAap chahte hain ki main aapko kisi specific subject mein madad karun? Ya phir aap apne recent marks dekhte hain?\n- Chemistry: 89/100 (2026-06-02)\n- English: 97/100 (2026-05-14)\n- Comp: 98/100 (2026-05-14)', '{\"source\":\"ai_fallback\"}', '2026-06-25 06:26:28', '2026-06-25 06:26:28'),
(262, 2, 'user', 'nhi ye keh rha hun kia tum mujhe ye bata sakte ho ke meri class ko konse teacher assign kiye gye hai', NULL, '2026-06-25 06:27:35', '2026-06-25 06:27:35'),
(263, 2, 'bot', 'Asad Raza, mujhe aapki class ke teacher ke baare mein koi jaankari nahin hai. Main aapko yeh bata sakta hoon ki aapke subject ke teacher kaun hain, lekin unke naam ya details ke baare mein mujhe koi jaankari nahin hai.\n\nAapke subject ke baare mein yeh jaankari hai:\n\n* English\n* Chemistry\n* Comp (Computer)\n\nLekin in subject ke teacher ke naam ya details ke baare mein mujhe koi jaankari nahin hai. Aap apne school ya classmates se pooch sakte hain ki aapki class ke teacher kaun hain.', '{\"source\":\"ai_fallback\"}', '2026-06-25 06:27:36', '2026-06-25 06:27:36'),
(264, 2, 'user', 'okay thank you', NULL, '2026-06-25 06:28:23', '2026-06-25 06:28:23'),
(265, 2, 'bot', 'Asad Raza, aapka swagat hai! Agar aapko kisi bhi subject mein madad chahiye ya koi sawal poochna hai, to mujhe bataiye. Main aapki madad karne ke liye yahan hoon. All the best for your studies!', '{\"source\":\"ai_fallback\"}', '2026-06-25 06:28:24', '2026-06-25 06:28:24'),
(266, 2, 'user', 'acha ap mujhe ye batao mera account konsi gmail pr sign in hai', NULL, '2026-06-25 06:29:04', '2026-06-25 06:29:04'),
(267, 2, 'bot', 'Asad Raza, mujhe aapke account ke baare mein koi jaankari nahin hai. Main aapko yeh bata sakta hoon ki main ek educational AI tutor hoon, aur main aapke personal account ya login details ke baare mein koi jaankari nahin rakhta hoon.\n\nAgar aap apne Gmail account ke baare mein jaankari chahte hain, to aap apne device ya browser mein login karke apne account ke details dekhe sakte hain. Ya phir aap Google ke support page par jaakar apne account ke baare mein madad le sakte hain.\n\nLekin main aapko yeh bata sakta hoon ki hum abhi tak apke school aur homework ke baare mein baat kar rahe the. Agar aapko kisi bhi subject mein madad chahiye ya koi sawal poochna hai, to mujhe bataiye. Main aapki madad karne ke liye yahan hoon.', '{\"source\":\"ai_fallback\"}', '2026-06-25 06:29:06', '2026-06-25 06:29:06'),
(268, 2, 'user', 'mera naam kya hai ?', NULL, '2026-07-06 06:20:10', '2026-07-06 06:20:10'),
(269, 2, 'bot', 'Asad Raza, aapka naam **Asad Raza** hai, aur aap 10th class mein padhte hain.', '{\"source\":\"ai_fallback\"}', '2026-07-06 06:20:14', '2026-07-06 06:20:14'),
(270, 2, 'user', 'mere class ka teacher kon hai mtlb meri class kis teacher ko assign ki gyi hai', NULL, '2026-07-06 06:20:55', '2026-07-06 06:20:55'),
(271, 2, 'bot', 'Asad Raza, mujhe aapki class ke teacher ke baare mein koi jaankari nahin hai. Main aapko yeh bata sakta hoon ki aapke subject ke baare mein yeh jaankari hai:\n\n* English\n* Chemistry\n* Comp (Computer)\n\nLekin in subject ke teacher ke naam ya details ke baare mein mujhe koi jaankari nahin hai. Aap apne school ya classmates se pooch sakte hain ki aapki class ke teacher kaun hain.\n\nMain aapko yeh bata sakta hoon ki aapki class ki kuch jaankari mere paas hai, jaise ki aapka naam, class, aur kuch homework details. Lekin teacher ke naam ke baare mein mujhe koi jaankari nahin hai.', '{\"source\":\"ai_fallback\"}', '2026-07-06 06:20:56', '2026-07-06 06:20:56'),
(272, 4, 'user', 'mujhe teacher ka naam batao jisko 10 class assign ki gyi hai', NULL, '2026-07-06 06:42:12', '2026-07-06 06:42:12'),
(273, 4, 'bot', 'There are 9 students in the school:\n- Class 10: 7 students\n- Class 6: 1 students\n- Class 7: 1 students', '{\"source\":\"database\"}', '2026-07-06 06:42:12', '2026-07-06 06:42:12'),
(274, 4, 'user', '10 class ko konsa teacher assign hia', NULL, '2026-07-06 06:42:34', '2026-07-06 06:42:34'),
(275, 4, 'bot', 'There are 9 students in the school:\n- Class 10: 7 students\n- Class 6: 1 students\n- Class 7: 1 students', '{\"source\":\"database\"}', '2026-07-06 06:42:34', '2026-07-06 06:42:34'),
(276, 2, 'user', 'any pending fees ?', NULL, '2026-07-17 08:43:08', '2026-07-17 08:43:08'),
(277, 2, 'bot', 'Asad Raza, mujhe aapke fees ke baare mein koi jaankari nahin hai. Main aapko yeh bata sakta hoon ki mere paas aapke recent marks aur homework details hai, lekin fees ke baare mein koi jaankari nahin hai.\n\nAapke recent marks yeh hain:\n* Chemistry: 89/100 (2026-06-02)\n* English: 97/100 (2026-05-14)\n* Comp: 98/100 (2026-05-14)\n\nAur aapke homework details yeh hain:\n* English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n* Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n* Comp (2026-05-08): Do Complete Your Practical journals\n\nLekin fees ke baare mein mujhe koi jaankari nahin hai. Aap apne school ya accounts department se pooch sakte hain ki aapke koi pending fees hain ya nahin.', '{\"source\":\"ai_fallback\"}', '2026-07-17 08:43:12', '2026-07-17 08:43:12'),
(278, 2, 'user', 'my attendence', NULL, '2026-07-17 08:43:33', '2026-07-17 08:43:33'),
(279, 2, 'bot', 'Asad Raza, mujhe aapki attendance ke baare mein koi jaankari nahin hai. Main aapko yeh bata sakta hoon ki mere paas aapke recent marks aur homework details hai, lekin attendance ke baare mein koi jaankari nahin hai.\n\nAapke recent marks yeh hain:\n* Chemistry: 89/100 (2026-06-02)\n* English: 97/100 (2026-05-14)\n* Comp: 98/100 (2026-05-14)\n\nAur aapke homework details yeh hain:\n* English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n* Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n* Comp (2026-05-08): Do Complete Your Practical journals\n\nLekin attendance ke baare mein mujhe koi jaankari nahin hai. Aap apne school ya attendance department se pooch sakte hain ki aapki attendance kaisi hai.', '{\"source\":\"ai_fallback\"}', '2026-07-17 08:43:34', '2026-07-17 08:43:34'),
(280, 2, 'user', 'meri attendence ki percentage kia hai ?', NULL, '2026-07-19 09:21:40', '2026-07-19 09:21:40'),
(281, 2, 'bot', 'Asad Raza, mujhe aapki attendance ke baare mein koi jaankari nahin hai. Main aapko yeh bata sakta hoon ki mere paas aapke recent marks aur homework details hai, lekin attendance ke baare mein koi jaankari nahin hai. Aapke recent marks yeh hain: * Chemistry: 89/100 (2026-06-02) * English: 97/100 (2026-05-14) * Comp: 98/100 (2026-05-14) Aur aapke homework details yeh hain: * English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples * Chemistry (2026-05-08): Do complete Chemistry Parctical Journals * Comp (2026-05-08): Do Complete Your Practical journals Lekin attendance ke baare mein mujhe koi jaankari nahin hai. Aap apne school ya attendance department se pooch sakte hain ki aapki attendance kaisi hai aur uski percentage kya hai.', '{\"source\":\"ai_fallback\"}', '2026-07-19 09:21:50', '2026-07-19 09:21:50'),
(282, 2, 'user', 'ateendence', NULL, '2026-07-19 09:47:50', '2026-07-19 09:47:50'),
(283, 2, 'bot', 'Asad Raza, yeh hai aapki attendance ki jaankari:\n\n**Total Days:** 12\n**Present:** 10\n**Absent:** 2\n**Attendance Percentage:** 83.33%\n\nAapka attendance record achha hai! Agar aapko kisi aur baare mein jaankari chahiye ya koi homework help ki zaroorat ho, to bataiye.', '{\"source\":\"ai_fallback\"}', '2026-07-19 09:47:56', '2026-07-19 09:47:56'),
(284, 2, 'user', 'kia meri fees pending hai abhi bhi ?', NULL, '2026-07-19 09:48:34', '2026-07-19 09:48:34'),
(285, 2, 'bot', 'Your fee summary:\n- Total Invoices: 1\n- Total Amount: Rs. 8500\n- Paid Amount: Rs. 8500\n- Pending Amount: Rs. 0\n\nFee Details:\n- Jun 2026: Rs. 8500.00 | Status: Paid | Due: 11 Jun 2026 | Paid: 07 Jul 2026', '{\"source\":\"database\"}', '2026-07-19 09:48:34', '2026-07-19 09:48:34'),
(286, 2, 'user', 'm kitne days absent hun', NULL, '2026-07-19 09:49:00', '2026-07-19 09:49:00'),
(287, 2, 'bot', 'Your attendance summary:\n- Total Records: 12\n- Present: 10\n- Absent: 2\n- Attendance Percentage: 83.33%\n\nRecent records:\n- 2026-07-07: Present\n- 2026-06-25: Absent\n- 2026-06-04: Present\n- 2026-06-02: Present\n- 2026-05-09: Present\n- 2026-05-08: Absent\n- 2026-05-06: Present\n- 2026-05-05: Present\n- 2026-04-20: Present\n- 2026-04-15: Present', '{\"source\":\"database\"}', '2026-07-19 09:49:00', '2026-07-19 09:49:00'),
(288, 6, 'user', 'What is my timetable?', NULL, '2026-07-20 06:16:26', '2026-07-20 06:16:26'),
(289, 6, 'bot', 'No timetable is available for your class yet.', '{\"source\":\"database\"}', '2026-07-20 06:16:26', '2026-07-20 06:16:26'),
(290, 6, 'user', 'attendence', NULL, '2026-07-20 06:16:43', '2026-07-20 06:16:43'),
(291, 6, 'bot', 'Your attendance summary:\n- Total Records: 6\n- Present: 5\n- Absent: 1\n- Attendance Percentage: 83.33%\n\nRecent records:\n- 2026-07-07: Present\n- 2026-06-25: Present\n- 2026-06-04: Present\n- 2026-06-02: Absent\n- 2026-05-09: Present\n- 2026-05-08: Present', '{\"source\":\"database\"}', '2026-07-20 06:16:43', '2026-07-20 06:16:43'),
(292, 2, 'user', 'show my todays attendence rate', NULL, '2026-07-21 06:09:34', '2026-07-21 06:09:34'),
(293, 2, 'bot', 'Your attendance summary:\n- Total Records: 12\n- Present: 10\n- Absent: 2\n- Attendance Percentage: 83.33%\n\nRecent records:\n- 2026-07-07: Present\n- 2026-06-25: Absent\n- 2026-06-04: Present\n- 2026-06-02: Present\n- 2026-05-09: Present\n- 2026-05-08: Absent\n- 2026-05-06: Present\n- 2026-05-05: Present\n- 2026-04-20: Present\n- 2026-04-15: Present', '{\"source\":\"database\"}', '2026-07-21 06:09:34', '2026-07-21 06:09:34'),
(294, 2, 'user', 'show my latest homework', NULL, '2026-07-21 06:10:05', '2026-07-21 06:10:05'),
(295, 2, 'bot', 'No homework has been assigned for today.', '{\"source\":\"database\"}', '2026-07-21 06:10:05', '2026-07-21 06:10:05'),
(296, 2, 'user', 'my previous homework', NULL, '2026-07-21 06:10:29', '2026-07-21 06:10:29'),
(297, 2, 'bot', 'Previous homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-07-21 06:10:29', '2026-07-21 06:10:29'),
(298, 2, 'user', 'solve my english homework', NULL, '2026-07-21 06:10:57', '2026-07-21 06:10:57'),
(299, 2, 'bot', 'I could not reach the AI service right now. Please try again shortly.', '{\"source\":\"ai_tutor\"}', '2026-07-21 06:11:29', '2026-07-21 06:11:29'),
(300, 2, 'user', 'solve my english homework', NULL, '2026-07-21 06:13:09', '2026-07-21 06:13:09'),
(301, 2, 'bot', 'No homework has been assigned for today.', '{\"source\":\"database\"}', '2026-07-21 06:13:09', '2026-07-21 06:13:09'),
(302, 2, 'user', 'my previous homework', NULL, '2026-07-21 06:13:30', '2026-07-21 06:13:30'),
(303, 2, 'bot', 'Previous homework for 10:\n- English (2026-06-03): write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples\n- Chemistry (2026-05-08): Do complete Chemistry Parctical Journals\n- Comp (2026-05-08): Do Complete Your Practical journals\n\nI found your homework. Would you like me to explain or solve it step-by-step?', '{\"source\":\"database\"}', '2026-07-21 06:13:30', '2026-07-21 06:13:30'),
(304, 2, 'user', 'can you help me to solve my English Homework ?', NULL, '2026-07-21 06:14:07', '2026-07-21 06:14:07'),
(305, 2, 'bot', '**English Homework – Noun & the 12 Tenses**\n\n---\n\n### 1. Definition of a Noun  \nA **noun** is a word that names a person, place, thing, idea, or feeling.  \n*Examples:*  \n- **Person:** teacher, Asad, doctor  \n- **Place:** school, Mumbai, park  \n- **Thing:** book, computer, water  \n- **Idea/Feeling:** freedom, happiness, courage  \n\n*(Write this definition in your grammar copy as instructed.)*\n\n---\n\n### 2. The 12 English Tenses  \n| Tense | Form (Affirmative) | Typical Use | Example 1 | Example 2 |\n|-------|--------------------|-------------|-----------|-----------|\n| **Simple Present** | V1 (base) / V1 + s/es (3rd sg) | Habitual actions, general truths | She **reads** every night. | The sun **rises** in the east. |\n| **Present Continuous** | am/is/are + V‑ing | Actions happening now or around now | They **are playing** football. | I **am studying** for the test. |\n| **Present Perfect** | has/have + V3 | Past action with present relevance | He **has finished** his homework. | We **have lived** here for five years. |\n| **Present Perfect Continuous** | has/have + been + V‑ing | Action started in the past and still continuing | She **has been working** on the project since morning. | They **have been waiting** for the bus for 20 minutes. |\n| **Simple Past** | V2 | Completed action at a specific past time | We **visited** the museum yesterday. | He **wrote** a letter last week. |\n| **Past Continuous** | was/were + V‑ing | Ongoing action in the past (often interrupted) | I **was watching** TV when the phone rang. | The children **were playing** outside when it started to rain. |\n| **Past Perfect** | had + V3 | Action completed before another past action | By the time she arrived, we **had already left**. | He **had finished** his work before the meeting began. |\n| **Past Perfect Continuous** | had + been + V‑ing | Ongoing action that was happening up to a certain past moment | They **had been traveling** for three hours when the car broke down. | I **had been studying** for two hours before the power went out. |\n| **Simple Future** | will + V1 | Prediction, decision made at the moment of speaking | I **will call** you tomorrow. | She **will join** the club next month. |\n| **Future Continuous** | will + be + V‑ing | Action that will be in progress at a specific future time | At 8 p.m., I **will be watching** a movie. | They **will be practicing** the dance tomorrow afternoon. |\n| **Future Perfect** | will + have + V3 | Action that will be completed before a certain future time | By next year, he **will have graduated**. | We **will have finished** the report by Friday. |\n| **Future Perfect Continuous** | will + have + been + V‑ing | Action that will have been ongoing up to a point in the future | By December, she **will have been teaching** for ten years. | They **will have been living** here for five years when we move. |\n\n*(Copy the table or write each tense with its two examples in your grammar copy.)*\n\n---\n\n### How to Complete the Assignment\n1. **Write the noun definition** at the top of the page.  \n2. **List each of the 12 tenses** (as shown above', '{\"source\":\"ai_tutor\"}', '2026-07-21 06:14:18', '2026-07-21 06:14:18'),
(306, 2, 'user', 'thanks for solving it', NULL, '2026-07-21 06:15:14', '2026-07-21 06:15:14'),
(307, 2, 'bot', 'You\'re welcome! If you need help with Chemistry or Computer practical journals, or anything else, just let me know. Happy studying!', '{\"source\":\"ai_fallback\"}', '2026-07-21 06:15:19', '2026-07-21 06:15:19'),
(308, 2, 'user', 'hi', NULL, '2026-08-15 07:21:21', '2026-08-15 07:21:21'),
(309, 2, 'bot', 'Hello! How can I help you today?', '{\"source\":\"ai_fallback\"}', '2026-08-15 07:21:25', '2026-08-15 07:21:25'),
(310, 2, 'user', 'kia ap mere liye coding kar sakte ho', NULL, '2026-08-15 07:21:58', '2026-08-15 07:21:58'),
(311, 2, 'bot', 'Sure! I can help you with coding concepts, writing or debugging code, and even school-related projects. \n\nWhat programming language or topic do you need help with? I\'ll explain it simply for your level.', '{\"source\":\"ai_fallback\"}', '2026-08-15 07:22:13', '2026-08-15 07:22:13');

-- --------------------------------------------------------

--
-- Table structure for table `class_subject`
--

CREATE TABLE `class_subject` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_class_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `conversations`
--

CREATE TABLE `conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'direct',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `conversations`
--

INSERT INTO `conversations` (`id`, `type`, `created_by`, `last_message_at`, `created_at`, `updated_at`) VALUES
(1, 'direct', 20, '2026-07-20 06:24:43', '2026-06-02 09:13:02', '2026-07-20 06:24:43');

-- --------------------------------------------------------

--
-- Table structure for table `conversation_user`
--

CREATE TABLE `conversation_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `last_read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `conversation_user`
--

INSERT INTO `conversation_user` (`id`, `conversation_id`, `user_id`, `last_read_at`, `created_at`, `updated_at`) VALUES
(1, 1, 20, '2026-08-15 06:21:38', '2026-06-02 09:13:02', '2026-08-15 06:21:38'),
(2, 1, 1, '2026-07-21 06:16:17', '2026-06-02 09:13:02', '2026-07-21 06:16:17');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fee_invoices`
--

CREATE TABLE `fee_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `billing_month` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` enum('unpaid','paid','waived') NOT NULL DEFAULT 'unpaid',
  `due_date` date DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `generated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fee_invoices`
--

INSERT INTO `fee_invoices` (`id`, `student_id`, `billing_month`, `amount`, `status`, `due_date`, `paid_at`, `notes`, `generated_by`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-06-01', 8500.00, 'paid', '2026-06-11', '2026-07-07 06:50:12', 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-07-07 06:50:12'),
(2, 3, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12'),
(3, 4, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12'),
(4, 5, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12'),
(5, 6, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12'),
(6, 7, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12'),
(7, 9, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12'),
(8, 10, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12'),
(9, 13, '2026-06-01', 8500.00, 'unpaid', '2026-06-11', NULL, 'Make sure to paid fees before due date to don\'t pay due date charges', 22, '2026-06-02 10:31:12', '2026-06-02 10:31:12');

-- --------------------------------------------------------

--
-- Table structure for table `fee_payment_receipts`
--

CREATE TABLE `fee_payment_receipts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fee_invoice_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED NOT NULL,
  `receipt_file` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `rejection_remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `homeworks`
--

CREATE TABLE `homeworks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `class` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `homeworks`
--

INSERT INTO `homeworks` (`id`, `teacher_id`, `class`, `subject`, `description`, `date`, `created_at`, `updated_at`) VALUES
(1, NULL, '10', 'Comp', 'Do Complete Your Practical journals', '2026-05-08', '2026-05-08 07:38:46', '2026-05-08 07:38:46'),
(2, NULL, '10', 'Chemistry', 'Do complete Chemistry Parctical Journals', '2026-05-08', '2026-05-08 07:39:49', '2026-05-08 07:39:49'),
(3, NULL, '6', 'English', 'Do Complete Your Grammer Work Tomorrow Copy Will Be checked', '2026-05-09', '2026-05-09 07:40:39', '2026-05-09 07:40:39'),
(4, NULL, '10', 'English', 'write a definition of noun in your grammer copy and name all the 12 tenses and explain them with 2 examples', '2026-06-03', '2026-06-03 07:10:13', '2026-06-03 07:10:13');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"0602338f-c123-4a55-ac91-38761d236644\",\"displayName\":\"App\\\\Notifications\\\\SystemModuleNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"App\\\\Notifications\\\\SystemModuleNotification\\\":6:{s:5:\\\"title\\\";s:17:\\\"Timetable Updated\\\";s:11:\\\"description\\\";s:55:\\\"A new timetable period was added. Monday 20:30 English.\\\";s:13:\\\"relatedModule\\\";s:9:\\\"timetable\\\";s:16:\\\"notificationType\\\";s:17:\\\"timetable_updated\\\";s:4:\\\"meta\\\";a:1:{s:18:\\\"timetable_entry_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"bd20f491-1554-416f-b179-dbb3cfc8fc1d\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1786794444,\"delay\":null}', 0, NULL, 1786794444, 1786794444),
(2, 'default', '{\"uuid\":\"3381979e-c3b2-4425-b1ce-0ed345fc3f21\",\"displayName\":\"App\\\\Notifications\\\\SystemModuleNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:4;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"App\\\\Notifications\\\\SystemModuleNotification\\\":6:{s:5:\\\"title\\\";s:17:\\\"Timetable Updated\\\";s:11:\\\"description\\\";s:55:\\\"A new timetable period was added. Monday 20:30 English.\\\";s:13:\\\"relatedModule\\\";s:9:\\\"timetable\\\";s:16:\\\"notificationType\\\";s:17:\\\"timetable_updated\\\";s:4:\\\"meta\\\";a:1:{s:18:\\\"timetable_entry_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"b65a6d9b-710d-442b-a96f-f7b908633a8f\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1786794444,\"delay\":null}', 0, NULL, 1786794444, 1786794444),
(3, 'default', '{\"uuid\":\"2c4d125b-f2a9-41af-89c3-2da398e49256\",\"displayName\":\"App\\\\Notifications\\\\SystemModuleNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"App\\\\Notifications\\\\SystemModuleNotification\\\":6:{s:5:\\\"title\\\";s:17:\\\"Timetable Updated\\\";s:11:\\\"description\\\";s:55:\\\"A new timetable period was added. Monday 20:30 English.\\\";s:13:\\\"relatedModule\\\";s:9:\\\"timetable\\\";s:16:\\\"notificationType\\\";s:17:\\\"timetable_updated\\\";s:4:\\\"meta\\\";a:1:{s:18:\\\"timetable_entry_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"23d3e2a6-ce27-4a34-aa82-b60734dbce3d\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1786794444,\"delay\":null}', 0, NULL, 1786794444, 1786794444),
(4, 'default', '{\"uuid\":\"2497e5bd-af02-4cf3-8ac8-7cd9035d098b\",\"displayName\":\"App\\\\Notifications\\\\SystemModuleNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:9;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"App\\\\Notifications\\\\SystemModuleNotification\\\":6:{s:5:\\\"title\\\";s:17:\\\"Timetable Updated\\\";s:11:\\\"description\\\";s:55:\\\"A new timetable period was added. Monday 20:30 English.\\\";s:13:\\\"relatedModule\\\";s:9:\\\"timetable\\\";s:16:\\\"notificationType\\\";s:17:\\\"timetable_updated\\\";s:4:\\\"meta\\\";a:1:{s:18:\\\"timetable_entry_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"ddbed6b4-bfea-4b2d-b795-389757437c65\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1786794444,\"delay\":null}', 0, NULL, 1786794444, 1786794444),
(5, 'default', '{\"uuid\":\"5357e594-4fcd-4ca9-bf63-f0b57ffc0c20\",\"displayName\":\"App\\\\Notifications\\\\SystemModuleNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"App\\\\Notifications\\\\SystemModuleNotification\\\":6:{s:5:\\\"title\\\";s:17:\\\"Timetable Updated\\\";s:11:\\\"description\\\";s:55:\\\"A new timetable period was added. Monday 20:30 English.\\\";s:13:\\\"relatedModule\\\";s:9:\\\"timetable\\\";s:16:\\\"notificationType\\\";s:17:\\\"timetable_updated\\\";s:4:\\\"meta\\\";a:1:{s:18:\\\"timetable_entry_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"ad8a2bb7-c71f-423b-8647-186241d44bb8\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1786794444,\"delay\":null}', 0, NULL, 1786794444, 1786794444),
(6, 'default', '{\"uuid\":\"156de992-24cf-4186-bf74-9251f8d2d974\",\"displayName\":\"App\\\\Notifications\\\\SystemModuleNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:11;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"App\\\\Notifications\\\\SystemModuleNotification\\\":6:{s:5:\\\"title\\\";s:17:\\\"Timetable Updated\\\";s:11:\\\"description\\\";s:55:\\\"A new timetable period was added. Monday 20:30 English.\\\";s:13:\\\"relatedModule\\\";s:9:\\\"timetable\\\";s:16:\\\"notificationType\\\";s:17:\\\"timetable_updated\\\";s:4:\\\"meta\\\";a:1:{s:18:\\\"timetable_entry_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"ce9d95e5-ea04-4c38-a68d-1f5b1741b8ac\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1786794444,\"delay\":null}', 0, NULL, 1786794444, 1786794444),
(7, 'default', '{\"uuid\":\"2f39588f-fa10-4781-b19f-c21015bdf051\",\"displayName\":\"App\\\\Notifications\\\\SystemModuleNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:12;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:42:\\\"App\\\\Notifications\\\\SystemModuleNotification\\\":6:{s:5:\\\"title\\\";s:17:\\\"Timetable Updated\\\";s:11:\\\"description\\\";s:55:\\\"A new timetable period was added. Monday 20:30 English.\\\";s:13:\\\"relatedModule\\\";s:9:\\\"timetable\\\";s:16:\\\"notificationType\\\";s:17:\\\"timetable_updated\\\";s:4:\\\"meta\\\";a:1:{s:18:\\\"timetable_entry_id\\\";i:1;}s:2:\\\"id\\\";s:36:\\\"ca3e8604-ce6b-4266-b422-ecf90fdce40b\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\",\"batchId\":null},\"createdAt\":1786794444,\"delay\":null}', 0, NULL, 1786794444, 1786794444);

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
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
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `body` longtext NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `conversation_id`, `sender_id`, `body`, `read_at`, `created_at`, `updated_at`) VALUES
(1, 1, 20, 'hi i am daniyal', NULL, '2026-06-02 09:13:18', '2026-06-02 09:13:18'),
(2, 1, 1, 'g sir m asad', NULL, '2026-06-02 09:14:23', '2026-06-02 09:14:23'),
(3, 1, 1, 'sir mene aj ka english ka homework complete karlia hai', NULL, '2026-06-03 11:31:36', '2026-06-03 11:31:36'),
(4, 1, 1, 'sir apne jawaab nhi diya', NULL, '2026-06-04 11:37:55', '2026-06-04 11:37:55'),
(5, 1, 20, 'okay beta ap school akr mujhe check karwa di jiyega', NULL, '2026-06-04 11:39:41', '2026-06-04 11:39:41'),
(6, 1, 20, 'done sir', NULL, '2026-06-23 07:16:59', '2026-06-23 07:16:59'),
(7, 1, 20, 'Assalamu Alaikum Sir', NULL, '2026-07-19 06:31:08', '2026-07-19 06:31:08'),
(8, 1, 1, 'Wa alaikum', NULL, '2026-07-20 06:24:43', '2026-07-20 06:24:43');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_04_08_111907_create_permission_tables', 2),
(5, '2026_04_09_051237_create_students_table', 3),
(6, '2026_04_10_124328_create_attendances_table', 4),
(7, '2026_04_10_125410_add_user_id_to_students_table', 5),
(8, '2026_05_06_080355_add_parent_id_to_students_table', 6),
(9, '2026_05_07_154609_add_link_code_to_students_table', 7),
(10, '2026_05_08_122440_create_homeworks_table', 8),
(11, '2026_05_14_095634_create_test_marks_table', 9),
(12, '2026_06_02_115715_create_teachers_table', 10),
(13, '2026_06_02_180000_create_academic_structure_tables', 11),
(14, '2026_06_02_180100_create_fee_notice_timetable_tables', 11),
(15, '2026_06_02_180200_create_chatbot_and_ticket_tables', 11),
(16, '2026_06_02_180300_create_messaging_and_audit_tables', 11),
(17, '2026_06_02_180400_add_account_controls_to_users_table', 11),
(18, '2026_06_02_180500_create_default_admin_accounts', 12),
(19, '2026_06_03_000001_create_fee_payment_receipts_table', 13),
(20, '2026_07_31_000001_create_monthly_planner_tables', 14),
(21, '2026_07_31_000002_create_notifications_table_if_missing', 14),
(22, '2026_07_31_000003_upgrade_timetable_and_create_substitutions', 15);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 4),
(1, 'App\\Models\\User', 5),
(1, 'App\\Models\\User', 6),
(1, 'App\\Models\\User', 9),
(1, 'App\\Models\\User', 10),
(1, 'App\\Models\\User', 11),
(1, 'App\\Models\\User', 12),
(1, 'App\\Models\\User', 16),
(1, 'App\\Models\\User', 23),
(2, 'App\\Models\\User', 3),
(2, 'App\\Models\\User', 13),
(3, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 21),
(5, 'App\\Models\\User', 18),
(5, 'App\\Models\\User', 20),
(6, 'App\\Models\\User', 22);

-- --------------------------------------------------------

--
-- Table structure for table `monthly_planners`
--

CREATE TABLE `monthly_planners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED NOT NULL,
  `school_class_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `academic_session` varchar(255) NOT NULL,
  `month` date NOT NULL,
  `status` enum('draft','submitted') NOT NULL DEFAULT 'draft',
  `submitted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `monthly_planners`
--

INSERT INTO `monthly_planners` (`id`, `teacher_id`, `school_class_id`, `subject_id`, `academic_session`, `month`, `status`, `submitted_at`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 1, '2026-2027', '2026-08-01', 'submitted', '2026-08-15 07:19:18', '2026-08-15 06:50:31', '2026-08-15 07:19:18');

-- --------------------------------------------------------

--
-- Table structure for table `monthly_planner_days`
--

CREATE TABLE `monthly_planner_days` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `monthly_planner_id` bigint(20) UNSIGNED NOT NULL,
  `plan_date` date NOT NULL,
  `day_number` tinyint(3) UNSIGNED NOT NULL,
  `topic` varchar(255) DEFAULT NULL,
  `chapter` varchar(255) DEFAULT NULL,
  `learning_objective` text DEFAULT NULL,
  `class_activity` text DEFAULT NULL,
  `homework` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `notified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `monthly_planner_days`
--

INSERT INTO `monthly_planner_days` (`id`, `monthly_planner_id`, `plan_date`, `day_number`, `topic`, `chapter`, `learning_objective`, `class_activity`, `homework`, `notes`, `notified_at`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-08-01', 1, 'Introduction to the Syllabus & Reading Strategies', 'Orientation & Introduction', 'Students will understand course expectations and learn skimming and scanning techniques for reading.', 'Interactive discussion on reading habits; reading a short passage and practicing skimming.', 'Read Unit 1 story once and highlight unfamiliar words.', 'Encourage students to maintain a separate vocabulary notebook.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(2, 1, '2026-08-02', 2, 'Reading Comprehension - Unit 1 (Part 1)', 'Unit 1: Prose / Story', 'Students will be able to comprehend the central theme and character motivations in the text.', 'Popcorn reading in class; teacher explaining difficult idioms and phrases.', 'Write down meanings of highlighted words in sentences.', 'Focus on pronunciation and correct pauses during reading.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(3, 1, '2026-08-03', 3, 'Reading Comprehension - Unit 1 (Part 2)', 'Unit 1: Prose / Story', 'Students will analyze the plot development and author\'s tone.', 'Q&A session based on the text; group discussion on the main character\'s choices.', 'Answer textbook questions 1 to 3 in the notebook.', 'Check notebook progress for Day 2 homework.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(4, 1, '2026-08-04', 4, 'Vocabulary & Word Meanings', 'Unit 1: Exercises', 'Students will learn synonyms, antonyms, and contextual usage of new words.', 'Vocabulary matching game on the whiteboard; sentence-making competition in pairs.', 'Make sentences using 5 new words from the vocabulary list.', 'Emphasize using words in appropriate contexts.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(5, 1, '2026-08-05', 5, 'Parts of Speech Review', 'English Grammar & Composition', 'Students will identify and correctly use various parts of speech in complex sentences.', 'Board exercise identifying nouns, verbs, adjectives, and adverbs in given sentences.', 'Complete Grammar Worksheet 1.', 'Quick revision of basic grammar concepts before moving to advanced rules.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(6, 1, '2026-08-06', 6, 'Poetry - Introduction & Reading', 'Unit 2: Poem (Nature/Moral theme)', 'Students will appreciate poetic devices like rhyme scheme and imagery.', 'Recitation of the poem with proper rhythm and intonation by the teacher, followed by students.', 'Memorize the first stanza of the poem.', 'Explain the difference between literal and figurative language.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(7, 1, '2026-08-07', 7, 'Poetry Analysis & Paraphrasing', 'Unit 2: Poem', 'Students will be able to paraphrase stanzas and explain central ideas.', 'Group activity: Each group analyzes a different stanza and presents it to the class.', 'Write down the paraphrased version of the poem in your own words', 'Guide students on how to avoid copying lines word-for-word during paraphrasing.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(8, 1, '2026-08-08', 8, 'Writing Skills - Paragraph Writing', 'Composition & Writing', 'Students will structure a well-organized paragraph with a topic sentence and supporting details.', 'Brainstorming ideas on a common topic (e.g., \"The Importance of Discipline\") on the board.', 'Write a paragraph on \"My Ambition in Life\" (100–120 words).', 'Check for cohesion, coherence, and grammatical accuracy.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(9, 1, '2026-08-09', 9, 'Grammar - Tenses (Active & Review)', 'English Grammar', 'Students will master the usage of Past and Future tenses in narrative writing.', 'Sentence transformation drills on the board.', 'Complete exercises on tense correction from the workbook.', 'Pay attention to common errors regarding time markers.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(10, 1, '2026-08-10', 10, 'Reading Comprehension - Unit 3 (Informational Text)', 'Unit 3: Informational / Scientific Article', 'Students will extract factual data and main arguments from an informational text.', 'Silent reading for 15 minutes, followed by a collaborative mind-mapping session on the board.', 'Summarize the main points of the article in 5 bullet points.', 'Train students to look for keywords while reading non-fiction.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(11, 1, '2026-08-11', 11, 'Comprehension Exercises & Glossary', 'Unit 3: Exercises', 'Students will answer short and long analytical questions based on Unit 3.', 'Peer review of homework summaries; discussion on technical terms used in the text.', 'Solve textbook exercise questions for Unit 3.', 'Ensure answers are concise and to the point.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(12, 1, '2026-08-12', 12, 'Listening Skills Practice', 'Oral & Aural Communication', 'Students will listen attentively to a recorded audio passage and extract key details.', 'Playing a short listening clip; students fill out a missing-word questionnaire.', 'Listen to an English news snippet online and write down 3 key headlines.', 'Focus on active listening and note-taking speed.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(13, 1, '2026-08-13', 13, 'Grammar - Direct and Indirect Speech (Statements)', 'English Grammar', 'Students will convert direct speech statements into indirect speech correctly.', 'Explanation of reporting verbs and tense changes; rule chart presentation on the board.', 'Convert 10 sentences from direct to indirect speech.', 'Highlight changes in pronouns and time indicators.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(14, 1, '2026-08-14', 14, 'Speaking Skills - Role Play / Presentation', 'Oral Communication', 'Students will express their opinions clearly and confidently on a given topic.', 'Mini-speeches (2 minutes each) in pairs on \"Technology in Education\".', 'Prepare a short speech on \"Value of Time\" for the next class.', 'Grade students informally based on confidence, tone, and pronunciation.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(15, 1, '2026-08-15', 15, 'Mid-Month Revision & Quiz', 'Units 1 to 3 Review', 'To assess student understanding of vocabulary, grammar rules, and reading texts covered so far.', 'Conduct a 20-minute written class quiz followed by immediate discussion of answers.', 'Revise all grammar rules and vocabulary lists from Units 1 to 3.', 'Identify weak areas of students for targeted support.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(16, 1, '2026-08-16', 16, 'Reading Comprehension - Unit 4 (Biography / Historical text)', 'Unit 4: Biography / Narrative', 'Students will trace the chronological events and achievements of a prominent figure.', 'Reading aloud with emphasis on historical context and dates.', 'Timeline creation of the prominent figure\'s life based on the chapter.', 'Connect historical narratives with moral values.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(17, 1, '2026-08-17', 17, 'Vocabulary & Suffixes/Prefixes', 'Unit 4: Word Building', 'Students will form new words using appropriate prefixes and suffixes.', 'Board puzzle: changing root words into nouns, adjectives, and adverbs.', 'Complete word family table in the workbook.', 'Explain how word forms change grammatical functions in sentences.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(18, 1, '2026-08-18', 18, 'Grammar - Direct and Indirect Speech (Interrogatives & Imperatives', 'English Grammar', 'Students will master indirect speech conversions for questions and commands.', 'Solving complex conversion examples on the board with student participation.', 'Exercise on interrogative and imperative sentence conversions.', 'Remind students that question marks are removed in indirect questions.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(19, 1, '2026-08-19', 19, 'Writing Skills - Letter / Application Writing', 'Composition', 'Students will format and write formal applications and letters correctly.', 'Breakdown of formal letter format (Sender\'s address, date, receiver, subject, body, sign-off).', 'Write an application to the principal for sick leave.', 'Strict checking of punctuation and indentation layout.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(20, 1, '2026-08-20', 20, 'Poetry - Second Poem Reading & Analysis', 'Unit 5: Poem', 'Students will analyze imagery, metaphors, and similes used in the poem.', 'Line-by-line explanation with student interpretations of poetic imagery.', 'Find out all figures of speech (simile, metaphor, personification) used in the poem.', 'Encourage creative thinking about what the poet wants to convey.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(21, 1, '2026-08-21', 21, 'Reading Comprehension - Unit 6 (Social / Moral Issue)', 'Unit 6: Prose / Article', 'Students will discuss social responsibilities and ethical values portrayed in the text.', 'Class debate on the core theme of the chapter (e.g., community service or honesty).', 'Write a short review (50 words) of the chapter\'s core message.', 'Promote healthy classroom discussions and respectful listening.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(22, 1, '2026-08-22', 22, 'Grammar - Conditional Sentences (Type 1 & Type 2)', 'English Grammar', 'Students will construct and use conditional sentences accurately.', 'Sentence completion game: Teacher gives \"If...\" clause, students supply the main clause.', 'Write 5 sentences each for Type 1 and Type 2 conditionals.', 'Clearly explain verb tense pairings in conditional clauses.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:17'),
(23, 1, '2026-08-23', 23, 'Writing Skills - Essay Writing (Narrative/Descriptive)', 'Composition', 'Students will write a structured essay with an introduction, body paragraphs, and conclusion.', 'Discussing outline creation and thesis statements using a sample essay topic.', 'Write an essay on \"A Rainy Day\" (200-250 words).', 'Focus on vocabulary enrichment and transition words.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(24, 1, '2026-08-24', 24, 'Vocabulary & Idiomatic Expressions', 'Supplementary Reader / Grammar', 'Students will learn common English idioms and use them appropriately in sentences.', 'Matching idioms with their meanings; creating hilarious sentence contexts in groups.', 'Learn 10 common idioms and make sentences.', 'Avoid overly archaic idioms; focus on contemporary standard usage.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(25, 1, '2026-08-25', 25, 'Reading Comprehension - Unit 7 (Science / Technology)', 'Unit 7: Technical Article', 'Students will understand technical descriptions and cause-and-effect relationships.', 'Reading technical text excerpts; drawing flowcharts of processes explained in the text.', 'Answer comprehension questions from Unit 7.', 'Help students bridge the gap between literature and scientific reading.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(26, 1, '2026-08-26', 26, 'Grammar - Conditional Sentences (Type 3) & Mixed', 'English Grammar', 'Students will master advanced conditional sentence structures.', 'Error-spotting exercise on the board involving mixed conditionals.', 'Complete workbook worksheet on conditionals.', 'Address common confusion between Type 2 and Type 3 past structures.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(27, 1, '2026-08-27', 27, 'Writing Skills - Story Writing / Dialogue Writing', 'Narrative arc explanation (Introduction, Rising Action, Climax, Resolution).', 'Students will write creative stories based on outlines or prompts.', 'Collaborative story building: each student adds one sentence in a chain.', 'Write a short story based on the moral \"Haste makes waste\".', 'Encourage creativity and vivid descriptions.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(28, 1, '2026-08-28', 28, 'Comprehensive Reading & Revision of Remaining Units', 'General Review', 'Students will clear doubts regarding previous chapters, difficult words, and grammar rules.', 'Open Q&A session where students ask doubts from any chapter covered.', 'Review all grammar rules learned during the month.', 'Keep session student-driven to address actual learning gaps.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(29, 1, '2026-08-29', 29, 'Practice Test - Grammar & Composition', 'Assessment Prep', 'Students will practice solving board-pattern questions under timed conditions.', 'Timed test practice in class (Grammar components, translation/essay).', 'Complete remaining incomplete notes or homework assignments.', 'Explain marking criteria for board exams.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(30, 1, '2026-08-30', 30, 'Paper Solving & Discussion', 'Revision & Evaluation', 'Students will analyze common mistakes made during practice tests and learn how to avoid them.', 'Reviewing sample answers on the board and discussing model solutions.', 'Final revision of the monthly syllabus.', 'Emphasize neat presentation and time management.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18'),
(31, 1, '2026-08-31', 31, 'Monthly Assessment & Wrap-up', 'Monthly Evaluation Test', 'Comprehensive evaluation of student learning for the month.', 'Conducting the final monthly test for the English subject.', 'None (Relaxation day after the test).', 'Prepare grade sheets and plan remedial classes for students who scored low.', NULL, '2026-08-15 06:50:31', '2026-08-15 07:19:18');

-- --------------------------------------------------------

--
-- Table structure for table `notices`
--

CREATE TABLE `notices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `school_class_id` bigint(20) UNSIGNED DEFAULT NULL,
  `target_type` enum('school','class') NOT NULL DEFAULT 'school',
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `starts_at` timestamp NULL DEFAULT NULL,
  `ends_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notices`
--

INSERT INTO `notices` (`id`, `user_id`, `school_class_id`, `target_type`, `title`, `body`, `starts_at`, `ends_at`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'class', 'Upcoming Event', 'Vision Tech To Showcase Your Talent \r\nRegistration Start At : 6/6/2026\r\nEnd At                      :  7/6/2026', '2026-06-06 10:12:00', '2026-07-06 10:12:00', '2026-06-06 05:13:07', '2026-06-06 05:13:07'),
(2, 2, NULL, 'school', 'Open Mic', 'Open Mic Show To Shaowcase your talent\r\nStart At : 19/6/2026\r\nEnd AT  : 19/7/2026', '2026-06-19 09:34:00', '2026-07-19 09:34:00', '2026-06-19 04:35:07', '2026-06-19 04:35:07'),
(3, 20, 1, 'class', 'TEch Wiz', 'Upcoming Tech Wiz Event', '2026-07-20 06:06:45', NULL, '2026-07-20 06:06:45', '2026-07-20 06:06:45');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'student', 'web', '2026-06-02 09:08:23', '2026-06-02 09:08:23'),
(2, 'parent', 'web', '2026-06-02 09:08:23', '2026-06-02 09:08:23'),
(3, 'admin', 'web', '2026-06-02 09:43:12', '2026-06-02 09:43:12'),
(5, 'teacher', 'web', '2026-06-02 09:08:23', '2026-06-02 09:08:23'),
(6, 'super_admin', 'web', '2026-06-02 09:43:12', '2026-06-02 09:43:12');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `school_classes`
--

CREATE TABLE `school_classes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `section` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `school_classes`
--

INSERT INTO `school_classes` (`id`, `name`, `section`, `description`, `created_at`, `updated_at`) VALUES
(1, '10', NULL, NULL, '2026-06-02 09:08:19', '2026-06-02 09:08:19'),
(2, '6', NULL, NULL, '2026-06-02 09:08:20', '2026-06-02 09:08:20'),
(3, '7', NULL, NULL, '2026-06-02 09:08:20', '2026-06-02 09:08:20');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('uDixcd1BQoEQTdpKOVNG2t6DxAtF2mOzJ4Aqxobv', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzA3SXRKNTVDT2FtQlBTdktZVEpGbEdpM1E3OHpOZU1HSW45UkVrZiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1786796552);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `school_class_id` bigint(20) UNSIGNED DEFAULT NULL,
  `roll_number` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `link_code` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `email`, `class`, `school_class_id`, `roll_number`, `created_at`, `updated_at`, `user_id`, `parent_id`, `link_code`) VALUES
(1, 'Asad Raza', 'm.asadraza0001@gmail.com', '10', 1, '903', '2026-04-09 00:18:59', '2026-05-07 11:06:30', 1, 3, 'TCNHJZ'),
(3, 'Hassan', 'hassan@gmail.com', '10', 1, '904', '2026-04-09 00:42:42', '2026-05-07 10:52:32', 4, NULL, 'XUIOFQ'),
(4, 'Afham', 'afham@gmail.com', '10', 1, '905', '2026-04-14 05:51:30', '2026-05-07 10:52:32', 6, NULL, 'MUXMPZ'),
(5, 'Mustafa', 'mustafa@gmail.com', '10', 1, '916', '2026-04-14 12:00:01', '2026-05-07 10:52:32', 9, NULL, 'G900EU'),
(6, 'Yaseen', 'yaseen@gmail.com', '10', 1, '915', '2026-04-15 06:41:38', '2026-05-07 10:52:32', 5, NULL, 'QBSPN4'),
(7, 'haseeb', 'haseeb@gmail.com', '7', 3, '702', '2026-04-15 07:04:51', '2026-05-07 10:52:32', 10, NULL, 'M9XSVH'),
(9, 'Abdullah', 'abdullah@gmail.com', '10', 1, '917', '2026-05-05 05:34:43', '2026-05-07 10:52:32', 11, NULL, 'YVKRWQ'),
(10, 'Hasnain', 'hasnain@gmail.com', '10', 1, '918', '2026-05-05 05:48:44', '2026-05-07 10:52:32', 12, NULL, 'E9RJD4'),
(13, 'Ayaan Raza', 'ayan@gmail.com', '6', 2, '601', '2026-05-08 07:07:15', '2026-05-08 07:12:29', 16, 13, '9VHFRM');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `name`, `code`, `description`, `created_at`, `updated_at`) VALUES
(1, 'English', NULL, NULL, '2026-08-15 06:44:23', '2026-08-15 06:44:23');

-- --------------------------------------------------------

--
-- Table structure for table `substitute_assignments`
--

CREATE TABLE `substitute_assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `timetable_entry_id` bigint(20) UNSIGNED NOT NULL,
  `absent_teacher_id` bigint(20) UNSIGNED NOT NULL,
  `substitute_teacher_id` bigint(20) UNSIGNED NOT NULL,
  `assignment_date` date NOT NULL,
  `notes` text DEFAULT NULL,
  `assigned_by` bigint(20) UNSIGNED DEFAULT NULL,
  `notified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `requester_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED DEFAULT NULL,
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `chatbot_conversation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'general',
  `status` enum('open','in_progress','resolved','closed') NOT NULL DEFAULT 'open',
  `priority` enum('low','normal','high') NOT NULL DEFAULT 'normal',
  `subject` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `support_tickets`
--

INSERT INTO `support_tickets` (`id`, `requester_id`, `student_id`, `assigned_to`, `chatbot_conversation_id`, `type`, `status`, `priority`, `subject`, `description`, `resolved_at`, `created_at`, `updated_at`) VALUES
(1, 3, 1, NULL, 3, 'complaint', 'open', 'high', 'my complaint is that my child was harassed by some matric class boys and so scared and don\'t want to go school so please...', 'my complaint is that my child was harassed by some matric class boys and so scared and don\'t want to go school so please make a decision or other wise i complaint to the police and cut the fir', NULL, '2026-06-02 09:18:23', '2026-06-02 09:18:23'),
(2, 3, 1, NULL, 3, 'complaint', 'open', 'high', 'my complaint is that my child was harassed by some matric class boys and so scared and don\'t want to go school so please...', 'my complaint is that my child was harassed by some matric class boys and so scared and don\'t want to go school so please make a decision or other wise i complaint to the police and cut the fir', NULL, '2026-06-04 11:40:49', '2026-06-04 11:40:49');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `school_class_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `class_assigned` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `user_id`, `school_class_id`, `subject_id`, `name`, `email`, `phone`, `subject`, `class_assigned`, `created_at`, `updated_at`) VALUES
(2, 20, 1, 1, 'Sir Daniyal', 'daniyal@gmail.com', '03254896219', 'English', '10', '2026-06-02 07:29:38', '2026-08-15 06:44:23');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_absences`
--

CREATE TABLE `teacher_absences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED NOT NULL,
  `absence_date` date NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `reported_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teacher_assignments`
--

CREATE TABLE `teacher_assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED NOT NULL,
  `school_class_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teacher_assignments`
--

INSERT INTO `teacher_assignments` (`id`, `teacher_id`, `school_class_id`, `subject_id`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 1, '2026-08-15 06:44:23', '2026-08-15 06:44:23');

-- --------------------------------------------------------

--
-- Table structure for table `test_marks`
--

CREATE TABLE `test_marks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `marks` int(11) NOT NULL,
  `total_marks` int(11) NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `test_marks`
--

INSERT INTO `test_marks` (`id`, `student_id`, `teacher_id`, `subject`, `marks`, `total_marks`, `date`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'Comp', 98, 100, '2026-05-14', '2026-05-14 05:10:09', '2026-05-14 05:10:09'),
(2, 1, NULL, 'English', 97, 100, '2026-05-14', '2026-05-14 05:49:57', '2026-05-14 05:52:41'),
(3, 1, NULL, 'Chemistry', 89, 100, '2026-06-02', '2026-06-02 06:22:54', '2026-06-02 06:22:54');

-- --------------------------------------------------------

--
-- Table structure for table `timetable_entries`
--

CREATE TABLE `timetable_entries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_class_id` bigint(20) UNSIGNED NOT NULL,
  `subject_id` bigint(20) UNSIGNED NOT NULL,
  `teacher_id` bigint(20) UNSIGNED DEFAULT NULL,
  `day_of_week` varchar(255) NOT NULL,
  `period_number` tinyint(3) UNSIGNED DEFAULT NULL,
  `starts_at` time NOT NULL,
  `ends_at` time NOT NULL,
  `room` varchar(255) DEFAULT NULL,
  `room_number` varchar(255) DEFAULT NULL,
  `effective_from` date DEFAULT NULL,
  `effective_until` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `timetable_entries`
--

INSERT INTO `timetable_entries` (`id`, `school_class_id`, `subject_id`, `teacher_id`, `day_of_week`, `period_number`, `starts_at`, `ends_at`, `room`, `room_number`, `effective_from`, `effective_until`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 2, 'Monday', 1, '20:30:00', '21:00:00', '1', '1', '2026-12-08', '2026-12-09', '2026-08-15 06:47:22', '2026-08-15 06:47:22');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `blocked_at` timestamp NULL DEFAULT NULL,
  `suspended_until` timestamp NULL DEFAULT NULL,
  `suspension_reason` text DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `status`, `blocked_at`, `suspended_until`, `suspension_reason`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Asad Raza', 'm.asadraza0001@gmail.com', NULL, '$2y$12$KV5IYHvO64H76dB89Ntz/eVsOLCn7gmWAaS1jFCCvHAUJ8EDcMi6C', 'active', NULL, NULL, NULL, NULL, '2026-04-07 07:36:12', '2026-05-05 05:37:30'),
(2, 'Sabih', 'sabih@gmail.com', NULL, '$2y$12$jvmcw19UVG5ft2m2tIaQFupBXE7wXXWyP7g1CCIlHldwtmI0OCrCe', 'active', NULL, NULL, NULL, NULL, '2026-04-08 06:36:49', '2026-04-15 06:35:39'),
(3, 'Sir Rumaan', 'rumaan@gmail.com', NULL, '$2y$12$1TOk.LmJsCc4UTWv/IDgFO/DFscn7nxob7yX1KXffT2wcVEYY13ri', 'active', NULL, NULL, NULL, NULL, '2026-04-08 06:38:50', '2026-04-15 06:37:36'),
(4, 'Hassan', 'hassan@gmail.com', NULL, '$2y$12$JHVK2qosYv223K9L9n.GoeH4o9Q6NIKn3j3Ok.CqFVgv/95hld0DG', 'active', NULL, NULL, NULL, NULL, '2026-04-10 08:26:04', '2026-04-15 06:31:14'),
(5, 'Yaseen', 'yaseen@gmail.com', NULL, '$2y$12$um9dnl6QlzSJzdRfSJ4UduNzmW6lVBKiMTzSpG/9WpJ6Vos5Vaa1C', 'active', NULL, NULL, NULL, NULL, '2026-04-14 05:29:02', '2026-04-15 06:41:38'),
(6, 'Afham', 'afham@gmail.com', NULL, '$2y$12$Bv8/UWGubQbmzbuJpcGZIOZEANGxZJfG7rtnhJo2TsBmrmtpUZPZq', 'active', NULL, NULL, NULL, NULL, '2026-04-14 05:42:14', '2026-04-15 06:31:15'),
(9, 'Mustafa', 'mustafa@gmail.com', NULL, '$2y$12$ox7d8g6ckIEeYJzBuoq6FeMFpQtabcIC.glpqOb2LCDxjZQ5EWJp6', 'active', NULL, NULL, NULL, NULL, '2026-04-14 12:00:01', '2026-04-15 06:31:15'),
(10, 'haseeb', 'haseeb@gmail.com', NULL, '$2y$12$IvELJ8HXEYpkdJtHUUvcMuU.XYVX.eprPYt2VuRJSrEGG6jdyGfjy', 'active', NULL, NULL, NULL, NULL, '2026-04-15 07:04:51', '2026-05-05 05:32:36'),
(11, 'Abdullah', 'abdullah@gmail.com', NULL, '$2y$12$Hp0N/VOGNIdCURgVuoAWLeeY/BFSBjVzB/nNt.qTu8pDlSsG48K8a', 'active', NULL, NULL, NULL, NULL, '2026-05-05 05:34:27', '2026-05-05 05:37:09'),
(12, 'Hasnain', 'hasnain@gmail.com', NULL, '$2y$12$8XDZFGJeQPwX0VGjS4OgjenG5iCi5U1q5lbk5vNwCOu7LSIXfqDJG', 'active', NULL, NULL, NULL, NULL, '2026-05-05 05:48:44', '2026-05-05 05:48:44'),
(13, 'Shahid Saleem', 'shahid@gmail.com', NULL, '$2y$12$W2s7kmnwO.UMfn/q4PhvbeYBGT1RV.3vOrJGuGzR6RwAtQJ0EyRH6', 'active', NULL, NULL, NULL, NULL, '2026-05-08 06:56:44', '2026-05-08 06:56:44'),
(16, 'Ayaan Raza', 'ayan@gmail.com', NULL, '$2y$12$kIcCgl6lHpLDWgVetK8Qb.drIdEDpN0B43BDe9VG8eF5N1HsKbBBy', 'active', NULL, NULL, NULL, NULL, '2026-05-08 07:07:15', '2026-05-08 07:07:15'),
(20, 'Sir Daniyal', 'daniyal@gmail.com', NULL, '$2y$12$MxAIy19usk763D2EFNiNdebL51wuwY3g2Z/aRZy7iqnfrbXTTaMYu', 'active', NULL, NULL, NULL, NULL, '2026-06-02 07:29:38', '2026-06-02 07:29:38'),
(21, 'System Admin', 'admin@school.test', NULL, '$2y$12$KoZZNdi1X2jt7jGeJ8WMnuQn2oYINFbBPGQ77VwIiP5GmF85wTVCW', 'active', NULL, NULL, NULL, NULL, '2026-06-02 09:43:12', '2026-06-02 09:43:12'),
(22, 'Super Admin', 'superadmin@school.test', NULL, '$2y$12$8lOSWZFx7hgfZ8IdgflW6OrNBAxpGXvUHufm6KcX3plHXIeyNfv6a', 'active', NULL, NULL, NULL, NULL, '2026-06-02 09:43:12', '2026-06-02 09:43:12'),
(23, 'Rafay', 'rafay@gmail.com', NULL, '$2y$12$tSQuVAlQ6HSVfIMpbB9wG.06rO/cNIsj5t9KGdLKKrD1byV2BdzAa', 'active', NULL, NULL, NULL, NULL, '2026-06-25 06:24:08', '2026-06-25 06:24:08');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_attendance` (`student_id`,`date`),
  ADD KEY `attendances_teacher_id_foreign` (`teacher_id`),
  ADD KEY `attendances_marked_by_foreign` (`marked_by`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `chatbot_conversations`
--
ALTER TABLE `chatbot_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chatbot_conversations_user_id_foreign` (`user_id`);

--
-- Indexes for table `chatbot_messages`
--
ALTER TABLE `chatbot_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chatbot_messages_conversation_id_foreign` (`conversation_id`);

--
-- Indexes for table `class_subject`
--
ALTER TABLE `class_subject`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `class_subject_school_class_id_subject_id_unique` (`school_class_id`,`subject_id`),
  ADD KEY `class_subject_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `conversations`
--
ALTER TABLE `conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversations_created_by_foreign` (`created_by`);

--
-- Indexes for table `conversation_user`
--
ALTER TABLE `conversation_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `conversation_user_conversation_id_user_id_unique` (`conversation_id`,`user_id`),
  ADD KEY `conversation_user_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fee_invoices`
--
ALTER TABLE `fee_invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fee_invoices_student_id_billing_month_unique` (`student_id`,`billing_month`),
  ADD KEY `fee_invoices_generated_by_foreign` (`generated_by`);

--
-- Indexes for table `fee_payment_receipts`
--
ALTER TABLE `fee_payment_receipts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fee_payment_receipts_fee_invoice_id_foreign` (`fee_invoice_id`),
  ADD KEY `fee_payment_receipts_student_id_foreign` (`student_id`),
  ADD KEY `fee_payment_receipts_parent_id_foreign` (`parent_id`),
  ADD KEY `fee_payment_receipts_verified_by_foreign` (`verified_by`),
  ADD KEY `fee_payment_receipts_status_uploaded_at_index` (`status`,`uploaded_at`);

--
-- Indexes for table `homeworks`
--
ALTER TABLE `homeworks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `homeworks_teacher_id_foreign` (`teacher_id`);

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
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_conversation_id_foreign` (`conversation_id`),
  ADD KEY `messages_sender_id_foreign` (`sender_id`);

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
-- Indexes for table `monthly_planners`
--
ALTER TABLE `monthly_planners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `monthly_planner_unique_scope` (`teacher_id`,`school_class_id`,`subject_id`,`academic_session`,`month`),
  ADD KEY `monthly_planners_school_class_id_foreign` (`school_class_id`),
  ADD KEY `monthly_planners_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `monthly_planner_days`
--
ALTER TABLE `monthly_planner_days`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `monthly_planner_days_monthly_planner_id_plan_date_unique` (`monthly_planner_id`,`plan_date`);

--
-- Indexes for table `notices`
--
ALTER TABLE `notices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notices_user_id_foreign` (`user_id`),
  ADD KEY `notices_school_class_id_foreign` (`school_class_id`);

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
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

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
-- Indexes for table `school_classes`
--
ALTER TABLE `school_classes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `school_classes_name_section_unique` (`name`,`section`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_email_unique` (`email`),
  ADD UNIQUE KEY `students_roll_number_unique` (`roll_number`),
  ADD UNIQUE KEY `students_link_code_unique` (`link_code`),
  ADD KEY `students_user_id_foreign` (`user_id`),
  ADD KEY `students_school_class_id_foreign` (`school_class_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subjects_name_unique` (`name`),
  ADD UNIQUE KEY `subjects_code_unique` (`code`);

--
-- Indexes for table `substitute_assignments`
--
ALTER TABLE `substitute_assignments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `substitute_entry_date_unique` (`timetable_entry_id`,`assignment_date`),
  ADD KEY `substitute_assignments_absent_teacher_id_foreign` (`absent_teacher_id`),
  ADD KEY `substitute_assignments_substitute_teacher_id_foreign` (`substitute_teacher_id`),
  ADD KEY `substitute_assignments_assigned_by_foreign` (`assigned_by`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_tickets_requester_id_foreign` (`requester_id`),
  ADD KEY `support_tickets_student_id_foreign` (`student_id`),
  ADD KEY `support_tickets_assigned_to_foreign` (`assigned_to`),
  ADD KEY `support_tickets_chatbot_conversation_id_foreign` (`chatbot_conversation_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teachers_email_unique` (`email`),
  ADD KEY `teachers_user_id_foreign` (`user_id`),
  ADD KEY `teachers_school_class_id_foreign` (`school_class_id`),
  ADD KEY `teachers_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `teacher_absences`
--
ALTER TABLE `teacher_absences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teacher_absences_teacher_id_absence_date_unique` (`teacher_id`,`absence_date`),
  ADD KEY `teacher_absences_reported_by_foreign` (`reported_by`);

--
-- Indexes for table `teacher_assignments`
--
ALTER TABLE `teacher_assignments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teacher_class_subject_unique` (`teacher_id`,`school_class_id`,`subject_id`),
  ADD KEY `teacher_assignments_school_class_id_foreign` (`school_class_id`),
  ADD KEY `teacher_assignments_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `test_marks`
--
ALTER TABLE `test_marks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `test_marks_student_id_foreign` (`student_id`),
  ADD KEY `test_marks_teacher_id_foreign` (`teacher_id`);

--
-- Indexes for table `timetable_entries`
--
ALTER TABLE `timetable_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `timetable_entries_school_class_id_foreign` (`school_class_id`),
  ADD KEY `timetable_entries_subject_id_foreign` (`subject_id`),
  ADD KEY `timetable_entries_teacher_id_foreign` (`teacher_id`);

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
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1922;

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `chatbot_conversations`
--
ALTER TABLE `chatbot_conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `chatbot_messages`
--
ALTER TABLE `chatbot_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=312;

--
-- AUTO_INCREMENT for table `class_subject`
--
ALTER TABLE `class_subject`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `conversations`
--
ALTER TABLE `conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `conversation_user`
--
ALTER TABLE `conversation_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fee_invoices`
--
ALTER TABLE `fee_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `fee_payment_receipts`
--
ALTER TABLE `fee_payment_receipts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `homeworks`
--
ALTER TABLE `homeworks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `monthly_planners`
--
ALTER TABLE `monthly_planners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `monthly_planner_days`
--
ALTER TABLE `monthly_planner_days`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `notices`
--
ALTER TABLE `notices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `school_classes`
--
ALTER TABLE `school_classes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `substitute_assignments`
--
ALTER TABLE `substitute_assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `teacher_absences`
--
ALTER TABLE `teacher_absences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `teacher_assignments`
--
ALTER TABLE `teacher_assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `test_marks`
--
ALTER TABLE `test_marks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `timetable_entries`
--
ALTER TABLE `timetable_entries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_marked_by_foreign` FOREIGN KEY (`marked_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `attendances_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attendances_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `chatbot_conversations`
--
ALTER TABLE `chatbot_conversations`
  ADD CONSTRAINT `chatbot_conversations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chatbot_messages`
--
ALTER TABLE `chatbot_messages`
  ADD CONSTRAINT `chatbot_messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `chatbot_conversations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `class_subject`
--
ALTER TABLE `class_subject`
  ADD CONSTRAINT `class_subject_school_class_id_foreign` FOREIGN KEY (`school_class_id`) REFERENCES `school_classes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `class_subject_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `conversations`
--
ALTER TABLE `conversations`
  ADD CONSTRAINT `conversations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `conversation_user`
--
ALTER TABLE `conversation_user`
  ADD CONSTRAINT `conversation_user_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `conversation_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_invoices`
--
ALTER TABLE `fee_invoices`
  ADD CONSTRAINT `fee_invoices_generated_by_foreign` FOREIGN KEY (`generated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fee_invoices_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fee_payment_receipts`
--
ALTER TABLE `fee_payment_receipts`
  ADD CONSTRAINT `fee_payment_receipts_fee_invoice_id_foreign` FOREIGN KEY (`fee_invoice_id`) REFERENCES `fee_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fee_payment_receipts_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fee_payment_receipts_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fee_payment_receipts_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `homeworks`
--
ALTER TABLE `homeworks`
  ADD CONSTRAINT `homeworks_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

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
-- Constraints for table `monthly_planners`
--
ALTER TABLE `monthly_planners`
  ADD CONSTRAINT `monthly_planners_school_class_id_foreign` FOREIGN KEY (`school_class_id`) REFERENCES `school_classes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `monthly_planners_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `monthly_planners_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `monthly_planner_days`
--
ALTER TABLE `monthly_planner_days`
  ADD CONSTRAINT `monthly_planner_days_monthly_planner_id_foreign` FOREIGN KEY (`monthly_planner_id`) REFERENCES `monthly_planners` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notices`
--
ALTER TABLE `notices`
  ADD CONSTRAINT `notices_school_class_id_foreign` FOREIGN KEY (`school_class_id`) REFERENCES `school_classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notices_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_school_class_id_foreign` FOREIGN KEY (`school_class_id`) REFERENCES `school_classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `students_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `substitute_assignments`
--
ALTER TABLE `substitute_assignments`
  ADD CONSTRAINT `substitute_assignments_absent_teacher_id_foreign` FOREIGN KEY (`absent_teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `substitute_assignments_assigned_by_foreign` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `substitute_assignments_substitute_teacher_id_foreign` FOREIGN KEY (`substitute_teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `substitute_assignments_timetable_entry_id_foreign` FOREIGN KEY (`timetable_entry_id`) REFERENCES `timetable_entries` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `support_tickets_chatbot_conversation_id_foreign` FOREIGN KEY (`chatbot_conversation_id`) REFERENCES `chatbot_conversations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `support_tickets_requester_id_foreign` FOREIGN KEY (`requester_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_tickets_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `teachers`
--
ALTER TABLE `teachers`
  ADD CONSTRAINT `teachers_school_class_id_foreign` FOREIGN KEY (`school_class_id`) REFERENCES `school_classes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `teachers_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `teachers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `teacher_absences`
--
ALTER TABLE `teacher_absences`
  ADD CONSTRAINT `teacher_absences_reported_by_foreign` FOREIGN KEY (`reported_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `teacher_absences_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `teacher_assignments`
--
ALTER TABLE `teacher_assignments`
  ADD CONSTRAINT `teacher_assignments_school_class_id_foreign` FOREIGN KEY (`school_class_id`) REFERENCES `school_classes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `teacher_assignments_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `teacher_assignments_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `test_marks`
--
ALTER TABLE `test_marks`
  ADD CONSTRAINT `test_marks_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `test_marks_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `timetable_entries`
--
ALTER TABLE `timetable_entries`
  ADD CONSTRAINT `timetable_entries_school_class_id_foreign` FOREIGN KEY (`school_class_id`) REFERENCES `school_classes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `timetable_entries_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `timetable_entries_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
