-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 30, 2026 at 11:32 AM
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
-- Database: `vehicle_react`
--

-- --------------------------------------------------------

--
-- Table structure for table `customerdetailstable`
--

CREATE TABLE `customerdetailstable` (
  `customer_id` int(10) UNSIGNED NOT NULL,
  `customer_name` char(45) DEFAULT NULL,
  `address` varchar(45) DEFAULT NULL,
  `contact_no` varchar(45) DEFAULT NULL,
  `email_id` varchar(45) DEFAULT NULL,
  `vehicle_no` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `customerdetailstable`
--

INSERT INTO `customerdetailstable` (`customer_id`, `customer_name`, `address`, `contact_no`, `email_id`, `vehicle_no`) VALUES
(1, 'test', 'kulshekar', '08521478521', 'vignesh@gmail.com', 'KA21Z100'),
(2, 'ROHAN NORONHA', 'Kundur', '7687576786', 'rXXXXXXXXXXXX0@gmail.com', 'KA18EG7770'),
(3, 'admin@gmail.com', 'Kundur', '7687576787', 'roh@gmail.com', 'MH12AB12355'),
(4, 'admin', 'Marikatte circle', '7687534444', 'hi@gmail.com', 'KA17JH8790'),
(5, 'ajay', 'Puttur', '9639639879', 'ajay@gmail.com', 'KA01MM1000'),
(6, 'fayaz', 'kulshekar mangalore', '9539539539', 'fayaz@gmail.com', 'KA21Z555'),
(7, 'bhavya', 'padil', '9519517530', 'bhavya@gmail.com', 'KA21N3222'),
(8, 'aaryan', 'kulshekar', '6546546546', 'aaryan@gmail.com', 'KA12Z100');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `feedback` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `feedback`, `created_at`) VALUES
(1, 'Mohammad Ashik', 'ashiqkbk10@gmail.com', 'good', '2025-03-18 04:43:53'),
(2, 'test', 'test@gmail.com', 'Reasonable price', '2025-03-18 05:14:01');

-- --------------------------------------------------------

--
-- Table structure for table `jobcardtable`
--

CREATE TABLE `jobcardtable` (
  `jobcardid` int(10) UNSIGNED NOT NULL,
  `vehicle_number` varchar(45) DEFAULT NULL,
  `customer_name` varchar(45) DEFAULT NULL,
  `employee_name` varchar(45) DEFAULT NULL,
  `problem` varchar(45) DEFAULT NULL,
  `jobdate` varchar(45) DEFAULT NULL,
  `jobstartingtime` varchar(45) DEFAULT NULL,
  `jobendingtime` varchar(45) DEFAULT NULL,
  `noofhours` varchar(45) DEFAULT NULL,
  `jobcard_no` int(10) UNSIGNED DEFAULT NULL,
  `payment_status` varchar(255) NOT NULL,
  `net_total` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `jobcardtable`
--

INSERT INTO `jobcardtable` (`jobcardid`, `vehicle_number`, `customer_name`, `employee_name`, `problem`, `jobdate`, `jobstartingtime`, `jobendingtime`, `noofhours`, `jobcard_no`, `payment_status`, `net_total`) VALUES
(1, 'KA21Z100', 'test', 'employee', 'testt', '2026-01-02', '06:11 PM', '18:12', '2', 34646, 'Success', '255.00'),
(2, 'KA21Z100', 'test', 'employee', 'service..', '2026-01-02', '10:34 PM', '23:37', '2', 98549, 'Success', '1537.50'),
(3, 'KA21z555', 'fayaz', 'employee', 'regular', '2025-12-04', '11:09 AM', '14:45', '3', 36859, 'Success', '3481.00'),
(4, 'ka21z555', 'fayaz', 'employee', 'invoice test', '2025-04-04', '02:44 PM', '17:46', '4', 85180, 'Success', '1947.00'),
(5, 'KA21N3222', 'bhavya', 'employee', 'test', '2025-04-28', '04:29 PM', '18:30', '2', 46499, 'Success', '2950.00'),
(6, 'KA12Z100', 'aaryan', 'employee', 'REGULAR SERVICE', '2025-06-26', '11:38 AM', '12:38', '1', 37461, 'Success', '2950.00'),
(7, 'KA21Z100', 'test', 'employee', 'SERVICE', '2025-08-19', '12:09 PM', '', NULL, 94926, '', ''),
(8, 'KA18EG7770', 'ROHAN NORONHA', 'employee', 'Engine Oil Change', '2026-02-23', '12:50 PM', '16:50', '5', 47410, 'pending', '5900.00');

-- --------------------------------------------------------

--
-- Table structure for table `jobcardtransaction`
--

CREATE TABLE `jobcardtransaction` (
  `jobcardtransactionid` int(10) UNSIGNED NOT NULL,
  `jobcard_no` int(10) UNSIGNED DEFAULT NULL,
  `description` varchar(45) DEFAULT NULL,
  `gross_total` int(10) UNSIGNED DEFAULT NULL,
  `gst` int(10) UNSIGNED DEFAULT NULL,
  `net_total` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `jobcardtransaction`
--

INSERT INTO `jobcardtransaction` (`jobcardtransactionid`, `jobcard_no`, `description`, `gross_total`, `gst`, `net_total`) VALUES
(1, 34646, 'brake issuye', 250, 2, 255),
(2, 98549, 'regular service', 1250, 23, 1538),
(3, 36859, 'all  maintainace done', 2950, 18, 3481),
(4, 85180, 'brake line', 1650, 18, 1947),
(5, 46499, 'test done', 2500, 18, 2950),
(6, 37461, 'service done', 2500, 18, 2950),
(7, 47410, 'Engine Oil Change', 5000, 18, 5900);

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL,
  `card_number` varchar(16) DEFAULT NULL,
  `cvv` varchar(3) DEFAULT NULL,
  `expiration_month` varchar(2) DEFAULT NULL,
  `expiration_year` varchar(4) DEFAULT NULL,
  `account_name` varchar(100) DEFAULT NULL,
  `net_total` decimal(10,2) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `jobcard_no` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_id`, `card_number`, `cvv`, `expiration_month`, `expiration_year`, `account_name`, `net_total`, `payment_status`, `jobcard_no`) VALUES
(1, '8954654664568', '352', 'Ja', '2025', 'test', 255.00, 'Success', '34646'),
(2, '123123123123', '321', 'Ja', '2026', 'test', 1537.50, 'Success', '98549'),
(3, '9638963896389638', '123', 'Ju', '2030', 'fayaz', 3481.00, 'Success', '36859'),
(4, '8520852085208520', '943', 'Ap', '2029', 'fayaz', 1947.00, 'Success', '85180'),
(5, '1236549873216549', '123', 'Ap', '2027', 'bhavya', 2950.00, 'Success', '46499'),
(6, '9638527419638527', '258', 'Ma', '2027', 'aaryan', 2950.00, 'Success', '37461');

-- --------------------------------------------------------

--
-- Table structure for table `requestforservicetable`
--

CREATE TABLE `requestforservicetable` (
  `service_approvalid` int(10) UNSIGNED NOT NULL,
  `jobcard_no` varchar(45) DEFAULT NULL,
  `vehicle_number` varchar(45) DEFAULT NULL,
  `customer_name` char(45) DEFAULT NULL,
  `date` varchar(45) DEFAULT NULL,
  `description` varchar(450) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `requestforservicetable`
--

INSERT INTO `requestforservicetable` (`service_approvalid`, `jobcard_no`, `vehicle_number`, `customer_name`, `date`, `description`, `status`) VALUES
(1, '34646', 'KA21Z100', 'test', '2025-03-10 18:10:24', 'testt', 'Approved'),
(2, '98549', 'KA21Z100', 'test', '2025-03-10 22:33:51', 'service..', 'Approved'),
(3, '94926', 'KA21Z100', 'ajay', '2025-03-18 11:19:47.626', 'Regular Maintainance', 'Approved'),
(4, '36859', 'KA21z555', 'fayaz', '2025-04-04 10:36:31.048', 'regular', 'Approved'),
(5, '85180', 'ka21z555', 'fayaz', '2025-04-04 14:43:29.305', 'invoice test', 'Approved'),
(6, '46499', 'KA21N3222', 'bhavya', '2025-04-28 16:29:41.873', 'test', 'Approved'),
(7, '94926', 'KA21Z100', 'test', '2025-06-23 13:23:34.176', 'hiutgk', 'Approved'),
(8, '37461', 'KA12Z100', 'aaryan', '2025-06-26 11:35:49.925', 'REGULAR SERVICE', 'Approved'),
(9, '94926', 'KA21Z100', 'aaryan', '2025-08-19 12:08:16.354', 'SERVICE', 'Approved'),
(10, '47410', 'KA18EG7770', 'rohan', '2026-02-23 12:49:38.727', 'Engine Oil Change', 'Approved'),
(11, NULL, 'KA21Z100', 'test', '2026-03-18 11:13:56.022', 'Engine Sound', 'initiated');

-- --------------------------------------------------------

--
-- Table structure for table `user_creationtable`
--

CREATE TABLE `user_creationtable` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `user_name` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `user_type` varchar(45) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_creationtable`
--

INSERT INTO `user_creationtable` (`user_id`, `user_name`, `password`, `user_type`, `phone`) VALUES
(1, 'test', '123', 'user', '7410741074'),
(2, 'admin', '123', 'admin', '08521478521'),
(3, 'employee', '123123', 'employee', '7410741074'),
(5, 'admin@gmail.com', 'admin', 'admin', '9481921184'),
(6, 'rohan', '1234', 'user', '6799000865'),
(10, 'rohannoronha', 'rohan', 'user', '6799000865'),
(11, 'ajay', '123', 'user', '9639639879'),
(14, 'hari', 'Hari@123', 'user', '8428428428'),
(16, 'fayaz', '123123', 'user', '9539539539'),
(17, 'bhavya', '123123', 'user', '7537539510'),
(18, 'aaryan', '123123', 'user', '8765430987'),
(19, 'gahan', 'gahan@123', 'user', '9638529638'),
(20, 'Suresh', 'Suresh@123', 'user', '9639637536');

-- --------------------------------------------------------

--
-- Table structure for table `vehicledetailstable`
--

CREATE TABLE `vehicledetailstable` (
  `vehicle_id` int(10) UNSIGNED NOT NULL,
  `customer_id` varchar(45) DEFAULT NULL,
  `vehicle_number` varchar(45) DEFAULT NULL,
  `model_number` varchar(45) DEFAULT NULL,
  `insurance_number` varchar(45) DEFAULT NULL,
  `date` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vehicledetailstable`
--

INSERT INTO `vehicledetailstable` (`vehicle_id`, `customer_id`, `vehicle_number`, `model_number`, `insurance_number`, `date`) VALUES
(2, '1', 'KA21Z100', 'Suzuki', '6789988', '2025-03-17'),
(3, '6', 'KA21Z555', '963963', '369369', '2025-04-04'),
(4, '7', 'KA21N3222', '963963', '852852', '2025-04-28'),
(5, '8', 'KA12Z100', '34567890', '2348443454', '2025-06-26'),
(6, '2', 'KA18EG7770', '2025', '369369632', '2026-02-17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customerdetailstable`
--
ALTER TABLE `customerdetailstable`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobcardtable`
--
ALTER TABLE `jobcardtable`
  ADD PRIMARY KEY (`jobcardid`) USING BTREE;

--
-- Indexes for table `jobcardtransaction`
--
ALTER TABLE `jobcardtransaction`
  ADD PRIMARY KEY (`jobcardtransactionid`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `requestforservicetable`
--
ALTER TABLE `requestforservicetable`
  ADD PRIMARY KEY (`service_approvalid`) USING BTREE;

--
-- Indexes for table `user_creationtable`
--
ALTER TABLE `user_creationtable`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `unique_user_name` (`user_name`);

--
-- Indexes for table `vehicledetailstable`
--
ALTER TABLE `vehicledetailstable`
  ADD PRIMARY KEY (`vehicle_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customerdetailstable`
--
ALTER TABLE `customerdetailstable`
  MODIFY `customer_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jobcardtable`
--
ALTER TABLE `jobcardtable`
  MODIFY `jobcardid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `jobcardtransaction`
--
ALTER TABLE `jobcardtransaction`
  MODIFY `jobcardtransactionid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `requestforservicetable`
--
ALTER TABLE `requestforservicetable`
  MODIFY `service_approvalid` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `user_creationtable`
--
ALTER TABLE `user_creationtable`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `vehicledetailstable`
--
ALTER TABLE `vehicledetailstable`
  MODIFY `vehicle_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
