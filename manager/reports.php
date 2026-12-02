<?php

$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Reports';
$expiryDays = (int)getSetting($conn, 'expiry_warning_days', 90);

$totalItems    = $conn->query("SELECT COUNT(*) c FROM stock_items WHERE manager_tracked=1")->fetch_assoc()['c'];
$totalUnits    = $conn->query("SELECT COALESCE(SUM(quantity),0) c FROM stock_items WHERE manager_tracked=1")->fetch_assoc()['c'];
$lowStockCount = $conn->query("SELECT COUNT(*) c FROM stock_items WHERE manager_tracked=1 AND quantity <= reorder_threshold")->fetch_assoc()['c'];
$expiringCount = $conn->query("SELECT COUNT(*) c FROM stock_batches sb JOIN stock_items si ON si.id=sb.stock_item_id WHERE si.manager_tracked=1 AND sb.is_archived=0 AND sb.quantity_remaining>0 AND sb.expiry_date IS NOT NULL AND sb.expiry_date <= DATE_ADD(CURDATE(), INTERVAL $expiryDays DAY)")->fetch_assoc()['c'];

$pendingCount  = $conn->query("SELECT COUNT(*) c FROM purchase_orders WHERE status='pending'")->fetch_assoc()['c'];
$sentCount     = $conn->query("SELECT COUNT(*) c FROM purchase_orders WHERE status IN ('sent','acknowledged','shipped')")->fetch_assoc()['c'];
$receivedCount = $conn->query("SELECT COUNT(*) c FROM purchase_orders WHERE status='received'")->fetch_assoc()['c'];


$bySupplier = $conn->query("
    SELECT COALESCE(s.name, 'Unassigned') AS supplier_name,
           COUNT(si.id) AS item_count,
           COALESCE(SUM(si.quantity),0) AS unit_count
    FROM stock_items si
    LEFT JOIN suppliers s ON si.supplier_id = s.id
    WHERE si.manager_tracked=1
    GROUP BY s.id, s.name
    ORDER BY item_count DESC
");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Reports</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_manager.php'; ?>

  <div class="app-header">
    <h1>Reports &amp; Analytics</h1>
    <p>A snapshot of where the stockroom stands right now</p>
  </div>

  <div class="stat-grid">
    <div class="stat-tile"><span class="stat-tile__label">Items Tracked</span><span class="stat-tile__value"><?php echo $totalItems; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Total Units</span><span class="stat-tile__value"><?php echo $totalUnits; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Low Stock</span><span class="stat-tile__value"><?php echo $lowStockCount; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Expiring Soon</span><span class="stat-tile__value"><?php echo $expiringCount; ?></span></div>
  </div>

  <h2 class="section-title">Purchase Orders by Status</h2>
  <div class="table-frame">
  <table class="data-table" style="max-width:420px;">
    <tbody>
      <tr><td>Pending Approval</td><td><span class="tag tag-status tag-status-pending"><?php echo $pendingCount; ?></span></td></tr>
      <tr><td>Sent / In Fulfilment</td><td><span class="tag tag-status tag-status-sent"><?php echo $sentCount; ?></span></td></tr>
      <tr><td>Received</td><td><span class="tag tag-status tag-status-received"><?php echo $receivedCount; ?></span></td></tr>
    </tbody>
  </table>
  </div>

  <h2 class="section-title">Stock by Supplier</h2>
  <table class="data-table">
    <thead><tr><th>Supplier</th><th>Items</th><th>Total Units</th></tr></thead>
    <tbody>
      <?php while ($r = $bySupplier->fetch_assoc()): ?>
        <tr>
          <td><?php echo htmlspecialchars($r['supplier_name']); ?></td>
          <td><?php echo (int)$r['item_count']; ?></td>
          <td><?php echo (int)$r['unit_count']; ?></td>
        </tr>
      <?php endwhile; ?>
    </tbody>
  </table>

<?php require '../includes/nav_end.php'; ?>

</body>
</html>
