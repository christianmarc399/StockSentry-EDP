<?php
$activePage = $activePage ?? '';



if (isset($conn) && ($_SESSION['role'] ?? '') === 'Manager' && function_exists('syncBatchExpiryNotifications')) {
    $managerUserId = (int)($_SESSION['user_id'] ?? 0);
    $managerExpiryDays = (int)getSetting($conn, 'expiry_warning_days', 90);
    syncBatchExpiryNotifications($conn, $managerUserId, $managerExpiryDays);
    syncManagerStockNotifications($conn, $managerUserId);
}
$unreadNotifications = 0;
if (isset($conn)) {
    $uid = (int)($_SESSION['user_id'] ?? 0);
    $res = @$conn->query("SELECT COUNT(*) c FROM notifications WHERE user_id = $uid AND is_read = 0");
    $unreadNotifications = $res ? (int)$res->fetch_assoc()['c'] : 0;
}
$navItems = [
    'Dashboard'          => ['/EDP/manager/dashboard.php', 'fa-gauge-high'],
    'Inventory'          => ['/EDP/manager/inventory.php', 'fa-boxes-stacked'],
    'Alerts'             => ['/EDP/manager/alerts.php', 'fa-triangle-exclamation'],
    'Purchase Orders'    => ['/EDP/manager/purchase_orders.php', 'fa-file-invoice'],
    'Notifications'      => ['/EDP/notifications.php', 'fa-bell'],
    'Receipts & Records' => ['/EDP/manager/records.php', 'fa-file-circle-check'],
    'Contacts'           => ['/EDP/manager/contacts.php', 'fa-address-book'],
    'Reports'            => ['/EDP/manager/reports.php', 'fa-chart-column'],
    'Profile'            => ['/EDP/manager/profile.php', 'fa-user'],
];
?>
<div class="app-shell">
  <header class="app-topbar">
    <a href="/EDP/manager/dashboard.php" class="brand">StockSentry</a>
    <span class="nav-ref">
      <span class="tag tag-teal" style="margin-right:8px;">MANAGER</span>
      Signed in as <?php echo htmlspecialchars($_SESSION['username']); ?> · <?php echo htmlspecialchars(getCompanyName($conn)); ?>
    </span>
    <a href="/EDP/notifications.php" class="nav-notifications" aria-label="Notifications">
      <span class="bell-icon" aria-hidden="true"><svg viewBox="0 0 24 24" width="21" height="21"><path d="M18 9a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/><path d="M10 21h4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></span><?php if ($unreadNotifications > 0): ?><span class="notification-dot"><?php echo $unreadNotifications; ?></span><?php endif; ?>
    </a>
    <a href="/EDP/logout.php" class="nav-cta" data-confirm-logout>Log Out</a>
  </header>
  <div class="app-body">
    <nav class="app-sidebar" style="--nav-count: <?php echo count($navItems); ?>;">
      <?php foreach ($navItems as $label => $nav): ?>
        <a href="<?php echo $nav[0]; ?>" class="app-nav-item<?php echo ($activePage === $label) ? ' active' : ''; ?>">
          <i class="fa-solid <?php echo htmlspecialchars($nav[1]); ?> fa-fw app-nav-icon" aria-hidden="true"></i>
          <span class="app-nav-label"><?php echo htmlspecialchars($label); ?></span>
          <?php if ($label === 'Notifications' && $unreadNotifications): ?><span class="nav-count"><?php echo $unreadNotifications; ?></span><?php endif; ?>
        </a>
      <?php endforeach; ?>
    </nav>
    <main class="app-main">
