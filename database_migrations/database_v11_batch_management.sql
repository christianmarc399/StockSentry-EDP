SET @ss_db := DATABASE();
SET @ss_has_archived := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=@ss_db AND TABLE_NAME='stock_batches' AND COLUMN_NAME='is_archived');
SET @ss_sql := IF(@ss_has_archived=0, 'ALTER TABLE stock_batches ADD COLUMN is_archived TINYINT(1) NOT NULL DEFAULT 0 AFTER quantity_remaining', 'SELECT 1');
PREPARE ss_stmt FROM @ss_sql; EXECUTE ss_stmt; DEALLOCATE PREPARE ss_stmt;
SET @ss_has_idx := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA=@ss_db AND TABLE_NAME='stock_batches' AND INDEX_NAME='idx_stock_batch_active_expiry');
SET @ss_sql := IF(@ss_has_idx=0, 'CREATE INDEX idx_stock_batch_active_expiry ON stock_batches (is_archived, expiry_date, quantity_remaining)', 'SELECT 1');
PREPARE ss_stmt FROM @ss_sql; EXECUTE ss_stmt; DEALLOCATE PREPARE ss_stmt;
