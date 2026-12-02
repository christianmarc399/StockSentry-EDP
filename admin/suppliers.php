<?php

$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Suppliers';
$flash = '';
$flashType = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_supplier'])) {
    $name  = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $phone = trim($_POST['phone'] ?? '');

    if ($name === '') {
        $flash = 'Supplier name is required.';
        $flashType = 'error';
    } else {
        $stmt = $conn->prepare("INSERT INTO suppliers (name, contact_email, contact_phone) VALUES (?, ?, ?)");
        $stmt->bind_param("sss", $name, $email, $phone);
        $stmt->execute();
        $stmt->close();
        logActivity($conn, 'supplier.create', "Added supplier \"$name\"");
        $flash = "\"$name\" added to suppliers.";
        $flashType = 'success';
    }
}

$suppliers = $conn->query("
    SELECT s.*, COUNT(si.id) AS item_count
    FROM suppliers s
    LEFT JOIN stock_items si ON si.supplier_id = s.id
    GROUP BY s.id
    ORDER BY s.name ASC
");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Suppliers</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_admin.php'; ?>

  <div class="app-header">
    <h1>Suppliers</h1>
    <p>Manage medicine and medical supply partners</p>
  </div>

  <?php if ($flash): ?>
    <div class="flash <?php echo $flashType === 'error' ? 'error' : ''; ?>" data-swal-flash="<?php echo $flashType === 'error' ? 'error' : 'success'; ?>"><?php echo htmlspecialchars($flash); ?></div>
  <?php endif; ?>

  <div class="toolbar">
    <span></span>
    <button class="btn-mini btn-mini-dark" onclick="openStockSentryForm('addSupplierForm')">+ Add Supplier</button>
  </div>

  <form class="mini-form hidden" id="addSupplierForm" method="POST" action="suppliers.php" data-confirm="Add this supplier?" data-confirm-text="The supplier will be added to your supplier list." data-confirm-button="Save Supplier">
    <div class="form-group"><label>Supplier Name</label><input type="text" name="name" required></div>
    <div class="form-group"><label>Contact Email</label><input type="email" name="email"></div>
    <div class="form-group"><label>Contact Phone</label><input type="text" name="phone"></div>
    <button type="submit" name="add_supplier" class="btn-mini btn-mini-orange">Save Supplier</button>
  </form>

  <div class="table-frame">
  <table class="data-table" id="suppliersTable">
    <thead><tr><th>Supplier</th><th>Email</th><th>Phone</th><th>Items</th><th>Action</th></tr></thead>
    <tbody>
      <?php if ($suppliers->num_rows === 0): ?>
        <tr><td colspan="5">No suppliers yet.</td></tr>
      <?php else: while ($s = $suppliers->fetch_assoc()): ?>
        <tr data-supplier-id="<?php echo $s['id']; ?>"
            data-name="<?php echo htmlspecialchars($s['name']); ?>"
            data-email="<?php echo htmlspecialchars($s['contact_email']); ?>"
            data-phone="<?php echo htmlspecialchars($s['contact_phone']); ?>">
          <td class="sup-name"><strong><?php echo htmlspecialchars($s['name']); ?></strong></td>
          <td class="sup-email"><?php echo htmlspecialchars($s['contact_email'] ?: '—'); ?></td>
          <td class="sup-phone"><?php echo htmlspecialchars($s['contact_phone'] ?: '—'); ?></td>
          <td><?php echo (int)$s['item_count']; ?></td>
          <td style="display:flex; gap:8px;">
            <button class="btn-mini btn-mini-outline edit-supplier-btn">Edit</button>
            <button class="btn-mini btn-mini-orange delete-supplier-btn" data-item-count="<?php echo (int)$s['item_count']; ?>">Delete</button>
          </td>
        </tr>
      <?php endwhile; endif; ?>
    </tbody>
  </table>
  </div>

<?php require '../includes/nav_end.php'; ?>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="../assets/js/app.js?v=15"></script>
</body>
</html>
