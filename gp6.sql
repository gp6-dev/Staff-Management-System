-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 06, 2025 at 02:32 PM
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
-- Database: `gp6`
--
CREATE DATABASE IF NOT EXISTS `gp6` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `gp6`;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `Admin_id` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `Phone` int(25) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `Designation_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

DROP TABLE IF EXISTS `attendances`;
CREATE TABLE `attendances` (
  `Attendance_id` int(11) NOT NULL,
  `Check in` date NOT NULL,
  `Check out` date NOT NULL,
  `Status` varchar(255) NOT NULL,
  `staff_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `designation`
--

DROP TABLE IF EXISTS `designation`;
CREATE TABLE `designation` (
  `Designation_id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `Superadmin_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
CREATE TABLE `documents` (
  `Documents_id` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `File path` text NOT NULL,
  `Date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `staff_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leaves`
--

DROP TABLE IF EXISTS `leaves`;
CREATE TABLE `leaves` (
  `leaves_id` int(11) NOT NULL,
  `Check in` date NOT NULL,
  `Check out` date NOT NULL,
  `Status` varchar(255) NOT NULL,
  `staff id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `paper`
--

DROP TABLE IF EXISTS `paper`;
CREATE TABLE `paper` (
  `Paper-id` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Publish-date` date NOT NULL,
  `Publisher` varchar(255) NOT NULL,
  `Staff_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
CREATE TABLE `projects` (
  `Projects_id` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Start Date` int(11) NOT NULL,
  `End Date` int(11) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Staff-id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
CREATE TABLE `staff` (
  `staff id` int(11) NOT NULL,
  `Nrc` varchar(25) NOT NULL,
  `father name` varchar(225) NOT NULL,
  `position` varchar(225) NOT NULL,
  `Name` varchar(25) NOT NULL,
  `Email` varchar(25) NOT NULL,
  `Phone` int(25) NOT NULL,
  `Date of Birth` text NOT NULL,
  `Gender` varchar(25) NOT NULL,
  `Religion` varchar(25) NOT NULL,
  `Sub-Dept-id` int(11) DEFAULT NULL,
  `Paper-id` int(11) DEFAULT NULL,
  `Workshop-id` int(11) DEFAULT NULL,
  `Project-id` int(11) DEFAULT NULL,
  `Attendance-id` int(11) DEFAULT NULL,
  `Leaves-id` int(11) DEFAULT NULL,
  `Documents-id` int(11) DEFAULT NULL,
  `Admins-id` int(11) DEFAULT NULL,
  `Super-Admins-id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subdepartment`
--

DROP TABLE IF EXISTS `subdepartment`;
CREATE TABLE `subdepartment` (
  `SubDepartment_id` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `Phone` varchar(25) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `Admin_id` int(11) DEFAULT NULL,
  `Superadmin_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `superadmin`
--

DROP TABLE IF EXISTS `superadmin`;
CREATE TABLE `superadmin` (
  `Superadmin_id` int(11) NOT NULL,
  `Name` int(255) NOT NULL,
  `email` int(255) NOT NULL,
  `Phone` int(25) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `SubDepartment_id` int(11) DEFAULT NULL,
  `Designation_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `workshop`
--

DROP TABLE IF EXISTS `workshop`;
CREATE TABLE `workshop` (
  `Workshop-id` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Start Date` date NOT NULL,
  `End Date` date NOT NULL,
  `Descriptions` varchar(255) NOT NULL,
  `Staff_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`Admin_id`),
  ADD KEY `staff_id` (`staff_id`),
  ADD KEY `Designation_id` (`Designation_id`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`Attendance_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `designation`
--
ALTER TABLE `designation`
  ADD PRIMARY KEY (`Designation_id`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `Superadmin_id` (`Superadmin_id`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`Documents_id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `leaves`
--
ALTER TABLE `leaves`
  ADD PRIMARY KEY (`leaves_id`),
  ADD KEY `staff id` (`staff id`);

--
-- Indexes for table `paper`
--
ALTER TABLE `paper`
  ADD PRIMARY KEY (`Paper-id`),
  ADD KEY `paper_ibfk_1` (`Staff_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`Projects_id`),
  ADD KEY `Staff-id` (`Staff-id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff id`),
  ADD KEY `Workshop-id` (`Workshop-id`),
  ADD KEY `Paper-id` (`Paper-id`),
  ADD KEY `staff_ibfk_2` (`Project-id`),
  ADD KEY `Documents-id` (`Documents-id`),
  ADD KEY `Attendance-id` (`Attendance-id`),
  ADD KEY `Admins-id` (`Admins-id`),
  ADD KEY `staff_ibfk_6` (`Super-Admins-id`),
  ADD KEY `staff_ibfk_7` (`Leaves-id`),
  ADD KEY `Sub-Dept-id` (`Sub-Dept-id`);

--
-- Indexes for table `subdepartment`
--
ALTER TABLE `subdepartment`
  ADD PRIMARY KEY (`SubDepartment_id`),
  ADD KEY `Admin_id` (`Admin_id`),
  ADD KEY `subdepartment_ibfk_2` (`staff_id`),
  ADD KEY `Superadmin_id` (`Superadmin_id`);

--
-- Indexes for table `superadmin`
--
ALTER TABLE `superadmin`
  ADD PRIMARY KEY (`Superadmin_id`),
  ADD KEY `staff_id` (`staff_id`),
  ADD KEY `SubDepartment_id` (`SubDepartment_id`),
  ADD KEY `Designation_id` (`Designation_id`);

--
-- Indexes for table `workshop`
--
ALTER TABLE `workshop`
  ADD PRIMARY KEY (`Workshop-id`),
  ADD KEY `Staff_id` (`Staff_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `Attendance_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `designation`
--
ALTER TABLE `designation`
  MODIFY `Designation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `Documents_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leaves`
--
ALTER TABLE `leaves`
  MODIFY `leaves_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `paper`
--
ALTER TABLE `paper`
  MODIFY `Paper-id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `Projects_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subdepartment`
--
ALTER TABLE `subdepartment`
  MODIFY `SubDepartment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `superadmin`
--
ALTER TABLE `superadmin`
  MODIFY `Superadmin_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `workshop`
--
ALTER TABLE `workshop`
  MODIFY `Workshop-id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `admin` (`Admin_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `admin_ibfk_2` FOREIGN KEY (`Designation_id`) REFERENCES `admin` (`Admin_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `admin_ibfk_3` FOREIGN KEY (`Admin_id`) REFERENCES `superadmin` (`Superadmin_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `attendances` (`Attendance_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `designation`
--
ALTER TABLE `designation`
  ADD CONSTRAINT `designation_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `designation` (`Designation_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `designation_ibfk_2` FOREIGN KEY (`Superadmin_id`) REFERENCES `designation` (`Designation_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `documents` (`Documents_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leaves`
--
ALTER TABLE `leaves`
  ADD CONSTRAINT `leaves_ibfk_1` FOREIGN KEY (`staff id`) REFERENCES `leaves` (`leaves_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `paper`
--
ALTER TABLE `paper`
  ADD CONSTRAINT `paper_ibfk_1` FOREIGN KEY (`Staff_id`) REFERENCES `paper` (`Paper-id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`Staff-id`) REFERENCES `projects` (`Projects_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `staff`
--
ALTER TABLE `staff`
  ADD CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`Workshop-id`) REFERENCES `staff` (`staff id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_ibfk_2` FOREIGN KEY (`Project-id`) REFERENCES `staff` (`staff id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_ibfk_3` FOREIGN KEY (`Documents-id`) REFERENCES `staff` (`staff id`),
  ADD CONSTRAINT `staff_ibfk_4` FOREIGN KEY (`Attendance-id`) REFERENCES `staff` (`staff id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_ibfk_5` FOREIGN KEY (`Admins-id`) REFERENCES `staff` (`staff id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_ibfk_6` FOREIGN KEY (`Super-Admins-id`) REFERENCES `staff` (`staff id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_ibfk_7` FOREIGN KEY (`Leaves-id`) REFERENCES `staff` (`staff id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `staff_ibfk_8` FOREIGN KEY (`Sub-Dept-id`) REFERENCES `staff` (`staff id`),
  ADD CONSTRAINT `staff_ibfk_9` FOREIGN KEY (`staff id`) REFERENCES `workshop` (`Staff_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subdepartment`
--
ALTER TABLE `subdepartment`
  ADD CONSTRAINT `subdepartment_ibfk_1` FOREIGN KEY (`Admin_id`) REFERENCES `subdepartment` (`SubDepartment_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subdepartment_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `subdepartment` (`SubDepartment_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subdepartment_ibfk_3` FOREIGN KEY (`Superadmin_id`) REFERENCES `subdepartment` (`SubDepartment_id`);

--
-- Constraints for table `superadmin`
--
ALTER TABLE `superadmin`
  ADD CONSTRAINT `superadmin_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `superadmin` (`Superadmin_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `superadmin_ibfk_2` FOREIGN KEY (`SubDepartment_id`) REFERENCES `superadmin` (`Superadmin_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `superadmin_ibfk_3` FOREIGN KEY (`Designation_id`) REFERENCES `superadmin` (`Superadmin_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `workshop`
--
ALTER TABLE `workshop`
  ADD CONSTRAINT `workshop_ibfk_1` FOREIGN KEY (`Staff_id`) REFERENCES `workshop` (`Workshop-id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
