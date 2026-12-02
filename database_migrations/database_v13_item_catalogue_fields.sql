ALTER TABLE stock_items
  ADD COLUMN dosage VARCHAR(120) NULL AFTER active_ingredient,
  ADD COLUMN specifications VARCHAR(150) NULL AFTER dosage,
  ADD COLUMN packaging VARCHAR(120) NULL AFTER specifications;
UPDATE stock_items
SET packaging = pack_specification
WHERE (packaging IS NULL OR packaging = '')
  AND pack_specification IS NOT NULL
  AND pack_specification <> '';
