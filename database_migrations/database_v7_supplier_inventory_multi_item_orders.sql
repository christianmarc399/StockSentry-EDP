ALTER TABLE stock_items ADD COLUMN supplier_quantity INT NOT NULL DEFAULT 0 AFTER quantity;
ALTER TABLE purchase_orders MODIFY status ENUM('pending','sent','acknowledged','shipped','received','rejected') DEFAULT 'pending';
