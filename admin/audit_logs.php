<?php

$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Audit Logs';

$logins   = $conn->query("SELECT username, attempted_at, logged_at FROM login_audit ORDER BY logged_at DESC LIMIT 100");
$activity = $conn->query("SELECT username, role, action, details, logged_at FROM activity_log ORDER BY logged_at DESC LIMIT 100");
$stock    = $conn->query("
    SELECT sl.message, sl.logged_at, si.name AS item_name
    FROM stock_log sl
    LEFT JOIN stock_items si ON sl.stock_item_id = si.id
    ORDER BY sl.logged_at DESC LIMIT 100
");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Audit Logs</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_admin.php'; ?>

  <div class="app-header">
    <h1>Audit Logs</h1>
    <p>Every login attempt, system action, and stock change on record</p>
  </div>

  <div class="filter-tabs" id="logTabs">
    <span class="filter-tab active" data-panel="panelActivity">System Actions (<?php echo $activity->num_rows; ?>)</span>
    <span class="filter-tab" data-panel="panelLogins">Login Attempts (<?php echo $logins->num_rows; ?>)</span>
    <span class="filter-tab" data-panel="panelStock">Stock Changes (<?php echo $stock->num_rows; ?>)</span>
  </div>

  
  <div id="panelActivity" class="log-panel">
    <div class="table-frame">
  <table class="data-table">
      <thead><tr><th>When</th><th>Who</th><th>Role</th><th>Action</th><th>Details</th></tr></thead>
      <tbody>
        <?php if ($activity->num_rows === 0): ?>
          <tr><td colspan="5">Nothing logged yet. Actions appear here as users make changes.</td></tr>
        <?php else: while ($a = $activity->fetch_assoc()):
          $cls = $a['role'] === 'Admin' ? 'tag-orange' : ($a['role'] === 'Manager' ? 'tag-teal' : 'tag-muted');
        ?>
          <tr>
            <td><?php echo htmlspecialchars($a['logged_at']); ?></td>
            <td><?php echo htmlspecialchars($a['username']); ?></td>
            <td><span class="tag <?php echo $cls; ?>"><?php echo htmlspecialchars($a['role']); ?></span></td>
            <td><span class="tag tag-muted"><?php echo htmlspecialchars($a['action']); ?></span></td>
            <td><?php echo htmlspecialchars($a['details']); ?></td>
          </tr>
        <?php endwhile; endif; ?>
      </tbody>
    </table>
  </div>
  </div>

  
  <div id="panelLogins" class="log-panel hidden">
    <table class="data-table">
      <thead><tr><th>Username</th><th>Attempted At (client)</th><th>Recorded (server)</th></tr></thead>
      <tbody>
        <?php if ($logins->num_rows === 0): ?>
          <tr><td colspan="3">No login attempts recorded.</td></tr>
        <?php else: while ($l = $logins->fetch_assoc()): ?>
          <tr>
            <td><?php echo htmlspecialchars($l['username']); ?></td>
            <td><?php echo htmlspecialchars($l['attempted_at']); ?></td>
            <td><?php echo htmlspecialchars($l['logged_at']); ?></td>
          </tr>
        <?php endwhile; endif; ?>
      </tbody>
    </table>
  </div>

  
  <div id="panelStock" class="log-panel hidden">
    <table class="data-table">
      <thead><tr><th>When</th><th>Item</th><th>Change</th></tr></thead>
      <tbody>
        <?php if ($stock->num_rows === 0): ?>
          <tr><td colspan="3">No stock changes recorded yet.</td></tr>
        <?php else: while ($s = $stock->fetch_assoc()): ?>
          <tr>
            <td><?php echo htmlspecialchars($s['logged_at']); ?></td>
            <td><?php echo htmlspecialchars($s['item_name'] ?: '(deleted item)'); ?></td>
            <td><?php echo htmlspecialchars($s['message']); ?></td>
          </tr>
        <?php endwhile; endif; ?>
      </tbody>
    </table>
  </div>

<?php require '../includes/nav_end.php'; ?>

<script src="../assets/js/app.js?v=15"></script>
</body>
</html>
