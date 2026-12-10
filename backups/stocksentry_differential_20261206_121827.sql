-- StockSentry differential backup
-- Created: 2026-12-06 12:18:27
-- Actor: Task Scheduler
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
) ENGINE=InnoDB AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('116','admin','Admin','backup.full','Created stocksentry_full_20261128_225324.sql','2026-11-28 22:53:24');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('117','Manager 1','Manager','manager.profile.update','Updated manager contact details','2026-11-28 23:36:17');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('118','admin','Admin','backup.differential','Created stocksentry_differential_20261128_233639.sql','2026-11-28 23:36:39');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('119','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #2','2026-11-28 23:41:32');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('120','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #6','2026-11-28 23:41:38');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('121','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #6','2026-11-28 23:41:45');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('122','Manager 1','Manager','stock.delete','Deleted item \"Cough Syrup 120ml\" (SKU-2293)','2026-11-28 23:42:08');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('123','Manager 1','Manager','po.create','Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"','2026-11-28 23:44:34');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('124','Manager 1','Manager','po.approve','Approved PO #17 for \"Insulin Vial\"','2026-11-28 23:44:38');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('125','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #17 for \"Insulin Vial\"','2026-11-28 23:44:52');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('126','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #17 for \"Insulin Vial\"','2026-11-28 23:44:55');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('127','Manager 1','Manager','po.receive','Received PO #17 — +10 units of Insulin Vial (batch BATCH 2)','2026-11-28 23:45:26');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('128','Manager 1','Manager','stock.batch.manage','Insulin Vial — Batch OPENING-6 removed from active inventory; history retained','2026-11-28 23:46:10');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('129','admin','Admin','supplier.create','Added supplier \"DirectMed\"','2026-11-30 15:12:02');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('130','admin','Admin','supplier.update','Updated supplier \"DirectMed\"','2026-11-30 15:12:11');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('131','MedSupply Co.','Supplier','supplier.item.create','Supplier added catalogue item #13','2026-11-30 15:20:53');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('132','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #13','2026-11-30 15:23:22');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('133','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #13','2026-11-30 15:23:30');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('134','Manager 1','Manager','po.create','Raised order for 1 x \"Multivitamins + Zinc\" from \"MedSupply Co.\"','2026-11-30 15:26:04');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('135','Manager 1','Manager','po.create','Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"','2026-11-30 15:26:04');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('136','Manager 1','Manager','po.approve','Approved PO #18 for \"Multivitamins + Zinc\"','2026-11-30 15:26:09');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('137','Manager 1','Manager','po.approve','Approved PO #19 for \"Bioflu\"','2026-11-30 15:26:11');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('138','Manager 1','Manager','po.receive','Received PO #18 — +1 units of Multivitamins + Zinc (batch BATCH - 2)','2026-11-30 15:28:40');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('139','Manager 1','Manager','po.receive','Received PO #19 — +1 units of Bioflu (batch BATCH - 3)','2026-11-30 15:28:49');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('140','Manager 1','Manager','stock.batch.manage','Multivitamins + Zinc — Batch BATCH - 2 details updated','2026-11-30 15:30:38');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('141','MedSupply Co.','Supplier','supplier.item.create','Supplier added catalogue item #14','2026-11-30 16:09:47');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('142','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #12','2026-11-30 16:10:18');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('143','Manager 1','Manager','stock.batch.manage','Bioflu — Batch BATCH - 4 removed from active inventory; history retained','2026-11-30 16:11:47');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('144','Manager 1','Manager','po.create','Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"','2026-11-30 16:55:51');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('145','Manager 1','Manager','po.create','Raised order for 1 x \"Solmux\" from \"MedSupply Co.\"','2026-11-30 16:55:51');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('146','Manager 1','Manager','po.approve','Approved PO #20 for \"Bioflu\"','2026-11-30 16:56:09');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('147','Manager 1','Manager','po.approve','Approved PO #21 for \"Carbocisteine\"','2026-11-30 16:56:10');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('148','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #20 for \"Bioflu\"','2026-11-30 16:56:23');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('149','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #21 for \"Carbocisteine\"','2026-11-30 16:56:26');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('150','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #20 for \"Bioflu\"','2026-11-30 16:56:39');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('151','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #21 for \"Carbocisteine\"','2026-11-30 16:56:42');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('152','Manager 1','Manager','po.receive','Received PO #20 — +1 units of Bioflu (batch Batch - 5)','2026-11-30 16:56:54');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('153','Manager 1','Manager','po.receive','Received PO #21 — +1 units of Carbocisteine (batch Batch - 1)','2026-11-30 16:57:01');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('154','Manager 1','Manager','manager.profile.update','Updated manager contact details','2026-11-30 16:59:58');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('155','admin','Admin','settings.update','Updated system settings','2026-11-30 17:00:26');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('156','Manager 1','Manager','po.create','Raised order for 20 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"','2026-12-01 21:18:09');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('157','Manager 1','Manager','po.create','Raised order for 30 x \"Solmux\" from \"MedSupply Co.\"','2026-12-01 21:18:09');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('158','Manager 1','Manager','po.approve','Approved PO #22 for \"Multivitamins + Zinc\"','2026-12-01 21:18:15');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('159','Manager 1','Manager','po.approve','Approved PO #23 for \"Carbocisteine\"','2026-12-01 21:18:17');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('160','Manager 1','Manager','po.create','Raised order for 1 x \"Coamoxiclav\" from \"MedSupply Co.\"','2026-12-02 19:34:48');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('161','Manager 1','Manager','po.create','Raised order for 1 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"','2026-12-02 19:34:48');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('162','Manager 1','Manager','po.approve','Approved PO #24 for \"Coamoxiclav\"','2026-12-02 19:34:52');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('163','Manager 1','Manager','po.approve','Approved PO #25 for \"Enervon w/ Zinc\"','2026-12-02 19:34:53');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('164','MedSupply Co.','Supplier','po.supplier.reject','Supplier rejected PO #23: Supplier unavailable or unable to fulfil','2026-12-02 19:35:16');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('165','MedSupply Co.','Supplier','po.supplier.reject','Supplier rejected PO #22: Supplier unavailable or unable to fulfil','2026-12-02 19:35:19');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('166','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #25 for \"Multivitamins + Zinc\"','2026-12-02 19:35:24');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('167','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #24 for \"Amoxicillin\"','2026-12-02 19:35:28');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('168','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #25 for \"Multivitamins + Zinc\"','2026-12-02 19:35:56');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('169','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #24 for \"Amoxicillin\"','2026-12-02 19:35:59');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('170','Manager 1','Manager','po.receive','Received PO #24 — +1 units of Coamoxiclav (batch BATCH - 3)','2026-12-02 19:36:07');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('171','Manager 1','Manager','po.receive','Received PO #25 — +1 units of Enervon w/ Zinc (batch BATCH - 3)','2026-12-02 19:36:13');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('172','Manager 1','Manager','po.create','Raised order for 10 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"','2026-12-03 11:39:37');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('173','Manager 1','Manager','po.create','Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"','2026-12-03 11:39:37');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('174','Manager 1','Manager','po.approve','Approved PO #27 for \"Insulin Vial\"','2026-12-03 11:39:54');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('175','Manager 1','Manager','po.approve','Approved PO #26 for \"Enervon w/ Zinc\"','2026-12-03 11:39:56');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('176','MedSupply Co.','Supplier','po.supplier.reject','Supplier rejected PO #26: No.','2026-12-03 11:41:32');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('177','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #27 for \"Insulin Vial\"','2026-12-03 11:41:40');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('178','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #27 for \"Insulin Vial\"','2026-12-03 11:42:12');
REPLACE INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('179','Manager 1','Manager','po.receive','Received PO #27 — +10 units of Insulin Vial (batch BATCH - 4)','2026-12-03 11:42:28');
-- Ensure table exists: login_audit
CREATE TABLE IF NOT EXISTS `login_audit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `attempted_at` varchar(20) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('89','admin','12:01:48 AM','2026-11-29 00:01:48');
REPLACE INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('90','Manager 1','3:10:39 PM','2026-11-30 15:10:39');
REPLACE INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('91','MedSupply Co.','3:11:06 PM','2026-11-30 15:11:06');
REPLACE INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('92','admin','10:38:37 PM','2026-11-30 22:38:37');
REPLACE INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('93','MedSupply Co.','9:06:23 PM','2026-12-01 21:06:24');
REPLACE INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('94','MedSupply Co.','2:48:51 PM','2026-12-02 14:48:51');
REPLACE INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('95','admin','3:58:05 PM','2026-12-04 15:58:05');
-- Ensure table exists: manager_stock_alert_state
CREATE TABLE IF NOT EXISTS `manager_stock_alert_state` (
  `user_id` int(11) NOT NULL,
  `stock_item_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`,`stock_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','6','1','2026-11-28 23:46:11');
REPLACE INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','13','1','2026-11-30 15:28:54');
REPLACE INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','14','1','2026-11-30 16:57:02');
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
) ENGINE=InnoDB AUTO_INCREMENT=312 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('126','6','Batch Expired · #6','Insulin Vial — Batch OPENING-6 expires 69 day(s) ago (2026-09-20). 145 unit(s) remain.','warning',NULL,'1','2026-10-28 11:51:26');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('156','6','Batch Expired · #2','Amoxicillin — Batch BATCH - 1 expires 25 day(s) ago (2026-11-09). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 11:57:37');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('168','6','Batch Expired · #17','Bioflu — Batch BATCH - 3 expires 30 day(s) ago (2026-11-04). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 14:30:01');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('170','6','Batch Expired · #9','Bioflu — Batch BATCH-1 expires 35 day(s) ago (2026-10-30). 20 unit(s) remain.','warning',NULL,'1','2026-10-28 14:30:31');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('172','6','Batch Expired · #8','Biogesic — Batch BATCH - 1 expires 30 day(s) ago (2026-11-04). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 14:39:57');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('191','6','Batch Expired · #18','Bioflu — Batch BATCH - 4 expires 33 day(s) ago (2026-10-28). 10 unit(s) remain.','warning',NULL,'1','2026-10-28 21:12:14');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('200','1','System activity','Updated manager contact details','info',NULL,'1','2026-11-28 23:36:17');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('201','1','System activity','Supplier updated catalogue details for item #2','info',NULL,'1','2026-11-28 23:41:32');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('202','1','System activity','Supplier updated catalogue details for item #6','info',NULL,'1','2026-11-28 23:41:38');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('203','1','System activity','Supplier updated catalogue details for item #6','info',NULL,'1','2026-11-28 23:41:45');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('204','1','System activity','Deleted item \"Cough Syrup 120ml\" (SKU-2293)','info',NULL,'1','2026-11-28 23:42:08');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('205','1','System activity','Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"','info',NULL,'1','2026-11-28 23:44:34');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('206','9','New purchase order draft','A new PO #17 for 10 × \"Insulin Vial\" is awaiting manager approval.','info','17','1','2026-11-28 23:44:34');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('207','1','System activity','Approved PO #17 for \"Insulin Vial\"','info',NULL,'1','2026-11-28 23:44:38');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('208','9','New purchase order','PO #17 for 10 × \"Insulin Vial\" is ready for acknowledgement.','info','17','1','2026-11-28 23:44:38');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('209','1','System activity','Supplier acknowledged PO #17 for \"Insulin Vial\"','info',NULL,'1','2026-11-28 23:44:52');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('210','6','Supplier order update','PO #17 for \"Insulin Vial\" has been acknowledged.','info','17','1','2026-11-28 23:44:52');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('211','1','System activity','Supplier marked as shipped PO #17 for \"Insulin Vial\"','info',NULL,'1','2026-11-28 23:44:55');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('212','6','Supplier order update','PO #17 for \"Insulin Vial\" has been marked as shipped.','success','17','1','2026-11-28 23:44:55');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('213','1','System activity','Received PO #17 — +10 units of Insulin Vial (batch BATCH 2)','info',NULL,'1','2026-11-28 23:45:26');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('214','9','Delivery received','PO #17 for \"Insulin Vial\" has been received by the stockroom.','success','17','1','2026-11-28 23:45:26');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('215','1','System activity','Insulin Vial — Batch OPENING-6 removed from active inventory; history retained','info',NULL,'1','2026-11-28 23:46:10');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('216','6','Low Stock Warning: Insulin Vial','Insulin Vial has 10 units remaining. Low-stock threshold: 20 units.','warning',NULL,'1','2026-11-28 23:46:11');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('217','1','System activity','Supplier added catalogue item #13','info',NULL,'1','2026-11-30 15:20:53');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('218','1','System activity','Supplier updated catalogue details for item #13','info',NULL,'1','2026-11-30 15:23:22');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('219','1','System activity','Supplier updated catalogue details for item #13','info',NULL,'1','2026-11-30 15:23:30');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('220','1','System activity','Raised order for 1 x \"Multivitamins + Zinc\" from \"MedSupply Co.\"','info',NULL,'1','2026-11-30 15:26:04');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('221','9','New purchase order draft','A new PO #18 for 1 × \"Multivitamins + Zinc\" is awaiting manager approval.','info','18','1','2026-11-30 15:26:04');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('222','1','System activity','Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"','info',NULL,'1','2026-11-30 15:26:04');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('223','9','New purchase order draft','A new PO #19 for 1 × \"Bioflu\" is awaiting manager approval.','info','19','1','2026-11-30 15:26:04');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('224','1','System activity','Approved PO #18 for \"Multivitamins + Zinc\"','info',NULL,'1','2026-11-30 15:26:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('225','9','New purchase order','PO #18 for 1 × \"Multivitamins + Zinc\" is ready for acknowledgement.','info','18','1','2026-11-30 15:26:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('226','1','System activity','Approved PO #19 for \"Bioflu\"','info',NULL,'1','2026-11-30 15:26:11');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('227','9','New purchase order','PO #19 for 1 × \"Bioflu\" is ready for acknowledgement.','info','19','1','2026-11-30 15:26:11');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('228','1','System activity','Received PO #18 — +1 units of Multivitamins + Zinc (batch BATCH - 2)','info',NULL,'1','2026-11-30 15:28:40');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('229','9','Delivery received','PO #18 for \"Multivitamins + Zinc\" has been received by the stockroom.','success','18','1','2026-11-30 15:28:40');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('230','1','System activity','Received PO #19 — +1 units of Bioflu (batch BATCH - 3)','info',NULL,'1','2026-11-30 15:28:49');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('231','9','Delivery received','PO #19 for \"Bioflu\" has been received by the stockroom.','success','19','1','2026-11-30 15:28:50');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('232','6','Low Stock Warning: Multivitamins + Zinc','Multivitamins + Zinc has 1 units remaining. Low-stock threshold: 20 units.','warning',NULL,'1','2026-11-30 15:28:54');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('233','1','System activity','Multivitamins + Zinc — Batch BATCH - 2 details updated','info',NULL,'1','2026-11-30 15:30:38');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('234','6','Batch Expired · #20','Multivitamins + Zinc — Batch BATCH - 2 expires 3 day(s) ago (2026-12-01). 1 unit(s) remain.','warning',NULL,'1','2026-11-30 15:30:39');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('235','1','System activity','Supplier added catalogue item #14','info',NULL,'1','2026-11-30 16:09:47');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('236','1','System activity','Supplier updated catalogue details for item #12','info',NULL,'1','2026-11-30 16:10:18');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('237','1','System activity','Bioflu — Batch BATCH - 4 removed from active inventory; history retained','info',NULL,'1','2026-11-30 16:11:47');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('238','1','System activity','Raised order for 1 x \"Bioflu\" from \"MedSupply Co.\"','info',NULL,'1','2026-11-30 16:55:51');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('239','9','New purchase order draft','A new PO #20 for 1 × \"Bioflu\" is awaiting manager approval.','info','20','1','2026-11-30 16:55:51');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('240','1','System activity','Raised order for 1 x \"Solmux\" from \"MedSupply Co.\"','info',NULL,'1','2026-11-30 16:55:51');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('241','9','New purchase order draft','A new PO #21 for 1 × \"Solmux\" is awaiting manager approval.','info','21','1','2026-11-30 16:55:51');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('242','1','System activity','Approved PO #20 for \"Bioflu\"','info',NULL,'1','2026-11-30 16:56:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('243','9','New purchase order','PO #20 for 1 × \"Bioflu\" is ready for acknowledgement.','info','20','1','2026-11-30 16:56:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('244','1','System activity','Approved PO #21 for \"Carbocisteine\"','info',NULL,'1','2026-11-30 16:56:10');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('245','9','New purchase order','PO #21 for 1 × \"Carbocisteine\" is ready for acknowledgement.','info','21','1','2026-11-30 16:56:10');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('246','1','System activity','Supplier acknowledged PO #20 for \"Bioflu\"','info',NULL,'1','2026-11-30 16:56:23');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('247','6','Supplier order update','PO #20 for \"Bioflu\" has been acknowledged.','info','20','1','2026-11-30 16:56:23');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('248','1','System activity','Supplier acknowledged PO #21 for \"Carbocisteine\"','info',NULL,'1','2026-11-30 16:56:26');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('249','6','Supplier order update','PO #21 for \"Carbocisteine\" has been acknowledged.','info','21','1','2026-11-30 16:56:26');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('250','1','System activity','Supplier marked as shipped PO #20 for \"Bioflu\"','info',NULL,'1','2026-11-30 16:56:39');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('251','6','Supplier order update','PO #20 for \"Bioflu\" has been marked as shipped.','success','20','1','2026-11-30 16:56:39');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('252','1','System activity','Supplier marked as shipped PO #21 for \"Carbocisteine\"','info',NULL,'1','2026-11-30 16:56:42');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('253','6','Supplier order update','PO #21 for \"Carbocisteine\" has been marked as shipped.','success','21','1','2026-11-30 16:56:42');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('254','1','System activity','Received PO #20 — +1 units of Bioflu (batch Batch - 5)','info',NULL,'1','2026-11-30 16:56:54');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('255','9','Delivery received','PO #20 for \"Bioflu\" has been received by the stockroom.','success','20','1','2026-11-30 16:56:54');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('256','1','System activity','Received PO #21 — +1 units of Carbocisteine (batch Batch - 1)','info',NULL,'1','2026-11-30 16:57:01');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('257','9','Delivery received','PO #21 for \"Carbocisteine\" has been received by the stockroom.','success','21','1','2026-11-30 16:57:01');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('258','6','Batch Expired · #22','Bioflu — Batch Batch - 5 expires 35 day(s) ago (2026-10-30). 1 unit(s) remain.','warning',NULL,'1','2026-11-30 16:57:02');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('259','6','Batch Expiry Warning · #23','Carbocisteine — Batch Batch - 1 expires in 63 day(s) (2027-02-05). 1 unit(s) remain.','warning',NULL,'1','2026-11-30 16:57:02');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('260','6','Low Stock Warning: Carbocisteine','Carbocisteine has 1 units remaining. Low-stock threshold: 20 units.','warning',NULL,'1','2026-11-30 16:57:02');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('261','1','System activity','Updated manager contact details','info',NULL,'1','2026-11-30 16:59:58');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('262','1','System activity','Raised order for 20 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"','info',NULL,'1','2026-12-01 21:18:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('263','9','New purchase order draft','A new PO #22 for 20 × \"Enervon w/ Zinc\" is awaiting manager approval.','info','22','1','2026-12-01 21:18:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('264','1','System activity','Raised order for 30 x \"Solmux\" from \"MedSupply Co.\"','info',NULL,'1','2026-12-01 21:18:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('265','9','New purchase order draft','A new PO #23 for 30 × \"Solmux\" is awaiting manager approval.','info','23','1','2026-12-01 21:18:09');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('266','1','System activity','Approved PO #22 for \"Multivitamins + Zinc\"','info',NULL,'1','2026-12-01 21:18:15');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('267','9','New purchase order','PO #22 for 20 × \"Multivitamins + Zinc\" is ready for acknowledgement.','info','22','1','2026-12-01 21:18:15');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('268','1','System activity','Approved PO #23 for \"Carbocisteine\"','info',NULL,'1','2026-12-01 21:18:17');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('269','9','New purchase order','PO #23 for 30 × \"Carbocisteine\" is ready for acknowledgement.','info','23','1','2026-12-01 21:18:17');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('270','1','System activity','Raised order for 1 x \"Coamoxiclav\" from \"MedSupply Co.\"','info',NULL,'1','2026-12-02 19:34:48');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('271','9','New purchase order draft','A new PO #24 for 1 × \"Coamoxiclav\" is awaiting manager approval.','info','24','1','2026-12-02 19:34:48');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('272','1','System activity','Raised order for 1 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"','info',NULL,'1','2026-12-02 19:34:48');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('273','9','New purchase order draft','A new PO #25 for 1 × \"Enervon w/ Zinc\" is awaiting manager approval.','info','25','1','2026-12-02 19:34:48');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('274','1','System activity','Approved PO #24 for \"Coamoxiclav\"','info',NULL,'1','2026-12-02 19:34:52');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('275','9','New purchase order','PO #24 for 1 × \"Coamoxiclav\" is ready for acknowledgement.','info','24','1','2026-12-02 19:34:52');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('276','1','System activity','Approved PO #25 for \"Enervon w/ Zinc\"','info',NULL,'1','2026-12-02 19:34:53');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('277','9','New purchase order','PO #25 for 1 × \"Enervon w/ Zinc\" is ready for acknowledgement.','info','25','1','2026-12-02 19:34:53');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('278','1','System activity','Supplier rejected PO #23: Supplier unavailable or unable to fulfil','info',NULL,'1','2026-12-02 19:35:16');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('279','6','Purchase order rejected','PO #23 for \"Carbocisteine\" was rejected. Reason: Supplier unavailable or unable to fulfil','warning','23','1','2026-12-02 19:35:16');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('280','1','System activity','Supplier rejected PO #22: Supplier unavailable or unable to fulfil','info',NULL,'1','2026-12-02 19:35:19');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('281','6','Purchase order rejected','PO #22 for \"Multivitamins + Zinc\" was rejected. Reason: Supplier unavailable or unable to fulfil','warning','22','1','2026-12-02 19:35:19');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('282','1','System activity','Supplier acknowledged PO #25 for \"Multivitamins + Zinc\"','info',NULL,'1','2026-12-02 19:35:24');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('283','6','Supplier order update','PO #25 for \"Multivitamins + Zinc\" has been acknowledged.','info','25','1','2026-12-02 19:35:24');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('284','1','System activity','Supplier acknowledged PO #24 for \"Amoxicillin\"','info',NULL,'1','2026-12-02 19:35:28');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('285','6','Supplier order update','PO #24 for \"Amoxicillin\" has been acknowledged.','info','24','1','2026-12-02 19:35:28');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('286','1','System activity','Supplier marked as shipped PO #25 for \"Multivitamins + Zinc\"','info',NULL,'1','2026-12-02 19:35:56');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('287','6','Supplier order update','PO #25 for \"Multivitamins + Zinc\" has been marked as shipped.','success','25','1','2026-12-02 19:35:56');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('288','1','System activity','Supplier marked as shipped PO #24 for \"Amoxicillin\"','info',NULL,'1','2026-12-02 19:35:59');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('289','6','Supplier order update','PO #24 for \"Amoxicillin\" has been marked as shipped.','success','24','1','2026-12-02 19:35:59');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('290','1','System activity','Received PO #24 — +1 units of Coamoxiclav (batch BATCH - 3)','info',NULL,'1','2026-12-02 19:36:07');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('291','9','Delivery received','PO #24 for \"Coamoxiclav\" has been received by the stockroom.','success','24','1','2026-12-02 19:36:07');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('292','1','System activity','Received PO #25 — +1 units of Enervon w/ Zinc (batch BATCH - 3)','info',NULL,'1','2026-12-02 19:36:13');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('293','9','Delivery received','PO #25 for \"Enervon w/ Zinc\" has been received by the stockroom.','success','25','1','2026-12-02 19:36:13');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('294','6','Batch Expired · #24','Amoxicillin — Batch BATCH - 3 expires 25 day(s) ago (2026-11-09). 1 unit(s) remain.','warning',NULL,'1','2026-12-02 19:36:38');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('295','6','Batch Expired · #25','Multivitamins + Zinc — Batch BATCH - 3 expires 3 day(s) ago (2026-12-01). 1 unit(s) remain.','warning',NULL,'1','2026-12-02 19:36:38');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('296','1','System activity','Raised order for 10 x \"Enervon w/ Zinc\" from \"MedSupply Co.\"','info',NULL,'1','2026-12-03 11:39:37');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('297','9','New purchase order draft','A new PO #26 for 10 × \"Enervon w/ Zinc\" is awaiting manager approval.','info','26','1','2026-12-03 11:39:37');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('298','1','System activity','Raised order for 10 x \"Insulin Vial\" from \"MedSupply Co.\"','info',NULL,'1','2026-12-03 11:39:37');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('299','9','New purchase order draft','A new PO #27 for 10 × \"Insulin Vial\" is awaiting manager approval.','info','27','1','2026-12-03 11:39:37');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('300','1','System activity','Approved PO #27 for \"Insulin Vial\"','info',NULL,'1','2026-12-03 11:39:54');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('301','9','New purchase order','PO #27 for 10 × \"Insulin Vial\" is ready for acknowledgement.','info','27','1','2026-12-03 11:39:54');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('302','1','System activity','Approved PO #26 for \"Enervon w/ Zinc\"','info',NULL,'1','2026-12-03 11:39:56');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('303','9','New purchase order','PO #26 for 10 × \"Enervon w/ Zinc\" is ready for acknowledgement.','info','26','1','2026-12-03 11:39:56');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('304','1','System activity','Supplier rejected PO #26: No.','info',NULL,'1','2026-12-03 11:41:32');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('305','6','Purchase order rejected','PO #26 for \"Multivitamins + Zinc\" was rejected. Reason: No.','warning','26','1','2026-12-03 11:41:32');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('306','1','System activity','Supplier acknowledged PO #27 for \"Insulin Vial\"','info',NULL,'1','2026-12-03 11:41:40');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('307','6','Supplier order update','PO #27 for \"Insulin Vial\" has been acknowledged.','info','27','1','2026-12-03 11:41:40');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('308','1','System activity','Supplier marked as shipped PO #27 for \"Insulin Vial\"','info',NULL,'1','2026-12-03 11:42:12');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('309','6','Supplier order update','PO #27 for \"Insulin Vial\" has been marked as shipped.','success','27','1','2026-12-03 11:42:12');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('310','1','System activity','Received PO #27 — +10 units of Insulin Vial (batch BATCH - 4)','info',NULL,'1','2026-12-03 11:42:28');
REPLACE INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('311','9','Delivery received','PO #27 for \"Insulin Vial\" has been received by the stockroom.','success','27','1','2026-12-03 11:42:28');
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
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('17','6','1','6','962266958383b8df56f90dbebe5c0504','10','received','2026-11-28 23:44:34');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('18','13','1','6','231968c0920e7aa14dd4eeee34835386','1','received','2026-11-30 15:26:04');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('19','12','1','6','231968c0920e7aa14dd4eeee34835386','1','received','2026-11-30 15:26:04');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('20','12','1','6','f1abb3f2def355bf76b098daa2ae1974','1','received','2026-11-30 16:55:51');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('21','14','1','6','f1abb3f2def355bf76b098daa2ae1974','1','received','2026-11-30 16:55:51');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('22','13','1','6','534ca6c9079ff1e27ca26bcda748e981','20','rejected','2026-12-01 21:18:09');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('23','14','1','6','534ca6c9079ff1e27ca26bcda748e981','30','rejected','2026-12-01 21:18:09');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('24','2','1','6','259568903318e1a19fa23d74d3a06fcf','1','received','2026-12-02 19:34:48');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('25','13','1','6','259568903318e1a19fa23d74d3a06fcf','1','received','2026-12-02 19:34:48');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('26','13','1','6','a749194a5de7128b2a25e519b8ba93f7','10','rejected','2026-12-03 11:39:37');
REPLACE INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('27','6','1','6','a749194a5de7128b2a25e519b8ba93f7','10','received','2026-12-03 11:39:37');
DELETE FROM `purchase_orders` WHERE `id`='2';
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
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('20','231968c0920e7aa14dd4eeee34835386','21231','2026-11-30','PHP','5500.00','120.00','10.00','5390.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Multivitamins + Zinc × 1 @ PHP 2,500.00 = PHP 2,500.00\nBioflu × 1 @ PHP 3,000.00 = PHP 3,000.00','[{\"item_id\":13,\"item_name\":\"Multivitamins + Zinc\",\"quantity\":1,\"unit_price\":2500,\"line_total\":2500},{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":1,\"unit_price\":3000,\"line_total\":3000}]','',NULL,NULL,NULL,NULL,NULL,NULL,'9','2026-11-30 15:28:11','2026-11-30 15:28:11');
REPLACE INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('21','f1abb3f2def355bf76b098daa2ae1974','22222','2026-11-30','PHP','3800.00','200.00','100.00','3700.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Bioflu × 1 @ PHP 2,000.00 = PHP 2,000.00\nCarbocisteine × 1 @ PHP 1,800.00 = PHP 1,800.00','[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":1,\"unit_price\":2000,\"line_total\":2000},{\"item_id\":14,\"item_name\":\"Carbocisteine\",\"quantity\":1,\"unit_price\":1800,\"line_total\":1800}]','',NULL,NULL,NULL,NULL,NULL,NULL,'9','2026-11-30 16:58:51','2026-11-30 16:58:51');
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
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('6','6',NULL,'OPENING-6','2026-09-20','145','0','1','2026-10-28 09:43:38');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('18','12','16','BATCH - 4','2026-10-28','10','0','1','2026-10-28 21:12:13');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('19','6','17','BATCH 2',NULL,'10','10','0','2026-11-28 23:45:26');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('20','13','18','BATCH - 2','2026-12-01','1','1','0','2026-11-30 15:28:40');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('21','12','19','BATCH - 3',NULL,'1','1','0','2026-11-30 15:28:49');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('22','12','20','Batch - 5','2026-10-30','1','1','0','2026-11-30 16:56:54');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('23','14','21','Batch - 1','2027-02-05','1','1','0','2026-11-30 16:57:01');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('24','2','24','BATCH - 3','2026-11-09','1','1','0','2026-12-02 19:36:07');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('25','13','25','BATCH - 3','2026-12-01','1','1','0','2026-12-02 19:36:13');
REPLACE INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('26','6','27','BATCH - 4',NULL,'10','10','0','2026-12-03 11:42:28');
DELETE FROM `stock_batches` WHERE `id`='3';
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
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('2','SKU-2292','Amoxicillin','Amoxicillin','Coamoxiclav','','5mg','100 tablets','Boxes','Boxes','101','73','1','80','2026-11-09','1');
REPLACE INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('6','SKU-2296','Insulin Vial','Insulin Vial','','','10ml','','','','20','80','1','20',NULL,'1');
REPLACE INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('12','SKU-3390','Bioflu','Bioflu','','','','','','','122','89','1','10','2026-10-30','1');
REPLACE INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('13','SKU-3391','Multivitamins + Zinc','Multivitamins + Zinc','Enervon w/ Zinc','','','100 tablets','Box','Box','2','99','1','20','2026-12-01','1');
REPLACE INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('14','SKU-3392','Carbocisteine','Carbocisteine','Solmux','','500mg','100 capsules','Boxes','Boxes','1','99','1','20','2027-02-05','1');
DELETE FROM `stock_items` WHERE `id`='3';
-- Ensure table exists: stock_log
CREATE TABLE IF NOT EXISTS `stock_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_item_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `stock_item_id` (`stock_item_id`),
  CONSTRAINT `stock_log_ibfk_1` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_items` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('31','6','Received 10 units from PO #17 into batch BATCH 2','2026-11-28 23:45:26');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('32','6','Batch OPENING-6 removed from active inventory; history retained','2026-11-28 23:46:10');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('33','13','Received 1 units from PO #18 into batch BATCH - 2','2026-11-30 15:28:40');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('34','12','Received 1 units from PO #19 into batch BATCH - 3','2026-11-30 15:28:49');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('35','13','Batch BATCH - 2 details updated','2026-11-30 15:30:38');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('36','12','Batch BATCH - 4 removed from active inventory; history retained','2026-11-30 16:11:47');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('37','12','Received 1 units from PO #20 into batch Batch - 5 (expires 2026-10-30)','2026-11-30 16:56:54');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('38','14','Received 1 units from PO #21 into batch Batch - 1 (expires 2027-02-05)','2026-11-30 16:57:01');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('39','2','Received 1 units from PO #24 into batch BATCH - 3 (expires 2026-11-09)','2026-12-02 19:36:07');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('40','13','Received 1 units from PO #25 into batch BATCH - 3 (expires 2026-12-01)','2026-12-02 19:36:13');
REPLACE INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('41','6','Received 10 units from PO #27 into batch BATCH - 4','2026-12-03 11:42:28');
DELETE FROM `stock_log` WHERE `id`='7';
DELETE FROM `stock_log` WHERE `id`='26';
DELETE FROM `stock_log` WHERE `id`='27';
-- Ensure table exists: suppliers
CREATE TABLE IF NOT EXISTS `suppliers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `suppliers` (`id`,`name`,`contact_email`,`contact_phone`) VALUES ('4','DirectMed','directmed@gmail.com','09123456789');
-- Ensure table exists: system_settings
CREATE TABLE IF NOT EXISTS `system_settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `system_settings` (`setting_key`,`setting_value`,`updated_at`) VALUES ('default_reorder_threshold','50','2026-11-30 17:00:26');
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
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('40','17','acknowledgement','9','','','2026-11-28 23:44:52');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('41','17','shipment','9','','','2026-11-28 23:44:55');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('42','17','receipt','6','','Received 10 units from PO #17 into batch BATCH 2','2026-11-28 23:45:26');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('43','18','receipt','6','','Received 1 units from PO #18 into batch BATCH - 2','2026-11-30 15:28:40');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('44','19','receipt','6','','Received 1 units from PO #19 into batch BATCH - 3','2026-11-30 15:28:49');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('45','20','acknowledgement','9','','','2026-11-30 16:56:23');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('46','21','acknowledgement','9','','','2026-11-30 16:56:26');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('47','20','shipment','9','','','2026-11-30 16:56:39');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('48','21','shipment','9','','','2026-11-30 16:56:42');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('49','20','receipt','6','','Received 1 units from PO #20 into batch Batch - 5 (expires 2026-10-30)','2026-11-30 16:56:54');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('50','21','receipt','6','','Received 1 units from PO #21 into batch Batch - 1 (expires 2027-02-05)','2026-11-30 16:57:01');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('51','25','acknowledgement','9','','','2026-12-02 19:35:24');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('52','24','acknowledgement','9','','','2026-12-02 19:35:28');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('53','25','shipment','9','','','2026-12-02 19:35:56');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('54','24','shipment','9','','','2026-12-02 19:35:59');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('55','24','receipt','6','','Received 1 units from PO #24 into batch BATCH - 3 (expires 2026-11-09)','2026-12-02 19:36:07');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('56','25','receipt','6','','Received 1 units from PO #25 into batch BATCH - 3 (expires 2026-12-01)','2026-12-02 19:36:13');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('57','27','acknowledgement','9','','','2026-12-03 11:41:40');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('58','27','shipment','9','','','2026-12-03 11:42:12');
REPLACE INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('59','27','receipt','6','','Received 10 units from PO #27 into batch BATCH - 4','2026-12-03 11:42:28');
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
