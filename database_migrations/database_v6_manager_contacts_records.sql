USE stocksentry_db;

ALTER TABLE users
  ADD COLUMN IF NOT EXISTS full_name VARCHAR(100) NULL AFTER username,
  ADD COLUMN IF NOT EXISTS phone VARCHAR(30) NULL AFTER full_name;

ALTER TABLE purchase_orders
  ADD COLUMN IF NOT EXISTS manager_id INT NULL AFTER supplier_id;

ALTER TABLE purchase_orders
  ADD INDEX IF NOT EXISTS idx_purchase_orders_manager_id (manager_id);

CREATE TABLE IF NOT EXISTS transaction_records (
  id INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  purchase_order_id INT(11) NOT NULL,
  record_type ENUM('acknowledgement','shipment','receipt') NOT NULL,
  recorded_by INT(11) NOT NULL,
  reference_no VARCHAR(60) NULL,
  notes VARCHAR(255) NULL,
  recorded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_transaction_po (purchase_order_id),
  INDEX idx_transaction_type (record_type),
  INDEX idx_transaction_recorded_by (recorded_by)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO transaction_records (purchase_order_id, record_type, recorded_by)
SELECT po.id, 'acknowledgement', u.id
FROM purchase_orders po
JOIN users u ON u.role = 'Supplier' AND u.supplier_id = po.supplier_id
WHERE po.status IN ('acknowledged','shipped','received')
  AND NOT EXISTS (
    SELECT 1 FROM transaction_records tr
    WHERE tr.purchase_order_id = po.id AND tr.record_type = 'acknowledgement'
  );

INSERT INTO transaction_records (purchase_order_id, record_type, recorded_by)
SELECT po.id, 'shipment', u.id
FROM purchase_orders po
JOIN users u ON u.role = 'Supplier' AND u.supplier_id = po.supplier_id
WHERE po.status IN ('shipped','received')
  AND NOT EXISTS (
    SELECT 1 FROM transaction_records tr
    WHERE tr.purchase_order_id = po.id AND tr.record_type = 'shipment'
  );
