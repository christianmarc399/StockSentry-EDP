<?php

$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Alerts';
$expiryDays = (int)getSetting($conn, 'expiry_warning_days', 90);
syncBatchExpiryNotifications($conn, (int)$_SESSION['user_id'], $expiryDays);
syncManagerStockNotifications($conn, (int)$_SESSION['user_id']);

$lowStock = $conn->query("SELECT *, COALESCE(NULLIF(brand_name,''), NULLIF(generic_name,''), name) AS display_name FROM stock_items WHERE manager_tracked=1 AND quantity <= reorder_threshold ORDER BY quantity ASC");
$expiring = $conn->query("SELECT si.id,COALESCE(NULLIF(si.brand_name,''), NULLIF(si.generic_name,''), si.name) AS name,sb.batch_number,sb.expiry_date,sb.quantity_remaining AS quantity FROM stock_batches sb JOIN stock_items si ON si.id=sb.stock_item_id WHERE si.manager_tracked=1 AND sb.is_archived=0 AND sb.quantity_remaining>0 AND sb.expiry_date IS NOT NULL AND sb.expiry_date <= DATE_ADD(CURDATE(), INTERVAL $expiryDays DAY) UNION ALL SELECT si.id,COALESCE(NULLIF(si.brand_name,''), NULLIF(si.generic_name,''), si.name) AS name,NULL AS batch_number,si.expiry_date,si.quantity FROM stock_items si WHERE si.manager_tracked=1 AND si.expiry_date IS NOT NULL AND si.expiry_date <= DATE_ADD(CURDATE(), INTERVAL $expiryDays DAY) AND NOT EXISTS (SELECT 1 FROM stock_batches sb WHERE sb.stock_item_id=si.id) ORDER BY expiry_date ASC");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Alerts Center</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_manager.php'; ?>

  <div class="app-header">
    <h1>Alerts Center</h1>
    <p>Low-stock and approaching-expiry warnings in one place (expiry window: <?php echo $expiryDays; ?> days)</p>
  </div>

  <div class="filter-tabs">
    <span class="filter-tab active" data-filter="all">All</span>
    <span class="filter-tab" data-filter="low">Low Stock (<?php echo $lowStock->num_rows; ?>)</span>
    <span class="filter-tab" data-filter="expiring">Expiring (<?php echo $expiring->num_rows; ?>)</span>
  </div>

  <div class="table-frame">
  <table class="data-table" id="alertsTable">
    <tbody>
      <?php while ($row = $lowStock->fetch_assoc()): ?>
        <tr data-type="low">
          <td><span class="tag tag-status tag-status-low">LOW STOCK</span></td>
          <td><strong><?php echo htmlspecialchars($row['display_name']); ?></strong></td>
          <td><?php echo (int)$row['quantity']; ?> / <?php echo (int)$row['reorder_threshold']; ?> units</td>
          <td><a href="item_detail.php?id=<?php echo $row['id']; ?>" class="btn-mini btn-mini-outline">Go to details</a></td>
        </tr>
      <?php endwhile; ?>
      <?php while ($row = $expiring->fetch_assoc()): ?>
        <tr data-type="expiring">
          <td><span class="tag tag-status tag-status-expiring">EXPIRING</span></td>
          <td><strong><?php echo htmlspecialchars($row['name']); ?></strong><?php if (!empty($row['batch_number'])): ?><br><small>Batch <?php echo htmlspecialchars($row['batch_number']); ?> · <?php echo (int)$row['quantity']; ?> units remaining</small><?php endif; ?></td>
          <td>Expires <?php echo htmlspecialchars($row['expiry_date']); ?></td>
          <td><a href="item_detail.php?id=<?php echo $row['id']; ?>" class="btn-mini btn-mini-outline">Go to details</a></td>
        </tr>
      <?php endwhile; ?>
      <?php if ($lowStock->num_rows === 0 && $expiring->num_rows === 0): ?>
        <tr><td colspan="4">No active alerts. Everything is within safe range.</td></tr>
      <?php endif; ?>
    </tbody>
  </table>
  </div>

<?php require '../includes/nav_end.php'; ?>

<script src="../assets/js/app.js?v=15"></script>
</body>
</html>
