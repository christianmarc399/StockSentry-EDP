ALTER TABLE stock_items
  ADD COLUMN generic_name VARCHAR(150) NULL AFTER name,
  ADD COLUMN brand_name VARCHAR(150) NULL AFTER generic_name,
  ADD COLUMN active_ingredient VARCHAR(255) NULL AFTER brand_name,
  ADD COLUMN pack_specification VARCHAR(120) NULL AFTER active_ingredient;

UPDATE stock_items SET generic_name=name WHERE generic_name IS NULL OR generic_name='';

ALTER TABLE purchase_receipts
  ADD COLUMN invoice_path VARCHAR(255) NULL AFTER photo_path,
  ADD COLUMN invoice_original_name VARCHAR(255) NULL AFTER invoice_path,
  ADD COLUMN invoice_mime_type VARCHAR(100) NULL AFTER invoice_original_name,
  ADD COLUMN invoice_uploaded_by INT NULL AFTER invoice_mime_type,
  ADD COLUMN invoice_uploaded_at DATETIME NULL AFTER invoice_uploaded_by;
UPDATE system_settings SET setting_value='90'
WHERE setting_key='expiry_warning_days' AND setting_value='14';
INSERT INTO system_settings (setting_key, setting_value)
VALUES ('expiry_warning_days','90')
ON DUPLICATE KEY UPDATE setting_value=IF(setting_value='', '90', setting_value);
UPDATE system_settings SET setting_value='20'
WHERE setting_key='default_reorder_threshold' AND setting_value='30';
INSERT INTO system_settings (setting_key, setting_value)
VALUES ('default_reorder_threshold','20')
ON DUPLICATE KEY UPDATE setting_value=IF(setting_value='', '20', setting_value);
