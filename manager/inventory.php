<?php

$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Inventory';
$flash = '';
$flashType = '';

$defaultThreshold = (int)getSetting($conn, 'default_reorder_threshold', 20);
$expiryDays       = (int)getSetting($conn, 'expiry_warning_days', 90);

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_item'])) {
    $sku        = trim($_POST['sku'] ?? '');
    $name       = trim($_POST['name'] ?? '');
    $brandName = trim($_POST['brand_name'] ?? '');
    $activeIngredient = trim($_POST['active_ingredient'] ?? '');
    $dosage = trim($_POST['dosage'] ?? '');
    $specifications = trim($_POST['specifications'] ?? '');
    $packaging = trim($_POST['packaging'] ?? '');
    $quantity   = (int)($_POST['quantity'] ?? 0);
    $threshold  = (int)($_POST['threshold'] ?? $defaultThreshold);
    $expiry     = trim($_POST['expiry'] ?? '');
    $expiryVal  = $expiry === '' ? null : $expiry;
    $supplierId = (int)($_POST['supplier_id'] ?? 0);
    $supplierVal= $supplierId > 0 ? $supplierId : null;
    $supplierQuantity = 0;

    if ($sku === '' || $name === '') {
        $flash = 'SKU and item name are required.';
        $flashType = 'error';
    } else {
        $stmt = $conn->prepare("INSERT INTO stock_items (sku, name, generic_name, brand_name, active_ingredient, dosage, specifications, packaging, pack_specification, quantity, supplier_quantity, manager_tracked, reorder_threshold, expiry_date, supplier_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, ?, ?, ?)");
        $legacyPack = $packaging;
        $stmt->bind_param("sssssssssiiisi", $sku, $name, $name, $brandName, $activeIngredient, $dosage, $specifications, $packaging, $legacyPack, $quantity, $supplierQuantity, $threshold, $expiryVal, $supplierVal);
        if ($stmt->execute()) {
            $newId = $conn->insert_id;
            $conn->query("INSERT INTO stock_log (stock_item_id, message) VALUES ($newId, 'Item added to inventory')");
            logActivity($conn, 'stock.create', "Added item \"" . ($brandName !== '' ? $brandName : $name) . "\" ($sku)");
            $flash = "\"" . ($brandName !== '' ? $brandName : $name) . "\" added to inventory.";
            $flashType = 'success';
        } else {
            $flash = 'Could not add item — check that the SKU is unique.';
            $flashType = 'error';
        }
        $stmt->close();
    }
}

$items = $conn->query("
    SELECT si.*, s.name AS supplier_name
    FROM stock_items si
    LEFT JOIN suppliers s ON si.supplier_id = s.id
    WHERE si.manager_tracked = 1
    ORDER BY si.name ASC
");
$supplierOptions = $conn->query("SELECT id, name FROM suppliers ORDER BY name ASC");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Inventory</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_manager.php'; ?>

  <div class="app-header">
    <h1>Medicine &amp; Supply Inventory</h1>
    <p>Manage medicine and medical supply stock levels</p>
  </div>

  <?php if ($flash): ?>
    <div class="flash <?php echo $flashType === 'error' ? 'error' : ''; ?>" data-swal-flash="<?php echo $flashType === 'error' ? 'error' : 'success'; ?>"><?php echo htmlspecialchars($flash); ?></div>
  <?php endif; ?>

  <div class="toolbar">
    <input type="text" id="inventorySearch" placeholder="Search medicine, brand, dosage, specifications, packaging, or SKU...">
    <button class="btn-mini btn-mini-dark" onclick="openStockSentryForm('addItemForm')">+ Add Item</button>
  </div>

  <form class="mini-form hidden" id="addItemForm" method="POST" action="inventory.php" data-confirm="Add this stock item?" data-confirm-text="Check the item details and quantity before saving." data-confirm-button="Save Item">
    <div class="form-group"><label>SKU</label><input type="text" name="sku" required></div>
    <div class="form-group"><label>Brand Name (optional)</label><input type="text" name="brand_name"></div>
    <div class="form-group"><label>Generic / Medicine Name</label><input type="text" name="name" required></div>
    <div class="form-group"><label>Active Ingredient / Chemical Name</label><input type="text" name="active_ingredient"></div>
    <div class="form-group"><label>Dosage</label><input type="text" name="dosage" maxlength="120" placeholder="e.g. 500 mg"></div>
    <div class="form-group"><label>Specifications</label><input type="text" name="specifications" maxlength="150" placeholder="e.g. 10 tablets per blister; 10 blisters per box"></div>
    <div class="form-group"><label>Packaging</label><input type="text" name="packaging" maxlength="120" placeholder="e.g. Box, bottle, bundle, blister"></div>
    <div class="form-group"><label>Quantity</label><input type="number" name="quantity" value="0" min="0"></div>
    <div class="form-group">
      <label>Reorder Threshold</label>
      <input type="number" name="threshold" value="<?php echo $defaultThreshold; ?>" min="0">
    </div>
    <div class="form-group"><label>Expiry Date (if applicable)</label><input type="date" name="expiry"></div>
    <div class="form-group">
      <label>Supplier</label>
      <select name="supplier_id">
        <option value="0">— Unassigned —</option>
        <?php while ($so = $supplierOptions->fetch_assoc()): ?>
          <option value="<?php echo $so['id']; ?>"><?php echo htmlspecialchars($so['name']); ?></option>
        <?php endwhile; ?>
      </select>
    </div>
    <button type="submit" name="add_item" class="btn-mini btn-mini-orange">Save Item</button>
  </form>

  <div class="table-frame">
  <table class="data-table" id="inventoryTable">
    <thead><tr><th>SKU</th><th>Medicine / Supply</th><th>Dosage</th><th>Specifications</th><th>Packaging</th><th>Qty</th><th>Threshold</th><th>Supplier</th><th>Status</th><th>Action</th></tr></thead>
    <tbody>
      <?php if ($items->num_rows === 0): ?>
        <tr><td colspan="10">No items yet. Use "+ Add Item" to create one.</td></tr>
      <?php else: while ($item = $items->fetch_assoc()):
        $low = $item['quantity'] <= $item['reorder_threshold'];
        $expiringSoon = $item['expiry_date'] && strtotime($item['expiry_date']) <= strtotime("+$expiryDays days");
        if ($low) { $statusLabel = 'LOW STOCK'; $tagClass = 'tag-status-low'; }
        elseif ($expiringSoon) { $statusLabel = 'EXPIRING'; $tagClass = 'tag-status-expiring'; }
        else { $statusLabel = 'OK'; $tagClass = 'tag-status-ok'; }
      ?>
        <tr data-item-id="<?php echo $item['id']; ?>"
            data-item-name="<?php echo htmlspecialchars($item['name']); ?>"
            data-search="<?php echo htmlspecialchars(strtolower($item['sku'] . ' ' . $item['name'] . ' ' . ($item['brand_name'] ?? '') . ' ' . ($item['active_ingredient'] ?? '') . ' ' . ($item['dosage'] ?? '') . ' ' . ($item['specifications'] ?? '') . ' ' . ($item['packaging'] ?? ''))); ?>">
          <td><?php echo htmlspecialchars($item['sku']); ?></td>
          <td><?php if (!empty($item['brand_name'])): ?><strong><?php echo htmlspecialchars($item['brand_name']); ?></strong><div class="muted">Generic: <?php echo htmlspecialchars($item['generic_name'] ?: $item['name']); ?></div><?php else: ?><strong><?php echo htmlspecialchars($item['generic_name'] ?: $item['name']); ?></strong><?php endif; ?></td>
          <td><?php echo htmlspecialchars($item['dosage'] ?: '—'); ?></td>
          <td><?php echo htmlspecialchars($item['specifications'] ?: '—'); ?></td>
          <td><?php echo htmlspecialchars($item['packaging'] ?: '—'); ?></td>
          <td><?php echo (int)$item['quantity']; ?></td>
          <td><?php echo (int)$item['reorder_threshold']; ?></td>
          <td><?php echo htmlspecialchars($item['supplier_name'] ?: '—'); ?></td>
          <td><span class="tag tag-status <?php echo $tagClass; ?>"><?php echo $statusLabel; ?></span></td>
          <td class="inventory-actions"><button type="button" class="btn-mini btn-mini-outline edit-item-btn" data-item-id="<?php echo (int)$item['id']; ?>">Edit</button> <button type="button" class="btn-mini btn-mini-orange delete-item-btn">Delete</button></td>
        </tr>
      <?php endwhile; endif; ?>
    </tbody>
  </table>
  </div>

<?php require '../includes/nav_end.php'; ?>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="../assets/js/app.js?v=15"></script>
<script>document.querySelectorAll(".edit-item-btn").forEach(function(btn){btn.addEventListener("click",function(){window.location.href="item_detail.php?id="+encodeURIComponent(btn.dataset.itemId);});});</script>
</body>
</html>
