-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2026 at 01:13 PM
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
-- Database: `paris_baguette_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `badges`
--

CREATE TABLE `badges` (
  `badge_id` int(11) NOT NULL,
  `badge_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `badges`
--

INSERT INTO `badges` (`badge_id`, `badge_name`, `description`, `image`) VALUES
(1, 'First Bite', 'Complete your first purchase.', 'images/firstbite.png'),
(2, 'Pastry Explorer', 'Purchase products from 3 different categories.', 'images/pastryexplorer.png'),
(3, 'Cake Lover', 'Purchase at least 3 cakes.', 'images/cakelover.png'),
(4, 'Loyal Customer', 'Complete 5 purchases to earn this badge.', 'images/loyalcustomer.png');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Breads'),
(2, 'Pastries'),
(3, 'Cakes'),
(4, 'Sandwiches'),
(5, 'Beverages');

-- --------------------------------------------------------

--
-- Table structure for table `challenges`
--

CREATE TABLE `challenges` (
  `challenge_id` int(11) NOT NULL,
  `challenge_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `target_value` int(11) NOT NULL,
  `bonus_points` int(11) DEFAULT 0,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `challenges`
--

INSERT INTO `challenges` (`challenge_id`, `challenge_name`, `description`, `image`, `target_value`, `bonus_points`, `start_date`, `end_date`, `status`) VALUES
(2, 'Croissant Lover', 'Buy 3 croissants to complete this challenge.', 'images/buttercroissant.png', 3, 40, '2026-12-23', '2027-01-31', 'active'),
(3, 'Coffee Addict', 'Buy 4 beverages to complete this challenge.', 'images/icelatte.png', 4, 70, '2026-12-23', '2027-01-31', 'active'),
(4, 'Bread Collector', 'Buy 5 bread or pastries to complete this challenge.', 'images/berriescreamtart.png', 5, 100, '2026-12-23', '2027-01-31', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `challenge_progress`
--

CREATE TABLE `challenge_progress` (
  `progress_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `challenge_id` int(11) NOT NULL,
  `current_progress` int(11) DEFAULT 0,
  `completed` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `challenge_progress`
--

INSERT INTO `challenge_progress` (`progress_id`, `user_id`, `challenge_id`, `current_progress`, `completed`) VALUES
(1, 1, 2, 3, 1),
(2, 1, 3, 4, 1),
(3, 1, 4, 1, 0),
(4, 2, 2, 3, 1),
(5, 2, 4, 5, 1),
(6, 2, 3, 2, 0),
(7, 4, 2, 3, 1),
(8, 4, 3, 2, 0),
(9, 4, 4, 5, 1),
(10, 5, 3, 2, 0),
(11, 5, 2, 3, 1),
(12, 5, 4, 3, 0);

-- --------------------------------------------------------

--
-- Table structure for table `customer_badges`
--

CREATE TABLE `customer_badges` (
  `customer_badge_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `badge_id` int(11) NOT NULL,
  `earned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer_badges`
--

INSERT INTO `customer_badges` (`customer_badge_id`, `user_id`, `badge_id`, `earned_at`) VALUES
(1, 1, 1, '2026-12-23 12:29:24'),
(2, 2, 1, '2026-12-23 12:29:24'),
(4, 1, 3, '2026-12-23 12:29:24'),
(5, 2, 3, '2026-12-23 12:29:24'),
(7, 1, 2, '2026-12-23 12:29:24'),
(9, 2, 2, '2026-12-23 13:06:31'),
(17, 2, 4, '2026-12-23 13:08:09'),
(18, 1, 4, '2026-12-23 13:31:00'),
(19, 4, 1, '2026-12-23 14:56:40'),
(20, 4, 2, '2026-12-23 14:56:40'),
(23, 5, 1, '2026-12-23 16:09:11'),
(24, 5, 3, '2026-12-23 16:09:11'),
(26, 5, 2, '2026-12-23 16:10:57');

-- --------------------------------------------------------

--
-- Table structure for table `points_history`
--

CREATE TABLE `points_history` (
  `points_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `points` int(11) NOT NULL,
  `activity_type` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `points_history`
--

INSERT INTO `points_history` (`points_id`, `user_id`, `transaction_id`, `points`, `activity_type`, `description`, `created_at`) VALUES
(19, 4, 20, 59, 'earned', 'Earned from order PB20261223225640360', '2026-12-23 14:56:40'),
(20, 4, 20, 40, 'challenge_bonus', 'Completed Croissant Lover challenge', '2026-12-23 14:56:40'),
(21, 4, 21, 44, 'earned', 'Earned from order PB20261224000237723', '2026-12-23 16:02:37'),
(22, 4, 21, 100, 'challenge_bonus', 'Completed Bread Collector challenge', '2026-12-23 16:02:37'),
(23, 5, 22, 66, 'earned', 'Earned from order PB20261224000911576', '2026-12-23 16:09:11'),
(24, 5, 23, 37, 'earned', 'Earned from order PB20261224001057579', '2026-12-23 16:10:57'),
(25, 5, 23, 40, 'challenge_bonus', 'Completed Croissant Lover challenge', '2026-12-23 16:10:57');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `product_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `status` enum('available','unavailable') DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `product_name`, `description`, `price`, `image`, `stock`, `status`) VALUES
(1, 2, 'Almond Croissant', 'Buttery croissant topped with sliced almonds.', 10.90, 'images/almondcroissant.png', 0, 'available'),
(2, 5, 'Americano', 'Rich espresso coffee with hot water.', 8.90, 'images/americano.png', 31, 'available'),
(3, 3, 'Berries Cream Tart', 'Delicate cream tart topped with fresh berries.', 13.90, 'images/berriescreamtart.png', 13, 'available'),
(4, 2, 'Butter Croissant', 'Classic French croissant with a golden flaky texture.', 8.90, 'images/buttercroissant.png', 21, 'available'),
(5, 1, 'Cheesy Sausage Bread', 'Soft bread filled with savoury sausage and cheese.', 10.90, 'images/cheesysausagebread.png', 17, 'available'),
(6, 1, 'Chicken Sausage Roll', 'Golden pastry roll filled with chicken sausage.', 9.90, 'images/chickensausageroll.png', 19, 'available'),
(7, 3, 'Chocolate Cake', 'Rich chocolate cake with smooth chocolate frosting.', 69.90, 'images/chocolatecake(whole).png', 9, 'available'),
(8, 3, 'Chocolate Cake Slice', 'Delicious slice of layered chocolate cake.', 16.90, 'images/chocolatecake.png', 11, 'available'),
(9, 3, 'Chocolate Mousse Cake', 'Smooth and creamy chocolate mousse cake.', 18.90, 'images/chocolatemoussecake.png', 10, 'available'),
(10, 1, 'Cream Cheese Bread', 'Soft freshly baked bread filled with cream cheese.', 9.90, 'images/creamcheesebread.png', 20, 'available'),
(11, 5, 'Earl Grey Tea', 'Classic aromatic Earl Grey tea.', 9.90, 'images/earlgreytea.png', 21, 'available'),
(13, 1, 'Garlic Bread', 'Freshly baked bread with savoury garlic butter.', 8.90, 'images/garlicbread.png', 20, 'available'),
(14, 5, 'Iced Chocolate', 'Rich chocolate drink served chilled.', 12.90, 'images/icechocolate.png', 29, 'available'),
(15, 5, 'Iced Latte', 'Espresso combined with fresh milk and ice.', 11.90, 'images/icelatte.png', 36, 'available'),
(16, 5, 'Matcha Latte', 'Creamy Japanese matcha blended with milk.', 13.90, 'images/matchalatte.png', 30, 'available'),
(17, 2, 'Pain au Chocolat', 'Flaky French pastry filled with chocolate.', 9.90, 'images/painauchocolat.png', 20, 'available'),
(18, 3, 'Strawberry Shortcake', 'Soft sponge cake layered with fresh strawberries and cream.', 18.90, 'images/strawberryshortcake.png', 10, 'available'),
(19, 3, 'Tiramisu', 'Classic Italian dessert with coffee and creamy layers.', 16.90, 'images/tiramisu.png', 15, 'available'),
(20, 3, 'Pistachio Cake', 'Delicate cake with smooth pistachio cream.', 18.90, 'images/pistachiocake.png', 11, 'available'),
(21, 1, 'Strawberry Cream Tart', 'Buttery crisp tart filled with Earl Grey cream and fresh strawberries.', 13.90, 'images/strawberrycreamtart.png', 14, 'available'),
(22, 2, 'Floral Tea', 'Refreshing tea with delicate floral notes.', 9.90, 'images/floraltea.png', 17, 'available');

-- --------------------------------------------------------

--
-- Table structure for table `redemptions`
--

CREATE TABLE `redemptions` (
  `redemption_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `reward_id` int(11) NOT NULL,
  `points_used` int(11) NOT NULL,
  `redemption_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','approved','rejected') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `redemptions`
--

INSERT INTO `redemptions` (`redemption_id`, `user_id`, `reward_id`, `points_used`, `redemption_date`, `status`) VALUES
(1, 1, 1, 80, '2026-12-22 11:13:47', 'approved'),
(2, 1, 1, 80, '2026-12-23 06:10:16', 'pending'),
(3, 2, 3, 150, '2026-12-23 13:10:15', 'pending'),
(4, 2, 3, 150, '2026-12-23 13:10:28', 'pending'),
(5, 5, 1, 100, '2026-12-23 16:11:15', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `rewards`
--

CREATE TABLE `rewards` (
  `reward_id` int(11) NOT NULL,
  `reward_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `points_required` int(11) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `status` enum('available','unavailable') DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rewards`
--

INSERT INTO `rewards` (`reward_id`, `reward_name`, `description`, `image`, `points_required`, `stock`, `status`) VALUES
(1, 'Free Butter Croissant', '', 'buttercroissant.png', 100, 30, 'available'),
(2, 'Iced Latte', '', 'icelatte.png', 150, 25, 'available'),
(3, 'Chocolate Cake Slice', '', 'chocolatecake.png', 250, 10, 'available'),
(4, 'Pastry Gift Set', '', 'pastrygiftset.png', 400, 5, 'available');

-- --------------------------------------------------------

--
-- Table structure for table `squads`
--

CREATE TABLE `squads` (
  `squad_id` int(11) NOT NULL,
  `squad_name` varchar(100) NOT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `squad_members`
--

CREATE TABLE `squad_members` (
  `squad_member_id` int(11) NOT NULL,
  `squad_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` int(11) NOT NULL,
  `transaction_number` varchar(30) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `transaction_date` datetime DEFAULT current_timestamp(),
  `subtotal` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `status` enum('completed','cancelled') DEFAULT 'completed',
  `delivery_name` varchar(100) NOT NULL,
  `delivery_phone` varchar(20) NOT NULL,
  `delivery_address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`transaction_id`, `transaction_number`, `customer_id`, `staff_id`, `transaction_date`, `subtotal`, `total_amount`, `payment_method`, `status`, `delivery_name`, `delivery_phone`, `delivery_address`) VALUES
(20, 'PB20261223225640360', 4, NULL, '2026-12-23 22:56:40', 59.50, 59.50, 'Online Banking', 'completed', 'Alia Syazana', '01110904309', 'setapak, kuala lumpur'),
(21, 'PB20261224000237723', 4, NULL, '2026-12-24 00:02:37', 44.60, 44.60, 'Debit/Credit Card', 'completed', 'Alia Syazana', '0114567645', 'kampung datuk keramat, kuala lumpur'),
(22, 'PB20261224000911576', 5, NULL, '2026-12-24 00:09:11', 66.60, 66.60, 'Online Banking', 'completed', 'Aina Sofea', '0114567667', 'Setapak, Kuala Lumpur'),
(23, 'PB20261224001057579', 5, NULL, '2026-12-24 00:10:57', 37.60, 37.60, 'Debit/Credit Card', 'completed', 'Aina Sofea', '0114567667', 'Setapak, Kuala Lumpur');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_items`
--

CREATE TABLE `transaction_items` (
  `item_id` int(11) NOT NULL,
  `transaction_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaction_items`
--

INSERT INTO `transaction_items` (`item_id`, `transaction_id`, `product_id`, `quantity`, `unit_price`, `subtotal`) VALUES
(41, 20, 1, 3, 10.90, 32.70),
(42, 20, 8, 1, 16.90, 16.90),
(43, 20, 11, 1, 9.90, 9.90),
(44, 21, 1, 1, 10.90, 10.90),
(45, 21, 2, 1, 8.90, 8.90),
(46, 21, 3, 1, 13.90, 13.90),
(47, 21, 5, 1, 10.90, 10.90),
(48, 22, 8, 1, 16.90, 16.90),
(49, 22, 9, 1, 18.90, 18.90),
(50, 22, 15, 1, 11.90, 11.90),
(51, 22, 18, 1, 18.90, 18.90),
(52, 23, 1, 1, 10.90, 10.90),
(53, 23, 2, 1, 8.90, 8.90),
(54, 23, 4, 2, 8.90, 17.80);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('admin','staff','customer') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`, `phone`, `role`, `created_at`) VALUES
(1, 'ariyana aulia', 'aariyana.aulia@gmail.com', '$2y$10$.zkbClv5ps5KprBG55XO7.BvddGNBMLg.N8neoaCRbijaJIo4Xjke', '+60 11 1092 4356', 'admin', '2026-12-22 04:25:53'),
(2, 'ariyana aulia', 'aariyana.auli@gmail.com', '$2y$10$dum3sb.ZU0oKHOhBXZaAHeAcEG.ik2CTVjDpCQuWmfk79n5zx6OG6', '+60 11 1092 4356', 'customer', '2026-12-22 04:30:39'),
(3, 'farah', 'farah00@gmail.com', '$2y$10$fepNtF4io9jdq.LA7RmGjOrPgYv1oQNKARLo7SxlLdwM72SMnOqWa', '0135647890', 'customer', '2026-12-22 07:17:23'),
(4, 'Alia Syazana', 'aliasyazana@gmail.com', '$2y$10$ylRTOcGj83mTnAdkHLgIa.1NEUhX/T.lvhuiY1Rwpxlw1pX7krXqC', '01110984609', 'customer', '2026-12-23 14:54:37'),
(5, 'Aina Sofea', 'ainasofea@gmail.com', '$2y$10$h8LaXMboHws3VH8WoirJk.FkNlxBhfak5SFpMKsO8jDzq6WG/GaQi', '0119876756', 'customer', '2026-12-23 16:06:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `badges`
--
ALTER TABLE `badges`
  ADD PRIMARY KEY (`badge_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `challenges`
--
ALTER TABLE `challenges`
  ADD PRIMARY KEY (`challenge_id`),
  ADD KEY `idx_challenge_status` (`status`);

--
-- Indexes for table `challenge_progress`
--
ALTER TABLE `challenge_progress`
  ADD PRIMARY KEY (`progress_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `challenge_id` (`challenge_id`);

--
-- Indexes for table `customer_badges`
--
ALTER TABLE `customer_badges`
  ADD PRIMARY KEY (`customer_badge_id`),
  ADD UNIQUE KEY `unique_user_badge` (`user_id`,`badge_id`),
  ADD KEY `badge_id` (`badge_id`);

--
-- Indexes for table `points_history`
--
ALTER TABLE `points_history`
  ADD PRIMARY KEY (`points_id`),
  ADD KEY `transaction_id` (`transaction_id`),
  ADD KEY `idx_points_user` (`user_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `idx_product_name` (`product_name`);

--
-- Indexes for table `redemptions`
--
ALTER TABLE `redemptions`
  ADD PRIMARY KEY (`redemption_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `reward_id` (`reward_id`);

--
-- Indexes for table `rewards`
--
ALTER TABLE `rewards`
  ADD PRIMARY KEY (`reward_id`);

--
-- Indexes for table `squads`
--
ALTER TABLE `squads`
  ADD PRIMARY KEY (`squad_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `squad_members`
--
ALTER TABLE `squad_members`
  ADD PRIMARY KEY (`squad_member_id`),
  ADD UNIQUE KEY `squad_id` (`squad_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD UNIQUE KEY `transaction_number` (`transaction_number`),
  ADD KEY `staff_id` (`staff_id`),
  ADD KEY `idx_transaction_date` (`transaction_date`),
  ADD KEY `idx_customer_transaction` (`customer_id`);

--
-- Indexes for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `transaction_id` (`transaction_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `badges`
--
ALTER TABLE `badges`
  MODIFY `badge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `challenges`
--
ALTER TABLE `challenges`
  MODIFY `challenge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `challenge_progress`
--
ALTER TABLE `challenge_progress`
  MODIFY `progress_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `customer_badges`
--
ALTER TABLE `customer_badges`
  MODIFY `customer_badge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `points_history`
--
ALTER TABLE `points_history`
  MODIFY `points_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `redemptions`
--
ALTER TABLE `redemptions`
  MODIFY `redemption_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `rewards`
--
ALTER TABLE `rewards`
  MODIFY `reward_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `squads`
--
ALTER TABLE `squads`
  MODIFY `squad_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `squad_members`
--
ALTER TABLE `squad_members`
  MODIFY `squad_member_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `challenge_progress`
--
ALTER TABLE `challenge_progress`
  ADD CONSTRAINT `challenge_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `challenge_progress_ibfk_2` FOREIGN KEY (`challenge_id`) REFERENCES `challenges` (`challenge_id`);

--
-- Constraints for table `customer_badges`
--
ALTER TABLE `customer_badges`
  ADD CONSTRAINT `customer_badges_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `customer_badges_ibfk_2` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`badge_id`);

--
-- Constraints for table `points_history`
--
ALTER TABLE `points_history`
  ADD CONSTRAINT `points_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `points_history_ibfk_2` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Constraints for table `redemptions`
--
ALTER TABLE `redemptions`
  ADD CONSTRAINT `redemptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `redemptions_ibfk_2` FOREIGN KEY (`reward_id`) REFERENCES `rewards` (`reward_id`);

--
-- Constraints for table `squads`
--
ALTER TABLE `squads`
  ADD CONSTRAINT `squads_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `squad_members`
--
ALTER TABLE `squad_members`
  ADD CONSTRAINT `squad_members_ibfk_1` FOREIGN KEY (`squad_id`) REFERENCES `squads` (`squad_id`),
  ADD CONSTRAINT `squad_members_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `transaction_items_ibfk_1` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`),
  ADD CONSTRAINT `transaction_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
