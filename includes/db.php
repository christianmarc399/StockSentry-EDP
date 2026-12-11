<?php

$host     = "localhost";
$dbUser   = "root";
$dbPass   = "";
$dbName   = "stocksentry_db";

$conn = new mysqli($host, $dbUser, $dbPass, $dbName);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
$conn->set_charset('utf8mb4');


function ensureAppSchema($conn) {
    
    $columns = @$conn->query("SHOW COLUMNS FROM users");
    $userCols = [];
    if ($columns) {
        while ($c = $columns->fetch_assoc()) $userCols[$c['Field']] = true;
    }
    if (!isset($userCols['supplier_id'])) {
        @$conn->query("ALTER TABLE users ADD COLUMN supplier_id INT NULL AFTER role");
    }
    if (!isset($userCols['full_name'])) {
        @$conn->query("ALTER TABLE users ADD COLUMN full_name VARCHAR(100) NULL AFTER username");
    }
    if (!isset($userCols['phone'])) {
        @$conn->query("ALTER TABLE users ADD COLUMN phone VARCHAR(30) NULL AFTER full_name");
    }
    $supplierIndexRes = @$conn->query("SHOW INDEX FROM users WHERE Key_name = 'idx_users_supplier_id'");
    if (!$supplierIndexRes || $supplierIndexRes->num_rows === 0) {
        @$conn->query("ALTER TABLE users ADD INDEX idx_users_supplier_id (supplier_id)");
    }

    
    $stockColsRes = @$conn->query("SHOW COLUMNS FROM stock_items");
    $stockCols = [];
    if ($stockColsRes) { while ($c = $stockColsRes->fetch_assoc()) $stockCols[$c['Field']] = true; }
    if (!isset($stockCols['supplier_quantity'])) {
        @$conn->query("ALTER TABLE stock_items ADD COLUMN supplier_quantity INT NOT NULL DEFAULT 0 AFTER quantity");
        
    }
    
    $packagingColumnAdded = !isset($stockCols['packaging']);
    $catalogColumns = [
        'generic_name' => "VARCHAR(150) NULL AFTER name",
        'brand_name' => "VARCHAR(150) NULL AFTER generic_name",
        'active_ingredient' => "VARCHAR(255) NULL AFTER brand_name",
        'dosage' => "VARCHAR(120) NULL AFTER active_ingredient",
        'specifications' => "VARCHAR(150) NULL AFTER dosage",
        'packaging' => "VARCHAR(120) NULL AFTER specifications",
        'pack_specification' => "VARCHAR(120) NULL AFTER packaging"
    ];
    foreach ($catalogColumns as $column => $definition) {
        if (!isset($stockCols[$column])) {
            @$conn->query("ALTER TABLE stock_items ADD COLUMN `$column` $definition");
        }
    }
    @$conn->query("UPDATE stock_items SET generic_name=name WHERE generic_name IS NULL OR generic_name=''");
    
    
    if ($packagingColumnAdded) {
        @$conn->query("UPDATE stock_items SET packaging=pack_specification WHERE (packaging IS NULL OR packaging='') AND pack_specification IS NOT NULL AND pack_specification<>''");
    }
    
    $receiptColsRes = @$conn->query("SHOW COLUMNS FROM purchase_receipts");
    $receiptCols = [];
    if ($receiptColsRes) { while ($rc = $receiptColsRes->fetch_assoc()) $receiptCols[$rc['Field']] = true; }
    $invoiceColumns = [
        'invoice_path' => "VARCHAR(255) NULL AFTER photo_path",
        'invoice_original_name' => "VARCHAR(255) NULL AFTER invoice_path",
        'invoice_mime_type' => "VARCHAR(100) NULL AFTER invoice_original_name",
        'invoice_uploaded_by' => "INT NULL AFTER invoice_mime_type",
        'invoice_uploaded_at' => "DATETIME NULL AFTER invoice_uploaded_by"
    ];
    foreach ($invoiceColumns as $column => $definition) {
        if (!isset($receiptCols[$column])) @$conn->query("ALTER TABLE purchase_receipts ADD COLUMN `$column` $definition");
    }
    
    @$conn->query("INSERT INTO system_settings (setting_key, setting_value) VALUES ('expiry_warning_days','90') ON DUPLICATE KEY UPDATE setting_value=IF(setting_value='14','90',setting_value)");
    @$conn->query("INSERT INTO system_settings (setting_key, setting_value) VALUES ('default_reorder_threshold','20') ON DUPLICATE KEY UPDATE setting_value=IF(setting_value='30','20',setting_value)");
    
    if (!isset($stockCols['manager_tracked'])) {
        @$conn->query("ALTER TABLE stock_items ADD COLUMN manager_tracked TINYINT(1) NOT NULL DEFAULT 1 AFTER supplier_quantity");
        
        @$conn->query("UPDATE stock_items si SET manager_tracked=0 WHERE si.quantity=0 AND si.supplier_quantity>0 AND si.supplier_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM purchase_orders po WHERE po.stock_item_id=si.id AND po.status='received')");
    }

    
    $statusCol = @$conn->query("SHOW COLUMNS FROM purchase_orders LIKE 'status'");
    if ($statusCol && ($status = $statusCol->fetch_assoc())) {
        $type = strtolower((string)$status['Type']);
        if (strpos($type, "'acknowledged'") === false || strpos($type, "'shipped'") === false || strpos($type, "'rejected'") === false) {
            @$conn->query("ALTER TABLE purchase_orders MODIFY status ENUM('pending','sent','acknowledged','shipped','received','rejected') DEFAULT 'pending'");
        }
    }

    
    $poColsRes = @$conn->query("SHOW COLUMNS FROM purchase_orders");
    $poCols = [];
    if ($poColsRes) {
        while ($c = $poColsRes->fetch_assoc()) $poCols[$c['Field']] = true;
    }
    if (!isset($poCols['manager_id'])) {
        @$conn->query("ALTER TABLE purchase_orders ADD COLUMN manager_id INT NULL AFTER supplier_id");
    }

    $managerIndexRes = @$conn->query("SHOW INDEX FROM purchase_orders WHERE Key_name = 'idx_purchase_orders_manager_id'");
    if (!$managerIndexRes || $managerIndexRes->num_rows === 0) {
        @$conn->query("ALTER TABLE purchase_orders ADD INDEX idx_purchase_orders_manager_id (manager_id)");
    }

    
    
    @$conn->query("CREATE TABLE IF NOT EXISTS notifications (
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
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");

    
    
    @$conn->query("CREATE TABLE IF NOT EXISTS manager_stock_alert_state (
        user_id INT NOT NULL,
        stock_item_id INT NOT NULL,
        is_active TINYINT(1) NOT NULL DEFAULT 0,
        updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        PRIMARY KEY (user_id, stock_item_id)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");

    
    $poGroupRes = @$conn->query("SHOW COLUMNS FROM purchase_orders LIKE 'order_group_id'");
    if (!$poGroupRes || $poGroupRes->num_rows === 0) @$conn->query("ALTER TABLE purchase_orders ADD COLUMN order_group_id CHAR(36) NULL AFTER manager_id");
    @$conn->query("CREATE TABLE IF NOT EXISTS purchase_receipts (
        id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
        order_group_id CHAR(36) NOT NULL,
        digital_receipt_no VARCHAR(100) NULL,
        transaction_date DATE NULL,
        currency VARCHAR(10) NOT NULL DEFAULT 'PHP',
        subtotal DECIMAL(12,2) NOT NULL DEFAULT 0,
        discount_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
        tax_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
        total_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
        payment_method VARCHAR(80) NULL,
        received_by VARCHAR(120) NULL,
        seller_name VARCHAR(150) NULL,
        seller_address VARCHAR(255) NULL,
        buyer_name VARCHAR(150) NULL,
        buyer_address VARCHAR(255) NULL,
        items_description TEXT NULL,
        notes TEXT NULL,
        photo_path VARCHAR(255) NULL,
        updated_by INT NULL,
        created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        UNIQUE KEY uq_purchase_receipt_group (order_group_id)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");

    
    
    $receiptItemColsRes = @$conn->query("SHOW COLUMNS FROM purchase_receipts LIKE 'items_json'");
    if (!$receiptItemColsRes || $receiptItemColsRes->num_rows === 0) {
        @$conn->query("ALTER TABLE purchase_receipts ADD COLUMN items_json LONGTEXT NULL AFTER items_description");
    }

    @$conn->query("CREATE TABLE IF NOT EXISTS stock_batches (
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
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");
    
    $batchColsRes = @$conn->query("SHOW COLUMNS FROM stock_batches");
    $batchCols = [];
    if ($batchColsRes) { while ($bc = $batchColsRes->fetch_assoc()) $batchCols[$bc['Field']] = true; }
    if (!isset($batchCols['is_archived'])) {
        @$conn->query("ALTER TABLE stock_batches ADD COLUMN is_archived TINYINT(1) NOT NULL DEFAULT 0 AFTER quantity_remaining");
    }
    
    
    @$conn->query("INSERT INTO stock_batches (stock_item_id,purchase_order_id,batch_number,expiry_date,quantity_received,quantity_remaining)
        SELECT si.id,NULL,CONCAT('OPENING-',si.id),si.expiry_date,si.quantity,si.quantity
        FROM stock_items si
        WHERE si.manager_tracked=1 AND si.quantity>0
          AND NOT EXISTS (SELECT 1 FROM stock_batches sb WHERE sb.stock_item_id=si.id)");
    
    @$conn->query("DELETE FROM system_settings WHERE setting_key = 'auto_order_enabled'");

    
    @$conn->query("CREATE TABLE IF NOT EXISTS transaction_records (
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
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci");
}
ensureAppSchema($conn);

function getSetting($conn, $key, $default) {
    $safe = $conn->real_escape_string($key);
    $res = @$conn->query("SELECT setting_value FROM system_settings WHERE setting_key = '$safe' LIMIT 1");
    if ($res && $res->num_rows > 0) {
        return $res->fetch_assoc()['setting_value'];
    }
    return $default;
}

function notifyUser($conn, $userId, $title, $message, $type = 'info', $poId = null) {
    $userId = (int)$userId;
    if ($userId <= 0) return;
    $stmt = $conn->prepare("INSERT INTO notifications (user_id, title, message, type, related_po_id) VALUES (?, ?, ?, ?, ?)");
    if (!$stmt) return;
    $stmt->bind_param("isssi", $userId, $title, $message, $type, $poId);
    $stmt->execute();
    $stmt->close();
}


function syncBatchExpiryNotifications($conn, $userId, $warningDays = 14) {
    $userId = (int)$userId;
    $warningDays = max(0, min(3650, (int)$warningDays));
    if ($userId <= 0) return;

    
    
    $sql = "SELECT sb.id, sb.batch_number, sb.expiry_date, sb.quantity_remaining,
                   COALESCE(NULLIF(si.brand_name,''), NULLIF(si.generic_name,''), si.name) AS item_name, DATEDIFF(sb.expiry_date, CURDATE()) AS days_left
            FROM stock_batches sb JOIN stock_items si ON si.id = sb.stock_item_id
            WHERE si.manager_tracked=1 AND sb.is_archived=0 AND sb.quantity_remaining>0
              AND sb.expiry_date IS NOT NULL
            ORDER BY sb.expiry_date ASC";
    $rows = @$conn->query($sql);
    if (!$rows) return;

    while ($b = $rows->fetch_assoc()) {
        $batchId = (int)$b['id'];
        $expiryDate = (string)$b['expiry_date'];
        $days = (int)$b['days_left'];
        $title = ($days < 0 ? 'Batch Expired' : ($days === 0 ? 'Batch Expires Today' : 'Batch Expiry Warning')) . ' · #' . $batchId;
        $when = $days < 0 ? abs($days) . ' day(s) ago' : ($days === 0 ? 'today' : 'in ' . $days . ' day(s)');
        $message = $b['item_name'] . ' — Batch: ' . $b['batch_number'] . ($days < 0 ? ' expired ' : ' expires ') . $when . ' (' . $expiryDate . '). ' . (int)$b['quantity_remaining'] . ' unit(s) remain.';
        $titleLike = '%· #' . $batchId;
        $existing = $conn->prepare("SELECT id,title,message,is_read FROM notifications WHERE user_id=? AND title LIKE ? ORDER BY id DESC");
        if (!$existing) continue;
        $existing->bind_param('is', $userId, $titleLike);
        $existing->execute();
        $result = $existing->get_result();
        $currentFound = false;
        while ($n = $result->fetch_assoc()) {
            $notificationId = (int)$n['id'];
            $oldMessage = (string)$n['message'];
            
            $cleanMessage = preg_replace('/\[batch:\d+;expiry:\d{4}-\d{2}-\d{2}\]\s*/', '', $oldMessage);
            $hasCurrentDate = strpos($cleanMessage, '(' . $expiryDate . ')') !== false;

            if ($hasCurrentDate && !$currentFound) {
                
                $update = $conn->prepare("UPDATE notifications SET title=?, message=? WHERE id=?");
                if ($update) { $update->bind_param('ssi', $title, $message, $notificationId); $update->execute(); $update->close(); }
                $currentFound = true;
            } else {
                
                
                $update = $conn->prepare("UPDATE notifications SET message=?, is_read=1 WHERE id=?");
                if ($update) { $update->bind_param('si', $cleanMessage, $notificationId); $update->execute(); $update->close(); }
            }
        }
        $existing->close();

        
        if (!$currentFound && $days <= $warningDays) {
            notifyUser($conn, $userId, $title, $message, 'warning', null);
        }
    }
}


function syncManagerStockNotifications($conn, $userId) {
    $userId = (int)$userId;
    if ($userId <= 0) return;

    
    
    $legacy = @$conn->query("SELECT id,title,message,created_at FROM notifications WHERE user_id=$userId AND title LIKE 'Low Stock Warning%' ORDER BY created_at DESC, id DESC");
    $seenItems = [];
    if ($legacy) {
        while ($n = $legacy->fetch_assoc()) {
            if (!preg_match('/\[stock-item:(\d+)\]/', (string)$n['message'], $match)) continue;
            $itemId = (int)$match[1];
            $itemStmt = $conn->prepare("SELECT COALESCE(NULLIF(brand_name,''), NULLIF(generic_name,''), name) AS name, quantity, reorder_threshold FROM stock_items WHERE id=? LIMIT 1");
            if (!$itemStmt) continue;
            $itemStmt->bind_param('i', $itemId); $itemStmt->execute();
            $itemData = $itemStmt->get_result()->fetch_assoc(); $itemStmt->close();
            if (!$itemData) continue;
            $cleanTitle = 'Low Stock Warning: ' . $itemData['name'];
            $cleanMessage = $itemData['name'] . ' has ' . (int)$itemData['quantity'] . ' units remaining. Low-stock threshold: ' . (int)$itemData['reorder_threshold'] . ' units.';
            $update = $conn->prepare("UPDATE notifications SET title=?, message=? WHERE id=?");
            if ($update) { $nid=(int)$n['id']; $update->bind_param('ssi',$cleanTitle,$cleanMessage,$nid); $update->execute(); $update->close(); }
            
            
            if (isset($seenItems[$itemId])) {
                $mark = $conn->prepare("UPDATE notifications SET is_read=1 WHERE id=? AND user_id=?");
                if ($mark) { $nid=(int)$n['id']; $mark->bind_param('ii',$nid,$userId); $mark->execute(); $mark->close(); }
            } else {
                $seenItems[$itemId] = true;
            }
        }
    }

    
    
    // Older low-stock notices were saved with the generic name; refresh them to the brand name.
    $renamed = @$conn->query("SELECT name, COALESCE(NULLIF(brand_name,''), NULLIF(generic_name,''), name) AS display_name FROM stock_items WHERE COALESCE(NULLIF(brand_name,''), NULLIF(generic_name,''), name) <> name");
    if ($renamed) {
        $renameStmt = $conn->prepare("UPDATE notifications SET title=?, message=REPLACE(message, ?, ?) WHERE user_id=? AND title=?");
        if ($renameStmt) {
            while ($r = $renamed->fetch_assoc()) {
                $oldName = (string)$r['name']; $newName = (string)$r['display_name'];
                $newTitle = 'Low Stock Warning: ' . $newName; $oldTitle = 'Low Stock Warning: ' . $oldName;
                $renameStmt->bind_param('sssis', $newTitle, $oldName, $newName, $userId, $oldTitle);
                $renameStmt->execute();
            }
            $renameStmt->close();
        }
    }

    $recovered = @$conn->query("SELECT id,COALESCE(NULLIF(brand_name,''), NULLIF(generic_name,''), name) AS name FROM stock_items WHERE manager_tracked=1 AND quantity > reorder_threshold");
    if ($recovered) {
        $closeState = $conn->prepare("INSERT INTO manager_stock_alert_state (user_id,stock_item_id,is_active) VALUES (?, ?, 0) ON DUPLICATE KEY UPDATE is_active=0");
        $closeNotices = $conn->prepare("UPDATE notifications SET is_read=1 WHERE user_id=? AND title LIKE ? AND is_read=0");
        while ($item = $recovered->fetch_assoc()) {
            $itemId=(int)$item['id'];
            if ($closeState) { $closeState->bind_param('ii',$userId,$itemId); $closeState->execute(); }
            if ($closeNotices) { $pattern='Low Stock Warning: ' . $item['name']; $closeNotices->bind_param('is',$userId,$pattern); $closeNotices->execute(); }
        }
        if ($closeState) $closeState->close();
        if ($closeNotices) $closeNotices->close();
    }

    $rows = @$conn->query("SELECT id,COALESCE(NULLIF(brand_name,''), NULLIF(generic_name,''), name) AS name,quantity,reorder_threshold FROM stock_items WHERE manager_tracked=1 AND quantity <= reorder_threshold ORDER BY quantity ASC");
    if (!$rows) return;
    while ($item = $rows->fetch_assoc()) {
        $itemId = (int)$item['id'];
        $state = $conn->prepare("SELECT is_active FROM manager_stock_alert_state WHERE user_id=? AND stock_item_id=? LIMIT 1");
        if (!$state) continue;
        $state->bind_param('ii',$userId,$itemId); $state->execute();
        $stateRow=$state->get_result()->fetch_assoc(); $state->close();
        if ($stateRow && (int)$stateRow['is_active'] === 1) continue;

        $title = 'Low Stock Warning: ' . $item['name'];
        $message = $item['name'] . ' has ' . (int)$item['quantity'] . ' units remaining. Low-stock threshold: ' . (int)$item['reorder_threshold'] . ' units.';
        notifyUser($conn, $userId, $title, $message, 'warning', null);
        $activate = $conn->prepare("INSERT INTO manager_stock_alert_state (user_id,stock_item_id,is_active) VALUES (?, ?, 1) ON DUPLICATE KEY UPDATE is_active=1");
        if ($activate) { $activate->bind_param('ii',$userId,$itemId); $activate->execute(); $activate->close(); }
    }
}

function notifyRole($conn, $role, $title, $message, $type = 'info', $poId = null, $excludeUserId = 0) {
    $stmt = $conn->prepare("SELECT id FROM users WHERE role = ? AND id <> ?");
    if (!$stmt) return;
    $excludeUserId = (int)$excludeUserId;
    $stmt->bind_param("si", $role, $excludeUserId);
    $stmt->execute();
    $result = $stmt->get_result();
    while ($row = $result->fetch_assoc()) {
        notifyUser($conn, (int)$row['id'], $title, $message, $type, $poId);
    }
    $stmt->close();
}

function notifySupplier($conn, $supplierId, $title, $message, $type = 'info', $poId = null, $excludeUserId = 0) {
    $stmt = $conn->prepare("SELECT id FROM users WHERE role = 'Supplier' AND supplier_id = ? AND id <> ?");
    if (!$stmt) return;
    $supplierId = (int)$supplierId;
    $excludeUserId = (int)$excludeUserId;
    $stmt->bind_param("ii", $supplierId, $excludeUserId);
    $stmt->execute();
    $result = $stmt->get_result();
    while ($row = $result->fetch_assoc()) {
        notifyUser($conn, (int)$row['id'], $title, $message, $type, $poId);
    }
    $stmt->close();
}

function recordTransaction($conn, $poId, $type, $recordedBy, $referenceNo = '', $notes = '') {
    $allowed = ['acknowledgement', 'shipment', 'receipt'];
    if ($poId <= 0 || !in_array($type, $allowed, true) || $recordedBy <= 0) return false;

    
    $check = $conn->prepare("SELECT id FROM transaction_records WHERE purchase_order_id = ? AND record_type = ? LIMIT 1");
    if (!$check) return false;
    $check->bind_param('is', $poId, $type);
    $check->execute();
    $exists = $check->get_result()->num_rows > 0;
    $check->close();
    if ($exists) return true;

    $referenceNo = trim((string)$referenceNo);
    $notes = trim((string)$notes);
    $stmt = $conn->prepare("INSERT INTO transaction_records (purchase_order_id, record_type, recorded_by, reference_no, notes) VALUES (?, ?, ?, ?, ?)");
    if (!$stmt) return false;
    $stmt->bind_param('isiss', $poId, $type, $recordedBy, $referenceNo, $notes);
    $ok = $stmt->execute();
    $stmt->close();
    return $ok;
}

function getCompanyName($conn) {
    return (string)getSetting($conn, 'company_name', 'StockSentry');
}

function logActivity($conn, $action, $details) {
    $username = $_SESSION['username'] ?? 'unknown';
    $role     = $_SESSION['role'] ?? 'Unknown';
    $stmt = $conn->prepare("INSERT INTO activity_log (username, role, action, details) VALUES (?, ?, ?, ?)");
    if ($stmt) {
        $stmt->bind_param("ssss", $username, $role, $action, $details);
        $stmt->execute();
        $stmt->close();
    }

    
    
    if ($role !== 'Admin') {
        notifyRole($conn, 'Admin', 'System activity', $details, 'info', null, (int)($_SESSION['user_id'] ?? 0));
    }
}
