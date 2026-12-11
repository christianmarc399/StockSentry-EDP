<?php
$allowedRoles = ['Admin', 'Manager', 'Supplier'];
require_once 'includes/auth_check.php';
require_once 'includes/db.php';

$activePage = 'Notifications';
$userId = (int)$_SESSION['user_id'];
if (($_SESSION['role'] ?? '') === 'Manager') {
    syncBatchExpiryNotifications($conn, $userId, (int)getSetting($conn, 'expiry_warning_days', 90));
    syncManagerStockNotifications($conn, $userId);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';
    if ($action === 'read') {
        $stmt = $conn->prepare("UPDATE notifications SET is_read = 1 WHERE id = ? AND user_id = ?");
        $id = (int)($_POST['id'] ?? 0);
        $stmt->bind_param('ii', $id, $userId); $stmt->execute(); $stmt->close();
    } elseif ($action === 'read_all') {
        $stmt = $conn->prepare("UPDATE notifications SET is_read = 1 WHERE user_id = ?");
        $stmt->bind_param('i', $userId); $stmt->execute(); $stmt->close();
    }
    header('Location: notifications.php'); exit;
}

$notifications = $conn->query("SELECT n.*, si.name AS related_item_name, si.generic_name AS related_generic_name, si.brand_name AS related_brand_name FROM notifications n LEFT JOIN purchase_orders po ON po.id = n.related_po_id LEFT JOIN stock_items si ON si.id = po.stock_item_id WHERE n.user_id = $userId ORDER BY n.created_at DESC LIMIT 100");
$unread = $conn->query("SELECT COUNT(*) c FROM notifications WHERE user_id = $userId AND is_read = 0")->fetch_assoc()['c'];

$role = $_SESSION['role'] ?? ''; 
$navFile = $role === 'Admin' ? 'includes/nav_admin.php' : ($role === 'Manager' ? 'includes/nav_manager.php' : 'includes/nav_supplier.php');
?>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StockSentry — Notifications</title><link rel="stylesheet" href="assets/css/style.css?v=24">
</head><body>
<?php require $navFile; ?>
<div class="app-header"><h1>Notifications</h1><p>Updates that matter to your role and the orders you are involved with.</p></div>
<div class="toolbar"><span><?php if ((int)$unread > 0): ?><strong><?php echo (int)$unread; ?></strong> unread<?php else: ?>No unread notifications<?php endif; ?></span>
<form method="POST"><input type="hidden" name="action" value="read_all"><button class="btn-mini btn-mini-outline" type="submit">Mark all as read</button></form></div>
<div class="notification-list">
<?php if ($notifications->num_rows === 0): ?><div class="empty-state">You're all caught up. No notifications yet.</div>
<?php else: while ($n = $notifications->fetch_assoc()): ?>
  <div class="notification-card <?php echo $n['is_read'] ? '' : 'unread'; ?>">
    <div class="notification-card__icon <?php echo htmlspecialchars($n['type']); ?>"></div>
    <div class="notification-card__body"><div class="notification-card__top"><strong><?php echo htmlspecialchars($n['title']); ?></strong><span><?php echo htmlspecialchars($n['created_at']); ?></span></div><?php $notificationMessage = $n['message']; if (!empty($n['related_brand_name']) && strpos($notificationMessage, $n['related_brand_name']) === false) { $oldItemNames = array_unique(array_filter([$n['related_generic_name'] ?? '', $n['related_item_name'] ?? ''])); usort($oldItemNames, function($a, $b) { return strlen($b) - strlen($a); }); foreach ($oldItemNames as $oldItemName) { if ($oldItemName !== $n['related_brand_name']) $notificationMessage = str_replace($oldItemName, $n['related_brand_name'], $notificationMessage); } } ?><p><?php echo htmlspecialchars($notificationMessage); ?></p>
      <?php if (!$n['is_read']): ?><form method="POST"><input type="hidden" name="action" value="read"><input type="hidden" name="id" value="<?php echo (int)$n['id']; ?>"><button class="btn-mini btn-mini-outline" type="submit">Mark read</button></form><?php endif; ?>
    </div>
  </div>
<?php endwhile; endif; ?>
</div>
<?php require 'includes/nav_end.php'; ?>
</body></html>
