-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 09, 2026 at 06:35 PM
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
-- Database: `library_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(100) DEFAULT NULL,
  `status` enum('available','borrowed') DEFAULT 'available',
  `image_url` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `author`, `status`, `image_url`) VALUES
(1, 'React Native Guide', 'Meta Team', 'available', NULL),
(2, 'Ionic Cookbook', 'Pond Developer', 'available', NULL),
(3, 'PHP & MySQL Expert', 'John Smith', 'available', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `borrow_records`
--

CREATE TABLE `borrow_records` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `book_id` int(11) DEFAULT NULL,
  `borrow_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `return_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `borrow_records`
--

INSERT INTO `borrow_records` (`id`, `user_id`, `book_id`, `borrow_date`, `return_date`) VALUES
(1, 11, 3, '2026-02-03 04:56:41', '2026-02-03 04:56:42'),
(2, 11, 2, '2026-02-03 04:56:44', '2026-02-03 04:56:45'),
(3, 11, 1, '2026-02-03 04:56:46', '2026-02-03 04:56:47'),
(4, 11, 1, '2026-02-04 05:01:47', '2026-02-04 05:20:59'),
(5, 11, 2, '2026-02-04 05:01:53', '2026-02-04 05:20:39'),
(6, 11, 3, '2026-02-04 05:01:55', '2026-02-04 05:51:38'),
(7, 12, 3, '2026-02-04 05:51:39', '2026-02-04 05:51:40'),
(8, 12, 3, '2026-02-04 05:51:44', '2026-02-04 06:01:56'),
(9, 12, 2, '2026-02-04 06:01:47', '2026-02-04 06:01:54'),
(10, 12, 1, '2026-02-04 06:01:49', '2026-02-04 06:01:53'),
(11, 12, 3, '2026-02-04 06:04:47', '2026-02-04 07:07:19'),
(13, 12, 2, '2026-02-04 09:25:06', '2026-02-04 09:25:20'),
(14, 12, 1, '2026-02-04 09:25:10', '2026-02-05 07:43:42'),
(15, 2, 2, '2026-02-05 07:06:23', '2026-02-05 07:06:33'),
(16, 2, 3, '2026-02-05 07:07:18', '2026-02-05 07:07:23'),
(17, 13, 2, '2026-02-05 07:13:07', '2026-02-05 07:43:45'),
(18, 13, 3, '2026-02-05 07:13:29', '2026-02-05 07:43:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` enum('admin','member') DEFAULT 'member'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `name`, `role`) VALUES
(1, 'admin', '1234', 'Admin Pond', 'admin'),
(2, 'member1', '111', 'สมชาย รักเรียน', 'member'),
(3, 'member2', '222', 'สมหญิง ขยันอ่าน', 'member'),
(11, 'pon', '1111', 'ปอนด์', 'member'),
(12, 'pond', '2222', 'ทดสอบ', 'member'),
(13, 'member3', '333', 'member3', 'member');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `borrow_records`
--
ALTER TABLE `borrow_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `book_id` (`book_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `borrow_records`
--
ALTER TABLE `borrow_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `borrow_records`
--
ALTER TABLE `borrow_records`
  ADD CONSTRAINT `borrow_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `borrow_records_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
