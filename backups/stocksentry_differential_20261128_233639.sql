-- StockSentry differential backup
-- Created: 2026-11-28 23:36:39
-- Actor: admin
-- Differential backups require the latest full backup.
SET FOREIGN_KEY_CHECKS=0;

-- Ensure table exists: activity_log
CREATE TABLE IF NOT EXISTS `activity_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `role` varchar(20) NOT NULL,
  `action` varchar(50) NOT NULL,
  `details` varchar(255) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('116','admin','Admin','backup.full','Created stocksentry_full_20261128_225324.sql','2026-11-28 22:53:24');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('117','Manager 1','Manager','manager.profile.update','Updated manager contact details','2026-11-28 23:36:17');
-- Ensure table exists: login_audit
CREATE TABLE IF NOT EXISTS `login_audit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `attempted_at` varchar(20) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: manager_stock_alert_state
CREATE TABLE IF NOT EXISTS `manager_stock_alert_state` (
  `user_id` int(11) NOT NULL,
  `stock_item_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`,`stock_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: notifications
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `title` varchar(120) NOT NULL,
  `message` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'info',
  `related_po_id` int(11) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notifications_user_read` (`user_id`,`is_read`),
  KEY `idx_notifications_created` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('200','1','System activity','Updated manager contact details','info',NULL,'1','2026-11-28 23:36:17');
-- Ensure table exists: purchase_orders
CREATE TABLE IF NOT EXISTS `purchase_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_item_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `manager_id` int(11) DEFAULT NULL,
  `order_group_id` char(36) DEFAULT NULL,
  `quantity_ordered` int(11) NOT NULL,
  `status` enum('pending','sent','acknowledged','shipped','received','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `stock_item_id` (`stock_item_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `idx_purchase_orders_manager_id` (`manager_id`),
  CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_items` (`id`),
  CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: purchase_receipts
CREATE TABLE IF NOT EXISTS `purchase_receipts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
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
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_purchase_receipt_group` (`order_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: stock_batches
CREATE TABLE IF NOT EXISTS `stock_batches` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_item_id` int(11) NOT NULL,
  `purchase_order_id` int(11) DEFAULT NULL,
  `batch_number` varchar(100) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `quantity_received` int(11) NOT NULL,
  `quantity_remaining` int(11) NOT NULL,
  `is_archived` tinyint(1) NOT NULL DEFAULT 0,
  `received_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_stock_batch_po` (`purchase_order_id`),
  KEY `idx_stock_batch_item` (`stock_item_id`),
  KEY `idx_stock_batch_expiry` (`expiry_date`),
  KEY `idx_stock_batch_active_expiry` (`is_archived`,`expiry_date`,`quantity_remaining`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: stock_items
CREATE TABLE IF NOT EXISTS `stock_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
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
  `supplier_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `stock_items_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: stock_log
CREATE TABLE IF NOT EXISTS `stock_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_item_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `stock_item_id` (`stock_item_id`),
  CONSTRAINT `stock_log_ibfk_1` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_items` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: suppliers
CREATE TABLE IF NOT EXISTS `suppliers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: system_settings
CREATE TABLE IF NOT EXISTS `system_settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: transaction_records
CREATE TABLE IF NOT EXISTS `transaction_records` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `purchase_order_id` int(11) NOT NULL,
  `record_type` enum('acknowledgement','shipment','receipt') NOT NULL,
  `recorded_by` int(11) NOT NULL,
  `reference_no` varchar(60) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_transaction_po` (`purchase_order_id`),
  KEY `idx_transaction_type` (`record_type`),
  KEY `idx_transaction_recorded_by` (`recorded_by`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- Ensure table exists: users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `role` varchar(20) DEFAULT 'Admin',
  `supplier_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  KEY `idx_users_supplier_id` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

SET FOREIGN_KEY_CHECKS=1;
