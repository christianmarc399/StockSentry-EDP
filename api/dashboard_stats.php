<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store, no-cache, must-revalidate, max-age=0');
header('Pragma: no-cache');

if (!isset($_SESSION['user_id'], $_SESSION['role'])) {
    http_response_code(401);
    echo json_encode(['success' => false, 'message' => 'Authentication required.']);
    exit;
}

$role = (string)$_SESSION['role'];
if (!in_array($role, ['Admin', 'Manager', 'Supplier'], true)) {
    http_response_code(403);
    echo json_encode(['success' => false, 'message' => 'Access denied.']);
    exit;
}

require_once __DIR__ . '/../includes/db.php';

function dashboardCount($conn, $sql) {
    $result = $conn->query($sql);
    if (!$result) {
        throw new RuntimeException('Dashboard statistic query failed.');
    }
    $row = $result->fetch_assoc();
    return (int)($row['total'] ?? 0);
}

function dashboardRows($conn, $sql) {
    $result = $conn->query($sql);
    if (!$result) {
        throw new RuntimeException('Dashboard chart query failed.');
    }
    $rows = [];
    while ($row = $result->fetch_assoc()) {
        $rows[] = $row;
    }
    return $rows;
}

function dashboardSeries($rows, $labelKey, $valueKey) {
    $labels = [];
    $values = [];
    foreach ($rows as $row) {
        $labels[] = (string)($row[$labelKey] ?? 'Other');
        $values[] = (int)($row[$valueKey] ?? 0);
    }
    return ['labels' => $labels, 'values' => $values];
}

try {
    $stats = [];
    $charts = [];

    if ($role === 'Admin') {
        $stats = [
            'totalUsers' => dashboardCount($conn, 'SELECT COUNT(*) AS total FROM users'),
            'totalSuppliers' => dashboardCount($conn, 'SELECT COUNT(*) AS total FROM suppliers'),
            'loginAttempts' => dashboardCount($conn, 'SELECT COUNT(*) AS total FROM login_audit'),
            'activityCount' => dashboardCount($conn, 'SELECT COUNT(*) AS total FROM activity_log')
        ];
        $charts['accountsByRole'] = dashboardSeries(
            dashboardRows($conn, 'SELECT COALESCE(NULLIF(role, \'\'), \'Unsupported\') AS label, COUNT(*) AS total FROM users GROUP BY role ORDER BY role'),
            'label',
            'total'
        );
        $charts['activityByDay'] = dashboardSeries(
            dashboardRows($conn, "SELECT DATE(logged_at) AS label, COUNT(*) AS total FROM activity_log WHERE logged_at >= DATE_SUB(CURDATE(), INTERVAL 6 DAY) GROUP BY DATE(logged_at) ORDER BY DATE(logged_at)"),
            'label',
            'total'
        );
    } elseif ($role === 'Manager') {
        $expiryDays = max(0, min(3650, (int)getSetting($conn, 'expiry_warning_days', 90)));
        $stats = [
            'itemsTracked' => dashboardCount($conn, 'SELECT COUNT(*) AS total FROM stock_items WHERE manager_tracked = 1'),
            'lowStock' => dashboardCount($conn, 'SELECT COUNT(*) AS total FROM stock_items WHERE manager_tracked = 1 AND quantity <= reorder_threshold'),
            'expiring' => dashboardCount($conn, "SELECT COUNT(*) AS total FROM stock_batches sb JOIN stock_items si ON si.id = sb.stock_item_id WHERE si.manager_tracked = 1 AND sb.is_archived = 0 AND sb.quantity_remaining > 0 AND sb.expiry_date IS NOT NULL AND sb.expiry_date <= DATE_ADD(CURDATE(), INTERVAL {$expiryDays} DAY)"),
            'pendingPOs' => dashboardCount($conn, "SELECT COUNT(*) AS total FROM purchase_orders WHERE status = 'pending'")
        ];
        $tracked = $stats['itemsTracked'];
        $low = $stats['lowStock'];
        $charts['stockCondition'] = [
            'labels' => ['Low stock', 'Within threshold'],
            'values' => [$low, max(0, $tracked - $low)]
        ];
        $charts['batchExpiry'] = dashboardSeries(
            dashboardRows($conn, "SELECT CASE WHEN sb.expiry_date < CURDATE() THEN 'Expired' WHEN sb.expiry_date <= DATE_ADD(CURDATE(), INTERVAL {$expiryDays} DAY) THEN 'Expiring soon' ELSE 'Safe' END AS label, COUNT(*) AS total FROM stock_batches sb JOIN stock_items si ON si.id = sb.stock_item_id WHERE si.manager_tracked = 1 AND sb.is_archived = 0 AND sb.quantity_remaining > 0 AND sb.expiry_date IS NOT NULL GROUP BY label ORDER BY FIELD(label, 'Expired', 'Expiring soon', 'Safe')"),
            'label',
            'total'
        );
        $charts['purchaseOrders'] = dashboardSeries(
            dashboardRows($conn, "SELECT status AS label, COUNT(*) AS total FROM purchase_orders GROUP BY status ORDER BY FIELD(status, 'pending', 'sent', 'acknowledged', 'shipped', 'received', 'rejected')"),
            'label',
            'total'
        );
    } else {
        $supplierId = (int)($_SESSION['supplier_id'] ?? 0);
        if ($supplierId <= 0) {
            $stmt = $conn->prepare('SELECT supplier_id FROM users WHERE id = ? LIMIT 1');
            if (!$stmt) {
                throw new RuntimeException('Unable to resolve supplier account.');
            }
            $userId = (int)$_SESSION['user_id'];
            $stmt->bind_param('i', $userId);
            $stmt->execute();
            $supplierRow = $stmt->get_result()->fetch_assoc();
            $stmt->close();
            $supplierId = (int)($supplierRow['supplier_id'] ?? 0);
            $_SESSION['supplier_id'] = $supplierId;
        }

        $stmt = $conn->prepare("SELECT
            (SELECT COUNT(*) FROM purchase_orders WHERE supplier_id = ? AND status = 'sent') AS newOrders,
            (SELECT COUNT(*) FROM purchase_orders WHERE supplier_id = ? AND status IN ('acknowledged','shipped')) AS awaiting,
            (SELECT COUNT(*) FROM purchase_orders WHERE supplier_id = ? AND status = 'received' AND created_at >= DATE_FORMAT(CURDATE(), '%Y-%m-01')) AS completed,
            (SELECT COUNT(*) FROM stock_items WHERE supplier_id = ?) AS itemCount");
        if (!$stmt) {
            throw new RuntimeException('Unable to load supplier dashboard statistics.');
        }
        $stmt->bind_param('iiii', $supplierId, $supplierId, $supplierId, $supplierId);
        $stmt->execute();
        $row = $stmt->get_result()->fetch_assoc() ?: [];
        $stmt->close();
        $stats = [
            'newOrders' => (int)($row['newOrders'] ?? 0),
            'awaiting' => (int)($row['awaiting'] ?? 0),
            'completed' => (int)($row['completed'] ?? 0),
            'itemCount' => (int)($row['itemCount'] ?? 0)
        ];
        $stmt = $conn->prepare("SELECT status AS label, COUNT(*) AS total FROM purchase_orders WHERE supplier_id = ? GROUP BY status ORDER BY FIELD(status, 'pending', 'sent', 'acknowledged', 'shipped', 'received', 'rejected')");
        if (!$stmt) {
            throw new RuntimeException('Unable to load supplier order chart.');
        }
        $stmt->bind_param('i', $supplierId);
        $stmt->execute();
        $result = $stmt->get_result();
        $orderRows = [];
        while ($chartRow = $result->fetch_assoc()) {
            $orderRows[] = $chartRow;
        }
        $stmt->close();
        $charts['purchaseOrders'] = dashboardSeries($orderRows, 'label', 'total');
        $charts['catalogue'] = [
            'labels' => ['Items supplied'],
            'values' => [$stats['itemCount']]
        ];
    }

    echo json_encode([
        'success' => true,
        'role' => $role,
        'stats' => $stats,
        'charts' => $charts,
        'updated_at' => date('c')
    ]);
} catch (Throwable $error) {
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Dashboard statistics are temporarily unavailable.']);
}
