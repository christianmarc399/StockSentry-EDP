USE stocksentry_db;

ALTER TABLE users ADD COLUMN IF NOT EXISTS supplier_id INT NULL AFTER role;
ALTER TABLE users ADD INDEX idx_users_supplier_id (supplier_id);

ALTER TABLE purchase_orders MODIFY status ENUM('pending','sent','acknowledged','shipped','received') DEFAULT 'pending';

CREATE TABLE IF NOT EXISTS notifications (
  id INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id INT(11) NOT NULL,
  title VARCHAR(120) NOT NULL,
  message VARCHAR(255) NOT NULL,
  type VARCHAR(20) NOT NULL DEFAULT 'info',
  related_po_id INT(11) NULL,
  is_read TINYINT(1) NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_notifications_user_read (user_id, is_read),
  INDEX idx_notifications_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
