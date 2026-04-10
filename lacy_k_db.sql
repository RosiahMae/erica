-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 10, 2026 at 07:17 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lacy_k_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `assigned_emails`
--

CREATE TABLE `assigned_emails` (
  `id` int(11) NOT NULL,
  `email_address` varchar(255) NOT NULL,
  `buyer_name` varchar(255) DEFAULT NULL,
  `access_expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assigned_emails`
--

INSERT INTO `assigned_emails` (`id`, `email_address`, `buyer_name`, `access_expires_at`, `created_at`) VALUES
(1, 'test@lacy.k', 'Erica Test', '2026-05-09 19:16:53', '2026-03-25 13:00:44'),
(4, 'lacykremur@gmail.com', 'Erica Live Test', '2026-05-09 19:16:53', '2026-04-02 17:07:37'),
(5, 'leseycreamsheinsheinakawnt@gmail.com', 'Erica Account 2', '2026-05-09 19:16:53', '2026-04-04 02:17:13');

-- --------------------------------------------------------

--
-- Table structure for table `fetched_emails`
--

CREATE TABLE `fetched_emails` (
  `id` int(11) NOT NULL,
  `recipient_email` varchar(255) NOT NULL,
  `sender_name` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `snippet` text DEFAULT NULL,
  `otp_code` varchar(20) DEFAULT NULL,
  `received_date` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_claimed` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fetched_emails`
--

INSERT INTO `fetched_emails` (`id`, `recipient_email`, `sender_name`, `subject`, `snippet`, `otp_code`, `received_date`, `created_at`, `is_claimed`) VALUES
(1, 'test@lacy.k', 'SHEIN Support', 'Your Verification Code', 'Please use this code to log in...', '123456', '2026-03-25 21:00:44', '2026-03-25 13:00:44', 0),
(2, 'test@lacy.k', 'SHEIN Orders', 'Order Shipped!', 'Your aesthetic haul is on the way.', NULL, '2026-03-25 19:00:44', '2026-03-25 13:00:44', 0),
(3, 'lacykremur@gmail.com', 'Joshua Isaiah Gratil Legunas <hosealegunas30@gmail.com>', 'SHEIN Test Code', 'Here is your aesthetic order code: 885522. Do not share this....', '885522', '2026-04-02 19:17:16', '2026-04-02 17:17:33', 1),
(4, 'leseycreamsheinsheinakawnt@gmail.com', 'GetEduMail <noreply@getedumail.com>', 'Verify your GetEduMail account', 'Verify Your Account /* Resets for email clients */ body { margin: 0; padding: 0; width: 100% !import...', '566465', '2026-04-03 12:54:21', '2026-04-04 02:19:16', 1),
(5, 'leseycreamsheinsheinakawnt@gmail.com', 'GetEduMail <noreply@getedumail.com>', 'Verify your GetEduMail account', 'Verify Your Account /* Resets for email clients */ body { margin: 0; padding: 0; width: 100% !import...', '714287', '2026-04-03 12:53:42', '2026-04-04 02:19:18', 1),
(6, 'leseycreamsheinsheinakawnt@gmail.com', 'GetEduMail <noreply@getedumail.com>', 'Verify your GetEduMail account', 'Verify Your Account /* Resets for email clients */ body { margin: 0; padding: 0; width: 100% !import...', '510624', '2026-04-03 12:52:42', '2026-04-04 02:19:20', 1),
(7, 'lacykremur@gmail.com', 'Joshua Isaiah Gratil Legunas <hosealegunas30@gmail.com>', 'SHEIN Test Code', 'Here is your aesthetic order code: 885112. Do not share this....', '885112', '2026-04-09 13:50:05', '2026-04-09 11:50:58', 0),
(8, 'leseycreamsheinsheinakawnt@gmail.com', 'Joshua Isaiah Gratil Legunas <hosealegunas30@gmail.com>', 'SHEIN Test Code', 'Here is your aesthetic order code: 585142. Do not share this....', '585142', '2026-04-09 13:50:03', '2026-04-09 11:51:03', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assigned_emails`
--
ALTER TABLE `assigned_emails`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email_address` (`email_address`);

--
-- Indexes for table `fetched_emails`
--
ALTER TABLE `fetched_emails`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recipient_email` (`recipient_email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assigned_emails`
--
ALTER TABLE `assigned_emails`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `fetched_emails`
--
ALTER TABLE `fetched_emails`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `fetched_emails`
--
ALTER TABLE `fetched_emails`
  ADD CONSTRAINT `fetched_emails_ibfk_1` FOREIGN KEY (`recipient_email`) REFERENCES `assigned_emails` (`email_address`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
