-- StockSentry full backup
-- Created: 2026-11-28 22:53:24
-- Actor: admin
-- Differential backups require the latest full backup.
SET FOREIGN_KEY_CHECKS=0;

-- Table: activity_log
DROP TABLE IF EXISTS `activity_log`;
CREATE TABLE `activity_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `role` varchar(20) NOT NULL,
  `action` varchar(50) NOT NULL,
  `details` varchar(255) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('1','admin','Admin','user.create','Created Manager account \"Manager 1\"','2026-09-16 23:15:35');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('2','Manager 1','Manager','stock.adjust','\"Vitamin C 500mg\" — Quantity set to 215 units','2026-09-16 23:25:36');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('3','admin','Admin','backup.export','Exported database backup (stocksentry_backup_2026-09-16_173900.sql)','2026-09-16 23:39:00');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('4','admin','Admin','settings.update','Updated system settings','2026-09-16 23:45:57');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('5','Manager 1','Manager','stock.create','Added item \"Biogesic\" (SKU-3350)','2026-09-16 23:48:36');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('6','Manager 1','Manager','stock.create','Added item \"Bactidol\" (SKU-5600)','2026-09-16 23:52:42');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('7','Manager 1','Manager','po.create','Raised order for 50 x \"Bactidol\"','2026-09-16 23:54:35');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('8','Manager 1','Manager','po.approve','Approved PO #4 for \"Bactidol\"','2026-09-16 23:54:38');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('9','Manager 1','Manager','po.receive','Received PO #4 — +50 units of \"Bactidol\"','2026-09-16 23:54:46');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('10','Manager 1','Manager','stock.delete','Deleted item \"Bactidol\" (SKU-5600)','2026-09-16 23:55:09');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('11','admin','Admin','user.create','Created Supplier account \"MedSupply Co.\"','2026-09-28 21:41:53');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('12','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #1 for \"Paracetamol 500mg\"','2026-09-28 21:42:31');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('13','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #1 for \"Paracetamol 500mg\"','2026-09-28 21:42:36');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('14','admin','Admin','user.delete','Deleted account \"John Bloodborne\"','2026-09-30 13:58:48');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('15','Manager 1','Manager','po.receive','Received PO #1 — +100 units of \"Paracetamol 500mg\"','2026-09-30 14:30:50');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('16','Manager 1','Manager','po.create','Raised order for 50 x \"Paracetamol 500mg\"','2026-09-30 14:33:16');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('17','Manager 1','Manager','po.approve','Approved PO #5 for \"Paracetamol 500mg\"','2026-09-30 14:33:24');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('18','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #5 for \"Paracetamol 500mg\"','2026-09-30 14:35:36');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('19','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #5 for \"Paracetamol 500mg\"','2026-09-30 14:57:00');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('20','admin','Admin','settings.update','Updated system settings','2026-09-30 15:02:01');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('21','admin','Admin','user.create','Created Supplier account \"PharmaDirect\"','2026-09-30 15:10:51');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('22','PharmaDirect','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #2 for \"Cough Syrup 120ml\"','2026-09-30 15:11:27');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('23','PharmaDirect','Supplier','po.supplier.ship','Supplier marked as shipped PO #2 for \"Cough Syrup 120ml\"','2026-09-30 15:11:52');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('24','Manager 1','Manager','po.receive','Received PO #5 — +50 units of \"Paracetamol 500mg\"','2026-09-30 15:12:25');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('25','Manager 1','Manager','po.receive','Received PO #2 — +60 units of \"Cough Syrup 120ml\"','2026-09-30 15:13:02');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('26','Manager 1','Manager','manager.password.change','Changed manager account password','2026-09-30 15:17:45');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('27','admin','Admin','user.update','Updated \"Manager 1\" — role set to Manager, password reset','2026-10-20 23:20:05');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('28','admin','Admin','user.update','Updated \"MedSupply Co.\" — role set to Supplier, password reset','2026-10-20 23:21:51');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('29','admin','Admin','settings.update','Updated system settings','2026-10-20 23:24:11');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('30','admin','Admin','settings.update','Updated system settings','2026-10-20 23:43:58');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('31','Manager 1','Manager','stock.adjust','\"Amoxicillin 250mg\" — Reorder threshold set to 80 units','2026-10-25 21:51:40');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('32','Manager 1','Manager','stock.expiry.update','\"Amoxicillin 250mg\" — Expiry date updated to 2026-11-24','2026-10-25 22:11:09');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('33','Manager 1','Manager','po.create','Raised order for 30 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"','2026-10-25 22:13:59');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('34','Manager 1','Manager','po.create','Raised order for 20 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"','2026-10-25 22:13:59');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('35','Manager 1','Manager','po.approve','Approved PO #6 for \"Amoxicillin 250mg\"','2026-10-25 22:14:05');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('36','Manager 1','Manager','po.approve','Approved PO #7 for \"Insulin Vial 10ml\"','2026-10-25 22:14:07');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('37','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #6 for \"Amoxicillin 250mg\"','2026-10-25 22:14:18');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('38','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #7 for \"Insulin Vial 10ml\"','2026-10-25 22:14:19');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('39','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #6 for \"Amoxicillin 250mg\"','2026-10-25 22:14:38');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('40','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #7 for \"Insulin Vial 10ml\"','2026-10-25 22:14:39');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('41','Manager 1','Manager','po.receive','Received PO #7 — +20 units of \"Insulin Vial 10ml\"','2026-10-25 22:14:59');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('42','Manager 1','Manager','po.receive','Received PO #6 — +30 units of \"Amoxicillin 250mg\"','2026-10-25 22:15:07');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('43','Manager 1','Manager','po.create','Raised order for 5 x \"Paracetamol 500mg\" from \"MedSupply Co.\"','2026-10-25 22:17:11');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('44','Manager 1','Manager','po.approve','Approved PO #8 for \"Paracetamol 500mg\"','2026-10-25 22:17:17');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('45','MedSupply Co.','Supplier','po.supplier.reject','Supplier rejected PO #8: No stock bro','2026-10-25 22:34:07');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('46','Manager 1','Manager','po.create','Raised order for 10 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"','2026-10-25 22:39:08');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('47','Manager 1','Manager','po.approve','Approved PO #9 for \"Amoxicillin 250mg\"','2026-10-25 22:39:10');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('48','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #9 for \"Amoxicillin 250mg\"','2026-10-25 22:40:09');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('49','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #9 for \"Amoxicillin 250mg\"','2026-10-25 22:40:12');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('50','Manager 1','Manager','po.receive','Received PO #9 — +10 units of \"Amoxicillin 250mg\"','2026-10-25 22:40:44');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('51','Manager 1','Manager','stock.adjust','\"Amoxicillin 250mg\" — Quantity set to 100 units','2026-10-26 06:50:18');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('52','Manager 1','Manager','po.create','Raised order for 100 x \"Paracetamol 500mg\" from \"MedSupply Co.\"','2026-10-28 09:02:54');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('53','Manager 1','Manager','po.create','Raised order for 100 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"','2026-10-28 09:02:54');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('54','Manager 1','Manager','po.approve','Approved PO #11 for \"Insulin Vial 10ml\"','2026-10-28 09:03:00');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('55','Manager 1','Manager','po.approve','Approved PO #10 for \"Paracetamol 500mg\"','2026-10-28 09:03:01');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('56','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #6','2026-10-28 09:03:25');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('57','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #11 for \"Insulin Vial 10ml\"','2026-10-28 09:03:30');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('58','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #10 for \"Paracetamol 500mg\"','2026-10-28 09:03:33');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('59','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #10 for \"Paracetamol 500mg\"','2026-10-28 09:04:29');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('60','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #11 for \"Insulin Vial 10ml\"','2026-10-28 09:04:32');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('61','Manager 1','Manager','po.receive','Received PO #10 — +100 units of \"Paracetamol 500mg\"','2026-10-28 09:04:50');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('62','Manager 1','Manager','po.receive','Received PO #11 — +100 units of \"Insulin Vial 10ml\"','2026-10-28 09:04:52');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('63','MedSupply Co.','Supplier','supplier.item.create','Supplier added catalogue item #12','2026-10-28 09:10:13');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('64','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #12','2026-10-28 09:10:36');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('65','Manager 1','Manager','po.create','Raised order for 20 x \"Bioflu\" from \"MedSupply Co.\"','2026-10-28 09:24:16');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('66','Manager 1','Manager','po.create','Raised order for 30 x \"Paracetamol 500mg\" from \"MedSupply Co.\"','2026-10-28 09:24:16');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('67','Manager 1','Manager','po.approve','Approved PO #12 for \"Bioflu\"','2026-10-28 09:24:20');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('68','Manager 1','Manager','po.approve','Approved PO #13 for \"Paracetamol 500mg\"','2026-10-28 09:24:21');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('69','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #13 for \"Paracetamol 500mg\"','2026-10-28 09:24:43');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('70','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #12 for \"Bioflu\"','2026-10-28 09:24:46');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('71','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #13 for \"Paracetamol 500mg\"','2026-10-28 09:25:00');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('72','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #12 for \"Bioflu\"','2026-10-28 09:25:03');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('73','Manager 1','Manager','po.receive','Received PO #12 — +20 units of \"Bioflu\"','2026-10-28 09:25:14');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('74','Manager 1','Manager','po.receive','Received PO #13 — +30 units of \"Paracetamol 500mg\"','2026-10-28 09:25:16');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('75','Manager 1','Manager','manager.profile.update','Updated manager contact details','2026-10-28 09:53:38');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('76','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #12','2026-10-28 09:56:38');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('77','Manager 1','Manager','po.create','Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"','2026-10-28 09:57:12');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('78','Manager 1','Manager','po.approve','Approved PO #14 for \"Bioflu\"','2026-10-28 09:57:15');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('79','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #14 for \"Bioflu\"','2026-10-28 09:57:33');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('80','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #14 for \"Bioflu\"','2026-10-28 09:57:37');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('81','Manager 1','Manager','stock.batch.manage','Bioflu — Batch BATCH-1 details updated','2026-10-28 09:59:40');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('82','Manager 1','Manager','po.receive','Received PO #14 — +100 units of Bioflu (batch BATCH-2)','2026-10-28 10:03:13');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('83','Manager 1','Manager','stock.batch.manage','Amoxicillin 250mg — Batch BATCH - 1 details updated','2026-10-28 11:57:01');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('84','Manager 1','Manager','stock.batch.manage','Amoxicillin 250mg — Batch BATCH - 1 details updated','2026-10-28 11:57:34');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('85','Manager 1','Manager','stock.batch.manage','Bioflu — Batch BATCH-2 removed from active inventory; history retained','2026-10-28 14:22:01');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('86','Manager 1','Manager','po.create','Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"','2026-10-28 14:28:29');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('87','Manager 1','Manager','po.approve','Approved PO #15 for \"Bioflu\"','2026-10-28 14:28:32');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('88','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #15 for \"Bioflu\"','2026-10-28 14:28:54');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('89','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #15 for \"Bioflu\"','2026-10-28 14:29:05');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('90','Manager 1','Manager','po.receive','Received PO #15 — +100 units of Bioflu (batch BATCH - 3)','2026-10-28 14:29:35');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('91','Manager 1','Manager','stock.batch.manage','Bioflu — Batch BATCH-1 details updated','2026-10-28 14:30:26');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('92','Manager 1','Manager','stock.batch.manage','Biogesic — Batch BATCH - 1 details updated','2026-10-28 14:39:56');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('93','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #1','2026-10-28 14:57:51');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('94','Manager 1','Manager','stock.delete','Deleted item \"Vitamin C 500mg\" (SKU-2294)','2026-10-28 16:14:06');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('95','Manager 1','Manager','stock.delete','Deleted item \"Surgical Masks (box)\" (SKU-2295)','2026-10-28 16:14:08');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('96','Manager 1','Manager','stock.delete','Deleted item \"Paracetamol 500mg\" (SKU-2291)','2026-10-28 16:14:09');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('97','Manager 1','Manager','stock.delete','Deleted item \"Neozep 50mg\" (SKU-3392)','2026-10-28 16:14:11');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('98','Manager 1','Manager','stock.adjust','\"Cough Syrup 120ml\" — Quantity set to 31 units','2026-10-28 16:19:13');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('99','Manager 1','Manager','stock.adjust','\"Cough Syrup 120ml\" — Quantity set to 30 units','2026-10-28 16:19:23');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('100','Manager 1','Manager','po.create','Raised order for 10 x \"Bioflu\" from \"MedSupply Co.\"','2026-10-28 20:57:35');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('101','Manager 1','Manager','po.approve','Approved PO #16 for \"Bioflu\"','2026-10-28 20:57:43');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('102','MedSupply Co.','Supplier','po.supplier.acknowledge','Supplier acknowledged PO #16 for \"Bioflu\"','2026-10-28 20:58:19');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('103','MedSupply Co.','Supplier','po.supplier.ship','Supplier marked as shipped PO #16 for \"Bioflu\"','2026-10-28 21:11:53');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('104','Manager 1','Manager','po.receive','Received PO #16 — +10 units of Bioflu (batch BATCH - 4)','2026-10-28 21:12:13');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('105','admin','Admin','backup.full','Created stocksentry_full_20261128_134146.sql','2026-11-28 20:41:46');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('106','admin','Admin','backup.differential','Created stocksentry_differential_20261128_134156.sql','2026-11-28 20:41:56');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('107','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #2','2026-11-28 22:14:03');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('108','Manager 1','Manager','stock.adjust','\"Amoxicillin 250mg\" — Quantity set to 100 units','2026-11-28 22:28:28');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('109','Manager 1','Manager','stock.adjust','\"Amoxicillin 250mg\" — Reorder threshold set to 80 units','2026-11-28 22:28:31');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('110','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #2','2026-11-28 22:28:55');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('111','admin','Admin','backup.full','Created stocksentry_full_20261128_153115.sql','2026-11-28 22:31:15');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('112','Manager 1','Manager','stock.catalogue.update','Updated catalogue details for item #2','2026-11-28 22:52:07');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('113','MedSupply Co.','Supplier','supplier.item.update','Supplier updated catalogue details for item #2','2026-11-28 22:52:19');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('114','MedSupply Co.','Supplier','supplier.profile.update','Updated supplier contact details','2026-11-28 22:52:25');
INSERT INTO `activity_log` (`id`,`username`,`role`,`action`,`details`,`logged_at`) VALUES ('115','Manager 1','Manager','manager.profile.update','Updated manager contact details','2026-11-28 22:52:33');
-- Table: login_audit
DROP TABLE IF EXISTS `login_audit`;
CREATE TABLE `login_audit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `attempted_at` varchar(20) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('1','admin','8:22:40 PM','2026-09-13 20:22:40');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('2','ada','8:23:26 PM','2026-09-13 20:23:26');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('3','ada','8:23:31 PM','2026-09-13 20:23:31');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('4','ada','8:23:36 PM','2026-09-13 20:23:36');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('5','adad','8:23:44 PM','2026-09-13 20:23:44');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('6','admin','8:26:58 PM','2026-09-13 20:26:58');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('7','admin','8:27:24 PM','2026-09-13 20:27:24');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('8','admin','8:37:42 PM','2026-09-13 20:37:42');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('9','admin','8:44:07 PM','2026-09-13 20:44:07');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('10','admin','8:44:18 PM','2026-09-13 20:44:18');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('11','admin','9:04:03 PM','2026-09-13 21:04:03');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('12','John Bloodborne','9:11:30 PM','2026-09-13 21:11:30');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('13','admin','7:03:18 AM','2026-09-14 07:03:18');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('14','admin','7:03:47 AM','2026-09-14 07:03:47');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('15','admin','7:05:55 AM','2026-09-14 07:05:55');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('16','admin','7:06:23 AM','2026-09-14 07:06:23');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('17','admin','7:10:34 AM','2026-09-14 07:10:34');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('18','admin','7:13:12 AM','2026-09-14 07:13:12');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('19','admin','7:15:44 AM','2026-09-14 07:15:44');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('20','admin','7:16:05 AM','2026-09-14 07:16:05');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('21','admin','12:40:33 PM','2026-09-15 12:40:33');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('22','admin','12:43:04 PM','2026-09-15 12:43:04');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('23','John Bloodborne','12:44:48 PM','2026-09-15 12:44:48');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('24','admin','10:56:08 PM','2026-09-16 22:56:08');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('25','John Bloodborne','10:56:42 PM','2026-09-16 22:56:42');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('26','admin','10:57:13 PM','2026-09-16 22:57:13');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('27','admin','11:13:27 PM','2026-09-16 23:13:27');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('28','admin','11:14:53 PM','2026-09-16 23:14:53');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('29','admin','11:21:55 PM','2026-09-16 23:21:55');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('30','a','11:22:20 PM','2026-09-16 23:22:20');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('31','admin','11:22:37 PM','2026-09-16 23:22:37');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('32','Manager 1','11:24:18 PM','2026-09-16 23:24:18');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('33','admin','11:29:34 PM','2026-09-16 23:29:34');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('34','Manager 1','11:36:45 PM','2026-09-16 23:36:45');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('35','Manager 1','11:51:50 PM','2026-09-16 23:51:50');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('36','admin','7:05:19 AM','2026-09-17 07:05:19');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('37','admin','7:11:08 AM','2026-09-17 07:11:09');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('38','admin','9:24:12 AM','2026-09-17 09:24:12');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('39','admin','9:31:26 AM','2026-09-17 09:31:26');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('40','admin','10:40:15 AM','2026-09-18 10:40:15');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('41','admin','2:50:52 PM','2026-09-27 14:50:52');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('42','Manager 1','4:30:56 PM','2026-09-27 16:30:56');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('43','admin','9:40:45 PM','2026-09-28 21:40:45');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('44','MedSupply Co.','9:42:15 PM','2026-09-28 21:42:15');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('45','admin','10:05:44 PM','2026-09-28 22:05:44');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('46','admin','1:56:01 PM','2026-09-30 13:56:01');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('47','MedSupply Co.','1:59:31 PM','2026-09-30 13:59:31');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('48','admin','2:05:44 PM','2026-09-30 14:05:44');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('49','Manager 1','2:10:50 PM','2026-09-30 14:10:50');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('50','admin','3:00:50 PM','2026-09-30 15:00:50');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('51','PharmaDirect','3:11:13 PM','2026-09-30 15:11:13');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('52','Manager 1','3:17:55 PM','2026-09-30 15:17:55');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('53','admin','3:41:22 PM','2026-09-30 15:41:22');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('54','MedSupply Co.','11:25:10 PM','2026-09-30 23:25:10');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('55','admin','11:12:47 PM','2026-10-20 23:12:47');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('56','Manager 1','11:14:38 PM','2026-10-20 23:14:38');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('57','Manager 1','11:18:15 PM','2026-10-20 23:18:15');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('58','Manager 1','11:18:25 PM','2026-10-20 23:18:25');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('59','MedSupply Co.','11:19:22 PM','2026-10-20 23:19:22');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('60','MedSupply Co.','11:19:29 PM','2026-10-20 23:19:29');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('61','Manager 1','11:20:20 PM','2026-10-20 23:20:20');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('62','MedSupply Co.','11:22:01 PM','2026-10-20 23:22:01');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('63','admin','9:45:47 PM','2026-10-25 21:45:47');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('64','Manager 1','9:48:44 PM','2026-10-25 21:48:44');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('65','MedSupply Co.','9:49:13 PM','2026-10-25 21:49:13');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('66','admin1','7:41:11 AM','2026-10-28 07:41:12');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('67','admin1','7:41:22 AM','2026-10-28 07:41:22');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('68','admin','7:41:28 AM','2026-10-28 07:41:28');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('69','admin','7:41:39 AM','2026-10-28 07:41:39');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('70','Manager 1','7:42:20 AM','2026-10-28 07:42:21');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('71','MedSupply Co.','7:43:27 AM','2026-10-28 07:43:28');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('72','MedSupply Co.','3:54:27 PM','2026-10-28 15:54:27');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('73','admin','9:14:22 PM','2026-10-28 21:14:22');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('74','admin','9:00:12 AM','2026-10-29 09:00:12');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('75','admin','9:11:11 AM','2026-10-29 09:11:11');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('76','admin','9:15:51 AM','2026-10-29 09:15:51');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('77','Manager 1','9:17:43 AM','2026-10-29 09:17:43');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('78','admin','11:43:06 AM','2026-11-13 11:43:06');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('79','Manager 1','11:43:46 AM','2026-11-13 11:43:46');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('80','MedSupply Co.','11:44:08 AM','2026-11-13 11:44:08');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('81','admin','6:57:28 PM','2026-11-28 18:57:28');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('82','admin','6:57:42 PM','2026-11-28 18:57:42');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('83','Manager 1','6:57:56 PM','2026-11-28 18:57:56');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('84','MedSupply Co.','6:58:15 PM','2026-11-28 18:58:15');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('85','Manager 1','8:53:48 PM','2026-11-28 20:53:48');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('86','MedSupply Co.','8:55:16 PM','2026-11-28 20:55:17');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('87','Manager 1','9:33:49 PM','2026-11-28 21:33:49');
INSERT INTO `login_audit` (`id`,`username`,`attempted_at`,`logged_at`) VALUES ('88','admin','10:31:01 PM','2026-11-28 22:31:01');
-- Table: manager_stock_alert_state
DROP TABLE IF EXISTS `manager_stock_alert_state`;
CREATE TABLE `manager_stock_alert_state` (
  `user_id` int(11) NOT NULL,
  `stock_item_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`,`stock_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','1','0','2026-10-28 11:55:55');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','2','0','2026-10-28 11:55:55');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','3','1','2026-10-28 16:19:24');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','4','0','2026-10-28 11:55:55');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','5','1','2026-10-28 11:55:55');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','6','0','2026-10-28 11:55:55');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','7','1','2026-10-28 11:55:55');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','10','0','2026-10-28 11:55:55');
INSERT INTO `manager_stock_alert_state` (`user_id`,`stock_item_id`,`is_active`,`updated_at`) VALUES ('6','12','0','2026-10-28 11:55:55');
-- Table: notifications
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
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
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('1','1','System activity','Supplier acknowledged PO #1 for \"Paracetamol 500mg\"','info',NULL,'1','2026-09-28 21:42:31');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('2','5','Supplier order update','PO #1 for \"Paracetamol 500mg\" has been acknowledged.','info','1','0','2026-09-28 21:42:31');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('3','6','Supplier order update','PO #1 for \"Paracetamol 500mg\" has been acknowledged.','info','1','1','2026-09-28 21:42:31');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('4','1','System activity','Supplier marked as shipped PO #1 for \"Paracetamol 500mg\"','info',NULL,'1','2026-09-28 21:42:36');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('5','5','Supplier order update','PO #1 for \"Paracetamol 500mg\" has been marked as shipped.','info','1','0','2026-09-28 21:42:36');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('6','6','Supplier order update','PO #1 for \"Paracetamol 500mg\" has been marked as shipped.','info','1','1','2026-09-28 21:42:36');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('7','1','System activity','Received PO #1 — +100 units of \"Paracetamol 500mg\"','info',NULL,'1','2026-09-30 14:30:50');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('8','9','Delivery received','PO #1 for \"Paracetamol 500mg\" has been received by the stockroom.','success','1','1','2026-09-30 14:30:50');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('9','1','System activity','Raised order for 50 x \"Paracetamol 500mg\"','info',NULL,'1','2026-09-30 14:33:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('10','9','New purchase order draft','A new PO #5 for 50 × \"Paracetamol 500mg\" is awaiting manager approval.','info','5','1','2026-09-30 14:33:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('11','1','System activity','Approved PO #5 for \"Paracetamol 500mg\"','info',NULL,'1','2026-09-30 14:33:24');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('12','9','New purchase order','PO #5 for 50 × \"Paracetamol 500mg\" is ready for acknowledgement.','info','5','1','2026-09-30 14:33:24');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('13','1','System activity','Supplier acknowledged PO #5 for \"Paracetamol 500mg\"','info',NULL,'1','2026-09-30 14:35:36');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('14','6','Supplier order update','PO #5 for \"Paracetamol 500mg\" has been acknowledged.','info','5','1','2026-09-30 14:35:36');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('15','1','System activity','Supplier marked as shipped PO #5 for \"Paracetamol 500mg\"','info',NULL,'1','2026-09-30 14:57:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('16','6','Supplier order update','PO #5 for \"Paracetamol 500mg\" has been marked as shipped.','success','5','1','2026-09-30 14:57:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('17','6','Company details updated','The system company name is now PharmaCo..','info',NULL,'1','2026-09-30 15:02:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('18','9','Buying organization updated','The organization you supply to is now PharmaCo..','info',NULL,'1','2026-09-30 15:02:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('19','1','System activity','Supplier acknowledged PO #2 for \"Cough Syrup 120ml\"','info',NULL,'1','2026-09-30 15:11:27');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('20','6','Supplier order update','PO #2 for \"Cough Syrup 120ml\" has been acknowledged.','info','2','1','2026-09-30 15:11:27');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('21','1','System activity','Supplier marked as shipped PO #2 for \"Cough Syrup 120ml\"','info',NULL,'1','2026-09-30 15:11:52');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('22','6','Supplier order update','PO #2 for \"Cough Syrup 120ml\" has been marked as shipped.','success','2','1','2026-09-30 15:11:52');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('23','1','System activity','Received PO #5 — +50 units of \"Paracetamol 500mg\"','info',NULL,'1','2026-09-30 15:12:25');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('24','9','Delivery received','PO #5 for \"Paracetamol 500mg\" has been received by the stockroom.','success','5','1','2026-09-30 15:12:25');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('25','1','System activity','Received PO #2 — +60 units of \"Cough Syrup 120ml\"','info',NULL,'1','2026-09-30 15:13:02');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('26','10','Delivery received','PO #2 for \"Cough Syrup 120ml\" has been received by the stockroom.','success','2','1','2026-09-30 15:13:02');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('27','1','System activity','Changed manager account password','info',NULL,'1','2026-09-30 15:17:45');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('28','6','Company details updated','The system company name is now PharmaCoop..','info',NULL,'1','2026-10-20 23:24:11');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('29','9','Buying organization updated','The organization you supply to is now PharmaCoop..','info',NULL,'1','2026-10-20 23:24:11');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('30','10','Buying organization updated','The organization you supply to is now PharmaCoop..','info',NULL,'0','2026-10-20 23:24:11');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('31','1','System activity','\"Amoxicillin 250mg\" — Reorder threshold set to 80 units','info',NULL,'1','2026-10-25 21:51:40');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('32','1','System activity','\"Amoxicillin 250mg\" — Expiry date updated to 2026-11-24','info',NULL,'1','2026-10-25 22:11:09');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('33','1','System activity','Raised order for 30 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-25 22:13:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('34','9','New purchase order draft','A new PO #6 for 30 × \"Amoxicillin 250mg\" is awaiting manager approval.','info','6','1','2026-10-25 22:13:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('35','1','System activity','Raised order for 20 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-25 22:13:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('36','9','New purchase order draft','A new PO #7 for 20 × \"Insulin Vial 10ml\" is awaiting manager approval.','info','7','1','2026-10-25 22:13:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('37','1','System activity','Approved PO #6 for \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:14:05');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('38','9','New purchase order','PO #6 for 30 × \"Amoxicillin 250mg\" is ready for acknowledgement.','info','6','1','2026-10-25 22:14:05');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('39','1','System activity','Approved PO #7 for \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-25 22:14:07');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('40','9','New purchase order','PO #7 for 20 × \"Insulin Vial 10ml\" is ready for acknowledgement.','info','7','1','2026-10-25 22:14:07');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('41','1','System activity','Supplier acknowledged PO #6 for \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:14:18');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('42','6','Supplier order update','PO #6 for \"Amoxicillin 250mg\" has been acknowledged.','info','6','1','2026-10-25 22:14:18');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('43','1','System activity','Supplier acknowledged PO #7 for \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-25 22:14:19');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('44','6','Supplier order update','PO #7 for \"Insulin Vial 10ml\" has been acknowledged.','info','7','1','2026-10-25 22:14:19');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('45','1','System activity','Supplier marked as shipped PO #6 for \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:14:38');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('46','6','Supplier order update','PO #6 for \"Amoxicillin 250mg\" has been marked as shipped.','success','6','1','2026-10-25 22:14:38');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('47','1','System activity','Supplier marked as shipped PO #7 for \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-25 22:14:39');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('48','6','Supplier order update','PO #7 for \"Insulin Vial 10ml\" has been marked as shipped.','success','7','1','2026-10-25 22:14:39');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('49','1','System activity','Received PO #7 — +20 units of \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-25 22:15:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('50','9','Delivery received','PO #7 for \"Insulin Vial 10ml\" has been received by the stockroom.','success','7','1','2026-10-25 22:15:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('51','1','System activity','Received PO #6 — +30 units of \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:15:07');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('52','9','Delivery received','PO #6 for \"Amoxicillin 250mg\" has been received by the stockroom.','success','6','1','2026-10-25 22:15:07');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('53','1','System activity','Raised order for 5 x \"Paracetamol 500mg\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-25 22:17:11');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('54','9','New purchase order draft','A new PO #8 for 5 × \"Paracetamol 500mg\" is awaiting manager approval.','info','8','1','2026-10-25 22:17:11');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('55','1','System activity','Approved PO #8 for \"Paracetamol 500mg\"','info',NULL,'1','2026-10-25 22:17:17');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('56','9','New purchase order','PO #8 for 5 × \"Paracetamol 500mg\" is ready for acknowledgement.','info','8','1','2026-10-25 22:17:17');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('57','1','System activity','Supplier rejected PO #8: No stock bro','info',NULL,'1','2026-10-25 22:34:07');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('58','6','Purchase order rejected','PO #8 for \"Paracetamol 500mg\" was rejected. Reason: No stock bro','warning','8','1','2026-10-25 22:34:07');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('59','1','System activity','Raised order for 10 x \"Amoxicillin 250mg\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-25 22:39:08');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('60','9','New purchase order draft','A new PO #9 for 10 × \"Amoxicillin 250mg\" is awaiting manager approval.','info','9','1','2026-10-25 22:39:08');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('61','1','System activity','Approved PO #9 for \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:39:10');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('62','9','New purchase order','PO #9 for 10 × \"Amoxicillin 250mg\" is ready for acknowledgement.','info','9','1','2026-10-25 22:39:10');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('63','1','System activity','Supplier acknowledged PO #9 for \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:40:09');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('64','6','Supplier order update','PO #9 for \"Amoxicillin 250mg\" has been acknowledged.','info','9','1','2026-10-25 22:40:09');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('65','1','System activity','Supplier marked as shipped PO #9 for \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:40:12');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('66','6','Supplier order update','PO #9 for \"Amoxicillin 250mg\" has been marked as shipped.','success','9','1','2026-10-25 22:40:12');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('67','1','System activity','Received PO #9 — +10 units of \"Amoxicillin 250mg\"','info',NULL,'1','2026-10-25 22:40:44');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('68','9','Delivery received','PO #9 for \"Amoxicillin 250mg\" has been received by the stockroom.','success','9','1','2026-10-25 22:40:44');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('69','1','System activity','\"Amoxicillin 250mg\" — Quantity set to 100 units','info',NULL,'1','2026-10-26 06:50:18');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('70','1','System activity','Raised order for 100 x \"Paracetamol 500mg\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-28 09:02:54');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('71','9','New purchase order draft','A new PO #10 for 100 × \"Paracetamol 500mg\" is awaiting manager approval.','info','10','1','2026-10-28 09:02:54');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('72','1','System activity','Raised order for 100 x \"Insulin Vial 10ml\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-28 09:02:54');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('73','9','New purchase order draft','A new PO #11 for 100 × \"Insulin Vial 10ml\" is awaiting manager approval.','info','11','1','2026-10-28 09:02:54');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('74','1','System activity','Approved PO #11 for \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-28 09:03:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('75','9','New purchase order','PO #11 for 100 × \"Insulin Vial 10ml\" is ready for acknowledgement.','info','11','1','2026-10-28 09:03:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('76','1','System activity','Approved PO #10 for \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:03:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('77','9','New purchase order','PO #10 for 100 × \"Paracetamol 500mg\" is ready for acknowledgement.','info','10','1','2026-10-28 09:03:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('78','1','System activity','Supplier updated catalogue details for item #6','info',NULL,'1','2026-10-28 09:03:25');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('79','1','System activity','Supplier acknowledged PO #11 for \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-28 09:03:30');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('80','6','Supplier order update','PO #11 for \"Insulin Vial 10ml\" has been acknowledged.','info','11','1','2026-10-28 09:03:30');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('81','1','System activity','Supplier acknowledged PO #10 for \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:03:33');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('82','6','Supplier order update','PO #10 for \"Paracetamol 500mg\" has been acknowledged.','info','10','1','2026-10-28 09:03:33');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('83','1','System activity','Supplier marked as shipped PO #10 for \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:04:29');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('84','6','Supplier order update','PO #10 for \"Paracetamol 500mg\" has been marked as shipped.','success','10','1','2026-10-28 09:04:29');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('85','1','System activity','Supplier marked as shipped PO #11 for \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-28 09:04:32');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('86','6','Supplier order update','PO #11 for \"Insulin Vial 10ml\" has been marked as shipped.','success','11','1','2026-10-28 09:04:32');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('87','1','System activity','Received PO #10 — +100 units of \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:04:50');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('88','9','Delivery received','PO #10 for \"Paracetamol 500mg\" has been received by the stockroom.','success','10','1','2026-10-28 09:04:50');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('89','1','System activity','Received PO #11 — +100 units of \"Insulin Vial 10ml\"','info',NULL,'1','2026-10-28 09:04:52');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('90','9','Delivery received','PO #11 for \"Insulin Vial 10ml\" has been received by the stockroom.','success','11','1','2026-10-28 09:04:52');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('91','1','System activity','Supplier added catalogue item #12','info',NULL,'1','2026-10-28 09:10:13');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('92','1','System activity','Supplier updated catalogue details for item #12','info',NULL,'1','2026-10-28 09:10:36');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('93','1','System activity','Raised order for 20 x \"Bioflu\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-28 09:24:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('94','9','New purchase order draft','A new PO #12 for 20 × \"Bioflu\" is awaiting manager approval.','info','12','1','2026-10-28 09:24:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('95','1','System activity','Raised order for 30 x \"Paracetamol 500mg\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-28 09:24:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('96','9','New purchase order draft','A new PO #13 for 30 × \"Paracetamol 500mg\" is awaiting manager approval.','info','13','1','2026-10-28 09:24:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('97','1','System activity','Approved PO #12 for \"Bioflu\"','info',NULL,'1','2026-10-28 09:24:20');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('98','9','New purchase order','PO #12 for 20 × \"Bioflu\" is ready for acknowledgement.','info','12','1','2026-10-28 09:24:20');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('99','1','System activity','Approved PO #13 for \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:24:22');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('100','9','New purchase order','PO #13 for 30 × \"Paracetamol 500mg\" is ready for acknowledgement.','info','13','1','2026-10-28 09:24:22');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('101','1','System activity','Supplier acknowledged PO #13 for \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:24:43');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('102','6','Supplier order update','PO #13 for \"Paracetamol 500mg\" has been acknowledged.','info','13','1','2026-10-28 09:24:43');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('103','1','System activity','Supplier acknowledged PO #12 for \"Bioflu\"','info',NULL,'1','2026-10-28 09:24:46');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('104','6','Supplier order update','PO #12 for \"Bioflu\" has been acknowledged.','info','12','1','2026-10-28 09:24:46');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('105','1','System activity','Supplier marked as shipped PO #13 for \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:25:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('106','6','Supplier order update','PO #13 for \"Paracetamol 500mg\" has been marked as shipped.','success','13','1','2026-10-28 09:25:00');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('107','1','System activity','Supplier marked as shipped PO #12 for \"Bioflu\"','info',NULL,'1','2026-10-28 09:25:03');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('108','6','Supplier order update','PO #12 for \"Bioflu\" has been marked as shipped.','success','12','1','2026-10-28 09:25:03');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('109','1','System activity','Received PO #12 — +20 units of \"Bioflu\"','info',NULL,'1','2026-10-28 09:25:14');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('110','9','Delivery received','PO #12 for \"Bioflu\" has been received by the stockroom.','success','12','1','2026-10-28 09:25:14');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('111','1','System activity','Received PO #13 — +30 units of \"Paracetamol 500mg\"','info',NULL,'1','2026-10-28 09:25:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('112','9','Delivery received','PO #13 for \"Paracetamol 500mg\" has been received by the stockroom.','success','13','1','2026-10-28 09:25:16');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('113','1','System activity','Updated manager contact details','info',NULL,'1','2026-10-28 09:53:38');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('114','1','System activity','Supplier updated catalogue details for item #12','info',NULL,'1','2026-10-28 09:56:38');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('115','1','System activity','Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-28 09:57:12');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('116','9','New purchase order draft','A new PO #14 for 100 × \"Bioflu\" is awaiting manager approval.','info','14','1','2026-10-28 09:57:12');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('117','1','System activity','Approved PO #14 for \"Bioflu\"','info',NULL,'1','2026-10-28 09:57:15');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('118','9','New purchase order','PO #14 for 100 × \"Bioflu\" is ready for acknowledgement.','info','14','1','2026-10-28 09:57:15');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('119','1','System activity','Supplier acknowledged PO #14 for \"Bioflu\"','info',NULL,'1','2026-10-28 09:57:33');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('120','6','Supplier order update','PO #14 for \"Bioflu\" has been acknowledged.','info','14','1','2026-10-28 09:57:33');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('121','1','System activity','Supplier marked as shipped PO #14 for \"Bioflu\"','info',NULL,'1','2026-10-28 09:57:37');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('122','6','Supplier order update','PO #14 for \"Bioflu\" has been marked as shipped.','success','14','1','2026-10-28 09:57:37');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('123','1','System activity','Bioflu — Batch BATCH-1 details updated','info',NULL,'1','2026-10-28 09:59:40');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('124','1','System activity','Received PO #14 — +100 units of Bioflu (batch BATCH-2)','info',NULL,'1','2026-10-28 10:03:13');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('125','9','Delivery received','PO #14 for \"Bioflu\" has been received by the stockroom.','success','14','1','2026-10-28 10:03:13');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('126','6','Batch Expired · #6','Insulin Vial 10ml — Batch OPENING-6 expires 69 day(s) ago (2026-09-20). 145 unit(s) remain.','warning',NULL,'1','2026-10-28 11:51:26');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('127','6','Batch Expired · #7','Neozep 50mg — Batch OPENING-7 expires 36 day(s) ago (2026-09-22). 20 unit(s) remain.','warning',NULL,'1','2026-10-28 11:51:26');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('128','6','Batch Expiry Warning · #16','Bioflu — Batch BATCH-2 expires in 14 day(s) (2026-11-11). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 11:51:26');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('129','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:26');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('130','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:26');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('131','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:51');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('132','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:51');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('133','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:52');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('134','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:52');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('135','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:55');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('136','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:55');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('137','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:57');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('138','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:57');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('139','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:57');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('140','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:57');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('141','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:58');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('142','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:58');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('143','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('144','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('145','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:51:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('146','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:51:59');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('147','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:52:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('148','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:52:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('149','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:52:02');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('150','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:52:02');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('151','6','Low Stock Warning: Surgical Masks (box)','Surgical Masks (box) has 18 units remaining. Low-stock threshold: 100 units.','warning',NULL,'1','2026-10-28 11:55:55');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('152','6','Low Stock Warning: Neozep 50mg','Neozep 50mg has 20 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 11:55:55');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('153','1','System activity','Amoxicillin 250mg — Batch BATCH - 1 details updated','info',NULL,'1','2026-10-28 11:57:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('154','6','Batch Expiry Warning · #2','Amoxicillin 250mg — Batch BATCH - 1 expires in 14 day(s) (2026-11-11). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 11:57:03');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('155','1','System activity','Amoxicillin 250mg — Batch BATCH - 1 details updated','info',NULL,'1','2026-10-28 11:57:34');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('156','6','Batch Expired · #2','Amoxicillin 250mg — Batch BATCH - 1 expires 19 day(s) ago (2026-11-09). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 11:57:37');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('157','1','System activity','Bioflu — Batch BATCH-2 removed from active inventory; history retained','info',NULL,'1','2026-10-28 14:22:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('158','1','System activity','Raised order for 100 x \"Bioflu\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-28 14:28:29');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('159','9','New purchase order draft','A new PO #15 for 100 × \"Bioflu\" is awaiting manager approval.','info','15','1','2026-10-28 14:28:29');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('160','1','System activity','Approved PO #15 for \"Bioflu\"','info',NULL,'1','2026-10-28 14:28:32');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('161','9','New purchase order','PO #15 for 100 × \"Bioflu\" is ready for acknowledgement.','info','15','1','2026-10-28 14:28:32');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('162','1','System activity','Supplier acknowledged PO #15 for \"Bioflu\"','info',NULL,'1','2026-10-28 14:28:54');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('163','6','Supplier order update','PO #15 for \"Bioflu\" has been acknowledged.','info','15','1','2026-10-28 14:28:54');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('164','1','System activity','Supplier marked as shipped PO #15 for \"Bioflu\"','info',NULL,'1','2026-10-28 14:29:05');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('165','6','Supplier order update','PO #15 for \"Bioflu\" has been marked as shipped.','success','15','1','2026-10-28 14:29:06');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('166','1','System activity','Received PO #15 — +100 units of Bioflu (batch BATCH - 3)','info',NULL,'1','2026-10-28 14:29:35');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('167','9','Delivery received','PO #15 for \"Bioflu\" has been received by the stockroom.','success','15','1','2026-10-28 14:29:35');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('168','6','Batch Expired · #17','Bioflu — Batch BATCH - 3 expires 24 day(s) ago (2026-11-04). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 14:30:01');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('169','1','System activity','Bioflu — Batch BATCH-1 details updated','info',NULL,'1','2026-10-28 14:30:26');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('170','6','Batch Expired · #9','Bioflu — Batch BATCH-1 expires 29 day(s) ago (2026-10-30). 20 unit(s) remain.','warning',NULL,'1','2026-10-28 14:30:31');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('171','1','System activity','Biogesic — Batch BATCH - 1 details updated','info',NULL,'1','2026-10-28 14:39:56');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('172','6','Batch Expired · #8','Biogesic — Batch BATCH - 1 expires 24 day(s) ago (2026-11-04). 100 unit(s) remain.','warning',NULL,'1','2026-10-28 14:39:57');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('173','1','System activity','Supplier updated catalogue details for item #1','info',NULL,'1','2026-10-28 14:57:51');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('174','1','System activity','Deleted item \"Vitamin C 500mg\" (SKU-2294)','info',NULL,'1','2026-10-28 16:14:06');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('175','1','System activity','Deleted item \"Surgical Masks (box)\" (SKU-2295)','info',NULL,'1','2026-10-28 16:14:08');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('176','1','System activity','Deleted item \"Paracetamol 500mg\" (SKU-2291)','info',NULL,'1','2026-10-28 16:14:09');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('177','1','System activity','Deleted item \"Neozep 50mg\" (SKU-3392)','info',NULL,'1','2026-10-28 16:14:11');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('178','1','System activity','\"Cough Syrup 120ml\" — Quantity set to 31 units','info',NULL,'1','2026-10-28 16:19:13');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('179','1','System activity','\"Cough Syrup 120ml\" — Quantity set to 30 units','info',NULL,'1','2026-10-28 16:19:23');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('180','6','Low Stock Warning: Cough Syrup 120ml','Cough Syrup 120ml has 30 units remaining. Low-stock threshold: 30 units.','warning',NULL,'1','2026-10-28 16:19:24');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('181','1','System activity','Raised order for 10 x \"Bioflu\" from \"MedSupply Co.\"','info',NULL,'1','2026-10-28 20:57:35');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('182','9','New purchase order draft','A new PO #16 for 10 × \"Bioflu\" is awaiting manager approval.','info','16','1','2026-10-28 20:57:35');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('183','1','System activity','Approved PO #16 for \"Bioflu\"','info',NULL,'1','2026-10-28 20:57:43');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('184','9','New purchase order','PO #16 for 10 × \"Bioflu\" is ready for acknowledgement.','info','16','1','2026-10-28 20:57:43');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('185','1','System activity','Supplier acknowledged PO #16 for \"Bioflu\"','info',NULL,'1','2026-10-28 20:58:19');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('186','6','Supplier order update','PO #16 for \"Bioflu\" has been acknowledged.','info','16','1','2026-10-28 20:58:19');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('187','1','System activity','Supplier marked as shipped PO #16 for \"Bioflu\"','info',NULL,'1','2026-10-28 21:11:53');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('188','6','Supplier order update','PO #16 for \"Bioflu\" has been marked as shipped.','success','16','1','2026-10-28 21:11:53');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('189','1','System activity','Received PO #16 — +10 units of Bioflu (batch BATCH - 4)','info',NULL,'1','2026-10-28 21:12:13');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('190','9','Delivery received','PO #16 for \"Bioflu\" has been received by the stockroom.','success','16','1','2026-10-28 21:12:13');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('191','6','Batch Expired · #18','Bioflu — Batch BATCH - 4 expires 31 day(s) ago (2026-10-28). 10 unit(s) remain.','warning',NULL,'1','2026-10-28 21:12:14');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('192','1','System activity','Supplier updated catalogue details for item #2','info',NULL,'1','2026-11-28 22:14:03');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('193','1','System activity','\"Amoxicillin 250mg\" — Quantity set to 100 units','info',NULL,'1','2026-11-28 22:28:28');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('194','1','System activity','\"Amoxicillin 250mg\" — Reorder threshold set to 80 units','info',NULL,'1','2026-11-28 22:28:31');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('195','1','System activity','Supplier updated catalogue details for item #2','info',NULL,'1','2026-11-28 22:28:55');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('196','1','System activity','Updated catalogue details for item #2','info',NULL,'1','2026-11-28 22:52:07');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('197','1','System activity','Supplier updated catalogue details for item #2','info',NULL,'1','2026-11-28 22:52:19');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('198','1','System activity','Updated supplier contact details','info',NULL,'1','2026-11-28 22:52:25');
INSERT INTO `notifications` (`id`,`user_id`,`title`,`message`,`type`,`related_po_id`,`is_read`,`created_at`) VALUES ('199','1','System activity','Updated manager contact details','info',NULL,'1','2026-11-28 22:52:33');
-- Table: purchase_orders
DROP TABLE IF EXISTS `purchase_orders`;
CREATE TABLE `purchase_orders` (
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
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('2','3','3',NULL,NULL,'60','received','2026-09-13 20:37:16');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('6','2','1','6',NULL,'30','received','2026-10-25 22:13:59');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('7','6','1','6',NULL,'20','received','2026-10-25 22:13:59');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('9','2','1','6',NULL,'10','received','2026-10-25 22:39:08');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('11','6','1','6','519','100','received','2026-10-28 09:02:54');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('12','12','1','6','0','20','received','2026-10-28 09:24:16');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('14','12','1','6','2','100','received','2026-10-28 09:57:12');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('15','12','1','6','0','100','received','2026-10-28 14:28:29');
INSERT INTO `purchase_orders` (`id`,`stock_item_id`,`supplier_id`,`manager_id`,`order_group_id`,`quantity_ordered`,`status`,`created_at`) VALUES ('16','12','1','6','190','10','received','2026-10-28 20:57:35');
-- Table: purchase_receipts
DROP TABLE IF EXISTS `purchase_receipts`;
CREATE TABLE `purchase_receipts` (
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
INSERT INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('1','purchase-000009','222-121-223-AB','2026-10-27','Pesos','100.00','20.00','30.00','110.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Amoxicillin 250mg × 10 @ Pesos 10.00 = Pesos 100.00','[{\"item_id\":2,\"item_name\":\"Amoxicillin 250mg\",\"quantity\":10,\"unit_price\":10,\"line_total\":100}]','','../uploads/receipts/receipt_de57d8ec0e447391ca447eb7.png',NULL,NULL,NULL,NULL,NULL,'6','2026-10-28 08:19:39','2026-10-28 09:01:20');
INSERT INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('2','purchase-000008','adasda','2026-10-09','Pesos','1312313.00','0.20','0.30','123123.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','ffdff',NULL,'','../uploads/receipts/receipt_2b1ad9130591e75c76f260f4.png',NULL,NULL,NULL,NULL,NULL,'6','2026-10-28 08:22:38','2026-10-28 08:22:38');
INSERT INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('3','purchase-000006','aetgerger','2026-10-26','Pesos','0.00','0.20','0.30','0.10','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Amoxicillin 250mg × 30 @ Pesos 0.00 = Pesos 0.00','[{\"item_id\":2,\"item_name\":\"Amoxicillin 250mg\",\"quantity\":30,\"unit_price\":0,\"line_total\":0}]','Hello','../uploads/receipts/receipt_b265574bc94da2b18c77c46f.jpg',NULL,NULL,NULL,NULL,NULL,'9','2026-10-28 08:34:40','2026-11-13 12:40:50');
INSERT INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('9','519','ddgdd','2026-10-27','Pesos','40000.00','500.00','100.00','39600.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Paracetamol 500mg × 100 @ Pesos 200.00 = Pesos 20,000.00\nInsulin Vial 10ml × 100 @ Pesos 200.00 = Pesos 20,000.00','[{\"item_id\":1,\"item_name\":\"Paracetamol 500mg\",\"quantity\":100,\"unit_price\":200,\"line_total\":20000},{\"item_id\":6,\"item_name\":\"Insulin Vial 10ml\",\"quantity\":100,\"unit_price\":200,\"line_total\":20000}]','','../uploads/receipts/receipt_1962291cc5e1e81d1f016d54.png',NULL,NULL,NULL,NULL,NULL,'6','2026-10-28 09:05:50','2026-10-28 09:05:50');
INSERT INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('10','0','erhfh','2026-10-26','Pesos','260000.00','200.00','300.00','260100.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Bioflu × 20 @ Pesos 10,000.00 = Pesos 200,000.00\nParacetamol 500mg × 30 @ Pesos 2,000.00 = Pesos 60,000.00','[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":20,\"unit_price\":10000,\"line_total\":200000},{\"item_id\":1,\"item_name\":\"Paracetamol 500mg\",\"quantity\":30,\"unit_price\":2000,\"line_total\":60000}]','','../uploads/receipts/receipt_dad752c0d6cbb1f26eda5d1d.png',NULL,NULL,NULL,NULL,NULL,'6','2026-10-28 09:26:41','2026-10-28 09:26:41');
INSERT INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('13','2','ghgh','2026-10-29','Pesos','100000.00','200.00','100.00','99900.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Bioflu × 100 @ Pesos 1,000.00 = Pesos 100,000.00','[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":100,\"unit_price\":1000,\"line_total\":100000}]','','../uploads/receipts/receipt_c099da3ef40ab7af2df460b7.png',NULL,NULL,NULL,NULL,NULL,'6','2026-10-28 14:27:29','2026-10-28 14:27:29');
INSERT INTO `purchase_receipts` (`id`,`order_group_id`,`digital_receipt_no`,`transaction_date`,`currency`,`subtotal`,`discount_amount`,`tax_amount`,`total_amount`,`payment_method`,`received_by`,`seller_name`,`seller_address`,`buyer_name`,`buyer_address`,`items_description`,`items_json`,`notes`,`photo_path`,`invoice_path`,`invoice_original_name`,`invoice_mime_type`,`invoice_uploaded_by`,`invoice_uploaded_at`,`updated_by`,`created_at`,`updated_at`) VALUES ('14','190','244-242-121-ZC','2026-10-28','Pesos','2000.00','200.00','100.00','1900.00','cash','John Doe (Manager 1)','MedSupplyCo.','Sogod','PharmaCoop.','Libagon','Bioflu × 10 @ Pesos 200.00 = Pesos 2,000.00','[{\"item_id\":12,\"item_name\":\"Bioflu\",\"quantity\":10,\"unit_price\":200,\"line_total\":2000}]','','../uploads/receipts/receipt_9d02fc93dddf20d740544c57.png',NULL,NULL,NULL,NULL,NULL,'9','2026-10-28 21:13:26','2026-11-13 11:57:09');
-- Table: stock_batches
DROP TABLE IF EXISTS `stock_batches`;
CREATE TABLE `stock_batches` (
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
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('2','2',NULL,'BATCH - 1','2026-11-09','100','100','0','2026-10-28 09:43:38');
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('3','3',NULL,'OPENING-3',NULL,'66','30','0','2026-10-28 09:43:38');
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('6','6',NULL,'OPENING-6','2026-09-20','145','145','0','2026-10-28 09:43:38');
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('8','10',NULL,'BATCH - 1','2026-11-04','100','100','0','2026-10-28 09:43:38');
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('9','12',NULL,'BATCH-1','2026-10-30','20','20','0','2026-10-28 09:43:38');
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('16','12','14','BATCH-2','2026-11-11','100','0','1','2026-10-28 10:03:13');
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('17','12','15','BATCH - 3','2026-11-04','100','100','0','2026-10-28 14:29:35');
INSERT INTO `stock_batches` (`id`,`stock_item_id`,`purchase_order_id`,`batch_number`,`expiry_date`,`quantity_received`,`quantity_remaining`,`is_archived`,`received_at`) VALUES ('18','12','16','BATCH - 4','2026-10-28','10','10','0','2026-10-28 21:12:13');
-- Table: stock_items
DROP TABLE IF EXISTS `stock_items`;
CREATE TABLE `stock_items` (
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
INSERT INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('2','SKU-2292','Amoxicillin 250mg','Amoxicillin 250mg','Coamoxiclav','','5mg','100 tablets','Boxes','Boxes','100','74','1','80','2026-11-09','1');
INSERT INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('3','SKU-2293','Cough Syrup 120ml','Cough Syrup 120ml',NULL,NULL,NULL,NULL,NULL,NULL,'30','66','1','30',NULL,'3');
INSERT INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('6','SKU-2296','Insulin Vial 10ml','Insulin Vial 10ml',NULL,NULL,NULL,NULL,NULL,NULL,'145','100','1','20','2026-09-20','1');
INSERT INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('10','SKU-3350','Biogesic','Biogesic',NULL,NULL,NULL,NULL,NULL,NULL,'100','100','1','15','2026-11-04','3');
INSERT INTO `stock_items` (`id`,`sku`,`name`,`generic_name`,`brand_name`,`active_ingredient`,`dosage`,`specifications`,`packaging`,`pack_specification`,`quantity`,`supplier_quantity`,`manager_tracked`,`reorder_threshold`,`expiry_date`,`supplier_id`) VALUES ('12','SKU-3390','Bioflu','Bioflu',NULL,NULL,NULL,NULL,NULL,NULL,'130','90','1','10','2026-10-28','1');
-- Table: stock_log
DROP TABLE IF EXISTS `stock_log`;
CREATE TABLE `stock_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stock_item_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `stock_item_id` (`stock_item_id`),
  CONSTRAINT `stock_log_ibfk_1` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_items` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('2','10','Item added to inventory','2026-09-16 23:48:36');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('7','3','Received 60 units from PO #2','2026-09-30 15:13:02');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('8','2','Reorder threshold set to 80 units','2026-10-25 21:51:40');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('9','2','Expiry date updated to 2026-11-24','2026-10-25 22:11:09');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('10','6','Received 20 units from PO #7','2026-10-25 22:14:59');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('11','2','Received 30 units from PO #6','2026-10-25 22:15:07');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('12','2','Received 10 units from PO #9','2026-10-25 22:40:44');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('13','2','Quantity set to 100 units','2026-10-26 06:50:18');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('15','6','Received 100 units from PO #11','2026-10-28 09:04:52');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('16','12','Received 20 units from PO #12','2026-10-28 09:25:14');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('18','12','Batch BATCH-1 details updated','2026-10-28 09:59:40');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('19','12','Received 100 units from PO #14 into batch BATCH-2 (expires 2026-11-11)','2026-10-28 10:03:13');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('20','2','Batch BATCH - 1 details updated','2026-10-28 11:57:01');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('21','2','Batch BATCH - 1 details updated','2026-10-28 11:57:34');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('22','12','Batch BATCH-2 removed from active inventory; history retained','2026-10-28 14:22:01');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('23','12','Received 100 units from PO #15 into batch BATCH - 3 (expires 2026-11-04)','2026-10-28 14:29:35');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('24','12','Batch BATCH-1 details updated','2026-10-28 14:30:26');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('25','10','Batch BATCH - 1 details updated','2026-10-28 14:39:56');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('26','3','Quantity set to 31 units','2026-10-28 16:19:13');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('27','3','Quantity set to 30 units','2026-10-28 16:19:23');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('28','12','Received 10 units from PO #16 into batch BATCH - 4 (expires 2026-10-28)','2026-10-28 21:12:13');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('29','2','Quantity set to 100 units','2026-11-28 22:28:28');
INSERT INTO `stock_log` (`id`,`stock_item_id`,`message`,`logged_at`) VALUES ('30','2','Reorder threshold set to 80 units','2026-11-28 22:28:31');
-- Table: suppliers
DROP TABLE IF EXISTS `suppliers`;
CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `contact_phone` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO `suppliers` (`id`,`name`,`contact_email`,`contact_phone`) VALUES ('1','MedSupply Co.','orders@medsupply.example','+63 917 000 1111');
INSERT INTO `suppliers` (`id`,`name`,`contact_email`,`contact_phone`) VALUES ('2','SafeGuard Ltd.','sales@safeguard.example','+63 917 000 2222');
INSERT INTO `suppliers` (`id`,`name`,`contact_email`,`contact_phone`) VALUES ('3','PharmaDirect','hello@pharmadirect.example','+63 917 000 3333');
-- Table: system_settings
DROP TABLE IF EXISTS `system_settings`;
CREATE TABLE `system_settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO `system_settings` (`setting_key`,`setting_value`,`updated_at`) VALUES ('company_name','PharmaCoop.','2026-10-20 23:24:11');
INSERT INTO `system_settings` (`setting_key`,`setting_value`,`updated_at`) VALUES ('default_reorder_threshold','20','2026-11-13 11:39:53');
INSERT INTO `system_settings` (`setting_key`,`setting_value`,`updated_at`) VALUES ('expiry_warning_days','90','2026-11-13 11:39:53');
-- Table: transaction_records
DROP TABLE IF EXISTS `transaction_records`;
CREATE TABLE `transaction_records` (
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
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('1','1','acknowledgement','9',NULL,NULL,'2026-09-30 14:26:18');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('2','1','shipment','9',NULL,NULL,'2026-09-30 14:26:18');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('3','1','receipt','6','','','2026-09-30 14:30:50');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('4','5','acknowledgement','9','','','2026-09-30 14:35:36');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('5','5','shipment','9','','','2026-09-30 14:57:00');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('6','2','acknowledgement','10','','','2026-09-30 15:11:27');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('7','2','shipment','10','','','2026-09-30 15:11:52');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('8','5','receipt','6','2333-AM','','2026-09-30 15:12:25');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('9','2','receipt','6','44537-DF','','2026-09-30 15:13:02');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('10','6','acknowledgement','9','','','2026-10-25 22:14:18');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('11','7','acknowledgement','9','','','2026-10-25 22:14:19');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('12','6','shipment','9','','','2026-10-25 22:14:38');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('13','7','shipment','9','','','2026-10-25 22:14:39');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('14','7','receipt','6','ABCD','','2026-10-25 22:14:59');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('15','6','receipt','6','ABCD','','2026-10-25 22:15:07');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('16','9','acknowledgement','9','','','2026-10-25 22:40:09');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('17','9','shipment','9','','','2026-10-25 22:40:12');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('18','9','receipt','6','d','','2026-10-25 22:40:44');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('19','11','acknowledgement','9','','','2026-10-28 09:03:30');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('20','10','acknowledgement','9','','','2026-10-28 09:03:33');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('21','10','shipment','9','','','2026-10-28 09:04:29');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('22','11','shipment','9','','','2026-10-28 09:04:32');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('23','10','receipt','6','','','2026-10-28 09:04:50');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('24','11','receipt','6','','','2026-10-28 09:04:52');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('25','13','acknowledgement','9','','','2026-10-28 09:24:43');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('26','12','acknowledgement','9','','','2026-10-28 09:24:46');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('27','13','shipment','9','','','2026-10-28 09:25:00');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('28','12','shipment','9','','','2026-10-28 09:25:03');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('29','12','receipt','6','','','2026-10-28 09:25:14');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('30','13','receipt','6','','','2026-10-28 09:25:16');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('31','14','acknowledgement','9','','','2026-10-28 09:57:33');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('32','14','shipment','9','','','2026-10-28 09:57:37');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('33','14','receipt','6','','Received 100 units from PO #14 into batch BATCH-2 (expires 2026-11-11)','2026-10-28 10:03:13');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('34','15','acknowledgement','9','','','2026-10-28 14:28:54');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('35','15','shipment','9','','','2026-10-28 14:29:05');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('36','15','receipt','6','','Received 100 units from PO #15 into batch BATCH - 3 (expires 2026-11-04)','2026-10-28 14:29:35');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('37','16','acknowledgement','9','','','2026-10-28 20:58:19');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('38','16','shipment','9','','','2026-10-28 21:11:53');
INSERT INTO `transaction_records` (`id`,`purchase_order_id`,`record_type`,`recorded_by`,`reference_no`,`notes`,`recorded_at`) VALUES ('39','16','receipt','6','','Received 10 units from PO #16 into batch BATCH - 4 (expires 2026-10-28)','2026-10-28 21:12:13');
-- Table: users
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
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
INSERT INTO `users` (`id`,`username`,`full_name`,`phone`,`password`,`created_at`,`role`,`supplier_id`) VALUES ('1','admin',NULL,NULL,'$2b$10$1EqX76zTsQ0e7vt9fhB65uf8l8wk/QgceIgKT3Ca7u2il75pYEmHy','2026-08-19 22:31:28','Admin',NULL);
INSERT INTO `users` (`id`,`username`,`full_name`,`phone`,`password`,`created_at`,`role`,`supplier_id`) VALUES ('6','Manager 1','Manager 1','0999999999','$2y$10$rtjRTUOMIQkg8G2Eb4RSMeyCQYa7e4gUKHHMX32ChpJCOx.DC0rgK','2026-09-16 23:15:35','Manager',NULL);
INSERT INTO `users` (`id`,`username`,`full_name`,`phone`,`password`,`created_at`,`role`,`supplier_id`) VALUES ('9','MedSupply Co.',NULL,NULL,'$2y$10$RMLJ55mYu2uj6GQd1JcbA.ImVrCO3pruTR/5YZ3uDikVllE4Tpw5K','2026-09-28 21:41:53','Supplier','1');
INSERT INTO `users` (`id`,`username`,`full_name`,`phone`,`password`,`created_at`,`role`,`supplier_id`) VALUES ('10','PharmaDirect',NULL,NULL,'$2y$10$Nf.pJnaS6auz/O/uA5EdHOkmO3aOaf3xtVwbNR2nPFJ3kNkO/DRFe','2026-09-30 15:10:51','Supplier','3');

SET FOREIGN_KEY_CHECKS=1;
