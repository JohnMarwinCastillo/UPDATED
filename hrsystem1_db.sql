-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 29, 2026 at 07:30 AM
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
-- Database: `hrsystem1_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `userlogin_tbl_portal`
--

CREATE TABLE `userlogin_tbl_portal` (
  `emipd` int(10) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `confirm_password` varchar(100) DEFAULT NULL,
  `accesslevel` int(10) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `datetimecreate` datetime DEFAULT NULL,
  `createdby` varchar(12) DEFAULT NULL,
  `datetimeupdated` datetime DEFAULT NULL,
  `updatedby` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `userlogin_tbl_portal`
--

INSERT INTO `userlogin_tbl_portal` (`emipd`, `username`, `password`, `confirm_password`, `accesslevel`, `department`, `datetimecreate`, `createdby`, `datetimeupdated`, `updatedby`, `status`) VALUES
(1, 'admin', 'admin123', 'admin123', 100, 'IT Administration', '2026-01-29 14:09:34', 'system', '2026-01-29 14:09:34', 'system', 'active'),
(2, 'john_employee', 'pass123', 'pass123', 20, 'HR Department', '2026-01-30 10:00:00', 'admin', '2026-01-30 10:00:00', 'admin', 'active'),
(3, 'jane_supervisor', 'pass123', 'pass123', 31, 'HR Department', '2026-01-30 10:00:00', 'admin', '2026-01-30 10:00:00', 'admin', 'active'),
(4, 'mike_manager', 'pass123', 'pass123', 32, 'HR Department', '2026-01-30 10:00:00', 'admin', '2026-01-30 10:00:00', 'admin', 'active'),
(5, 'sarah_it', 'pass123', 'pass123', 31, 'IT Department', '2026-01-30 10:00:00', 'admin', '2026-01-30 10:00:00', 'admin', 'active');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `userlogin_tbl_portal`
--
ALTER TABLE `userlogin_tbl_portal`
  ADD PRIMARY KEY (`emipd`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `userlogin_tbl_portal`
--
ALTER TABLE `userlogin_tbl_portal`
  MODIFY `emipd` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

-- --------------------------------------------------------

--
-- Table structure for table `tickets_tbl`
--

CREATE TABLE `tickets_tbl` (
  `control_number` int(10) NOT NULL,
  `date_submitted` datetime DEFAULT CURRENT_TIMESTAMP,
  `description` text NOT NULL,
  `requested_by` varchar(100) NOT NULL,
  `requester_id` int(10) NOT NULL,
  `requester_department` varchar(100) NOT NULL,
  `requester_access_level` int(10) NOT NULL,
  `approved_by` varchar(100) DEFAULT NULL,
  `approver_id` int(10) DEFAULT NULL,
  `approver_department` varchar(100) DEFAULT NULL,
  `approver_access_level` int(10) DEFAULT NULL,
  `date_approved` datetime DEFAULT NULL,
  `status` enum('pending','approved','rejected','processed','completed') DEFAULT 'pending',
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `srf_tbl`
--

CREATE TABLE `srf_tbl` (
  `srf_id` int(10) NOT NULL,
  `control_number` int(10) NOT NULL,
  `received_by` varchar(100) NOT NULL,
  `receiver_id` int(10) NOT NULL,
  `assigned_to` varchar(100) DEFAULT NULL,
  `assigned_to_id` int(10) DEFAULT NULL,
  `service_type` varchar(100) DEFAULT NULL,
  `findings` text DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `serviced_by` varchar(100) DEFAULT NULL,
  `servicer_id` int(10) DEFAULT NULL,
  `date_created` datetime DEFAULT CURRENT_TIMESTAMP,
  `date_assigned` datetime DEFAULT NULL,
  `status` enum('received','assigned','in_progress','completed') DEFAULT 'received'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tickets_tbl`
--
ALTER TABLE `tickets_tbl`
  ADD PRIMARY KEY (`control_number`),
  ADD KEY `requester_id` (`requester_id`),
  ADD KEY `approver_id` (`approver_id`);

--
-- Indexes for table `srf_tbl`
--
ALTER TABLE `srf_tbl`
  ADD PRIMARY KEY (`srf_id`),
  ADD KEY `control_number` (`control_number`),
  ADD KEY `receiver_id` (`receiver_id`),
  ADD KEY `servicer_id` (`servicer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tickets_tbl`
--
ALTER TABLE `tickets_tbl`
  MODIFY `control_number` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `srf_tbl`
--
ALTER TABLE `srf_tbl`
  MODIFY `srf_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tickets_tbl`
--
ALTER TABLE `tickets_tbl`
  ADD CONSTRAINT `tickets_tbl_ibfk_1` FOREIGN KEY (`requester_id`) REFERENCES `userlogin_tbl_portal` (`emipd`),
  ADD CONSTRAINT `tickets_tbl_ibfk_2` FOREIGN KEY (`approver_id`) REFERENCES `userlogin_tbl_portal` (`emipd`);

--
-- Constraints for table `srf_tbl`
--
ALTER TABLE `srf_tbl`
  ADD CONSTRAINT `srf_tbl_ibfk_1` FOREIGN KEY (`control_number`) REFERENCES `tickets_tbl` (`control_number`),
  ADD CONSTRAINT `srf_tbl_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `userlogin_tbl_portal` (`emipd`),
  ADD CONSTRAINT `srf_tbl_ibfk_3` FOREIGN KEY (`servicer_id`) REFERENCES `userlogin_tbl_portal` (`emipd`);

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
