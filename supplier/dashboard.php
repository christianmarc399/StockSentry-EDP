<?php
$allowedRoles = ['Supplier'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';
$activePage = 'Dashboard';
$supplierId = (int)($_SESSION['supplier_id'] ?? 0);
if ($supplierId <= 0) {
    $row = $conn->query("SELECT supplier_id FROM users WHERE id=".(int)$_SESSION['user_id'])->fetch_assoc();
    $supplierId = (int)($row['supplier_id'] ?? 0); $_SESSION['supplier_id'] = $supplierId;
}
$supplier = $conn->query("SELECT id,name,contact_email,contact_phone FROM suppliers WHERE id=$supplierId")->fetch_assoc();
$orders = $conn->query("SELECT po.id, po.quantity_ordered, po.status, po.created_at, si.name item_name,si.generic_name,si.brand_name FROM purchase_orders po JOIN stock_items si ON si.id=po.stock_item_id WHERE po.supplier_id=$supplierId ORDER BY po.created_at DESC LIMIT 8");
$newOrders = $conn->query("SELECT COUNT(*) c FROM purchase_orders WHERE supplier_id=$supplierId AND status='sent'")->fetch_assoc()['c'];
$awaiting = $conn->query("SELECT COUNT(*) c FROM purchase_orders WHERE supplier_id=$supplierId AND status IN ('acknowledged','shipped')")->fetch_assoc()['c'];
$completed = $conn->query("SELECT COUNT(*) c FROM purchase_orders WHERE supplier_id=$supplierId AND status='received' AND created_at >= DATE_FORMAT(CURDATE(),'%Y-%m-01')")->fetch_assoc()['c'];
$itemCount = $conn->query("SELECT COUNT(*) c FROM stock_items WHERE supplier_id=$supplierId")->fetch_assoc()['c'];
?>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>StockSentry — Supplier Dashboard</title><link rel="stylesheet" href="../assets/css/style.css?v=25"><style>.supplier-dashboard-actions{display:flex;align-items:center;gap:8px;flex-wrap:wrap}.supplier-dashboard-actions .supplier-po-current-action{display:inline-flex;align-items:center}</style></head><body>
<?php require '../includes/nav_supplier.php'; ?>
<div class="app-header"><h1>Supplier Dashboard</h1><p>Orders waiting on you, and how your catalog looks right now</p></div>
<div class="dashboard-live-row"><span class="dashboard-live-indicator" data-dashboard-live-status data-state="loading">Connecting live data…</span><span class="dashboard-live-updated" data-dashboard-updated>Checking for updates</span></div>
<div class="stat-grid"><div class="stat-tile"><span class="stat-tile__label">New Orders</span><span class="stat-tile__value" data-api-stat="newOrders"><?php echo $newOrders; ?></span></div><div class="stat-tile"><span class="stat-tile__label">Awaiting Shipment</span><span class="stat-tile__value" data-api-stat="awaiting"><?php echo $awaiting; ?></span></div><div class="stat-tile"><span class="stat-tile__label">Completed This Month</span><span class="stat-tile__value" data-api-stat="completed"><?php echo $completed; ?></span></div><div class="stat-tile"><span class="stat-tile__label">Items I Supply</span><span class="stat-tile__value" data-api-stat="itemCount"><?php echo $itemCount; ?></span></div></div>
<section class="dashboard-analytics" aria-labelledby="analytics-title">
  <h2 class="section-title" id="analytics-title">Statistics &amp; Analytics</h2>
  <div class="dashboard-chart-grid">
    <article class="dashboard-chart-card"><h3>Purchase Orders</h3><p>Your orders grouped by current status</p><div class="dashboard-chart-visual"><canvas data-dashboard-chart="purchaseOrders" data-chart-type="doughnut" role="img" aria-label="Your purchase orders by status chart"></canvas></div><div class="dashboard-chart-legend" data-chart-legend="purchaseOrders"></div></article>
    <article class="dashboard-chart-card"><h3>Catalogue Overview</h3><p>Number of items in your supplied catalogue</p><div class="dashboard-chart-visual"><canvas data-dashboard-chart="catalogue" data-chart-type="bar" role="img" aria-label="Catalogue items chart"></canvas></div><div class="dashboard-chart-legend" data-chart-legend="catalogue"></div></article>
  </div>
</section>
<h2 class="section-title">Orders needing your attention</h2>
<div class="table-frame">
  <table class="data-table"><thead><tr><th>PO #</th><th>Item</th><th>Qty</th><th>Status</th><th>Action</th></tr></thead><tbody>
<?php $statusClasses=['pending'=>'tag-status-pending','sent'=>'tag-status-sent','acknowledged'=>'tag-status-acknowledged','shipped'=>'tag-status-shipped','received'=>'tag-status-received','rejected'=>'tag-status-rejected']; if (!$orders || $orders->num_rows===0): ?><tr><td colspan="5">No purchase orders yet.</td></tr><?php else: while($po=$orders->fetch_assoc()): ?><tr><td>#<?php echo str_pad($po['id'],4,'0',STR_PAD_LEFT); ?></td><td><?php if(!empty($po['brand_name'])): ?><strong><?php echo htmlspecialchars($po['brand_name']); ?></strong><div class="muted">Generic: <?php echo htmlspecialchars($po['generic_name']?:$po['item_name']); ?></div><?php else: ?><strong><?php echo htmlspecialchars($po['generic_name']?:$po['item_name']); ?></strong><?php endif; ?></td><td><?php echo (int)$po['quantity_ordered']; ?></td><td class="po-status"><span class="tag tag-status <?php echo $statusClasses[$po['status']]??'tag-status-neutral'; ?>"><?php echo strtoupper($po['status']); ?></span></td><td class="po-action"><div class="supplier-dashboard-actions"><span class="supplier-po-current-action"><?php if($po['status']==='sent'): ?><button class="btn-mini btn-mini-orange supplier-po-btn" data-po-id="<?php echo $po['id']; ?>" data-action="acknowledge">Acknowledge →</button><?php elseif($po['status']==='acknowledged'): ?><button class="btn-mini btn-mini-outline supplier-po-btn" data-po-id="<?php echo $po['id']; ?>" data-action="ship">Mark Shipped →</button><?php elseif($po['status']==='shipped'): ?>Awaiting receipt<?php endif; ?></span><a class="btn-mini btn-mini-outline" href="purchase_orders.php#po-<?php echo (int)$po['id']; ?>">Go to details</a></div></td></tr><?php endwhile; endif; ?></tbody></table>
  </div>
<?php require '../includes/nav_end.php'; ?><script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script><script src="../assets/js/app.js?v=15"></script>
<script src="../assets/js/dashboard_stats.js?v=2"></script>
</body></html>
