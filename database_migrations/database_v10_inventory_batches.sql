CREATE TABLE IF NOT EXISTS stock_batches (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    stock_item_id INT NOT NULL,
    purchase_order_id INT NULL,
    batch_number VARCHAR(100) NOT NULL,
    expiry_date DATE NULL,
    quantity_received INT NOT NULL,
    quantity_remaining INT NOT NULL,
    received_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_stock_batch_po (purchase_order_id),
    INDEX idx_stock_batch_item (stock_item_id),
    INDEX idx_stock_batch_expiry (expiry_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
INSERT INTO stock_batches (stock_item_id,purchase_order_id,batch_number,expiry_date,quantity_received,quantity_remaining)
SELECT si.id,NULL,CONCAT('OPENING-',si.id),si.expiry_date,si.quantity,si.quantity FROM stock_items si
WHERE si.manager_tracked=1 AND si.quantity>0 AND NOT EXISTS (SELECT 1 FROM stock_batches sb WHERE sb.stock_item_id=si.id);
DELETE FROM system_settings WHERE setting_key = 'auto_order_enabled';
