<?php

$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Dashboard';
$expiryDays = (int)getSetting($conn, 'expiry_warning_days', 90);
syncBatchExpiryNotifications($conn, (int)$_SESSION['user_id'], $expiryDays);
syncManagerStockNotifications($conn, (int)$_SESSION['user_id']);

$itemsTracked = $conn->query("SELECT COUNT(*) AS c FROM stock_items WHERE manager_tracked=1")->fetch_assoc()['c'];
$lowStock     = $conn->query("SELECT COUNT(*) AS c FROM stock_items WHERE manager_tracked=1 AND quantity <= reorder_threshold")->fetch_assoc()['c'];
$expiring     = $conn->query("SELECT COUNT(*) c FROM stock_batches sb JOIN stock_items si ON si.id=sb.stock_item_id WHERE si.manager_tracked=1 AND sb.is_archived=0 AND sb.quantity_remaining>0 AND sb.expiry_date IS NOT NULL AND sb.expiry_date <= DATE_ADD(CURDATE(), INTERVAL $expiryDays DAY)")->fetch_assoc()['c'];
$pendingPOs   = $conn->query("SELECT COUNT(*) AS c FROM purchase_orders WHERE status = 'pending'")->fetch_assoc()['c'];

$alerts = $conn->query("
    SELECT id, name, 'low' AS kind, quantity, reorder_threshold, NULL AS expiry_date
    FROM stock_items WHERE manager_tracked=1 AND quantity <= reorder_threshold
    UNION ALL
    SELECT si.id, CONCAT(si.name, ' — Batch ', sb.batch_number) AS name, 'expiring' AS kind, sb.quantity_remaining, NULL, sb.expiry_date
    FROM stock_batches sb JOIN stock_items si ON si.id=sb.stock_item_id WHERE si.manager_tracked=1 AND sb.is_archived=0 AND sb.quantity_remaining>0 AND sb.expiry_date IS NOT NULL AND sb.expiry_date <= DATE_ADD(CURDATE(), INTERVAL $expiryDays DAY)
    UNION ALL
    SELECT si.id, si.name, 'expiring' AS kind, NULL, NULL, si.expiry_date
    FROM stock_items si WHERE si.manager_tracked=1 AND si.expiry_date IS NOT NULL AND si.expiry_date <= DATE_ADD(CURDATE(), INTERVAL $expiryDays DAY) AND NOT EXISTS (SELECT 1 FROM stock_batches sb WHERE sb.stock_item_id=si.id)
    LIMIT 6
");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Manager Dashboard</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_manager.php'; ?>

  <div class="app-header">
    <h1>Dashboard</h1>
    <p>Snapshot of stock health, alerts, and pending approvals</p>
  </div>

  <div class="stat-grid">
    <div class="stat-tile"><span class="stat-tile__label">Items Tracked</span><span class="stat-tile__value"><?php echo $itemsTracked; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Low Stock</span><span class="stat-tile__value"><?php echo $lowStock; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Expiring Soon</span><span class="stat-tile__value"><?php echo $expiring; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Awaiting Approval</span><span class="stat-tile__value"><?php echo $pendingPOs; ?></span></div>
  </div>
<h2 class="section-title">Recent Alerts</h2>
  <div class="table-frame">
  <table class="data-table">
    <thead><tr><th>Item</th><th>Reason</th><th>Action</th></tr></thead>
    <tbody>
      <?php if ($alerts->num_rows === 0): ?>
        <tr><td colspan="3">No active alerts right now.</td></tr>
      <?php else: while ($row = $alerts->fetch_assoc()): ?>
        <tr>
          <td><?php echo htmlspecialchars($row['name']); ?></td>
          <td>
            <?php if ($row['kind'] === 'low'): ?>
              <span class="tag tag-status tag-status-low">LOW STOCK</span> <?php echo (int)$row['quantity']; ?> / <?php echo (int)$row['reorder_threshold']; ?> units
            <?php else: ?>
              <span class="tag tag-status tag-status-expiring">EXPIRING</span> Expires <?php echo htmlspecialchars($row['expiry_date']); ?>
            <?php endif; ?>
          </td>
          <td><a href="item_detail.php?id=<?php echo (int)$row['id']; ?>" class="btn-mini btn-mini-outline">Go to details</a></td>
        </tr>
      <?php endwhile; endif; ?>
    </tbody>
  </table>
  </div>

<?php require '../includes/nav_end.php'; ?>

</body>
</html>
