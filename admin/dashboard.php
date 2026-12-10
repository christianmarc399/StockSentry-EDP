<?php

$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Dashboard';

$totalUsers    = $conn->query("SELECT COUNT(*) c FROM users")->fetch_assoc()['c'];
$totalSuppliers= $conn->query("SELECT COUNT(*) c FROM suppliers")->fetch_assoc()['c'];
$loginAttempts = $conn->query("SELECT COUNT(*) c FROM login_audit")->fetch_assoc()['c'];
$activityCount = $conn->query("SELECT COUNT(*) c FROM activity_log")->fetch_assoc()['c'];


$roleRows = $conn->query("SELECT role, COUNT(*) c FROM users GROUP BY role");


$recentActivity = $conn->query("SELECT username, role, action, details, logged_at FROM activity_log ORDER BY logged_at DESC LIMIT 5");
$recentLogins   = $conn->query("SELECT username, attempted_at, logged_at FROM login_audit ORDER BY logged_at DESC LIMIT 5");
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Admin Dashboard</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=25">
</head>
<body>

<?php require '../includes/nav_admin.php'; ?>

  <div class="app-header">
    <h1>Admin Dashboard</h1>
    <p>Accounts, records, and system health — stock operations live under the Manager role</p>
  </div>

  <div class="dashboard-live-row"><span class="dashboard-live-indicator" data-dashboard-live-status data-state="loading">Connecting live data…</span><span class="dashboard-live-updated" data-dashboard-updated>Checking for updates</span></div>
<div class="stat-grid">
    <div class="stat-tile"><span class="stat-tile__label">User Accounts</span><span class="stat-tile__value" data-api-stat="totalUsers"><?php echo $totalUsers; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Supplier Records</span><span class="stat-tile__value" data-api-stat="totalSuppliers"><?php echo $totalSuppliers; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Login Attempts</span><span class="stat-tile__value" data-api-stat="loginAttempts"><?php echo $loginAttempts; ?></span></div>
    <div class="stat-tile"><span class="stat-tile__label">Logged Actions</span><span class="stat-tile__value" data-api-stat="activityCount"><?php echo $activityCount; ?></span></div>
  </div>
<section class="dashboard-analytics" aria-labelledby="analytics-title">
  <h2 class="section-title" id="analytics-title">Statistics &amp; Analytics</h2>
  <div class="dashboard-chart-grid">
    <article class="dashboard-chart-card"><h3>Accounts by Role</h3><p>Distribution of registered accounts</p><div class="dashboard-chart-visual"><canvas data-dashboard-chart="accountsByRole" data-chart-type="doughnut" role="img" aria-label="Accounts by role chart"></canvas></div><div class="dashboard-chart-legend" data-chart-legend="accountsByRole"></div></article>
    <article class="dashboard-chart-card"><h3>System Activity</h3><p>Logged actions over the last 7 days</p><div class="dashboard-chart-visual dashboard-chart-visual--wide"><canvas data-dashboard-chart="activityByDay" data-chart-type="bar" role="img" aria-label="System activity over the last seven days chart"></canvas></div><div class="dashboard-chart-legend" data-chart-legend="activityByDay"></div></article>
  </div>
</section>
<h2 class="section-title">Accounts by Role</h2>
  <div class="table-frame">
  <table class="data-table" style="max-width:420px;">
    <tbody>
      <?php while ($r = $roleRows->fetch_assoc()):
        $cls = $r['role'] === 'Admin' ? 'tag-orange' : ($r['role'] === 'Manager' ? 'tag-teal' : 'tag-muted');
      ?>
        <tr>
          <td><span class="tag <?php echo $cls; ?>"><?php echo htmlspecialchars($r['role'] ?: 'Unsupported'); ?></span></td>
          <td><?php echo (int)$r['c']; ?> account<?php echo $r['c'] == 1 ? '' : 's'; ?></td>
        </tr>
      <?php endwhile; ?>
    </tbody>
  </table>
  </div>

  <h2 class="section-title">Recent Activity</h2>
  <table class="data-table">
    <thead><tr><th>When</th><th>Who</th><th>Action</th><th>Details</th><th>Action</th></tr></thead>
    <tbody>
      <?php if ($recentActivity->num_rows === 0): ?>
        <tr><td colspan="5">No actions logged yet. Activity appears here as users make changes.</td></tr>
      <?php else: while ($a = $recentActivity->fetch_assoc()): ?>
        <tr>
          <td><?php echo htmlspecialchars($a['logged_at']); ?></td>
          <td><?php echo htmlspecialchars($a['username']); ?></td>
          <td><span class="tag tag-muted"><?php echo htmlspecialchars($a['action']); ?></span></td>
          <td><?php echo htmlspecialchars($a['details']); ?></td>
          <td><a class="btn-mini btn-mini-outline" href="audit_logs.php">Go to details</a></td>
        </tr>
      <?php endwhile; endif; ?>
    </tbody>
  </table>

  <h2 class="section-title">Recent Login Attempts</h2>
  <table class="data-table">
    <thead><tr><th>Username</th><th>Attempted At</th><th>Server Time</th><th>Action</th></tr></thead>
    <tbody>
      <?php if ($recentLogins->num_rows === 0): ?>
        <tr><td colspan="4">No login attempts recorded.</td></tr>
      <?php else: while ($l = $recentLogins->fetch_assoc()): ?>
        <tr>
          <td><?php echo htmlspecialchars($l['username']); ?></td>
          <td><?php echo htmlspecialchars($l['attempted_at']); ?></td>
          <td><?php echo htmlspecialchars($l['logged_at']); ?></td>
          <td><a class="btn-mini btn-mini-outline" href="audit_logs.php">Go to details</a></td>
        </tr>
      <?php endwhile; endif; ?>
    </tbody>
  </table>

<?php require '../includes/nav_end.php'; ?>

<script src="../assets/js/dashboard_stats.js?v=2"></script>
</body>
</html>
