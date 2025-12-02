-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2025 at 06:22 AM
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
-- Database: `studio_booking`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `studio_id` int(11) NOT NULL,
  `booking_date` date NOT NULL,
  `start_time` time NOT NULL,
  `duration` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `user_id`, `studio_id`, `booking_date`, `start_time`, `duration`, `total_price`, `notes`, `status`, `created_at`, `updated_at`) VALUES
(3, 2, 4, '2025-11-20', '18:36:00', 3, 240000.00, 'Pengen nyanyi', 'confirmed', '2025-11-17 08:36:35', '2025-11-17 09:35:56'),
(4, 1, 3, '2025-11-17', '18:35:00', 3, 600000.00, 'nelat ', 'confirmed', '2025-11-17 09:35:25', '2025-11-17 09:36:00'),
(5, 1, 4, '2025-12-01', '06:09:00', 4, 320000.00, '', 'confirmed', '2025-11-18 04:10:08', '2025-11-18 04:15:38');

-- --------------------------------------------------------

--
-- Table structure for table `studios`
--

CREATE TABLE `studios` (
  `studio_id` int(11) NOT NULL,
  `studio_name` varchar(100) NOT NULL,
  `capacity` int(11) NOT NULL,
  `price_per_hour` decimal(10,2) NOT NULL,
  `facilities` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `status` enum('available','maintenance','booked') DEFAULT 'available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `studios`
--

INSERT INTO `studios` (`studio_id`, `studio_name`, `capacity`, `price_per_hour`, `facilities`, `photo`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Studio A - Premium', 10, 150000.00, 'Drum Set Professional, Gitar Fender, Bass, Mic Shure SM58, Mixer Allen Heath, Amplifier Marshall', 'studio-a.jpg', 'available', '2025-11-11 04:36:11', '2025-11-11 04:36:11'),
(2, 'Studio B - Standard', 6, 100000.00, 'Drum Set, Gitar Akustik & Elektrik, Bass, Mic Standard, Mixer Yamaha', 'studio-b.jpg', 'available', '2025-11-11 04:36:11', '2025-11-11 04:36:11'),
(3, 'Studio C - Recording', 8, 200000.00, 'Full Recording Equipment, Soundproof Room, Mixing Console, Studio Monitors, Condenser Mic', 'studio-c.jpg', 'available', '2025-11-11 04:36:11', '2025-11-11 04:36:11'),
(4, 'Studio D - Acoustic', 5, 80000.00, 'Acoustic Guitar, Cajon, Mic Condenser, Small Mixer', 'studio-d.jpg', 'available', '2025-11-11 04:36:11', '2025-11-11 04:36:11'),
(6, 'STUDIO 23', 15, 180000.00, 'drum set, Keyboard roland Xps 30, Fender Guitar, Bass schecter, Shuhr MIcrophone, Amplifier', 'studio-default.jpg', 'available', '2025-11-18 03:22:15', '2025-11-18 03:22:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `photo` varchar(255) DEFAULT 'default-user.jpg',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `name`, `email`, `phone`, `role`, `photo`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', '0192023a7bbd73250516f069df18b500', 'Dzaki', 'zack16@iet.student.pens.ac.id', '087855257770', 'admin', 'user_1_691bf089804ca.jpg', NULL, '2025-11-11 04:36:11', '2025-11-18 04:06:14'),
(2, 'johndoe', '6ad14ba9986e3615423dfca256d04e3f', 'Naomi', 'naomi@gmail.com', '08987654321', 'user', 'default-user.jpg', NULL, '2025-11-11 04:36:11', '2025-11-18 04:29:59'),
(3, 'janedoe', '6ad14ba9986e3615423dfca256d04e3f', 'Jane Doe', 'jane@email.com', '08111222333', 'user', 'default-user.jpg', NULL, '2025-11-11 04:36:11', '2025-11-11 04:36:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `studio_id` (`studio_id`);

--
-- Indexes for table `studios`
--
ALTER TABLE `studios`
  ADD PRIMARY KEY (`studio_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `studios`
--
ALTER TABLE `studios`
  MODIFY `studio_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`studio_id`) REFERENCES `studios` (`studio_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
