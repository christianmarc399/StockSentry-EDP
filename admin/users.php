<?php

$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Users';
$flash = '';
$flashType = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_user'])) {
    $newUsername = trim($_POST['username'] ?? '');
    $newPassword = trim($_POST['password'] ?? '');
    $newRole     = trim($_POST['role'] ?? 'Manager');
    $supplierId  = (int)($_POST['supplier_id'] ?? 0);

    if ($newUsername === '' || $newPassword === '') {
        $flash = 'Username and password are required.';
        $flashType = 'error';
    } elseif (strlen($newPassword) < 6) {
        $flash = 'Password must be at least 6 characters.';
        $flashType = 'error';
    } else {
        if (!in_array($newRole, ['Admin', 'Manager', 'Supplier'], true)) {
            $newRole = 'Manager';
        }
        if ($newRole === 'Supplier' && $supplierId <= 0) {
            $flash = 'Select the supplier this account represents.';
            $flashType = 'error';
        } else {
            $hashed = password_hash($newPassword, PASSWORD_DEFAULT);
            $supplierVal = $newRole === 'Supplier' ? $supplierId : null;
            $stmt = $conn->prepare("INSERT INTO users (username, password, role, supplier_id) VALUES (?, ?, ?, ?)");
            $stmt->bind_param("sssi", $newUsername, $hashed, $newRole, $supplierVal);
            if ($stmt->execute()) {
                $flash = "User \"$newUsername\" created.";
            $flashType = 'success';
                logActivity($conn, 'user.create', "Created $newRole account \"$newUsername\"");
            } else {
                $flash = 'That username is already taken.';
                $flashType = 'error';
            }
            $stmt->close();
        }
    }
}

$users = $conn->query("SELECT u.id, u.username, u.role, u.created_at, u.supplier_id, s.name AS supplier_name FROM users u LEFT JOIN suppliers s ON u.supplier_id = s.id ORDER BY u.created_at ASC");
$suppliers = $conn->query("SELECT id, name FROM suppliers ORDER BY name ASC");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — User Management</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_admin.php'; ?>

  <div class="app-header">
    <h1>User Management</h1>
    <p>Manage access to pharmacy stock and supplier workflows</p>
  </div>

  <?php if ($flash): ?>
    <div class="flash <?php echo $flashType === 'error' ? 'error' : ''; ?>" data-swal-flash="<?php echo $flashType === 'error' ? 'error' : 'success'; ?>"><?php echo htmlspecialchars($flash); ?></div>
  <?php endif; ?>

  <div class="toolbar">
    <input type="text" id="userSearch" placeholder="Search username or role...">
    <button class="btn-mini btn-mini-dark" onclick="openStockSentryForm('addUserForm')">+ Invite User</button>
  </div>

  <form class="mini-form hidden" id="addUserForm" method="POST" action="users.php" data-confirm="Create this user account?" data-confirm-text="The account will be added with the selected role." data-confirm-button="Create User">
    <div class="form-group"><label>Username</label><input type="text" name="username" required></div>
    <div class="form-group"><label>Temporary Password</label><input type="password" name="password" required></div>
    <div class="form-group">
      <label>Role</label>
      <select name="role" id="newUserRole">
        <option value="Admin">Admin</option>
        <option value="Manager" selected>Manager</option>
        <option value="Supplier">Supplier</option>
      </select>
    </div>
    <div class="form-group">
      <label>Supplier (for Supplier role)</label>
      <select name="supplier_id">
        <option value="0">— Select supplier —</option>
        <?php while ($sup = $suppliers->fetch_assoc()): ?>
          <option value="<?php echo $sup['id']; ?>"><?php echo htmlspecialchars($sup['name']); ?></option>
        <?php endwhile; ?>
      </select>
    </div>
    <button type="submit" name="add_user" class="btn-mini btn-mini-orange">Create User</button>
  </form>

  <div class="table-frame">
  <table class="data-table" id="usersTable">
    <thead><tr><th>Username</th><th>Role</th><th>Created</th><th>Action</th></tr></thead>
    <tbody>
      <?php while ($u = $users->fetch_assoc()):
        $isSelf = $u['id'] == $_SESSION['user_id'];
        $roleVal = in_array($u['role'], ['Admin', 'Manager', 'Supplier'], true) ? $u['role'] : 'Unsupported';
        $cls = $roleVal === 'Admin' ? 'tag-orange' : ($roleVal === 'Manager' ? 'tag-teal' : ($roleVal === 'Supplier' ? 'tag-orange' : 'tag-muted'));
      ?>
        <tr data-user-id="<?php echo $u['id']; ?>"
            data-username="<?php echo htmlspecialchars($u['username']); ?>"
            data-role="<?php echo htmlspecialchars($roleVal); ?>"
            data-supplier-id="<?php echo (int)($u['supplier_id'] ?? 0); ?>"
            data-search="<?php echo htmlspecialchars(strtolower($u['username'] . ' ' . $roleVal)); ?>">
          <td><?php echo htmlspecialchars($u['username']); ?><?php echo $isSelf ? ' <span class="tag tag-muted">YOU</span>' : ''; ?></td>
          <td class="user-role"><span class="tag <?php echo $cls; ?>"><?php echo htmlspecialchars($roleVal); ?></span><?php if ($u['supplier_name']): ?> <small class="muted">— <?php echo htmlspecialchars($u['supplier_name']); ?></small><?php endif; ?></td>
          <td><?php echo htmlspecialchars($u['created_at']); ?></td>
          <td style="display:flex; gap:8px;">
            <button class="btn-mini btn-mini-outline edit-user-btn">Edit</button>
            <?php if (!$isSelf): ?>
              <button class="btn-mini btn-mini-orange delete-user-btn">Delete</button>
            <?php endif; ?>
          </td>
        </tr>
      <?php endwhile; ?>
    </tbody>
  </table>
  </div>

<?php require '../includes/nav_end.php'; ?>

<script>window.stockSentrySuppliers = <?php
  $supplierData = [];
  $supForJs = $conn->query("SELECT id, name FROM suppliers ORDER BY name ASC");
  while ($sx = $supForJs->fetch_assoc()) { $supplierData[] = ['id'=>(int)$sx['id'], 'name'=>$sx['name']]; }
  echo json_encode($supplierData, JSON_HEX_TAG|JSON_HEX_APOS|JSON_HEX_QUOT|JSON_HEX_AMP);
?>;</script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="../assets/js/app.js?v=15"></script>
</body>
</html>
