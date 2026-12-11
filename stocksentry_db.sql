-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2026 at 04:59 AM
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
-- Database: `stocksentry_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `role` varchar(20) NOT NULL,
  `action` varchar(50) NOT NULL,
  `details` varchar(255) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `username`, `role`, `action`, `details`, `logged_at`) VALUES
(1, 'admin', 'Admin', 'user.create', 'Created Manager account \"Manager 1\"', '2026-09-16 15:15:35'),
(2, 'Manager 1', 'Manager', 'stock.adjust', '\"Vitamin C 500mg\" — Quantity set to 215 units', '2026-09-16 15:25:36'),
(3, 'admin', 'Admin', 'backup.export', 'Exported database backup (stocksentry_backup_2026-09-16_173900.sql)', '2026-09-16 15:39:00'),
(4, 'admin', 'Admin', 'settings.update', 'Updated system settings', '2026-09-16 15:45:57'),
(5, 'Manager 1', 'Manager', 'stock.create', 'Added item \"Biogesic\" (SKU-3350)', '2026-09-16 15:48:36'),
(6, 'Manager 1', 'Manager', 'stock.create', 'Added item \"Bactidol\" (SKU-5600)', '2026-09-16 15:52:42'),
(7, 'Manager 1', 'Manager', 'po.create', 'Raised order for 50 x \"Bactidol\"', '2026-09-16 15:54:35'),
(8, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #4 for \"Bactidol\"', '2026-09-16 15:54:38'),
(9, 'Manager 1', 'Manager', 'po.receive', 'Received PO #4 — +50 units of \"Bactidol\"', '2026-09-16 15:54:46'),
(10, 'Manager 1', 'Manager', 'stock.delete', 'Deleted item \"Bactidol\" (SKU-5600)', '2026-09-16 15:55:09'),
(11, 'admin', 'Admin', 'user.create', 'Created Supplier account \"MedSupply Co.\"', '2026-09-28 13:41:53'),
(12, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #1 for \"Paracetamol 500mg\"', '2026-09-28 13:42:31'),
(13, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #1 for \"Paracetamol 500mg\"', '2026-09-28 13:42:36'),
(14, 'admin', 'Admin', 'user.delete', 'Deleted account \"John Bloodborne\"', '2026-09-30 05:58:48'),
(15, 'Manager 1', 'Manager', 'po.receive', 'Received PO #1 — +100 units of \"Paracetamol 500mg\"', '2026-09-30 06:30:50'),
(16, 'Manager 1', 'Manager', 'po.create', 'Raised order for 50 x \"Paracetamol 500mg\"', '2026-09-30 06:33:16'),
(17, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #5 for \"Paracetamol 500mg\"', '2026-09-30 06:33:24'),
(18, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #5 for \"Paracetamol 500mg\"', '2026-09-30 06:35:36'),
(19, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #5 for \"Paracetamol 500mg\"', '2026-09-30 06:57:00'),
(20, 'admin', 'Admin', 'settings.update', 'Updated system settings', '2026-09-30 07:02:01'),
(21, 'admin', 'Admin', 'user.create', 'Created Supplier account \"PharmaDirect\"', '2026-09-30 07:10:51'),
(22, 'PharmaDirect', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #2 for \"Cough Syrup 120ml\"', '2026-09-30 07:11:27'),
(23, 'PharmaDirect', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #2 for \"Cough Syrup 120ml\"', '2026-09-30 07:11:52'),
(24, 'Manager 1', 'Manager', 'po.receive', 'Received PO #5 — +50 units of \"Paracetamol 500mg\"', '2026-09-30 07:12:25'),
(25, 'Manager 1', 'Manager', 'po.receive', 'Received PO #2 — +60 units of \"Cough Syrup 120ml\"', '2026-09-30 07:13:02'),
(26, 'Manager 1', 'Manager', 'manager.password.change', 'Changed manager account password', '2026-09-30 07:17:45'),
(27, 'admin', 'Admin', 'user.update', 'Updated \"Manager 1\" — role set to Manager, password reset', '2026-10-20 15:20:05'),
(28, 'admin', 'Admin', 'user.update', 'Updated \"MedSupply Co.\" — role set to Supplier, password reset', '2026-10-20 15:21:51'),
(29, 'admin', 'Admin', 'settings.update', 'Updated system settings', '2026-10-20 15:24:11'),
(30, 'admin', 'Admin', 'settings.update', 'Updated system settings', '2026-10-20 15:43:58'),
(31, 'Manager 1', 'Manager', 'stock.adjust', '\"Amoxicillin 250mg\" — Reorder threshold set to 80 units', '2026-10-25 13:51:40'),
(32, 'Manager 1', 'Manager', 'stock.expiry.update', '\"Amoxicillin 250mg\" — Expiry date updated to 2026-11-24', '2026-10-25 14:11:09'),
(33, 'Manager 1', 'Manager', 'po.create', 'Raised order for 30 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"', '2026-10-25 14:13:59'),
(34, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"', '2026-10-25 14:13:59'),
(35, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #6 for \"Amoxicillin 250mg\"', '2026-10-25 14:14:05'),
(36, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #7 for \"Insulin Vial 10ml\"', '2026-10-25 14:14:07'),
(37, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #6 for \"Amoxicillin 250mg\"', '2026-10-25 14:14:18'),
(38, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #7 for \"Insulin Vial 10ml\"', '2026-10-25 14:14:19'),
(39, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #6 for \"Amoxicillin 250mg\"', '2026-10-25 14:14:38'),
(40, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #7 for \"Insulin Vial 10ml\"', '2026-10-25 14:14:39'),
(41, 'Manager 1', 'Manager', 'po.receive', 'Received PO #7 — +20 units of \"Insulin Vial 10ml\"', '2026-10-25 14:14:59'),
(42, 'Manager 1', 'Manager', 'po.receive', 'Received PO #6 — +30 units of \"Amoxicillin 250mg\"', '2026-10-25 14:15:07'),
(43, 'Manager 1', 'Manager', 'po.create', 'Raised order for 5 x \"Paracetamol 500mg\" from \"MedSupply Co.\"', '2026-10-25 14:17:11'),
(44, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #8 for \"Paracetamol 500mg\"', '2026-10-25 14:17:17'),
(45, 'MedSupply Co.', 'Supplier', 'po.supplier.reject', 'Supplier rejected PO #8: No stock bro', '2026-10-25 14:34:07'),
(46, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"', '2026-10-25 14:39:08'),
(47, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #9 for \"Amoxicillin 250mg\"', '2026-10-25 14:39:10'),
(48, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #9 for \"Amoxicillin 250mg\"', '2026-10-25 14:40:09'),
(49, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #9 for \"Amoxicillin 250mg\"', '2026-10-25 14:40:12'),
(50, 'Manager 1', 'Manager', 'po.receive', 'Received PO #9 — +10 units of \"Amoxicillin 250mg\"', '2026-10-25 14:40:44'),
(51, 'Manager 1', 'Manager', 'stock.adjust', '\"Amoxicillin 250mg\" — Quantity set to 100 units', '2026-10-25 22:50:18'),
(52, 'Manager 1', 'Manager', 'po.create', 'Raised order for 100 x \"Paracetamol 500mg\" from \"MedSupply Co.\"', '2026-10-28 01:02:54'),
(53, 'Manager 1', 'Manager', 'po.create', 'Raised order for 100 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"', '2026-10-28 01:02:54'),
(54, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #11 for \"Insulin Vial 10ml\"', '2026-10-28 01:03:00'),
(55, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #10 for \"Paracetamol 500mg\"', '2026-10-28 01:03:01'),
(56, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #6', '2026-10-28 01:03:25'),
(57, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #11 for \"Insulin Vial 10ml\"', '2026-10-28 01:03:30'),
(58, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #10 for \"Paracetamol 500mg\"', '2026-10-28 01:03:33'),
(59, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #10 for \"Paracetamol 500mg\"', '2026-10-28 01:04:29'),
(60, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #11 for \"Insulin Vial 10ml\"', '2026-10-28 01:04:32'),
(61, 'Manager 1', 'Manager', 'po.receive', 'Received PO #10 — +100 units of \"Paracetamol 500mg\"', '2026-10-28 01:04:50'),
(62, 'Manager 1', 'Manager', 'po.receive', 'Received PO #11 — +100 units of \"Insulin Vial 10ml\"', '2026-10-28 01:04:52'),
(63, 'MedSupply Co.', 'Supplier', 'supplier.item.create', 'Supplier added catalogue item #12', '2026-10-28 01:10:13'),
(64, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #12', '2026-10-28 01:10:36'),
(65, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Bioflu\" from \"MedSupply Co.\"', '2026-10-28 01:24:16'),
(66, 'Manager 1', 'Manager', 'po.create', 'Raised order for 30 x \"Paracetamol 500mg\" from \"MedSupply Co.\"', '2026-10-28 01:24:16'),
(67, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #12 for \"Bioflu\"', '2026-10-28 01:24:20'),
(68, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #13 for \"Paracetamol 500mg\"', '2026-10-28 01:24:21'),
(69, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #13 for \"Paracetamol 500mg\"', '2026-10-28 01:24:43'),
(70, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #12 for \"Bioflu\"', '2026-10-28 01:24:46'),
(71, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #13 for \"Paracetamol 500mg\"', '2026-10-28 01:25:00'),
(72, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #12 for \"Bioflu\"', '2026-10-28 01:25:03'),
(73, 'Manager 1', 'Manager', 'po.receive', 'Received PO #12 — +20 units of \"Bioflu\"', '2026-10-28 01:25:14'),
(74, 'Manager 1', 'Manager', 'po.receive', 'Received PO #13 — +30 units of \"Paracetamol 500mg\"', '2026-10-28 01:25:16'),
(75, 'Manager 1', 'Manager', 'manager.profile.update', 'Updated manager contact details', '2026-10-28 01:53:38'),
(76, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #12', '2026-10-28 01:56:38'),
(77, 'Manager 1', 'Manager', 'po.create', 'Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"', '2026-10-28 01:57:12'),
(78, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #14 for \"Bioflu\"', '2026-10-28 01:57:15'),
(79, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #14 for \"Bioflu\"', '2026-10-28 01:57:33'),
(80, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #14 for \"Bioflu\"', '2026-10-28 01:57:37'),
(81, 'Manager 1', 'Manager', 'stock.batch.manage', 'Bioflu — Batch BATCH-1 details updated', '2026-10-28 01:59:40'),
(82, 'Manager 1', 'Manager', 'po.receive', 'Received PO #14 — +100 units of Bioflu (batch BATCH-2)', '2026-10-28 02:03:13'),
(83, 'Manager 1', 'Manager', 'stock.batch.manage', 'Amoxicillin 250mg — Batch BATCH - 1 details updated', '2026-10-28 03:57:01'),
(84, 'Manager 1', 'Manager', 'stock.batch.manage', 'Amoxicillin 250mg — Batch BATCH - 1 details updated', '2026-10-28 03:57:34'),
(85, 'Manager 1', 'Manager', 'stock.batch.manage', 'Bioflu — Batch BATCH-2 removed from active inventory; history retained', '2026-10-28 06:22:01'),
(86, 'Manager 1', 'Manager', 'po.create', 'Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"', '2026-10-28 06:28:29'),
(87, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #15 for \"Bioflu\"', '2026-10-28 06:28:32'),
(88, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #15 for \"Bioflu\"', '2026-10-28 06:28:54'),
(89, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #15 for \"Bioflu\"', '2026-10-28 06:29:05'),
(90, 'Manager 1', 'Manager', 'po.receive', 'Received PO #15 — +100 units of Bioflu (batch BATCH - 3)', '2026-10-28 06:29:35'),
(91, 'Manager 1', 'Manager', 'stock.batch.manage', 'Bioflu — Batch BATCH-1 details updated', '2026-10-28 06:30:26'),
(92, 'Manager 1', 'Manager', 'stock.batch.manage', 'Biogesic — Batch BATCH - 1 details updated', '2026-10-28 06:39:56'),
(93, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #1', '2026-10-28 06:57:51'),
(94, 'Manager 1', 'Manager', 'stock.delete', 'Deleted item \"Vitamin C 500mg\" (SKU-2294)', '2026-10-28 08:14:06'),
(95, 'Manager 1', 'Manager', 'stock.delete', 'Deleted item \"Surgical Masks (box)\" (SKU-2295)', '2026-10-28 08:14:08'),
(96, 'Manager 1', 'Manager', 'stock.delete', 'Deleted item \"Paracetamol 500mg\" (SKU-2291)', '2026-10-28 08:14:09'),
(97, 'Manager 1', 'Manager', 'stock.delete', 'Deleted item \"Neozep 50mg\" (SKU-3392)', '2026-10-28 08:14:11'),
(98, 'Manager 1', 'Manager', 'stock.adjust', '\"Cough Syrup 120ml\" — Quantity set to 31 units', '2026-10-28 08:19:13'),
(99, 'Manager 1', 'Manager', 'stock.adjust', '\"Cough Syrup 120ml\" — Quantity set to 30 units', '2026-10-28 08:19:23'),
(100, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Bioflu\" from \"MedSupply Co.\"', '2026-10-28 12:57:35'),
(101, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #16 for \"Bioflu\"', '2026-10-28 12:57:43'),
(102, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #16 for \"Bioflu\"', '2026-10-28 12:58:19'),
(103, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #16 for \"Bioflu\"', '2026-10-28 13:11:53'),
(104, 'Manager 1', 'Manager', 'po.receive', 'Received PO #16 — +10 units of Bioflu (batch BATCH - 4)', '2026-10-28 13:12:13'),
(105, 'admin', 'Admin', 'backup.full', 'Created stocksentry_full_20261128_134146.sql', '2026-11-28 12:41:46'),
(106, 'admin', 'Admin', 'backup.differential', 'Created stocksentry_differential_20261128_134156.sql', '2026-11-28 12:41:56'),
(107, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #2', '2026-11-28 14:14:03'),
(108, 'Manager 1', 'Manager', 'stock.adjust', '\"Amoxicillin 250mg\" — Quantity set to 100 units', '2026-11-28 14:28:28'),
(109, 'Manager 1', 'Manager', 'stock.adjust', '\"Amoxicillin 250mg\" — Reorder threshold set to 80 units', '2026-11-28 14:28:31'),
(110, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #2', '2026-11-28 14:28:55'),
(111, 'admin', 'Admin', 'backup.full', 'Created stocksentry_full_20261128_153115.sql', '2026-11-28 14:31:15'),
(112, 'Manager 1', 'Manager', 'stock.catalogue.update', 'Updated catalogue details for item #2', '2026-11-28 14:52:07'),
(113, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #2', '2026-11-28 14:52:19'),
(114, 'MedSupply Co.', 'Supplier', 'supplier.profile.update', 'Updated supplier contact details', '2026-11-28 14:52:25'),
(115, 'Manager 1', 'Manager', 'manager.profile.update', 'Updated manager contact details', '2026-11-28 14:52:33'),
(116, 'admin', 'Admin', 'backup.full', 'Created stocksentry_full_20261128_225324.sql', '2026-11-28 14:53:24'),
(117, 'Manager 1', 'Manager', 'manager.profile.update', 'Updated manager contact details', '2026-11-28 15:36:17'),
(118, 'admin', 'Admin', 'backup.differential', 'Created stocksentry_differential_20261128_233639.sql', '2026-11-28 15:36:39'),
(119, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #2', '2026-11-28 15:41:32'),
(120, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #6', '2026-11-28 15:41:38'),
(121, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #6', '2026-11-28 15:41:45'),
(122, 'Manager 1', 'Manager', 'stock.delete', 'Deleted item \"Cough Syrup 120ml\" (SKU-2293)', '2026-11-28 15:42:08'),
(123, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"', '2026-11-28 15:44:34'),
(124, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #17 for \"Insulin Vial\"', '2026-11-28 15:44:38'),
(125, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #17 for \"Insulin Vial\"', '2026-11-28 15:44:52'),
(126, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #17 for \"Insulin Vial\"', '2026-11-28 15:44:55'),
(127, 'Manager 1', 'Manager', 'po.receive', 'Received PO #17 — +10 units of Insulin Vial (batch BATCH 2)', '2026-11-28 15:45:26'),
(128, 'Manager 1', 'Manager', 'stock.batch.manage', 'Insulin Vial — Batch OPENING-6 removed from active inventory; history retained', '2026-11-28 15:46:10'),
(129, 'admin', 'Admin', 'supplier.create', 'Added supplier \"DirectMed\"', '2026-11-30 07:12:02'),
(130, 'admin', 'Admin', 'supplier.update', 'Updated supplier \"DirectMed\"', '2026-11-30 07:12:11'),
(131, 'MedSupply Co.', 'Supplier', 'supplier.item.create', 'Supplier added catalogue item #13', '2026-11-30 07:20:53'),
(132, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #13', '2026-11-30 07:23:22'),
(133, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #13', '2026-11-30 07:23:30'),
(134, 'Manager 1', 'Manager', 'po.create', 'Raised order for 1 x \"Multivitamins + Zinc\" from \"MedSupply Co.\"', '2026-11-30 07:26:04'),
(135, 'Manager 1', 'Manager', 'po.create', 'Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"', '2026-11-30 07:26:04'),
(136, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #18 for \"Multivitamins + Zinc\"', '2026-11-30 07:26:09'),
(137, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #19 for \"Bioflu\"', '2026-11-30 07:26:11'),
(138, 'Manager 1', 'Manager', 'po.receive', 'Received PO #18 — +1 units of Multivitamins + Zinc (batch BATCH - 2)', '2026-11-30 07:28:40'),
(139, 'Manager 1', 'Manager', 'po.receive', 'Received PO #19 — +1 units of Bioflu (batch BATCH - 3)', '2026-11-30 07:28:49'),
(140, 'Manager 1', 'Manager', 'stock.batch.manage', 'Multivitamins + Zinc — Batch BATCH - 2 details updated', '2026-11-30 07:30:38'),
(141, 'MedSupply Co.', 'Supplier', 'supplier.item.create', 'Supplier added catalogue item #14', '2026-11-30 08:09:47'),
(142, 'MedSupply Co.', 'Supplier', 'supplier.item.update', 'Supplier updated catalogue details for item #12', '2026-11-30 08:10:18'),
(143, 'Manager 1', 'Manager', 'stock.batch.manage', 'Bioflu — Batch BATCH - 4 removed from active inventory; history retained', '2026-11-30 08:11:47'),
(144, 'Manager 1', 'Manager', 'po.create', 'Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"', '2026-11-30 08:55:51'),
(145, 'Manager 1', 'Manager', 'po.create', 'Raised order for 1 x \"Solmux\" from \"MedSupply Co.\"', '2026-11-30 08:55:51'),
(146, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #20 for \"Bioflu\"', '2026-11-30 08:56:09'),
(147, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #21 for \"Carbocisteine\"', '2026-11-30 08:56:10'),
(148, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #20 for \"Bioflu\"', '2026-11-30 08:56:23'),
(149, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #21 for \"Carbocisteine\"', '2026-11-30 08:56:26'),
(150, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #20 for \"Bioflu\"', '2026-11-30 08:56:39'),
(151, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #21 for \"Carbocisteine\"', '2026-11-30 08:56:42'),
(152, 'Manager 1', 'Manager', 'po.receive', 'Received PO #20 — +1 units of Bioflu (batch Batch - 5)', '2026-11-30 08:56:54'),
(153, 'Manager 1', 'Manager', 'po.receive', 'Received PO #21 — +1 units of Carbocisteine (batch Batch - 1)', '2026-11-30 08:57:01'),
(154, 'Manager 1', 'Manager', 'manager.profile.update', 'Updated manager contact details', '2026-11-30 08:59:58'),
(155, 'admin', 'Admin', 'settings.update', 'Updated system settings', '2026-11-30 09:00:26'),
(156, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', '2026-12-01 13:18:09'),
(157, 'Manager 1', 'Manager', 'po.create', 'Raised order for 30 x \"Solmux\" from \"MedSupply Co.\"', '2026-12-01 13:18:09'),
(158, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #22 for \"Multivitamins + Zinc\"', '2026-12-01 13:18:15'),
(159, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #23 for \"Carbocisteine\"', '2026-12-01 13:18:17'),
(160, 'Manager 1', 'Manager', 'po.create', 'Raised order for 1 x \"Coamoxiclav\" from \"MedSupply Co.\"', '2026-12-02 11:34:48'),
(161, 'Manager 1', 'Manager', 'po.create', 'Raised order for 1 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', '2026-12-02 11:34:48'),
(162, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #24 for \"Coamoxiclav\"', '2026-12-02 11:34:52'),
(163, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #25 for \"Enervon w/ Zinc\"', '2026-12-02 11:34:53'),
(164, 'MedSupply Co.', 'Supplier', 'po.supplier.reject', 'Supplier rejected PO #23: Supplier unavailable or unable to fulfil', '2026-12-02 11:35:16'),
(165, 'MedSupply Co.', 'Supplier', 'po.supplier.reject', 'Supplier rejected PO #22: Supplier unavailable or unable to fulfil', '2026-12-02 11:35:19'),
(166, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #25 for \"Multivitamins + Zinc\"', '2026-12-02 11:35:24'),
(167, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #24 for \"Amoxicillin\"', '2026-12-02 11:35:28'),
(168, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #25 for \"Multivitamins + Zinc\"', '2026-12-02 11:35:56'),
(169, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #24 for \"Amoxicillin\"', '2026-12-02 11:35:59'),
(170, 'Manager 1', 'Manager', 'po.receive', 'Received PO #24 — +1 units of Coamoxiclav (batch BATCH - 3)', '2026-12-02 11:36:07'),
(171, 'Manager 1', 'Manager', 'po.receive', 'Received PO #25 — +1 units of Enervon w/ Zinc (batch BATCH - 3)', '2026-12-02 11:36:13'),
(172, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', '2026-12-03 03:39:37'),
(173, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"', '2026-12-03 03:39:37'),
(174, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #27 for \"Insulin Vial\"', '2026-12-03 03:39:54'),
(175, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #26 for \"Enervon w/ Zinc\"', '2026-12-03 03:39:56'),
(176, 'MedSupply Co.', 'Supplier', 'po.supplier.reject', 'Supplier rejected PO #26: No.', '2026-12-03 03:41:32'),
(177, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #27 for \"Insulin Vial\"', '2026-12-03 03:41:40'),
(178, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #27 for \"Insulin Vial\"', '2026-12-03 03:42:12'),
(179, 'Manager 1', 'Manager', 'po.receive', 'Received PO #27 — +10 units of Insulin Vial (batch BATCH - 4)', '2026-12-03 03:42:28'),
(180, 'MedSupply Co.', 'Supplier', 'supplier.profile.update', 'Updated supplier contact details', '2026-12-06 12:53:55'),
(181, 'admin', 'Admin', 'supplier.delete', 'Deleted supplier \"DirectMed\"', '2026-12-06 12:55:14'),
(182, 'admin', 'Admin', 'supplier.delete', 'Deleted supplier \"SafeGuard Ltd.\"', '2026-12-06 12:55:18'),
(183, 'admin', 'Admin', 'supplier.create', 'Added supplier \"Unilab\"', '2026-12-06 12:57:38'),
(184, 'admin', 'Admin', 'user.create', 'Created Supplier account \"Unilab\"', '2026-12-06 12:58:02'),
(185, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Bioflu\" from \"MedSupply Co.\"', '2026-12-06 13:09:02'),
(186, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Solmux\" from \"MedSupply Co.\"', '2026-12-06 13:09:02'),
(187, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #28 for \"Bioflu\"', '2026-12-06 13:09:06'),
(188, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #29 for \"Solmux\"', '2026-12-06 13:09:07'),
(189, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #28 for \"Bioflu\"', '2026-12-06 13:09:24'),
(190, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #29 for \"Carbocisteine\"', '2026-12-06 13:09:26'),
(191, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #28 for \"Bioflu\"', '2026-12-06 13:09:34'),
(192, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #29 for \"Carbocisteine\"', '2026-12-06 13:09:36'),
(193, 'Manager 1', 'Manager', 'po.receive', 'Received PO #28 — +10 units of Bioflu (batch BATCH - 6)', '2026-12-06 13:09:52'),
(194, 'Manager 1', 'Manager', 'po.receive', 'Received PO #29 — +10 units of Solmux (batch BATCH - 5)', '2026-12-06 13:09:59'),
(195, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', '2026-12-10 08:22:08'),
(196, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #30 for \"Enervon w/ Zinc\"', '2026-12-10 08:22:12'),
(197, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #30 for \"Multivitamins + Zinc\"', '2026-12-10 08:22:26'),
(198, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #30 for \"Multivitamins + Zinc\"', '2026-12-10 08:22:29'),
(199, 'Manager 1', 'Manager', 'po.receive', 'Received PO #30 — +20 units of Enervon w/ Zinc (batch BATCH - 5)', '2026-12-10 08:22:41'),
(200, 'MedSupply Co.', 'Supplier', 'supplier.item.create', 'Supplier added catalogue item #15', '2026-12-11 03:27:13'),
(201, 'Manager 1', 'Manager', 'po.create', 'Raised order for 50 x \"Berocca Performans\" from \"MedSupply Co.\"', '2026-12-11 03:28:18'),
(202, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Bioflu\" from \"MedSupply Co.\"', '2026-12-11 03:28:18'),
(203, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Insulin Vial\" from \"MedSupply Co.\"', '2026-12-11 03:28:18'),
(204, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #31 for \"Berocca Performans\"', '2026-12-11 03:28:23'),
(205, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #33 for \"Insulin Vial\"', '2026-12-11 03:28:25'),
(206, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #32 for \"Bioflu\"', '2026-12-11 03:28:26'),
(207, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #31 for \"Multivitamins and Minerals\"', '2026-12-11 03:28:45'),
(208, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #32 for \"Bioflu\"', '2026-12-11 03:28:53'),
(209, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #33 for \"Insulin Vial\"', '2026-12-11 03:28:56'),
(210, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #33 for \"Insulin Vial\"', '2026-12-11 03:29:09'),
(211, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #32 for \"Bioflu\"', '2026-12-11 03:29:12'),
(212, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #31 for \"Multivitamins and Minerals\"', '2026-12-11 03:29:14'),
(213, 'Manager 1', 'Manager', 'po.receive', 'Received PO #31 — +50 units of Berocca Performans (batch BATCH - 1)', '2026-12-11 03:29:54'),
(214, 'Manager 1', 'Manager', 'po.receive', 'Received PO #33 — +20 units of Insulin Vial (batch BATCH - 4)', '2026-12-11 03:30:02'),
(215, 'Manager 1', 'Manager', 'po.receive', 'Received PO #32 — +20 units of Bioflu (batch BATCH - 6)', '2026-12-11 03:30:18'),
(216, 'Manager 1', 'Manager', 'stock.adjust', '\"Amoxicillin\" — Quantity set to 100 units', '2026-12-11 03:39:56'),
(217, 'Manager 1', 'Manager', 'stock.batch.manage', 'Coamoxiclav — Batch BATCH - 1 remaining quantity adjusted from 99 to 98', '2026-12-11 03:49:56'),
(218, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Berocca Performans\" from \"MedSupply Co.\"', '2026-12-11 03:51:36'),
(219, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Coamoxiclav\" from \"MedSupply Co.\"', '2026-12-11 03:51:36'),
(220, 'Manager 1', 'Manager', 'po.create', 'Raised order for 20 x \"Solmux\" from \"MedSupply Co.\"', '2026-12-11 03:51:36'),
(221, 'Manager 1', 'Manager', 'po.create', 'Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"', '2026-12-11 03:51:36'),
(222, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #36 for \"Solmux\"', '2026-12-11 03:51:55'),
(223, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #34 for \"Berocca Performans\"', '2026-12-11 03:51:57'),
(224, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #37 for \"Insulin Vial\"', '2026-12-11 03:51:59'),
(225, 'Manager 1', 'Manager', 'po.approve', 'Approved PO #35 for \"Coamoxiclav\"', '2026-12-11 03:52:00'),
(226, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #37 for \"Insulin Vial\"', '2026-12-11 03:52:14'),
(227, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #34 for \"Berocca Performans\"', '2026-12-11 03:52:17'),
(228, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #36 for \"Solmux\"', '2026-12-11 03:52:20'),
(229, 'MedSupply Co.', 'Supplier', 'po.supplier.acknowledge', 'Supplier acknowledged PO #35 for \"Coamoxiclav\"', '2026-12-11 03:52:22'),
(230, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #37 for \"Insulin Vial\"', '2026-12-11 03:52:26'),
(231, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #34 for \"Berocca Performans\"', '2026-12-11 03:52:29'),
(232, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #36 for \"Solmux\"', '2026-12-11 03:52:31'),
(233, 'MedSupply Co.', 'Supplier', 'po.supplier.ship', 'Supplier marked as shipped PO #35 for \"Coamoxiclav\"', '2026-12-11 03:52:33'),
(234, 'Manager 1', 'Manager', 'po.receive', 'Received PO #36 — +20 units of Solmux (batch BATCH - 7)', '2026-12-11 03:53:04'),
(235, 'Manager 1', 'Manager', 'po.receive', 'Received PO #34 — +20 units of Berocca Performans (batch BATCH -2)', '2026-12-11 03:53:44'),
(236, 'Manager 1', 'Manager', 'po.receive', 'Received PO #35 — +20 units of Coamoxiclav (batch BATCH - 5)', '2026-12-11 03:53:50'),
(237, 'Manager 1', 'Manager', 'po.receive', 'Received PO #37 — +10 units of Insulin Vial (batch BATCH - 6)', '2026-12-11 03:53:59'),
(238, 'Manager 1', 'Manager', 'stock.delete', 'Deleted item \"Biogesic\" (SKU-3350)', '2026-12-11 03:58:03');

-- --------------------------------------------------------

--
-- Table structure for table `login_audit`
--

CREATE TABLE `login_audit` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `attempted_at` varchar(20) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_audit`
--

INSERT INTO `login_audit` (`id`, `username`, `attempted_at`, `logged_at`) VALUES
(1, 'admin', '8:22:40 PM', '2026-09-13 12:22:40'),
(2, 'ada', '8:23:26 PM', '2026-09-13 12:23:26'),
(3, 'ada', '8:23:31 PM', '2026-09-13 12:23:31'),
(4, 'ada', '8:23:36 PM', '2026-09-13 12:23:36'),
(5, 'adad', '8:23:44 PM', '2026-09-13 12:23:44'),
(6, 'admin', '8:26:58 PM', '2026-09-13 12:26:58'),
(7, 'admin', '8:27:24 PM', '2026-09-13 12:27:24'),
(8, 'admin', '8:37:42 PM', '2026-09-13 12:37:42'),
(9, 'admin', '8:44:07 PM', '2026-09-13 12:44:07'),
(10, 'admin', '8:44:18 PM', '2026-09-13 12:44:18'),
(11, 'admin', '9:04:03 PM', '2026-09-13 13:04:03'),
(12, 'John Bloodborne', '9:11:30 PM', '2026-09-13 13:11:30'),
(13, 'admin', '7:03:18 AM', '2026-09-13 23:03:18'),
(14, 'admin', '7:03:47 AM', '2026-09-13 23:03:47'),
(15, 'admin', '7:05:55 AM', '2026-09-13 23:05:55'),
(16, 'admin', '7:06:23 AM', '2026-09-13 23:06:23'),
(17, 'admin', '7:10:34 AM', '2026-09-13 23:10:34'),
(18, 'admin', '7:13:12 AM', '2026-09-13 23:13:12'),
(19, 'admin', '7:15:44 AM', '2026-09-13 23:15:44'),
(20, 'admin', '7:16:05 AM', '2026-09-13 23:16:05'),
(21, 'admin', '12:40:33 PM', '2026-09-15 04:40:33'),
(22, 'admin', '12:43:04 PM', '2026-09-15 04:43:04'),
(23, 'John Bloodborne', '12:44:48 PM', '2026-09-15 04:44:48'),
(24, 'admin', '10:56:08 PM', '2026-09-16 14:56:08'),
(25, 'John Bloodborne', '10:56:42 PM', '2026-09-16 14:56:42'),
(26, 'admin', '10:57:13 PM', '2026-09-16 14:57:13'),
(27, 'admin', '11:13:27 PM', '2026-09-16 15:13:27'),
(28, 'admin', '11:14:53 PM', '2026-09-16 15:14:53'),
(29, 'admin', '11:21:55 PM', '2026-09-16 15:21:55'),
(30, 'a', '11:22:20 PM', '2026-09-16 15:22:20'),
(31, 'admin', '11:22:37 PM', '2026-09-16 15:22:37'),
(32, 'Manager 1', '11:24:18 PM', '2026-09-16 15:24:18'),
(33, 'admin', '11:29:34 PM', '2026-09-16 15:29:34'),
(34, 'Manager 1', '11:36:45 PM', '2026-09-16 15:36:45'),
(35, 'Manager 1', '11:51:50 PM', '2026-09-16 15:51:50'),
(36, 'admin', '7:05:19 AM', '2026-09-16 23:05:19'),
(37, 'admin', '7:11:08 AM', '2026-09-16 23:11:09'),
(38, 'admin', '9:24:12 AM', '2026-09-17 01:24:12'),
(39, 'admin', '9:31:26 AM', '2026-09-17 01:31:26'),
(40, 'admin', '10:40:15 AM', '2026-09-18 02:40:15'),
(41, 'admin', '2:50:52 PM', '2026-09-27 06:50:52'),
(42, 'Manager 1', '4:30:56 PM', '2026-09-27 08:30:56'),
(43, 'admin', '9:40:45 PM', '2026-09-28 13:40:45'),
(44, 'MedSupply Co.', '9:42:15 PM', '2026-09-28 13:42:15'),
(45, 'admin', '10:05:44 PM', '2026-09-28 14:05:44'),
(46, 'admin', '1:56:01 PM', '2026-09-30 05:56:01'),
(47, 'MedSupply Co.', '1:59:31 PM', '2026-09-30 05:59:31'),
(48, 'admin', '2:05:44 PM', '2026-09-30 06:05:44'),
(49, 'Manager 1', '2:10:50 PM', '2026-09-30 06:10:50'),
(50, 'admin', '3:00:50 PM', '2026-09-30 07:00:50'),
(51, 'PharmaDirect', '3:11:13 PM', '2026-09-30 07:11:13'),
(52, 'Manager 1', '3:17:55 PM', '2026-09-30 07:17:55'),
(53, 'admin', '3:41:22 PM', '2026-09-30 07:41:22'),
(54, 'MedSupply Co.', '11:25:10 PM', '2026-09-30 15:25:10'),
(55, 'admin', '11:12:47 PM', '2026-10-20 15:12:47'),
(56, 'Manager 1', '11:14:38 PM', '2026-10-20 15:14:38'),
(57, 'Manager 1', '11:18:15 PM', '2026-10-20 15:18:15'),
(58, 'Manager 1', '11:18:25 PM', '2026-10-20 15:18:25'),
(59, 'MedSupply Co.', '11:19:22 PM', '2026-10-20 15:19:22'),
(60, 'MedSupply Co.', '11:19:29 PM', '2026-10-20 15:19:29'),
(61, 'Manager 1', '11:20:20 PM', '2026-10-20 15:20:20'),
(62, 'MedSupply Co.', '11:22:01 PM', '2026-10-20 15:22:01'),
(63, 'admin', '9:45:47 PM', '2026-10-25 13:45:47'),
(64, 'Manager 1', '9:48:44 PM', '2026-10-25 13:48:44'),
(65, 'MedSupply Co.', '9:49:13 PM', '2026-10-25 13:49:13'),
(66, 'admin1', '7:41:11 AM', '2026-10-27 23:41:12'),
(67, 'admin1', '7:41:22 AM', '2026-10-27 23:41:22'),
(68, 'admin', '7:41:28 AM', '2026-10-27 23:41:28'),
(69, 'admin', '7:41:39 AM', '2026-10-27 23:41:39'),
(70, 'Manager 1', '7:42:20 AM', '2026-10-27 23:42:21'),
(71, 'MedSupply Co.', '7:43:27 AM', '2026-10-27 23:43:28'),
(72, 'MedSupply Co.', '3:54:27 PM', '2026-10-28 07:54:27'),
(73, 'admin', '9:14:22 PM', '2026-10-28 13:14:22'),
(74, 'admin', '9:00:12 AM', '2026-10-29 01:00:12'),
(75, 'admin', '9:11:11 AM', '2026-10-29 01:11:11'),
(76, 'admin', '9:15:51 AM', '2026-10-29 01:15:51'),
(77, 'Manager 1', '9:17:43 AM', '2026-10-29 01:17:43'),
(78, 'admin', '11:43:06 AM', '2026-11-13 03:43:06'),
(79, 'Manager 1', '11:43:46 AM', '2026-11-13 03:43:46'),
(80, 'MedSupply Co.', '11:44:08 AM', '2026-11-13 03:44:08'),
(81, 'admin', '6:57:28 PM', '2026-11-28 10:57:28'),
(82, 'admin', '6:57:42 PM', '2026-11-28 10:57:42'),
(83, 'Manager 1', '6:57:56 PM', '2026-11-28 10:57:56'),
(84, 'MedSupply Co.', '6:58:15 PM', '2026-11-28 10:58:15'),
(85, 'Manager 1', '8:53:48 PM', '2026-11-28 12:53:48'),
(86, 'MedSupply Co.', '8:55:16 PM', '2026-11-28 12:55:17'),
(87, 'Manager 1', '9:33:49 PM', '2026-11-28 13:33:49'),
(88, 'admin', '10:31:01 PM', '2026-11-28 14:31:01'),
(89, 'admin', '12:01:48 AM', '2026-11-28 16:01:48'),
(90, 'Manager 1', '3:10:39 PM', '2026-11-30 07:10:39'),
(91, 'MedSupply Co.', '3:11:06 PM', '2026-11-30 07:11:06'),
(92, 'admin', '10:38:37 PM', '2026-11-30 14:38:37'),
(93, 'MedSupply Co.', '9:06:23 PM', '2026-12-01 13:06:24'),
(94, 'MedSupply Co.', '2:48:51 PM', '2026-12-02 06:48:51'),
(95, 'admin', '3:58:05 PM', '2026-12-04 07:58:05'),
(96, 'admin', '8:25:25 PM', '2026-12-06 12:25:25'),
(97, 'Manager 1', '8:25:51 PM', '2026-12-06 12:25:51'),
(98, 'MedSupply Co.', '8:26:05 PM', '2026-12-06 12:26:06'),
(99, 'Unilab', '8:58:52 PM', '2026-12-06 12:58:52');

-- --------------------------------------------------------

--
-- Table structure for table `manager_stock_alert_state`
--

CREATE TABLE `manager_stock_alert_state` (
  `user_id` int(11) NOT NULL,
  `stock_item_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `manager_stock_alert_state`
--

INSERT INTO `manager_stock_alert_state` (`user_id`, `stock_item_id`, `is_active`, `updated_at`) VALUES
(6, 1, 0, '2026-10-28 03:55:55'),
(6, 2, 0, '2026-10-28 03:55:55'),
(6, 3, 1, '2026-10-28 08:19:24'),
(6, 4, 0, '2026-10-28 03:55:55'),
(6, 5, 1, '2026-10-28 03:55:55'),
(6, 6, 0, '2026-12-11 03:30:21'),
(6, 7, 1, '2026-10-28 03:55:55'),
(6, 10, 0, '2026-10-28 03:55:55'),
(6, 12, 0, '2026-10-28 03:55:55'),
(6, 13, 0, '2026-12-10 08:22:43'),
(6, 14, 0, '2026-12-11 03:53:08'),
(6, 15, 0, '2026-12-11 03:54:01');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(120) NOT NULL,
  `message` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'info',
  `related_po_id` int(11) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `related_po_id`, `is_read`, `created_at`) VALUES
(1, 1, 'System activity', 'Supplier acknowledged PO #1 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-28 13:42:31'),
(2, 5, 'Supplier order update', 'PO #1 for \"Paracetamol 500mg\" has been acknowledged.', 'info', 1, 0, '2026-09-28 13:42:31'),
(3, 6, 'Supplier order update', 'PO #1 for \"Paracetamol 500mg\" has been acknowledged.', 'info', 1, 1, '2026-09-28 13:42:31'),
(4, 1, 'System activity', 'Supplier marked as shipped PO #1 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-28 13:42:36'),
(5, 5, 'Supplier order update', 'PO #1 for \"Paracetamol 500mg\" has been marked as shipped.', 'info', 1, 0, '2026-09-28 13:42:36'),
(6, 6, 'Supplier order update', 'PO #1 for \"Paracetamol 500mg\" has been marked as shipped.', 'info', 1, 1, '2026-09-28 13:42:36'),
(7, 1, 'System activity', 'Received PO #1 — +100 units of \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-30 06:30:50'),
(8, 9, 'Delivery received', 'PO #1 for \"Paracetamol 500mg\" has been received by the stockroom.', 'success', 1, 1, '2026-09-30 06:30:50'),
(9, 1, 'System activity', 'Raised order for 50 x \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-30 06:33:16'),
(10, 9, 'New purchase order draft', 'A new PO #5 for 50 × \"Paracetamol 500mg\" is awaiting manager approval.', 'info', 5, 1, '2026-09-30 06:33:16'),
(11, 1, 'System activity', 'Approved PO #5 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-30 06:33:24'),
(12, 9, 'New purchase order', 'PO #5 for 50 × \"Paracetamol 500mg\" is ready for acknowledgement.', 'info', 5, 1, '2026-09-30 06:33:24'),
(13, 1, 'System activity', 'Supplier acknowledged PO #5 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-30 06:35:36'),
(14, 6, 'Supplier order update', 'PO #5 for \"Paracetamol 500mg\" has been acknowledged.', 'info', 5, 1, '2026-09-30 06:35:36'),
(15, 1, 'System activity', 'Supplier marked as shipped PO #5 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-30 06:57:00'),
(16, 6, 'Supplier order update', 'PO #5 for \"Paracetamol 500mg\" has been marked as shipped.', 'success', 5, 1, '2026-09-30 06:57:00'),
(17, 6, 'Company details updated', 'The system company name is now PharmaCo..', 'info', NULL, 1, '2026-09-30 07:02:01'),
(18, 9, 'Buying organization updated', 'The organization you supply to is now PharmaCo..', 'info', NULL, 1, '2026-09-30 07:02:01'),
(19, 1, 'System activity', 'Supplier acknowledged PO #2 for \"Cough Syrup 120ml\"', 'info', NULL, 1, '2026-09-30 07:11:27'),
(20, 6, 'Supplier order update', 'PO #2 for \"Cough Syrup 120ml\" has been acknowledged.', 'info', 2, 1, '2026-09-30 07:11:27'),
(21, 1, 'System activity', 'Supplier marked as shipped PO #2 for \"Cough Syrup 120ml\"', 'info', NULL, 1, '2026-09-30 07:11:52'),
(22, 6, 'Supplier order update', 'PO #2 for \"Cough Syrup 120ml\" has been marked as shipped.', 'success', 2, 1, '2026-09-30 07:11:52'),
(23, 1, 'System activity', 'Received PO #5 — +50 units of \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-09-30 07:12:25'),
(24, 9, 'Delivery received', 'PO #5 for \"Paracetamol 500mg\" has been received by the stockroom.', 'success', 5, 1, '2026-09-30 07:12:25'),
(25, 1, 'System activity', 'Received PO #2 — +60 units of \"Cough Syrup 120ml\"', 'info', NULL, 1, '2026-09-30 07:13:02'),
(26, 10, 'Delivery received', 'PO #2 for \"Cough Syrup 120ml\" has been received by the stockroom.', 'success', 2, 1, '2026-09-30 07:13:02'),
(27, 1, 'System activity', 'Changed manager account password', 'info', NULL, 1, '2026-09-30 07:17:45'),
(28, 6, 'Company details updated', 'The system company name is now PharmaCoop..', 'info', NULL, 1, '2026-10-20 15:24:11'),
(29, 9, 'Buying organization updated', 'The organization you supply to is now PharmaCoop..', 'info', NULL, 1, '2026-10-20 15:24:11'),
(30, 10, 'Buying organization updated', 'The organization you supply to is now PharmaCoop..', 'info', NULL, 0, '2026-10-20 15:24:11'),
(31, 1, 'System activity', '\"Amoxicillin 250mg\" — Reorder threshold set to 80 units', 'info', NULL, 1, '2026-10-25 13:51:40'),
(32, 1, 'System activity', '\"Amoxicillin 250mg\" — Expiry date updated to 2026-11-24', 'info', NULL, 1, '2026-10-25 14:11:09'),
(33, 1, 'System activity', 'Raised order for 30 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-25 14:13:59'),
(34, 9, 'New purchase order draft', 'A new PO #6 for 30 × \"Amoxicillin 250mg\" is awaiting manager approval.', 'info', 6, 1, '2026-10-25 14:13:59'),
(35, 1, 'System activity', 'Raised order for 20 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-25 14:13:59'),
(36, 9, 'New purchase order draft', 'A new PO #7 for 20 × \"Insulin Vial 10ml\" is awaiting manager approval.', 'info', 7, 1, '2026-10-25 14:13:59'),
(37, 1, 'System activity', 'Approved PO #6 for \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:14:05'),
(38, 9, 'New purchase order', 'PO #6 for 30 × \"Amoxicillin 250mg\" is ready for acknowledgement.', 'info', 6, 1, '2026-10-25 14:14:05'),
(39, 1, 'System activity', 'Approved PO #7 for \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-25 14:14:07'),
(40, 9, 'New purchase order', 'PO #7 for 20 × \"Insulin Vial 10ml\" is ready for acknowledgement.', 'info', 7, 1, '2026-10-25 14:14:07'),
(41, 1, 'System activity', 'Supplier acknowledged PO #6 for \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:14:18'),
(42, 6, 'Supplier order update', 'PO #6 for \"Amoxicillin 250mg\" has been acknowledged.', 'info', 6, 1, '2026-10-25 14:14:18'),
(43, 1, 'System activity', 'Supplier acknowledged PO #7 for \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-25 14:14:19'),
(44, 6, 'Supplier order update', 'PO #7 for \"Insulin Vial 10ml\" has been acknowledged.', 'info', 7, 1, '2026-10-25 14:14:19'),
(45, 1, 'System activity', 'Supplier marked as shipped PO #6 for \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:14:38'),
(46, 6, 'Supplier order update', 'PO #6 for \"Amoxicillin 250mg\" has been marked as shipped.', 'success', 6, 1, '2026-10-25 14:14:38'),
(47, 1, 'System activity', 'Supplier marked as shipped PO #7 for \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-25 14:14:39'),
(48, 6, 'Supplier order update', 'PO #7 for \"Insulin Vial 10ml\" has been marked as shipped.', 'success', 7, 1, '2026-10-25 14:14:39'),
(49, 1, 'System activity', 'Received PO #7 — +20 units of \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-25 14:15:00'),
(50, 9, 'Delivery received', 'PO #7 for \"Insulin Vial 10ml\" has been received by the stockroom.', 'success', 7, 1, '2026-10-25 14:15:00'),
(51, 1, 'System activity', 'Received PO #6 — +30 units of \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:15:07'),
(52, 9, 'Delivery received', 'PO #6 for \"Amoxicillin 250mg\" has been received by the stockroom.', 'success', 6, 1, '2026-10-25 14:15:07'),
(53, 1, 'System activity', 'Raised order for 5 x \"Paracetamol 500mg\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-25 14:17:11'),
(54, 9, 'New purchase order draft', 'A new PO #8 for 5 × \"Paracetamol 500mg\" is awaiting manager approval.', 'info', 8, 1, '2026-10-25 14:17:11'),
(55, 1, 'System activity', 'Approved PO #8 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-25 14:17:17'),
(56, 9, 'New purchase order', 'PO #8 for 5 × \"Paracetamol 500mg\" is ready for acknowledgement.', 'info', 8, 1, '2026-10-25 14:17:17'),
(57, 1, 'System activity', 'Supplier rejected PO #8: No stock bro', 'info', NULL, 1, '2026-10-25 14:34:07'),
(58, 6, 'Purchase order rejected', 'PO #8 for \"Paracetamol 500mg\" was rejected. Reason: No stock bro', 'warning', 8, 1, '2026-10-25 14:34:07'),
(59, 1, 'System activity', 'Raised order for 10 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-25 14:39:08'),
(60, 9, 'New purchase order draft', 'A new PO #9 for 10 × \"Amoxicillin 250mg\" is awaiting manager approval.', 'info', 9, 1, '2026-10-25 14:39:08'),
(61, 1, 'System activity', 'Approved PO #9 for \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:39:10'),
(62, 9, 'New purchase order', 'PO #9 for 10 × \"Amoxicillin 250mg\" is ready for acknowledgement.', 'info', 9, 1, '2026-10-25 14:39:10'),
(63, 1, 'System activity', 'Supplier acknowledged PO #9 for \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:40:09'),
(64, 6, 'Supplier order update', 'PO #9 for \"Amoxicillin 250mg\" has been acknowledged.', 'info', 9, 1, '2026-10-25 14:40:09'),
(65, 1, 'System activity', 'Supplier marked as shipped PO #9 for \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:40:12'),
(66, 6, 'Supplier order update', 'PO #9 for \"Amoxicillin 250mg\" has been marked as shipped.', 'success', 9, 1, '2026-10-25 14:40:12'),
(67, 1, 'System activity', 'Received PO #9 — +10 units of \"Amoxicillin 250mg\"', 'info', NULL, 1, '2026-10-25 14:40:44'),
(68, 9, 'Delivery received', 'PO #9 for \"Amoxicillin 250mg\" has been received by the stockroom.', 'success', 9, 1, '2026-10-25 14:40:44'),
(69, 1, 'System activity', '\"Amoxicillin 250mg\" — Quantity set to 100 units', 'info', NULL, 1, '2026-10-25 22:50:18'),
(70, 1, 'System activity', 'Raised order for 100 x \"Paracetamol 500mg\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-28 01:02:54'),
(71, 9, 'New purchase order draft', 'A new PO #10 for 100 × \"Paracetamol 500mg\" is awaiting manager approval.', 'info', 10, 1, '2026-10-28 01:02:54'),
(72, 1, 'System activity', 'Raised order for 100 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-28 01:02:54'),
(73, 9, 'New purchase order draft', 'A new PO #11 for 100 × \"Insulin Vial 10ml\" is awaiting manager approval.', 'info', 11, 1, '2026-10-28 01:02:54'),
(74, 1, 'System activity', 'Approved PO #11 for \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-28 01:03:00'),
(75, 9, 'New purchase order', 'PO #11 for 100 × \"Insulin Vial 10ml\" is ready for acknowledgement.', 'info', 11, 1, '2026-10-28 01:03:00'),
(76, 1, 'System activity', 'Approved PO #10 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:03:01'),
(77, 9, 'New purchase order', 'PO #10 for 100 × \"Paracetamol 500mg\" is ready for acknowledgement.', 'info', 10, 1, '2026-10-28 01:03:01'),
(78, 1, 'System activity', 'Supplier updated catalogue details for item #6', 'info', NULL, 1, '2026-10-28 01:03:25'),
(79, 1, 'System activity', 'Supplier acknowledged PO #11 for \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-28 01:03:30'),
(80, 6, 'Supplier order update', 'PO #11 for \"Insulin Vial 10ml\" has been acknowledged.', 'info', 11, 1, '2026-10-28 01:03:30'),
(81, 1, 'System activity', 'Supplier acknowledged PO #10 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:03:33'),
(82, 6, 'Supplier order update', 'PO #10 for \"Paracetamol 500mg\" has been acknowledged.', 'info', 10, 1, '2026-10-28 01:03:33'),
(83, 1, 'System activity', 'Supplier marked as shipped PO #10 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:04:29'),
(84, 6, 'Supplier order update', 'PO #10 for \"Paracetamol 500mg\" has been marked as shipped.', 'success', 10, 1, '2026-10-28 01:04:29'),
(85, 1, 'System activity', 'Supplier marked as shipped PO #11 for \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-28 01:04:32'),
(86, 6, 'Supplier order update', 'PO #11 for \"Insulin Vial 10ml\" has been marked as shipped.', 'success', 11, 1, '2026-10-28 01:04:32'),
(87, 1, 'System activity', 'Received PO #10 — +100 units of \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:04:50'),
(88, 9, 'Delivery received', 'PO #10 for \"Paracetamol 500mg\" has been received by the stockroom.', 'success', 10, 1, '2026-10-28 01:04:50'),
(89, 1, 'System activity', 'Received PO #11 — +100 units of \"Insulin Vial 10ml\"', 'info', NULL, 1, '2026-10-28 01:04:52'),
(90, 9, 'Delivery received', 'PO #11 for \"Insulin Vial 10ml\" has been received by the stockroom.', 'success', 11, 1, '2026-10-28 01:04:52'),
(91, 1, 'System activity', 'Supplier added catalogue item #12', 'info', NULL, 1, '2026-10-28 01:10:13'),
(92, 1, 'System activity', 'Supplier updated catalogue details for item #12', 'info', NULL, 1, '2026-10-28 01:10:36'),
(93, 1, 'System activity', 'Raised order for 20 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-28 01:24:16'),
(94, 9, 'New purchase order draft', 'A new PO #12 for 20 × \"Bioflu\" is awaiting manager approval.', 'info', 12, 1, '2026-10-28 01:24:16'),
(95, 1, 'System activity', 'Raised order for 30 x \"Paracetamol 500mg\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-28 01:24:16'),
(96, 9, 'New purchase order draft', 'A new PO #13 for 30 × \"Paracetamol 500mg\" is awaiting manager approval.', 'info', 13, 1, '2026-10-28 01:24:16'),
(97, 1, 'System activity', 'Approved PO #12 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 01:24:20'),
(98, 9, 'New purchase order', 'PO #12 for 20 × \"Bioflu\" is ready for acknowledgement.', 'info', 12, 1, '2026-10-28 01:24:20'),
(99, 1, 'System activity', 'Approved PO #13 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:24:22'),
(100, 9, 'New purchase order', 'PO #13 for 30 × \"Paracetamol 500mg\" is ready for acknowledgement.', 'info', 13, 1, '2026-10-28 01:24:22'),
(101, 1, 'System activity', 'Supplier acknowledged PO #13 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:24:43'),
(102, 6, 'Supplier order update', 'PO #13 for \"Paracetamol 500mg\" has been acknowledged.', 'info', 13, 1, '2026-10-28 01:24:43'),
(103, 1, 'System activity', 'Supplier acknowledged PO #12 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 01:24:46'),
(104, 6, 'Supplier order update', 'PO #12 for \"Bioflu\" has been acknowledged.', 'info', 12, 1, '2026-10-28 01:24:46'),
(105, 1, 'System activity', 'Supplier marked as shipped PO #13 for \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:25:00'),
(106, 6, 'Supplier order update', 'PO #13 for \"Paracetamol 500mg\" has been marked as shipped.', 'success', 13, 1, '2026-10-28 01:25:00'),
(107, 1, 'System activity', 'Supplier marked as shipped PO #12 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 01:25:03'),
(108, 6, 'Supplier order update', 'PO #12 for \"Bioflu\" has been marked as shipped.', 'success', 12, 1, '2026-10-28 01:25:03'),
(109, 1, 'System activity', 'Received PO #12 — +20 units of \"Bioflu\"', 'info', NULL, 1, '2026-10-28 01:25:14'),
(110, 9, 'Delivery received', 'PO #12 for \"Bioflu\" has been received by the stockroom.', 'success', 12, 1, '2026-10-28 01:25:14'),
(111, 1, 'System activity', 'Received PO #13 — +30 units of \"Paracetamol 500mg\"', 'info', NULL, 1, '2026-10-28 01:25:16'),
(112, 9, 'Delivery received', 'PO #13 for \"Paracetamol 500mg\" has been received by the stockroom.', 'success', 13, 1, '2026-10-28 01:25:16'),
(113, 1, 'System activity', 'Updated manager contact details', 'info', NULL, 1, '2026-10-28 01:53:38'),
(114, 1, 'System activity', 'Supplier updated catalogue details for item #12', 'info', NULL, 1, '2026-10-28 01:56:38'),
(115, 1, 'System activity', 'Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-28 01:57:12'),
(116, 9, 'New purchase order draft', 'A new PO #14 for 100 × \"Bioflu\" is awaiting manager approval.', 'info', 14, 1, '2026-10-28 01:57:12'),
(117, 1, 'System activity', 'Approved PO #14 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 01:57:15'),
(118, 9, 'New purchase order', 'PO #14 for 100 × \"Bioflu\" is ready for acknowledgement.', 'info', 14, 1, '2026-10-28 01:57:15'),
(119, 1, 'System activity', 'Supplier acknowledged PO #14 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 01:57:33'),
(120, 6, 'Supplier order update', 'PO #14 for \"Bioflu\" has been acknowledged.', 'info', 14, 1, '2026-10-28 01:57:33'),
(121, 1, 'System activity', 'Supplier marked as shipped PO #14 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 01:57:37'),
(122, 6, 'Supplier order update', 'PO #14 for \"Bioflu\" has been marked as shipped.', 'success', 14, 1, '2026-10-28 01:57:37'),
(123, 1, 'System activity', 'Bioflu — Batch BATCH-1 details updated', 'info', NULL, 1, '2026-10-28 01:59:40'),
(124, 1, 'System activity', 'Received PO #14 — +100 units of Bioflu (batch BATCH-2)', 'info', NULL, 1, '2026-10-28 02:03:13'),
(125, 9, 'Delivery received', 'PO #14 for \"Bioflu\" has been received by the stockroom.', 'success', 14, 1, '2026-10-28 02:03:13'),
(126, 6, 'Batch Expired · #6', 'Insulin Vial — Batch OPENING-6 expires 69 day(s) ago (2026-09-20). 145 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 03:51:26'),
(127, 6, 'Batch Expired · #7', 'Neozep 50mg — Batch OPENING-7 expires 36 day(s) ago (2026-09-22). 20 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 03:51:26'),
(128, 6, 'Batch Expiry Warning · #16', 'Bioflu — Batch BATCH-2 expires in 14 day(s) (2026-11-11). 100 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 03:51:26'),
(129, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:26'),
(130, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:26'),
(131, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:51'),
(132, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:51'),
(133, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:52'),
(134, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:52'),
(135, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:55'),
(136, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:55'),
(137, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:57'),
(138, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:57'),
(139, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:57'),
(140, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:57'),
(141, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:58'),
(142, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:58'),
(143, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:59'),
(144, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:59'),
(145, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:51:59'),
(146, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:51:59'),
(147, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:52:01'),
(148, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:52:01'),
(149, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:52:02'),
(150, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:52:02'),
(151, 6, 'Low Stock Warning: Surgical Masks (box)', 'Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.', 'warning', NULL, 1, '2026-10-28 03:55:55'),
(152, 6, 'Low Stock Warning: Neozep 50mg', 'Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 03:55:55'),
(153, 1, 'System activity', 'Amoxicillin 250mg — Batch BATCH - 1 details updated', 'info', NULL, 1, '2026-10-28 03:57:01'),
(154, 6, 'Batch Expiry Warning · #2', 'Amoxicillin 250mg — Batch BATCH - 1 expires in 14 day(s) (2026-11-11). 100 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 03:57:03'),
(155, 1, 'System activity', 'Amoxicillin 250mg — Batch BATCH - 1 details updated', 'info', NULL, 1, '2026-10-28 03:57:34'),
(156, 6, 'Batch Expired · #2', 'Coamoxiclav — Batch: BATCH - 1 expired 32 day(s) ago (2026-11-09). 98 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 03:57:37'),
(157, 1, 'System activity', 'Bioflu — Batch BATCH-2 removed from active inventory; history retained', 'info', NULL, 1, '2026-10-28 06:22:01'),
(158, 1, 'System activity', 'Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-28 06:28:29'),
(159, 9, 'New purchase order draft', 'A new PO #15 for 100 × \"Bioflu\" is awaiting manager approval.', 'info', 15, 1, '2026-10-28 06:28:29'),
(160, 1, 'System activity', 'Approved PO #15 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 06:28:32'),
(161, 9, 'New purchase order', 'PO #15 for 100 × \"Bioflu\" is ready for acknowledgement.', 'info', 15, 1, '2026-10-28 06:28:32'),
(162, 1, 'System activity', 'Supplier acknowledged PO #15 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 06:28:54'),
(163, 6, 'Supplier order update', 'PO #15 for \"Bioflu\" has been acknowledged.', 'info', 15, 1, '2026-10-28 06:28:54'),
(164, 1, 'System activity', 'Supplier marked as shipped PO #15 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 06:29:05'),
(165, 6, 'Supplier order update', 'PO #15 for \"Bioflu\" has been marked as shipped.', 'success', 15, 1, '2026-10-28 06:29:06'),
(166, 1, 'System activity', 'Received PO #15 — +100 units of Bioflu (batch BATCH - 3)', 'info', NULL, 1, '2026-10-28 06:29:35'),
(167, 9, 'Delivery received', 'PO #15 for \"Bioflu\" has been received by the stockroom.', 'success', 15, 1, '2026-10-28 06:29:35'),
(168, 6, 'Batch Expired · #17', 'Bioflu — Batch: BATCH - 3 expired 37 day(s) ago (2026-11-04). 100 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 06:30:01'),
(169, 1, 'System activity', 'Bioflu — Batch BATCH-1 details updated', 'info', NULL, 1, '2026-10-28 06:30:26'),
(170, 6, 'Batch Expired · #9', 'Bioflu — Batch: BATCH-1 expired 42 day(s) ago (2026-10-30). 20 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 06:30:31'),
(171, 1, 'System activity', 'Biogesic — Batch BATCH - 1 details updated', 'info', NULL, 1, '2026-10-28 06:39:56'),
(172, 6, 'Batch Expired · #8', 'Biogesic — Batch: BATCH - 1 expired 37 day(s) ago (2026-11-04). 100 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 06:39:57'),
(173, 1, 'System activity', 'Supplier updated catalogue details for item #1', 'info', NULL, 1, '2026-10-28 06:57:51'),
(174, 1, 'System activity', 'Deleted item \"Vitamin C 500mg\" (SKU-2294)', 'info', NULL, 1, '2026-10-28 08:14:06'),
(175, 1, 'System activity', 'Deleted item \"Surgical Masks (box)\" (SKU-2295)', 'info', NULL, 1, '2026-10-28 08:14:08'),
(176, 1, 'System activity', 'Deleted item \"Paracetamol 500mg\" (SKU-2291)', 'info', NULL, 1, '2026-10-28 08:14:09'),
(177, 1, 'System activity', 'Deleted item \"Neozep 50mg\" (SKU-3392)', 'info', NULL, 1, '2026-10-28 08:14:11'),
(178, 1, 'System activity', '\"Cough Syrup 120ml\" — Quantity set to 31 units', 'info', NULL, 1, '2026-10-28 08:19:13'),
(179, 1, 'System activity', '\"Cough Syrup 120ml\" — Quantity set to 30 units', 'info', NULL, 1, '2026-10-28 08:19:23'),
(180, 6, 'Low Stock Warning: Cough Syrup 120ml', 'Cough Syrup 120ml has 30 units remaining. Low-stock threshold: 30 units.', 'warning', NULL, 1, '2026-10-28 08:19:24'),
(181, 1, 'System activity', 'Raised order for 10 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-10-28 12:57:35'),
(182, 9, 'New purchase order draft', 'A new PO #16 for 10 × \"Bioflu\" is awaiting manager approval.', 'info', 16, 1, '2026-10-28 12:57:35'),
(183, 1, 'System activity', 'Approved PO #16 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 12:57:43'),
(184, 9, 'New purchase order', 'PO #16 for 10 × \"Bioflu\" is ready for acknowledgement.', 'info', 16, 1, '2026-10-28 12:57:43'),
(185, 1, 'System activity', 'Supplier acknowledged PO #16 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 12:58:19'),
(186, 6, 'Supplier order update', 'PO #16 for \"Bioflu\" has been acknowledged.', 'info', 16, 1, '2026-10-28 12:58:19'),
(187, 1, 'System activity', 'Supplier marked as shipped PO #16 for \"Bioflu\"', 'info', NULL, 1, '2026-10-28 13:11:53'),
(188, 6, 'Supplier order update', 'PO #16 for \"Bioflu\" has been marked as shipped.', 'success', 16, 1, '2026-10-28 13:11:53'),
(189, 1, 'System activity', 'Received PO #16 — +10 units of Bioflu (batch BATCH - 4)', 'info', NULL, 1, '2026-10-28 13:12:13'),
(190, 9, 'Delivery received', 'PO #16 for \"Bioflu\" has been received by the stockroom.', 'success', 16, 1, '2026-10-28 13:12:13'),
(191, 6, 'Batch Expired · #18', 'Bioflu — Batch BATCH - 4 expires 33 day(s) ago (2026-10-28). 10 unit(s) remain.', 'warning', NULL, 1, '2026-10-28 13:12:14'),
(192, 1, 'System activity', 'Supplier updated catalogue details for item #2', 'info', NULL, 1, '2026-11-28 14:14:03'),
(193, 1, 'System activity', '\"Amoxicillin 250mg\" — Quantity set to 100 units', 'info', NULL, 1, '2026-11-28 14:28:28'),
(194, 1, 'System activity', '\"Amoxicillin 250mg\" — Reorder threshold set to 80 units', 'info', NULL, 1, '2026-11-28 14:28:31'),
(195, 1, 'System activity', 'Supplier updated catalogue details for item #2', 'info', NULL, 1, '2026-11-28 14:28:55'),
(196, 1, 'System activity', 'Updated catalogue details for item #2', 'info', NULL, 1, '2026-11-28 14:52:07'),
(197, 1, 'System activity', 'Supplier updated catalogue details for item #2', 'info', NULL, 1, '2026-11-28 14:52:19'),
(198, 1, 'System activity', 'Updated supplier contact details', 'info', NULL, 1, '2026-11-28 14:52:25'),
(199, 1, 'System activity', 'Updated manager contact details', 'info', NULL, 1, '2026-11-28 14:52:33'),
(200, 1, 'System activity', 'Updated manager contact details', 'info', NULL, 1, '2026-11-28 15:36:17'),
(201, 1, 'System activity', 'Supplier updated catalogue details for item #2', 'info', NULL, 1, '2026-11-28 15:41:32'),
(202, 1, 'System activity', 'Supplier updated catalogue details for item #6', 'info', NULL, 1, '2026-11-28 15:41:38'),
(203, 1, 'System activity', 'Supplier updated catalogue details for item #6', 'info', NULL, 1, '2026-11-28 15:41:45'),
(204, 1, 'System activity', 'Deleted item \"Cough Syrup 120ml\" (SKU-2293)', 'info', NULL, 1, '2026-11-28 15:42:08'),
(205, 1, 'System activity', 'Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-11-28 15:44:34'),
(206, 9, 'New purchase order draft', 'A new PO #17 for 10 × \"Insulin Vial\" is awaiting manager approval.', 'info', 17, 1, '2026-11-28 15:44:34'),
(207, 1, 'System activity', 'Approved PO #17 for \"Insulin Vial\"', 'info', NULL, 1, '2026-11-28 15:44:38'),
(208, 9, 'New purchase order', 'PO #17 for 10 × \"Insulin Vial\" is ready for acknowledgement.', 'info', 17, 1, '2026-11-28 15:44:38'),
(209, 1, 'System activity', 'Supplier acknowledged PO #17 for \"Insulin Vial\"', 'info', NULL, 1, '2026-11-28 15:44:52'),
(210, 6, 'Supplier order update', 'PO #17 for \"Insulin Vial\" has been acknowledged.', 'info', 17, 1, '2026-11-28 15:44:52'),
(211, 1, 'System activity', 'Supplier marked as shipped PO #17 for \"Insulin Vial\"', 'info', NULL, 1, '2026-11-28 15:44:55'),
(212, 6, 'Supplier order update', 'PO #17 for \"Insulin Vial\" has been marked as shipped.', 'success', 17, 1, '2026-11-28 15:44:55'),
(213, 1, 'System activity', 'Received PO #17 — +10 units of Insulin Vial (batch BATCH 2)', 'info', NULL, 1, '2026-11-28 15:45:26'),
(214, 9, 'Delivery received', 'PO #17 for \"Insulin Vial\" has been received by the stockroom.', 'success', 17, 1, '2026-11-28 15:45:26'),
(215, 1, 'System activity', 'Insulin Vial — Batch OPENING-6 removed from active inventory; history retained', 'info', NULL, 1, '2026-11-28 15:46:10'),
(216, 6, 'Low Stock Warning: Insulin Vial', 'Insulin Vial has 10 units remaining. Low-stock threshold: 20 units.', 'warning', NULL, 1, '2026-11-28 15:46:11'),
(217, 1, 'System activity', 'Supplier added catalogue item #13', 'info', NULL, 1, '2026-11-30 07:20:53'),
(218, 1, 'System activity', 'Supplier updated catalogue details for item #13', 'info', NULL, 1, '2026-11-30 07:23:22'),
(219, 1, 'System activity', 'Supplier updated catalogue details for item #13', 'info', NULL, 1, '2026-11-30 07:23:30'),
(220, 1, 'System activity', 'Raised order for 1 x \"Multivitamins + Zinc\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-11-30 07:26:04'),
(221, 9, 'New purchase order draft', 'A new PO #18 for 1 × \"Multivitamins + Zinc\" is awaiting manager approval.', 'info', 18, 1, '2026-11-30 07:26:04'),
(222, 1, 'System activity', 'Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-11-30 07:26:04'),
(223, 9, 'New purchase order draft', 'A new PO #19 for 1 × \"Bioflu\" is awaiting manager approval.', 'info', 19, 1, '2026-11-30 07:26:04'),
(224, 1, 'System activity', 'Approved PO #18 for \"Multivitamins + Zinc\"', 'info', NULL, 1, '2026-11-30 07:26:09'),
(225, 9, 'New purchase order', 'PO #18 for 1 × \"Multivitamins + Zinc\" is ready for acknowledgement.', 'info', 18, 1, '2026-11-30 07:26:09'),
(226, 1, 'System activity', 'Approved PO #19 for \"Bioflu\"', 'info', NULL, 1, '2026-11-30 07:26:11'),
(227, 9, 'New purchase order', 'PO #19 for 1 × \"Bioflu\" is ready for acknowledgement.', 'info', 19, 1, '2026-11-30 07:26:11'),
(228, 1, 'System activity', 'Received PO #18 — +1 units of Multivitamins + Zinc (batch BATCH - 2)', 'info', NULL, 1, '2026-11-30 07:28:40'),
(229, 9, 'Delivery received', 'PO #18 for \"Multivitamins + Zinc\" has been received by the stockroom.', 'success', 18, 1, '2026-11-30 07:28:40'),
(230, 1, 'System activity', 'Received PO #19 — +1 units of Bioflu (batch BATCH - 3)', 'info', NULL, 1, '2026-11-30 07:28:49'),
(231, 9, 'Delivery received', 'PO #19 for \"Bioflu\" has been received by the stockroom.', 'success', 19, 1, '2026-11-30 07:28:50'),
(232, 6, 'Low Stock Warning: Enervon w/ Zinc', 'Enervon w/ Zinc has 1 units remaining. Low-stock threshold: 20 units.', 'warning', NULL, 1, '2026-11-30 07:28:54'),
(233, 1, 'System activity', 'Multivitamins + Zinc — Batch BATCH - 2 details updated', 'info', NULL, 1, '2026-11-30 07:30:38'),
(234, 6, 'Batch Expired · #20', 'Enervon w/ Zinc — Batch: BATCH - 2 expired 10 day(s) ago (2026-12-01). 1 unit(s) remain.', 'warning', NULL, 1, '2026-11-30 07:30:39'),
(235, 1, 'System activity', 'Supplier added catalogue item #14', 'info', NULL, 1, '2026-11-30 08:09:47'),
(236, 1, 'System activity', 'Supplier updated catalogue details for item #12', 'info', NULL, 1, '2026-11-30 08:10:18'),
(237, 1, 'System activity', 'Bioflu — Batch BATCH - 4 removed from active inventory; history retained', 'info', NULL, 1, '2026-11-30 08:11:47'),
(238, 1, 'System activity', 'Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-11-30 08:55:51'),
(239, 9, 'New purchase order draft', 'A new PO #20 for 1 × \"Bioflu\" is awaiting manager approval.', 'info', 20, 1, '2026-11-30 08:55:51'),
(240, 1, 'System activity', 'Raised order for 1 x \"Solmux\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-11-30 08:55:51'),
(241, 9, 'New purchase order draft', 'A new PO #21 for 1 × \"Solmux\" is awaiting manager approval.', 'info', 21, 1, '2026-11-30 08:55:51'),
(242, 1, 'System activity', 'Approved PO #20 for \"Bioflu\"', 'info', NULL, 1, '2026-11-30 08:56:09'),
(243, 9, 'New purchase order', 'PO #20 for 1 × \"Bioflu\" is ready for acknowledgement.', 'info', 20, 1, '2026-11-30 08:56:09'),
(244, 1, 'System activity', 'Approved PO #21 for \"Carbocisteine\"', 'info', NULL, 1, '2026-11-30 08:56:10'),
(245, 9, 'New purchase order', 'PO #21 for 1 × \"Carbocisteine\" is ready for acknowledgement.', 'info', 21, 1, '2026-11-30 08:56:10'),
(246, 1, 'System activity', 'Supplier acknowledged PO #20 for \"Bioflu\"', 'info', NULL, 1, '2026-11-30 08:56:23'),
(247, 6, 'Supplier order update', 'PO #20 for \"Bioflu\" has been acknowledged.', 'info', 20, 1, '2026-11-30 08:56:23'),
(248, 1, 'System activity', 'Supplier acknowledged PO #21 for \"Carbocisteine\"', 'info', NULL, 1, '2026-11-30 08:56:26'),
(249, 6, 'Supplier order update', 'PO #21 for \"Carbocisteine\" has been acknowledged.', 'info', 21, 1, '2026-11-30 08:56:26'),
(250, 1, 'System activity', 'Supplier marked as shipped PO #20 for \"Bioflu\"', 'info', NULL, 1, '2026-11-30 08:56:39'),
(251, 6, 'Supplier order update', 'PO #20 for \"Bioflu\" has been marked as shipped.', 'success', 20, 1, '2026-11-30 08:56:39'),
(252, 1, 'System activity', 'Supplier marked as shipped PO #21 for \"Carbocisteine\"', 'info', NULL, 1, '2026-11-30 08:56:42'),
(253, 6, 'Supplier order update', 'PO #21 for \"Carbocisteine\" has been marked as shipped.', 'success', 21, 1, '2026-11-30 08:56:42'),
(254, 1, 'System activity', 'Received PO #20 — +1 units of Bioflu (batch Batch - 5)', 'info', NULL, 1, '2026-11-30 08:56:54'),
(255, 9, 'Delivery received', 'PO #20 for \"Bioflu\" has been received by the stockroom.', 'success', 20, 1, '2026-11-30 08:56:54'),
(256, 1, 'System activity', 'Received PO #21 — +1 units of Carbocisteine (batch Batch - 1)', 'info', NULL, 1, '2026-11-30 08:57:01'),
(257, 9, 'Delivery received', 'PO #21 for \"Carbocisteine\" has been received by the stockroom.', 'success', 21, 1, '2026-11-30 08:57:01'),
(258, 6, 'Batch Expired · #22', 'Bioflu — Batch: Batch - 5 expired 42 day(s) ago (2026-10-30). 1 unit(s) remain.', 'warning', NULL, 1, '2026-11-30 08:57:02'),
(259, 6, 'Batch Expiry Warning · #23', 'Solmux — Batch: Batch - 1 expires in 56 day(s) (2027-02-05). 1 unit(s) remain.', 'warning', NULL, 1, '2026-11-30 08:57:02'),
(260, 6, 'Low Stock Warning: Solmux', 'Solmux has 1 units remaining. Low-stock threshold: 20 units.', 'warning', NULL, 1, '2026-11-30 08:57:02'),
(261, 1, 'System activity', 'Updated manager contact details', 'info', NULL, 1, '2026-11-30 08:59:58'),
(262, 1, 'System activity', 'Raised order for 20 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-01 13:18:09'),
(263, 9, 'New purchase order draft', 'A new PO #22 for 20 × \"Enervon w/ Zinc\" is awaiting manager approval.', 'info', 22, 1, '2026-12-01 13:18:09'),
(264, 1, 'System activity', 'Raised order for 30 x \"Solmux\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-01 13:18:09'),
(265, 9, 'New purchase order draft', 'A new PO #23 for 30 × \"Solmux\" is awaiting manager approval.', 'info', 23, 1, '2026-12-01 13:18:09'),
(266, 1, 'System activity', 'Approved PO #22 for \"Multivitamins + Zinc\"', 'info', NULL, 1, '2026-12-01 13:18:15'),
(267, 9, 'New purchase order', 'PO #22 for 20 × \"Multivitamins + Zinc\" is ready for acknowledgement.', 'info', 22, 1, '2026-12-01 13:18:15'),
(268, 1, 'System activity', 'Approved PO #23 for \"Carbocisteine\"', 'info', NULL, 1, '2026-12-01 13:18:17'),
(269, 9, 'New purchase order', 'PO #23 for 30 × \"Carbocisteine\" is ready for acknowledgement.', 'info', 23, 1, '2026-12-01 13:18:17'),
(270, 1, 'System activity', 'Raised order for 1 x \"Coamoxiclav\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-02 11:34:48'),
(271, 9, 'New purchase order draft', 'A new PO #24 for 1 × \"Coamoxiclav\" is awaiting manager approval.', 'info', 24, 1, '2026-12-02 11:34:48'),
(272, 1, 'System activity', 'Raised order for 1 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-02 11:34:48'),
(273, 9, 'New purchase order draft', 'A new PO #25 for 1 × \"Enervon w/ Zinc\" is awaiting manager approval.', 'info', 25, 1, '2026-12-02 11:34:48'),
(274, 1, 'System activity', 'Approved PO #24 for \"Coamoxiclav\"', 'info', NULL, 1, '2026-12-02 11:34:52'),
(275, 9, 'New purchase order', 'PO #24 for 1 × \"Coamoxiclav\" is ready for acknowledgement.', 'info', 24, 1, '2026-12-02 11:34:52'),
(276, 1, 'System activity', 'Approved PO #25 for \"Enervon w/ Zinc\"', 'info', NULL, 1, '2026-12-02 11:34:53'),
(277, 9, 'New purchase order', 'PO #25 for 1 × \"Enervon w/ Zinc\" is ready for acknowledgement.', 'info', 25, 1, '2026-12-02 11:34:53'),
(278, 1, 'System activity', 'Supplier rejected PO #23: Supplier unavailable or unable to fulfil', 'info', NULL, 1, '2026-12-02 11:35:16'),
(279, 6, 'Purchase order rejected', 'PO #23 for \"Carbocisteine\" was rejected. Reason: Supplier unavailable or unable to fulfil', 'warning', 23, 1, '2026-12-02 11:35:16'),
(280, 1, 'System activity', 'Supplier rejected PO #22: Supplier unavailable or unable to fulfil', 'info', NULL, 1, '2026-12-02 11:35:19'),
(281, 6, 'Purchase order rejected', 'PO #22 for \"Multivitamins + Zinc\" was rejected. Reason: Supplier unavailable or unable to fulfil', 'warning', 22, 1, '2026-12-02 11:35:19'),
(282, 1, 'System activity', 'Supplier acknowledged PO #25 for \"Multivitamins + Zinc\"', 'info', NULL, 1, '2026-12-02 11:35:24'),
(283, 6, 'Supplier order update', 'PO #25 for \"Multivitamins + Zinc\" has been acknowledged.', 'info', 25, 1, '2026-12-02 11:35:24'),
(284, 1, 'System activity', 'Supplier acknowledged PO #24 for \"Amoxicillin\"', 'info', NULL, 1, '2026-12-02 11:35:28'),
(285, 6, 'Supplier order update', 'PO #24 for \"Amoxicillin\" has been acknowledged.', 'info', 24, 1, '2026-12-02 11:35:28'),
(286, 1, 'System activity', 'Supplier marked as shipped PO #25 for \"Multivitamins + Zinc\"', 'info', NULL, 1, '2026-12-02 11:35:56'),
(287, 6, 'Supplier order update', 'PO #25 for \"Multivitamins + Zinc\" has been marked as shipped.', 'success', 25, 1, '2026-12-02 11:35:56'),
(288, 1, 'System activity', 'Supplier marked as shipped PO #24 for \"Amoxicillin\"', 'info', NULL, 1, '2026-12-02 11:35:59'),
(289, 6, 'Supplier order update', 'PO #24 for \"Amoxicillin\" has been marked as shipped.', 'success', 24, 1, '2026-12-02 11:35:59'),
(290, 1, 'System activity', 'Received PO #24 — +1 units of Coamoxiclav (batch BATCH - 3)', 'info', NULL, 1, '2026-12-02 11:36:07'),
(291, 9, 'Delivery received', 'PO #24 for \"Coamoxiclav\" has been received by the stockroom.', 'success', 24, 1, '2026-12-02 11:36:07'),
(292, 1, 'System activity', 'Received PO #25 — +1 units of Enervon w/ Zinc (batch BATCH - 3)', 'info', NULL, 1, '2026-12-02 11:36:13'),
(293, 9, 'Delivery received', 'PO #25 for \"Enervon w/ Zinc\" has been received by the stockroom.', 'success', 25, 1, '2026-12-02 11:36:13'),
(294, 6, 'Batch Expired · #24', 'Coamoxiclav — Batch: BATCH - 3 expired 32 day(s) ago (2026-11-09). 1 unit(s) remain.', 'warning', NULL, 1, '2026-12-02 11:36:38'),
(295, 6, 'Batch Expired · #25', 'Enervon w/ Zinc — Batch: BATCH - 3 expired 10 day(s) ago (2026-12-01). 1 unit(s) remain.', 'warning', NULL, 1, '2026-12-02 11:36:38'),
(296, 1, 'System activity', 'Raised order for 10 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-03 03:39:37'),
(297, 9, 'New purchase order draft', 'A new PO #26 for 10 × \"Enervon w/ Zinc\" is awaiting manager approval.', 'info', 26, 1, '2026-12-03 03:39:37'),
(298, 1, 'System activity', 'Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-03 03:39:37'),
(299, 9, 'New purchase order draft', 'A new PO #27 for 10 × \"Insulin Vial\" is awaiting manager approval.', 'info', 27, 1, '2026-12-03 03:39:37'),
(300, 1, 'System activity', 'Approved PO #27 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-03 03:39:54'),
(301, 9, 'New purchase order', 'PO #27 for 10 × \"Insulin Vial\" is ready for acknowledgement.', 'info', 27, 1, '2026-12-03 03:39:54'),
(302, 1, 'System activity', 'Approved PO #26 for \"Enervon w/ Zinc\"', 'info', NULL, 1, '2026-12-03 03:39:56'),
(303, 9, 'New purchase order', 'PO #26 for 10 × \"Enervon w/ Zinc\" is ready for acknowledgement.', 'info', 26, 1, '2026-12-03 03:39:56'),
(304, 1, 'System activity', 'Supplier rejected PO #26: No.', 'info', NULL, 1, '2026-12-03 03:41:32'),
(305, 6, 'Purchase order rejected', 'PO #26 for \"Multivitamins + Zinc\" was rejected. Reason: No.', 'warning', 26, 1, '2026-12-03 03:41:32'),
(306, 1, 'System activity', 'Supplier acknowledged PO #27 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-03 03:41:40'),
(307, 6, 'Supplier order update', 'PO #27 for \"Insulin Vial\" has been acknowledged.', 'info', 27, 1, '2026-12-03 03:41:40'),
(308, 1, 'System activity', 'Supplier marked as shipped PO #27 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-03 03:42:12'),
(309, 6, 'Supplier order update', 'PO #27 for \"Insulin Vial\" has been marked as shipped.', 'success', 27, 1, '2026-12-03 03:42:12'),
(310, 1, 'System activity', 'Received PO #27 — +10 units of Insulin Vial (batch BATCH - 4)', 'info', NULL, 1, '2026-12-03 03:42:28'),
(311, 9, 'Delivery received', 'PO #27 for \"Insulin Vial\" has been received by the stockroom.', 'success', 27, 1, '2026-12-03 03:42:28'),
(312, 1, 'System activity', 'Updated supplier contact details', 'info', NULL, 1, '2026-12-06 12:53:55'),
(313, 1, 'System activity', 'Raised order for 10 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-06 13:09:02'),
(314, 9, 'New purchase order draft', 'A new PO #28 for 10 × \"Bioflu\" is awaiting manager approval.', 'info', 28, 1, '2026-12-06 13:09:02'),
(315, 1, 'System activity', 'Raised order for 10 x \"Solmux\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-06 13:09:02'),
(316, 9, 'New purchase order draft', 'A new PO #29 for 10 × \"Solmux\" is awaiting manager approval.', 'info', 29, 1, '2026-12-06 13:09:02'),
(317, 1, 'System activity', 'Approved PO #28 for \"Bioflu\"', 'info', NULL, 1, '2026-12-06 13:09:06'),
(318, 9, 'New purchase order', 'PO #28 for 10 × \"Bioflu\" is ready for acknowledgement.', 'info', 28, 1, '2026-12-06 13:09:06'),
(319, 1, 'System activity', 'Approved PO #29 for \"Solmux\"', 'info', NULL, 1, '2026-12-06 13:09:07'),
(320, 9, 'New purchase order', 'PO #29 for 10 × \"Solmux\" is ready for acknowledgement.', 'info', 29, 1, '2026-12-06 13:09:07'),
(321, 1, 'System activity', 'Supplier acknowledged PO #28 for \"Bioflu\"', 'info', NULL, 1, '2026-12-06 13:09:24'),
(322, 6, 'Supplier order update', 'PO #28 for \"Bioflu\" has been acknowledged.', 'info', 28, 1, '2026-12-06 13:09:24'),
(323, 1, 'System activity', 'Supplier acknowledged PO #29 for \"Carbocisteine\"', 'info', NULL, 1, '2026-12-06 13:09:26'),
(324, 6, 'Supplier order update', 'PO #29 for \"Carbocisteine\" has been acknowledged.', 'info', 29, 1, '2026-12-06 13:09:26'),
(325, 1, 'System activity', 'Supplier marked as shipped PO #28 for \"Bioflu\"', 'info', NULL, 1, '2026-12-06 13:09:34'),
(326, 6, 'Supplier order update', 'PO #28 for \"Bioflu\" has been marked as shipped.', 'success', 28, 1, '2026-12-06 13:09:34'),
(327, 1, 'System activity', 'Supplier marked as shipped PO #29 for \"Carbocisteine\"', 'info', NULL, 1, '2026-12-06 13:09:36'),
(328, 6, 'Supplier order update', 'PO #29 for \"Carbocisteine\" has been marked as shipped.', 'success', 29, 1, '2026-12-06 13:09:36'),
(329, 1, 'System activity', 'Received PO #28 — +10 units of Bioflu (batch BATCH - 6)', 'info', NULL, 1, '2026-12-06 13:09:52'),
(330, 9, 'Delivery received', 'PO #28 for \"Bioflu\" has been received by the stockroom.', 'success', 28, 1, '2026-12-06 13:09:52'),
(331, 1, 'System activity', 'Received PO #29 — +10 units of Solmux (batch BATCH - 5)', 'info', NULL, 1, '2026-12-06 13:09:59'),
(332, 9, 'Delivery received', 'PO #29 for \"Solmux\" has been received by the stockroom.', 'success', 29, 1, '2026-12-06 13:09:59'),
(333, 6, 'Batch Expired · #27', 'Bioflu — Batch: BATCH - 6 expired 42 day(s) ago (2026-10-30). 10 unit(s) remain.', 'warning', NULL, 1, '2026-12-06 13:10:00'),
(334, 6, 'Batch Expiry Warning · #28', 'Solmux — Batch: BATCH - 5 expires in 56 day(s) (2027-02-05). 10 unit(s) remain.', 'warning', NULL, 1, '2026-12-06 13:10:00'),
(335, 1, 'System activity', 'Raised order for 20 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-10 08:22:08'),
(336, 9, 'New purchase order draft', 'A new PO #30 for 20 × \"Enervon w/ Zinc\" is awaiting manager approval.', 'info', 30, 1, '2026-12-10 08:22:08'),
(337, 1, 'System activity', 'Approved PO #30 for \"Enervon w/ Zinc\"', 'info', NULL, 1, '2026-12-10 08:22:12'),
(338, 9, 'New purchase order', 'PO #30 for 20 × \"Enervon w/ Zinc\" is ready for acknowledgement.', 'info', 30, 1, '2026-12-10 08:22:12'),
(339, 1, 'System activity', 'Supplier acknowledged PO #30 for \"Multivitamins + Zinc\"', 'info', NULL, 1, '2026-12-10 08:22:26'),
(340, 6, 'Supplier order update', 'PO #30 for \"Multivitamins + Zinc\" has been acknowledged.', 'info', 30, 1, '2026-12-10 08:22:26'),
(341, 1, 'System activity', 'Supplier marked as shipped PO #30 for \"Multivitamins + Zinc\"', 'info', NULL, 1, '2026-12-10 08:22:29'),
(342, 6, 'Supplier order update', 'PO #30 for \"Multivitamins + Zinc\" has been marked as shipped.', 'success', 30, 1, '2026-12-10 08:22:29'),
(343, 1, 'System activity', 'Received PO #30 — +20 units of Enervon w/ Zinc (batch BATCH - 5)', 'info', NULL, 1, '2026-12-10 08:22:41'),
(344, 9, 'Delivery received', 'PO #30 for \"Enervon w/ Zinc\" has been received by the stockroom.', 'success', 30, 1, '2026-12-10 08:22:41'),
(345, 6, 'Batch Expired · #29', 'Enervon w/ Zinc — Batch: BATCH - 5 expired 10 day(s) ago (2026-12-01). 20 unit(s) remain.', 'warning', NULL, 1, '2026-12-10 08:22:43'),
(346, 1, 'System activity', 'Supplier added catalogue item #15', 'info', NULL, 1, '2026-12-11 03:27:13'),
(347, 1, 'System activity', 'Raised order for 50 x \"Berocca Performans\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-11 03:28:18'),
(348, 9, 'New purchase order draft', 'A new PO #31 for 50 × \"Berocca Performans\" is awaiting manager approval.', 'info', 31, 1, '2026-12-11 03:28:18'),
(349, 1, 'System activity', 'Raised order for 20 x \"Bioflu\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-11 03:28:18'),
(350, 9, 'New purchase order draft', 'A new PO #32 for 20 × \"Bioflu\" is awaiting manager approval.', 'info', 32, 1, '2026-12-11 03:28:18'),
(351, 1, 'System activity', 'Raised order for 20 x \"Insulin Vial\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-11 03:28:18'),
(352, 9, 'New purchase order draft', 'A new PO #33 for 20 × \"Insulin Vial\" is awaiting manager approval.', 'info', 33, 1, '2026-12-11 03:28:18'),
(353, 1, 'System activity', 'Approved PO #31 for \"Berocca Performans\"', 'info', NULL, 1, '2026-12-11 03:28:23'),
(354, 9, 'New purchase order', 'PO #31 for 50 × \"Berocca Performans\" is ready for acknowledgement.', 'info', 31, 1, '2026-12-11 03:28:23'),
(355, 1, 'System activity', 'Approved PO #33 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-11 03:28:25'),
(356, 9, 'New purchase order', 'PO #33 for 20 × \"Insulin Vial\" is ready for acknowledgement.', 'info', 33, 1, '2026-12-11 03:28:25'),
(357, 1, 'System activity', 'Approved PO #32 for \"Bioflu\"', 'info', NULL, 1, '2026-12-11 03:28:26'),
(358, 9, 'New purchase order', 'PO #32 for 20 × \"Bioflu\" is ready for acknowledgement.', 'info', 32, 1, '2026-12-11 03:28:26'),
(359, 1, 'System activity', 'Supplier acknowledged PO #31 for \"Multivitamins and Minerals\"', 'info', NULL, 1, '2026-12-11 03:28:45'),
(360, 6, 'Supplier order update', 'PO #31 for \"Multivitamins and Minerals\" has been acknowledged.', 'info', 31, 1, '2026-12-11 03:28:45'),
(361, 1, 'System activity', 'Supplier acknowledged PO #32 for \"Bioflu\"', 'info', NULL, 1, '2026-12-11 03:28:53'),
(362, 6, 'Supplier order update', 'PO #32 for \"Bioflu\" has been acknowledged.', 'info', 32, 1, '2026-12-11 03:28:53'),
(363, 1, 'System activity', 'Supplier acknowledged PO #33 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-11 03:28:56'),
(364, 6, 'Supplier order update', 'PO #33 for \"Insulin Vial\" has been acknowledged.', 'info', 33, 1, '2026-12-11 03:28:56'),
(365, 1, 'System activity', 'Supplier marked as shipped PO #33 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-11 03:29:09'),
(366, 6, 'Supplier order update', 'PO #33 for \"Insulin Vial\" has been marked as shipped.', 'success', 33, 1, '2026-12-11 03:29:09'),
(367, 1, 'System activity', 'Supplier marked as shipped PO #32 for \"Bioflu\"', 'info', NULL, 1, '2026-12-11 03:29:12'),
(368, 6, 'Supplier order update', 'PO #32 for \"Bioflu\" has been marked as shipped.', 'success', 32, 1, '2026-12-11 03:29:12'),
(369, 1, 'System activity', 'Supplier marked as shipped PO #31 for \"Multivitamins and Minerals\"', 'info', NULL, 1, '2026-12-11 03:29:14'),
(370, 6, 'Supplier order update', 'PO #31 for \"Multivitamins and Minerals\" has been marked as shipped.', 'success', 31, 1, '2026-12-11 03:29:14'),
(371, 1, 'System activity', 'Received PO #31 — +50 units of Berocca Performans (batch BATCH - 1)', 'info', NULL, 1, '2026-12-11 03:29:54'),
(372, 9, 'Delivery received', 'PO #31 for \"Berocca Performans\" has been received by the stockroom.', 'success', 31, 1, '2026-12-11 03:29:54'),
(373, 1, 'System activity', 'Received PO #33 — +20 units of Insulin Vial (batch BATCH - 4)', 'info', NULL, 1, '2026-12-11 03:30:02'),
(374, 9, 'Delivery received', 'PO #33 for \"Insulin Vial\" has been received by the stockroom.', 'success', 33, 1, '2026-12-11 03:30:02'),
(375, 1, 'System activity', 'Received PO #32 — +20 units of Bioflu (batch BATCH - 6)', 'info', NULL, 1, '2026-12-11 03:30:18'),
(376, 9, 'Delivery received', 'PO #32 for \"Bioflu\" has been received by the stockroom.', 'success', 32, 1, '2026-12-11 03:30:18'),
(377, 6, 'Batch Expired · #32', 'Bioflu — Batch: BATCH - 6 expired 42 day(s) ago (2026-10-30). 20 unit(s) remain.', 'warning', NULL, 1, '2026-12-11 03:30:21'),
(378, 6, 'Batch Expiry Warning · #30', 'Berocca Performans — Batch: BATCH - 1 expires in 88 day(s) (2027-03-09). 50 unit(s) remain.', 'warning', NULL, 1, '2026-12-11 03:30:21');
INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `related_po_id`, `is_read`, `created_at`) VALUES
(379, 6, 'Low Stock Warning: Berocca Performans', 'Berocca Performans has 50 units remaining. Low-stock threshold: 50 units.', 'warning', NULL, 1, '2026-12-11 03:30:21'),
(380, 1, 'System activity', '\"Amoxicillin\" — Quantity set to 100 units', 'info', NULL, 1, '2026-12-11 03:39:56'),
(381, 1, 'System activity', 'Coamoxiclav — Batch BATCH - 1 remaining quantity adjusted from 99 to 98', 'info', NULL, 1, '2026-12-11 03:49:56'),
(382, 1, 'System activity', 'Raised order for 20 x \"Berocca Performans\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-11 03:51:36'),
(383, 9, 'New purchase order draft', 'A new PO #34 for 20 × \"Berocca Performans\" is awaiting manager approval.', 'info', 34, 1, '2026-12-11 03:51:36'),
(384, 1, 'System activity', 'Raised order for 20 x \"Coamoxiclav\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-11 03:51:36'),
(385, 9, 'New purchase order draft', 'A new PO #35 for 20 × \"Coamoxiclav\" is awaiting manager approval.', 'info', 35, 1, '2026-12-11 03:51:36'),
(386, 1, 'System activity', 'Raised order for 20 x \"Solmux\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-11 03:51:36'),
(387, 9, 'New purchase order draft', 'A new PO #36 for 20 × \"Solmux\" is awaiting manager approval.', 'info', 36, 1, '2026-12-11 03:51:36'),
(388, 1, 'System activity', 'Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"', 'info', NULL, 1, '2026-12-11 03:51:36'),
(389, 9, 'New purchase order draft', 'A new PO #37 for 10 × \"Insulin Vial\" is awaiting manager approval.', 'info', 37, 1, '2026-12-11 03:51:36'),
(390, 1, 'System activity', 'Approved PO #36 for \"Solmux\"', 'info', NULL, 1, '2026-12-11 03:51:55'),
(391, 9, 'New purchase order', 'PO #36 for 20 × \"Solmux\" is ready for acknowledgement.', 'info', 36, 1, '2026-12-11 03:51:55'),
(392, 1, 'System activity', 'Approved PO #34 for \"Berocca Performans\"', 'info', NULL, 1, '2026-12-11 03:51:57'),
(393, 9, 'New purchase order', 'PO #34 for 20 × \"Berocca Performans\" is ready for acknowledgement.', 'info', 34, 1, '2026-12-11 03:51:57'),
(394, 1, 'System activity', 'Approved PO #37 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-11 03:51:59'),
(395, 9, 'New purchase order', 'PO #37 for 10 × \"Insulin Vial\" is ready for acknowledgement.', 'info', 37, 1, '2026-12-11 03:51:59'),
(396, 1, 'System activity', 'Approved PO #35 for \"Coamoxiclav\"', 'info', NULL, 1, '2026-12-11 03:52:00'),
(397, 9, 'New purchase order', 'PO #35 for 20 × \"Coamoxiclav\" is ready for acknowledgement.', 'info', 35, 1, '2026-12-11 03:52:00'),
(398, 1, 'System activity', 'Supplier acknowledged PO #37 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-11 03:52:14'),
(399, 6, 'Supplier order update', 'PO #37 for \"Insulin Vial\" has been acknowledged.', 'info', 37, 1, '2026-12-11 03:52:14'),
(400, 1, 'System activity', 'Supplier acknowledged PO #34 for \"Berocca Performans\"', 'info', NULL, 1, '2026-12-11 03:52:17'),
(401, 6, 'Supplier order update', 'PO #34 for \"Berocca Performans\" has been acknowledged.', 'info', 34, 1, '2026-12-11 03:52:17'),
(402, 1, 'System activity', 'Supplier acknowledged PO #36 for \"Solmux\"', 'info', NULL, 1, '2026-12-11 03:52:20'),
(403, 6, 'Supplier order update', 'PO #36 for \"Solmux\" has been acknowledged.', 'info', 36, 1, '2026-12-11 03:52:20'),
(404, 1, 'System activity', 'Supplier acknowledged PO #35 for \"Coamoxiclav\"', 'info', NULL, 1, '2026-12-11 03:52:22'),
(405, 6, 'Supplier order update', 'PO #35 for \"Coamoxiclav\" has been acknowledged.', 'info', 35, 1, '2026-12-11 03:52:22'),
(406, 1, 'System activity', 'Supplier marked as shipped PO #37 for \"Insulin Vial\"', 'info', NULL, 1, '2026-12-11 03:52:26'),
(407, 6, 'Supplier order update', 'PO #37 for \"Insulin Vial\" has been marked as shipped.', 'success', 37, 1, '2026-12-11 03:52:26'),
(408, 1, 'System activity', 'Supplier marked as shipped PO #34 for \"Berocca Performans\"', 'info', NULL, 1, '2026-12-11 03:52:29'),
(409, 6, 'Supplier order update', 'PO #34 for \"Berocca Performans\" has been marked as shipped.', 'success', 34, 1, '2026-12-11 03:52:29'),
(410, 1, 'System activity', 'Supplier marked as shipped PO #36 for \"Solmux\"', 'info', NULL, 1, '2026-12-11 03:52:31'),
(411, 6, 'Supplier order update', 'PO #36 for \"Solmux\" has been marked as shipped.', 'success', 36, 1, '2026-12-11 03:52:31'),
(412, 1, 'System activity', 'Supplier marked as shipped PO #35 for \"Coamoxiclav\"', 'info', NULL, 1, '2026-12-11 03:52:33'),
(413, 6, 'Supplier order update', 'PO #35 for \"Coamoxiclav\" has been marked as shipped.', 'success', 35, 1, '2026-12-11 03:52:33'),
(414, 1, 'System activity', 'Received PO #36 — +20 units of Solmux (batch BATCH - 7)', 'info', NULL, 1, '2026-12-11 03:53:04'),
(415, 9, 'Delivery received', 'PO #36 for \"Solmux\" has been received by the stockroom.', 'success', 36, 1, '2026-12-11 03:53:04'),
(416, 6, 'Batch Expiry Warning · #33', 'Solmux — Batch: BATCH - 7 expires in 56 day(s) (2027-02-05). 20 unit(s) remain.', 'warning', NULL, 1, '2026-12-11 03:53:08'),
(417, 1, 'System activity', 'Received PO #34 — +20 units of Berocca Performans (batch BATCH -2)', 'info', NULL, 1, '2026-12-11 03:53:44'),
(418, 9, 'Delivery received', 'PO #34 for \"Berocca Performans\" has been received by the stockroom.', 'success', 34, 1, '2026-12-11 03:53:44'),
(419, 1, 'System activity', 'Received PO #35 — +20 units of Coamoxiclav (batch BATCH - 5)', 'info', NULL, 1, '2026-12-11 03:53:50'),
(420, 9, 'Delivery received', 'PO #35 for \"Coamoxiclav\" has been received by the stockroom.', 'success', 35, 1, '2026-12-11 03:53:50'),
(421, 1, 'System activity', 'Received PO #37 — +10 units of Insulin Vial (batch BATCH - 6)', 'info', NULL, 1, '2026-12-11 03:53:59'),
(422, 9, 'Delivery received', 'PO #37 for \"Insulin Vial\" has been received by the stockroom.', 'success', 37, 1, '2026-12-11 03:53:59'),
(423, 6, 'Batch Expired · #35', 'Coamoxiclav — Batch: BATCH - 5 expired 32 day(s) ago (2026-11-09). 20 unit(s) remain.', 'warning', NULL, 1, '2026-12-11 03:54:01'),
(424, 6, 'Batch Expiry Warning · #34', 'Berocca Performans — Batch: BATCH -2 expires in 88 day(s) (2027-03-09). 20 unit(s) remain.', 'warning', NULL, 1, '2026-12-11 03:54:01'),
(425, 1, 'System activity', 'Deleted item \"Biogesic\" (SKU-3350)', 'info', NULL, 1, '2026-12-11 03:58:03');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` int(11) NOT NULL,
  `stock_item_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `manager_id` int(11) DEFAULT NULL,
  `order_group_id` char(36) DEFAULT NULL,
  `quantity_ordered` int(11) NOT NULL,
  `status` enum('pending','sent','acknowledged','shipped','received','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `stock_item_id`, `supplier_id`, `manager_id`, `order_group_id`, `quantity_ordered`, `status`, `created_at`) VALUES
(6, 2, 1, 6, NULL, 30, 'received', '2026-10-25 14:13:59'),
(7, 6, 1, 6, NULL, 20, 'received', '2026-10-25 14:13:59'),
(9, 2, 1, 6, NULL, 10, 'received', '2026-10-25 14:39:08'),
(11, 6, 1, 6, '519', 100, 'received', '2026-10-28 01:02:54'),
(12, 12, 1, 6, '0', 20, 'received', '2026-10-28 01:24:16'),
(14, 12, 1, 6, '2', 100, 'received', '2026-10-28 01:57:12'),
(15, 12, 1, 6, '0', 100, 'received', '2026-10-28 06:28:29'),
(16, 12, 1, 6, '190', 10, 'received', '2026-10-28 12:57:35'),
(17, 6, 1, 6, '962266958383b8df56f90dbebe5c0504', 10, 'received', '2026-11-28 15:44:34'),
(18, 13, 1, 6, '231968c0920e7aa14dd4eeee34835386', 1, 'received', '2026-11-30 07:26:04'),
(19, 12, 1, 6, '231968c0920e7aa14dd4eeee34835386', 1, 'received', '2026-11-30 07:26:04'),
(20, 12, 1, 6, 'f1abb3f2def355bf76b098daa2ae1974', 1, 'received', '2026-11-30 08:55:51'),
(21, 14, 1, 6, 'f1abb3f2def355bf76b098daa2ae1974', 1, 'received', '2026-11-30 08:55:51'),
(22, 13, 1, 6, '534ca6c9079ff1e27ca26bcda748e981', 20, 'rejected', '2026-12-01 13:18:09'),
(23, 14, 1, 6, '534ca6c9079ff1e27ca26bcda748e981', 30, 'rejected', '2026-12-01 13:18:09'),
(24, 2, 1, 6, '259568903318e1a19fa23d74d3a06fcf', 1, 'received', '2026-12-02 11:34:48'),
(25, 13, 1, 6, '259568903318e1a19fa23d74d3a06fcf', 1, 'received', '2026-12-02 11:34:48'),
(26, 13, 1, 6, 'a749194a5de7128b2a25e519b8ba93f7', 10, 'rejected', '2026-12-03 03:39:37'),
(27, 6, 1, 6, 'a749194a5de7128b2a25e519b8ba93f7', 10, 'received', '2026-12-03 03:39:37'),
(28, 12, 1, 6, 'bf94310ad21598fc5f0bf6e1464f91c9', 10, 'received', '2026-12-06 13:09:02'),
(29, 14, 1, 6, 'bf94310ad21598fc5f0bf6e1464f91c9', 10, 'received', '2026-12-06 13:09:02'),
(30, 13, 1, 6, '29b42ee94f8ee3ec4e53d39b15f52ee1', 20, 'received', '2026-12-10 08:22:08'),
(31, 15, 1, 6, 'dff9798287720c925dea3309bd98cdd5', 50, 'received', '2026-12-11 03:28:18'),
(32, 12, 1, 6, 'dff9798287720c925dea3309bd98cdd5', 20, 'received', '2026-12-11 03:28:18'),
(33, 6, 1, 6, 'dff9798287720c925dea3309bd98cdd5', 20, 'received', '2026-12-11 03:28:18'),
(34, 15, 1, 6, 'd129a82153de688bcea135ce42583e21', 20, 'received', '2026-12-11 03:51:36'),
(35, 2, 1, 6, 'd129a82153de688bcea135ce42583e21', 20, 'received', '2026-12-11 03:51:36'),
(36, 14, 1, 6, 'd129a82153de688bcea135ce42583e21', 20, 'received', '2026-12-11 03:51:36'),
(37, 6, 1, 6, 'd129a82153de688bcea135ce42583e21', 10, 'received', '2026-12-11 03:51:36');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_receipts`
--

CREATE TABLE `purchase_receipts` (
  `id` int(11) NOT NULL,
  `order_group_id` char(36) NOT NULL,
  `digital_receipt_no` varchar(100) DEFAULT NULL,
  `transaction_date` date DEFAULT NULL,
  `currency` varchar(10) NOT NULL DEFAULT 'PHP',
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `tax_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_method` varchar(80) DEFAULT NULL,
  `received_by` varchar(120) DEFAULT NULL,
  `seller_name` varchar(150) DEFAULT NULL,
  `seller_address` varchar(255) DEFAULT NULL,
  `buyer_name` varchar(150) DEFAULT NULL,
  `buyer_address` varchar(255) DEFAULT NULL,
  `items_description` text DEFAULT NULL,
  `items_json` longtext DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `invoice_path` varchar(255) DEFAULT NULL,
  `invoice_original_name` varchar(255) DEFAULT NULL,
  `invoice_mime_type` varchar(100) DEFAULT NULL,
  `invoice_uploaded_by` int(11) DEFAULT NULL,
  `invoice_uploaded_at` datetime DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_receipts`
--

INSERT INTO `purchase_receipts` (`id`, `order_group_id`, `digital_receipt_no`, `transaction_date`, `currency`, `subtotal`, `discount_amount`, `tax_amount`, `total_amount`, `payment_method`, `received_by`, `seller_name`, `seller_address`, `buyer_name`, `buyer_address`, `items_description`, `items_json`, `notes`, `photo_path`, `invoice_path`, `invoice_original_name`, `invoice_mime_type`, `invoice_uploaded_by`, `invoice_uploaded_at`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'purchase-000009', '222-121-223-AB', '2026-10-27', 'Pesos', 100.00, 20.00, 30.00, 110.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Amoxicillin 250mg × 10 @ Pesos 10.00 = Pesos 100.00', '[{\"item_id\":2,\"item_name\":\"Amoxicillin 250mg\",\"quantity\":10,\"unit_price\":10,\"line_total\":100}]', '', '../uploads/receipts/receipt_de57d8ec0e447391ca447eb7.png', NULL, NULL, NULL, NULL, NULL, 6, '2026-10-28 00:19:39', '2026-10-28 01:01:20'),
(2, 'purchase-000008', 'adasda', '2026-10-09', 'Pesos', 1312313.00, 0.20, 0.30, 123123.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'ffdff', NULL, '', '../uploads/receipts/receipt_2b1ad9130591e75c76f260f4.png', NULL, NULL, NULL, NULL, NULL, 6, '2026-10-28 00:22:38', '2026-10-28 00:22:38'),
(3, 'purchase-000006', 'aetgerger', '2026-10-26', 'Pesos', 0.00, 0.20, 0.30, 0.10, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Amoxicillin 250mg × 30 @ Pesos 0.00 = Pesos 0.00', '[{\"item_id\":2,\"item_name\":\"Amoxicillin 250mg\",\"quantity\":30,\"unit_price\":0,\"line_total\":0}]', 'Hello', '../uploads/receipts/receipt_b265574bc94da2b18c77c46f.jpg', NULL, NULL, NULL, NULL, NULL, 9, '2026-10-28 00:34:40', '2026-11-13 04:40:50'),
(9, '519', 'ddgdd', '2026-10-27', 'Pesos', 40000.00, 500.00, 100.00, 39600.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Paracetamol 500mg × 100 @ Pesos 200.00 = Pesos 20,000.00\nInsulin Vial 10ml × 100 @ Pesos 200.00 = Pesos 20,000.00', '[{\"item_id\":1,\"item_name\":\"Paracetamol 500mg\",\"quantity\":100,\"unit_price\":200,\"line_total\":20000},{\"item_id\":6,\"item_name\":\"Insulin Vial 10ml\",\"quantity\":100,\"unit_price\":200,\"line_total\":20000}]', '', '../uploads/receipts/receipt_1962291cc5e1e81d1f016d54.png', NULL, NULL, NULL, NULL, NULL, 6, '2026-10-28 01:05:50', '2026-10-28 01:05:50'),
(10, '0', 'erhfh', '2026-10-26', 'Pesos', 260000.00, 200.00, 300.00, 260100.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Bioflu × 20 @ Pesos 10,000.00 = Pesos 200,000.00\nParacetamol 500mg × 30 @ Pesos 2,000.00 = Pesos 60,000.00', '[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":20,\"unit_price\":10000,\"line_total\":200000},{\"item_id\":1,\"item_name\":\"Paracetamol 500mg\",\"quantity\":30,\"unit_price\":2000,\"line_total\":60000}]', '', '../uploads/receipts/receipt_dad752c0d6cbb1f26eda5d1d.png', NULL, NULL, NULL, NULL, NULL, 6, '2026-10-28 01:26:41', '2026-10-28 01:26:41'),
(13, '2', 'ghgh', '2026-10-29', 'Pesos', 100000.00, 200.00, 100.00, 99900.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Bioflu × 100 @ Pesos 1,000.00 = Pesos 100,000.00', '[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":100,\"unit_price\":1000,\"line_total\":100000}]', '', '../uploads/receipts/receipt_c099da3ef40ab7af2df460b7.png', NULL, NULL, NULL, NULL, NULL, 6, '2026-10-28 06:27:29', '2026-10-28 06:27:29'),
(14, '190', '244-242-121-ZC', '2026-10-28', 'Pesos', 2000.00, 200.00, 100.00, 1900.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Bioflu × 10 @ Pesos 200.00 = Pesos 2,000.00', '[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":10,\"unit_price\":200,\"line_total\":2000}]', '', '../uploads/receipts/receipt_9d02fc93dddf20d740544c57.png', NULL, NULL, NULL, NULL, NULL, 9, '2026-10-28 13:13:26', '2026-11-13 03:57:09'),
(20, '231968c0920e7aa14dd4eeee34835386', '21231', '2026-11-30', 'PHP', 5500.00, 120.00, 10.00, 5390.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Multivitamins + Zinc × 1 @ PHP 2,500.00 = PHP 2,500.00\nBioflu × 1 @ PHP 3,000.00 = PHP 3,000.00', '[{\"item_id\":13,\"item_name\":\"Multivitamins + Zinc\",\"quantity\":1,\"unit_price\":2500,\"line_total\":2500},{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":1,\"unit_price\":3000,\"line_total\":3000}]', '', NULL, NULL, NULL, NULL, NULL, NULL, 9, '2026-11-30 07:28:11', '2026-11-30 07:28:11'),
(21, 'f1abb3f2def355bf76b098daa2ae1974', '22222', '2026-11-30', 'PHP', 3800.00, 200.00, 100.00, 3700.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Bioflu × 1 @ PHP 2,000.00 = PHP 2,000.00\nCarbocisteine × 1 @ PHP 1,800.00 = PHP 1,800.00', '[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":1,\"unit_price\":2000,\"line_total\":2000},{\"item_id\":14,\"item_name\":\"Carbocisteine\",\"quantity\":1,\"unit_price\":1800,\"line_total\":1800}]', '', NULL, NULL, NULL, NULL, NULL, NULL, 9, '2026-11-30 08:58:51', '2026-11-30 08:58:51'),
(22, '29b42ee94f8ee3ec4e53d39b15f52ee1', '111111', '2026-12-10', 'PHP', 40000.00, 200.00, 90.00, 39890.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Multivitamins + Zinc × 20 @ PHP 2,000.00 = PHP 40,000.00', '[{\"item_id\":13,\"item_name\":\"Multivitamins + Zinc\",\"quantity\":20,\"unit_price\":2000,\"line_total\":40000}]', 'ok', NULL, NULL, NULL, NULL, NULL, NULL, 9, '2026-12-11 03:09:53', '2026-12-11 03:09:53'),
(23, 'd129a82153de688bcea135ce42583e21', '33333', '2026-12-11', 'PHP', 145000.00, 200.00, 100.00, 144900.00, 'cash', 'John Doe (Manager 1)', 'MedSupplyCo.', 'Sogod', 'PharmaCoop.', 'Libagon', 'Multivitamins and Minerals × 20 @ PHP 2,000.00 = PHP 40,000.00\nAmoxicillin × 20 @ PHP 1,000.00 = PHP 20,000.00\nCarbocisteine × 20 @ PHP 3,000.00 = PHP 60,000.00\nInsulin Vial × 10 @ PHP 2,500.00 = PHP 25,000.00', '[{\"item_id\":15,\"item_name\":\"Multivitamins and Minerals\",\"quantity\":20,\"unit_price\":2000,\"line_total\":40000},{\"item_id\":2,\"item_name\":\"Amoxicillin\",\"quantity\":20,\"unit_price\":1000,\"line_total\":20000},{\"item_id\":14,\"item_name\":\"Carbocisteine\",\"quantity\":20,\"unit_price\":3000,\"line_total\":60000},{\"item_id\":6,\"item_name\":\"Insulin Vial\",\"quantity\":10,\"unit_price\":2500,\"line_total\":25000}]', '', NULL, NULL, NULL, NULL, NULL, NULL, 9, '2026-12-11 03:56:29', '2026-12-11 03:56:29');

-- --------------------------------------------------------

--
-- Table structure for table `stock_batches`
--

CREATE TABLE `stock_batches` (
  `id` int(11) NOT NULL,
  `stock_item_id` int(11) NOT NULL,
  `purchase_order_id` int(11) DEFAULT NULL,
  `batch_number` varchar(100) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `quantity_received` int(11) NOT NULL,
  `quantity_remaining` int(11) NOT NULL,
  `is_archived` tinyint(1) NOT NULL DEFAULT 0,
  `received_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_batches`
--

INSERT INTO `stock_batches` (`id`, `stock_item_id`, `purchase_order_id`, `batch_number`, `expiry_date`, `quantity_received`, `quantity_remaining`, `is_archived`, `received_at`) VALUES
(2, 2, NULL, 'BATCH - 1', '2026-11-09', 100, 98, 0, '2026-10-28 01:43:38'),
(6, 6, NULL, 'OPENING-6', '2026-09-20', 145, 0, 1, '2026-10-28 01:43:38'),
(9, 12, NULL, 'BATCH-1', '2026-10-30', 20, 20, 0, '2026-10-28 01:43:38'),
(16, 12, 14, 'BATCH-2', '2026-11-11', 100, 0, 1, '2026-10-28 02:03:13'),
(17, 12, 15, 'BATCH - 3', '2026-11-04', 100, 100, 0, '2026-10-28 06:29:35'),
(18, 12, 16, 'BATCH - 4', '2026-10-28', 10, 0, 1, '2026-10-28 13:12:13'),
(19, 6, 17, 'BATCH 2', NULL, 10, 10, 0, '2026-11-28 15:45:26'),
(20, 13, 18, 'BATCH - 2', '2026-12-01', 1, 1, 0, '2026-11-30 07:28:40'),
(21, 12, 19, 'BATCH - 3', NULL, 1, 1, 0, '2026-11-30 07:28:49'),
(22, 12, 20, 'Batch - 5', '2026-10-30', 1, 1, 0, '2026-11-30 08:56:54'),
(23, 14, 21, 'Batch - 1', '2027-02-05', 1, 1, 0, '2026-11-30 08:57:01'),
(24, 2, 24, 'BATCH - 3', '2026-11-09', 1, 1, 0, '2026-12-02 11:36:07'),
(25, 13, 25, 'BATCH - 3', '2026-12-01', 1, 1, 0, '2026-12-02 11:36:13'),
(26, 6, 27, 'BATCH - 4', NULL, 10, 10, 0, '2026-12-03 03:42:28'),
(27, 12, 28, 'BATCH - 6', '2026-10-30', 10, 10, 0, '2026-12-06 13:09:52'),
(28, 14, 29, 'BATCH - 5', '2027-02-05', 10, 10, 0, '2026-12-06 13:09:59'),
(29, 13, 30, 'BATCH - 5', '2026-12-01', 20, 20, 0, '2026-12-10 08:22:41'),
(30, 15, 31, 'BATCH - 1', '2027-03-09', 50, 50, 0, '2026-12-11 03:29:54'),
(31, 6, 33, 'BATCH - 4', NULL, 20, 20, 0, '2026-12-11 03:30:02'),
(32, 12, 32, 'BATCH - 6', '2026-10-30', 20, 20, 0, '2026-12-11 03:30:18'),
(33, 14, 36, 'BATCH - 7', '2027-02-05', 20, 20, 0, '2026-12-11 03:53:04'),
(34, 15, 34, 'BATCH -2', '2027-03-09', 20, 20, 0, '2026-12-11 03:53:44'),
(35, 2, 35, 'BATCH - 5', '2026-11-09', 20, 20, 0, '2026-12-11 03:53:50'),
(36, 6, 37, 'BATCH - 6', NULL, 10, 10, 0, '2026-12-11 03:53:59');

-- --------------------------------------------------------

--
-- Table structure for table `stock_items`
--

CREATE TABLE `stock_items` (
  `id` int(11) NOT NULL,
  `sku` varchar(30) NOT NULL,
  `name` varchar(100) NOT NULL,
  `generic_name` varchar(150) DEFAULT NULL,
  `brand_name` varchar(150) DEFAULT NULL,
  `active_ingredient` varchar(255) DEFAULT NULL,
  `dosage` varchar(120) DEFAULT NULL,
  `specifications` varchar(150) DEFAULT NULL,
  `packaging` varchar(120) DEFAULT NULL,
  `pack_specification` varchar(120) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `supplier_quantity` int(11) NOT NULL DEFAULT 0,
  `manager_tracked` tinyint(1) NOT NULL DEFAULT 1,
  `reorder_threshold` int(11) NOT NULL DEFAULT 10,
  `expiry_date` date DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_items`
--

INSERT INTO `stock_items` (`id`, `sku`, `name`, `generic_name`, `brand_name`, `active_ingredient`, `dosage`, `specifications`, `packaging`, `pack_specification`, `quantity`, `supplier_quantity`, `manager_tracked`, `reorder_threshold`, `expiry_date`, `supplier_id`) VALUES
(2, 'SKU-2292', 'Amoxicillin', 'Amoxicillin', 'Coamoxiclav', '', '5mg', '100 tablets', 'Boxes', 'Boxes', 119, 53, 1, 80, '2026-11-09', 1),
(6, 'SKU-2296', 'Insulin Vial', 'Insulin Vial', '', '', '10ml', '', '', '', 50, 50, 1, 20, NULL, 1),
(12, 'SKU-3390', 'Bioflu', 'Bioflu', '', '', '', '', '', '', 152, 59, 1, 10, '2026-10-30', 1),
(13, 'SKU-3391', 'Multivitamins + Zinc', 'Multivitamins + Zinc', 'Enervon w/ Zinc', '', '', '100 tablets', 'Box', 'Box', 22, 79, 1, 20, '2026-12-01', 1),
(14, 'SKU-3392', 'Carbocisteine', 'Carbocisteine', 'Solmux', '', '500mg', '100 capsules', 'Boxes', 'Boxes', 31, 69, 1, 20, '2027-02-05', 1),
(15, 'SKU-4590', 'Multivitamins and Minerals', 'Multivitamins and Minerals', 'Berocca Performans', '', '', '10 tabs', 'Box', 'Box', 70, 80, 1, 50, '2027-03-09', 1);

-- --------------------------------------------------------

--
-- Table structure for table `stock_log`
--

CREATE TABLE `stock_log` (
  `id` int(11) NOT NULL,
  `stock_item_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_log`
--

INSERT INTO `stock_log` (`id`, `stock_item_id`, `message`, `logged_at`) VALUES
(8, 2, 'Reorder threshold set to 80 units', '2026-10-25 13:51:40'),
(9, 2, 'Expiry date updated to 2026-11-24', '2026-10-25 14:11:09'),
(10, 6, 'Received 20 units from PO #7', '2026-10-25 14:14:59'),
(11, 2, 'Received 30 units from PO #6', '2026-10-25 14:15:07'),
(12, 2, 'Received 10 units from PO #9', '2026-10-25 14:40:44'),
(13, 2, 'Quantity set to 100 units', '2026-10-25 22:50:18'),
(15, 6, 'Received 100 units from PO #11', '2026-10-28 01:04:52'),
(16, 12, 'Received 20 units from PO #12', '2026-10-28 01:25:14'),
(18, 12, 'Batch BATCH-1 details updated', '2026-10-28 01:59:40'),
(19, 12, 'Received 100 units from PO #14 into batch BATCH-2 (expires 2026-11-11)', '2026-10-28 02:03:13'),
(20, 2, 'Batch BATCH - 1 details updated', '2026-10-28 03:57:01'),
(21, 2, 'Batch BATCH - 1 details updated', '2026-10-28 03:57:34'),
(22, 12, 'Batch BATCH-2 removed from active inventory; history retained', '2026-10-28 06:22:01'),
(23, 12, 'Received 100 units from PO #15 into batch BATCH - 3 (expires 2026-11-04)', '2026-10-28 06:29:35'),
(24, 12, 'Batch BATCH-1 details updated', '2026-10-28 06:30:26'),
(28, 12, 'Received 10 units from PO #16 into batch BATCH - 4 (expires 2026-10-28)', '2026-10-28 13:12:13'),
(29, 2, 'Quantity set to 100 units', '2026-11-28 14:28:28'),
(30, 2, 'Reorder threshold set to 80 units', '2026-11-28 14:28:31'),
(31, 6, 'Received 10 units from PO #17 into batch BATCH 2', '2026-11-28 15:45:26'),
(32, 6, 'Batch OPENING-6 removed from active inventory; history retained', '2026-11-28 15:46:10'),
(33, 13, 'Received 1 units from PO #18 into batch BATCH - 2', '2026-11-30 07:28:40'),
(34, 12, 'Received 1 units from PO #19 into batch BATCH - 3', '2026-11-30 07:28:49'),
(35, 13, 'Batch BATCH - 2 details updated', '2026-11-30 07:30:38'),
(36, 12, 'Batch BATCH - 4 removed from active inventory; history retained', '2026-11-30 08:11:47'),
(37, 12, 'Received 1 units from PO #20 into batch Batch - 5 (expires 2026-10-30)', '2026-11-30 08:56:54'),
(38, 14, 'Received 1 units from PO #21 into batch Batch - 1 (expires 2027-02-05)', '2026-11-30 08:57:01'),
(39, 2, 'Received 1 units from PO #24 into batch BATCH - 3 (expires 2026-11-09)', '2026-12-02 11:36:07'),
(40, 13, 'Received 1 units from PO #25 into batch BATCH - 3 (expires 2026-12-01)', '2026-12-02 11:36:13'),
(41, 6, 'Received 10 units from PO #27 into batch BATCH - 4', '2026-12-03 03:42:28'),
(42, 12, 'Received 10 units from PO #28 into batch BATCH - 6 (expires 2026-10-30)', '2026-12-06 13:09:52'),
(43, 14, 'Received 10 units from PO #29 into batch BATCH - 5 (expires 2027-02-05)', '2026-12-06 13:09:59'),
(44, 13, 'Received 20 units from PO #30 into batch BATCH - 5 (expires 2026-12-01)', '2026-12-10 08:22:41'),
(45, 15, 'Received 50 units from PO #31 into batch BATCH - 1 (expires 2027-03-09)', '2026-12-11 03:29:54'),
(46, 6, 'Received 20 units from PO #33 into batch BATCH - 4', '2026-12-11 03:30:02'),
(47, 12, 'Received 20 units from PO #32 into batch BATCH - 6 (expires 2026-10-30)', '2026-12-11 03:30:18'),
(48, 2, 'Quantity set to 100 units', '2026-12-11 03:39:56'),
(49, 2, 'Batch BATCH - 1 remaining quantity adjusted from 99 to 98', '2026-12-11 03:49:56'),
(50, 14, 'Received 20 units from PO #36 into batch BATCH - 7 (expires 2027-02-05)', '2026-12-11 03:53:04'),
(51, 15, 'Received 20 units from PO #34 into batch BATCH -2 (expires 2027-03-09)', '2026-12-11 03:53:44'),
(52, 2, 'Received 20 units from PO #35 into batch BATCH - 5 (expires 2026-11-09)', '2026-12-11 03:53:50'),
(53, 6, 'Received 10 units from PO #37 into batch BATCH - 6', '2026-12-11 03:53:59');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `contact_email`, `contact_phone`) VALUES
(1, 'MedSupply Co.', 'medsupplyco@gmail.com', '+63 917 000 1111'),
(3, 'PharmaDirect', 'hello@pharmadirect.example', '+63 917 000 3333'),
(5, 'Unilab', 'unilab@gmail.com', '0911111111');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`setting_key`, `setting_value`, `updated_at`) VALUES
('company_name', 'PharmaCoop.', '2026-10-20 15:24:11'),
('default_reorder_threshold', '50', '2026-11-30 09:00:26'),
('expiry_warning_days', '90', '2026-11-13 03:39:53');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_records`
--

CREATE TABLE `transaction_records` (
  `id` int(11) NOT NULL,
  `purchase_order_id` int(11) NOT NULL,
  `record_type` enum('acknowledgement','shipment','receipt') NOT NULL,
  `recorded_by` int(11) NOT NULL,
  `reference_no` varchar(60) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaction_records`
--

INSERT INTO `transaction_records` (`id`, `purchase_order_id`, `record_type`, `recorded_by`, `reference_no`, `notes`, `recorded_at`) VALUES
(1, 1, 'acknowledgement', 9, NULL, NULL, '2026-09-30 06:26:18'),
(2, 1, 'shipment', 9, NULL, NULL, '2026-09-30 06:26:18'),
(3, 1, 'receipt', 6, '', '', '2026-09-30 06:30:50'),
(4, 5, 'acknowledgement', 9, '', '', '2026-09-30 06:35:36'),
(5, 5, 'shipment', 9, '', '', '2026-09-30 06:57:00'),
(6, 2, 'acknowledgement', 10, '', '', '2026-09-30 07:11:27'),
(7, 2, 'shipment', 10, '', '', '2026-09-30 07:11:52'),
(8, 5, 'receipt', 6, '2333-AM', '', '2026-09-30 07:12:25'),
(9, 2, 'receipt', 6, '44537-DF', '', '2026-09-30 07:13:02'),
(10, 6, 'acknowledgement', 9, '', '', '2026-10-25 14:14:18'),
(11, 7, 'acknowledgement', 9, '', '', '2026-10-25 14:14:19'),
(12, 6, 'shipment', 9, '', '', '2026-10-25 14:14:38'),
(13, 7, 'shipment', 9, '', '', '2026-10-25 14:14:39'),
(14, 7, 'receipt', 6, 'ABCD', '', '2026-10-25 14:14:59'),
(15, 6, 'receipt', 6, 'ABCD', '', '2026-10-25 14:15:07'),
(16, 9, 'acknowledgement', 9, '', '', '2026-10-25 14:40:09'),
(17, 9, 'shipment', 9, '', '', '2026-10-25 14:40:12'),
(18, 9, 'receipt', 6, 'd', '', '2026-10-25 14:40:44'),
(19, 11, 'acknowledgement', 9, '', '', '2026-10-28 01:03:30'),
(20, 10, 'acknowledgement', 9, '', '', '2026-10-28 01:03:33'),
(21, 10, 'shipment', 9, '', '', '2026-10-28 01:04:29'),
(22, 11, 'shipment', 9, '', '', '2026-10-28 01:04:32'),
(23, 10, 'receipt', 6, '', '', '2026-10-28 01:04:50'),
(24, 11, 'receipt', 6, '', '', '2026-10-28 01:04:52'),
(25, 13, 'acknowledgement', 9, '', '', '2026-10-28 01:24:43'),
(26, 12, 'acknowledgement', 9, '', '', '2026-10-28 01:24:46'),
(27, 13, 'shipment', 9, '', '', '2026-10-28 01:25:00'),
(28, 12, 'shipment', 9, '', '', '2026-10-28 01:25:03'),
(29, 12, 'receipt', 6, '', '', '2026-10-28 01:25:14'),
(30, 13, 'receipt', 6, '', '', '2026-10-28 01:25:16'),
(31, 14, 'acknowledgement', 9, '', '', '2026-10-28 01:57:33'),
(32, 14, 'shipment', 9, '', '', '2026-10-28 01:57:37'),
(33, 14, 'receipt', 6, '', 'Received 100 units from PO #14 into batch BATCH-2 (expires 2026-11-11)', '2026-10-28 02:03:13'),
(34, 15, 'acknowledgement', 9, '', '', '2026-10-28 06:28:54'),
(35, 15, 'shipment', 9, '', '', '2026-10-28 06:29:05'),
(36, 15, 'receipt', 6, '', 'Received 100 units from PO #15 into batch BATCH - 3 (expires 2026-11-04)', '2026-10-28 06:29:35'),
(37, 16, 'acknowledgement', 9, '', '', '2026-10-28 12:58:19'),
(38, 16, 'shipment', 9, '', '', '2026-10-28 13:11:53'),
(39, 16, 'receipt', 6, '', 'Received 10 units from PO #16 into batch BATCH - 4 (expires 2026-10-28)', '2026-10-28 13:12:13'),
(40, 17, 'acknowledgement', 9, '', '', '2026-11-28 15:44:52'),
(41, 17, 'shipment', 9, '', '', '2026-11-28 15:44:55'),
(42, 17, 'receipt', 6, '', 'Received 10 units from PO #17 into batch BATCH 2', '2026-11-28 15:45:26'),
(43, 18, 'receipt', 6, '', 'Received 1 units from PO #18 into batch BATCH - 2', '2026-11-30 07:28:40'),
(44, 19, 'receipt', 6, '', 'Received 1 units from PO #19 into batch BATCH - 3', '2026-11-30 07:28:49'),
(45, 20, 'acknowledgement', 9, '', '', '2026-11-30 08:56:23'),
(46, 21, 'acknowledgement', 9, '', '', '2026-11-30 08:56:26'),
(47, 20, 'shipment', 9, '', '', '2026-11-30 08:56:39'),
(48, 21, 'shipment', 9, '', '', '2026-11-30 08:56:42'),
(49, 20, 'receipt', 6, '', 'Received 1 units from PO #20 into batch Batch - 5 (expires 2026-10-30)', '2026-11-30 08:56:54'),
(50, 21, 'receipt', 6, '', 'Received 1 units from PO #21 into batch Batch - 1 (expires 2027-02-05)', '2026-11-30 08:57:01'),
(51, 25, 'acknowledgement', 9, '', '', '2026-12-02 11:35:24'),
(52, 24, 'acknowledgement', 9, '', '', '2026-12-02 11:35:28'),
(53, 25, 'shipment', 9, '', '', '2026-12-02 11:35:56'),
(54, 24, 'shipment', 9, '', '', '2026-12-02 11:35:59'),
(55, 24, 'receipt', 6, '', 'Received 1 units from PO #24 into batch BATCH - 3 (expires 2026-11-09)', '2026-12-02 11:36:07'),
(56, 25, 'receipt', 6, '', 'Received 1 units from PO #25 into batch BATCH - 3 (expires 2026-12-01)', '2026-12-02 11:36:13'),
(57, 27, 'acknowledgement', 9, '', '', '2026-12-03 03:41:40'),
(58, 27, 'shipment', 9, '', '', '2026-12-03 03:42:12'),
(59, 27, 'receipt', 6, '', 'Received 10 units from PO #27 into batch BATCH - 4', '2026-12-03 03:42:28'),
(60, 28, 'acknowledgement', 9, '', '', '2026-12-06 13:09:24'),
(61, 29, 'acknowledgement', 9, '', '', '2026-12-06 13:09:26'),
(62, 28, 'shipment', 9, '', '', '2026-12-06 13:09:34'),
(63, 29, 'shipment', 9, '', '', '2026-12-06 13:09:36'),
(64, 28, 'receipt', 6, '', 'Received 10 units from PO #28 into batch BATCH - 6 (expires 2026-10-30)', '2026-12-06 13:09:52'),
(65, 29, 'receipt', 6, '', 'Received 10 units from PO #29 into batch BATCH - 5 (expires 2027-02-05)', '2026-12-06 13:09:59'),
(66, 30, 'acknowledgement', 9, '', '', '2026-12-10 08:22:26'),
(67, 30, 'shipment', 9, '', '', '2026-12-10 08:22:29'),
(68, 30, 'receipt', 6, '', 'Received 20 units from PO #30 into batch BATCH - 5 (expires 2026-12-01)', '2026-12-10 08:22:41'),
(69, 31, 'acknowledgement', 9, '', '', '2026-12-11 03:28:45'),
(70, 32, 'acknowledgement', 9, '', '', '2026-12-11 03:28:53'),
(71, 33, 'acknowledgement', 9, '', '', '2026-12-11 03:28:56'),
(72, 33, 'shipment', 9, '', '', '2026-12-11 03:29:09'),
(73, 32, 'shipment', 9, '', '', '2026-12-11 03:29:12'),
(74, 31, 'shipment', 9, '', '', '2026-12-11 03:29:14'),
(75, 31, 'receipt', 6, '', 'Received 50 units from PO #31 into batch BATCH - 1 (expires 2027-03-09)', '2026-12-11 03:29:54'),
(76, 33, 'receipt', 6, '', 'Received 20 units from PO #33 into batch BATCH - 4', '2026-12-11 03:30:02'),
(77, 32, 'receipt', 6, '', 'Received 20 units from PO #32 into batch BATCH - 6 (expires 2026-10-30)', '2026-12-11 03:30:18'),
(78, 37, 'acknowledgement', 9, '', '', '2026-12-11 03:52:14'),
(79, 34, 'acknowledgement', 9, '', '', '2026-12-11 03:52:17'),
(80, 36, 'acknowledgement', 9, '', '', '2026-12-11 03:52:20'),
(81, 35, 'acknowledgement', 9, '', '', '2026-12-11 03:52:22'),
(82, 37, 'shipment', 9, '', '', '2026-12-11 03:52:26'),
(83, 34, 'shipment', 9, '', '', '2026-12-11 03:52:29'),
(84, 36, 'shipment', 9, '', '', '2026-12-11 03:52:31'),
(85, 35, 'shipment', 9, '', '', '2026-12-11 03:52:33'),
(86, 36, 'receipt', 6, '', 'Received 20 units from PO #36 into batch BATCH - 7 (expires 2027-02-05)', '2026-12-11 03:53:04'),
(87, 34, 'receipt', 6, '', 'Received 20 units from PO #34 into batch BATCH -2 (expires 2027-03-09)', '2026-12-11 03:53:44'),
(88, 35, 'receipt', 6, '', 'Received 20 units from PO #35 into batch BATCH - 5 (expires 2026-11-09)', '2026-12-11 03:53:50'),
(89, 37, 'receipt', 6, '', 'Received 10 units from PO #37 into batch BATCH - 6', '2026-12-11 03:53:59');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `role` varchar(20) DEFAULT 'Admin',
  `supplier_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `full_name`, `phone`, `password`, `created_at`, `role`, `supplier_id`) VALUES
(1, 'admin', NULL, NULL, '$2b$10$1EqX76zTsQ0e7vt9fhB65uf8l8wk/QgceIgKT3Ca7u2il75pYEmHy', '2026-08-19 14:31:28', 'Admin', NULL),
(6, 'Manager 1', 'Manager 1', '0999999999', '$2y$10$rtjRTUOMIQkg8G2Eb4RSMeyCQYa7e4gUKHHMX32ChpJCOx.DC0rgK', '2026-09-16 15:15:35', 'Manager', NULL),
(9, 'MedSupply Co.', NULL, NULL, '$2y$10$RMLJ55mYu2uj6GQd1JcbA.ImVrCO3pruTR/5YZ3uDikVllE4Tpw5K', '2026-09-28 13:41:53', 'Supplier', 1),
(10, 'PharmaDirect', NULL, NULL, '$2y$10$Nf.pJnaS6auz/O/uA5EdHOkmO3aOaf3xtVwbNR2nPFJ3kNkO/DRFe', '2026-09-30 07:10:51', 'Supplier', 3),
(11, 'Unilab', NULL, NULL, '$2y$10$.t13T3vNfdw.11rgFMo1t.FMD5NSOaiBX2jopPa1ETjuZRYITKRmG', '2026-12-06 12:58:02', 'Supplier', 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_audit`
--
ALTER TABLE `login_audit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manager_stock_alert_state`
--
ALTER TABLE `manager_stock_alert_state`
  ADD PRIMARY KEY (`user_id`,`stock_item_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notifications_user_read` (`user_id`,`is_read`),
  ADD KEY `idx_notifications_created` (`created_at`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_item_id` (`stock_item_id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `idx_purchase_orders_manager_id` (`manager_id`);

--
-- Indexes for table `purchase_receipts`
--
ALTER TABLE `purchase_receipts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_purchase_receipt_group` (`order_group_id`);

--
-- Indexes for table `stock_batches`
--
ALTER TABLE `stock_batches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_stock_batch_po` (`purchase_order_id`),
  ADD KEY `idx_stock_batch_item` (`stock_item_id`),
  ADD KEY `idx_stock_batch_expiry` (`expiry_date`),
  ADD KEY `idx_stock_batch_active_expiry` (`is_archived`,`expiry_date`,`quantity_remaining`);

--
-- Indexes for table `stock_items`
--
ALTER TABLE `stock_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `stock_log`
--
ALTER TABLE `stock_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_item_id` (`stock_item_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `transaction_records`
--
ALTER TABLE `transaction_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_transaction_po` (`purchase_order_id`),
  ADD KEY `idx_transaction_type` (`record_type`),
  ADD KEY `idx_transaction_recorded_by` (`recorded_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_users_supplier_id` (`supplier_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=239;

--
-- AUTO_INCREMENT for table `login_audit`
--
ALTER TABLE `login_audit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=426;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `purchase_receipts`
--
ALTER TABLE `purchase_receipts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `stock_batches`
--
ALTER TABLE `stock_batches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `stock_items`
--
ALTER TABLE `stock_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `stock_log`
--
ALTER TABLE `stock_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `transaction_records`
--
ALTER TABLE `transaction_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_items` (`id`),
  ADD CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);

--
-- Constraints for table `stock_items`
--
ALTER TABLE `stock_items`
  ADD CONSTRAINT `stock_items_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);

--
-- Constraints for table `stock_log`
--
ALTER TABLE `stock_log`
  ADD CONSTRAINT `stock_log_ibfk_1` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_items` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
