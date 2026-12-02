<?php
$activePage = $activePage ?? '';
$unreadNotifications = 0;
if (isset($conn)) {
    $uid = (int)($_SESSION['user_id'] ?? 0);
    $res = @$conn->query("SELECT COUNT(*) c FROM notifications WHERE user_id = $uid AND is_read = 0");
    $unreadNotifications = $res ? (int)$res->fetch_assoc()['c'] : 0;
}
$navItems = [
    'Dashboard'         => ['/EDP/admin/dashboard.php', 'fa-gauge-high'],
    'Users'             => ['/EDP/admin/users.php', 'fa-users'],
    'Suppliers'         => ['/EDP/admin/suppliers.php', 'fa-truck'],
    'Notifications'     => ['/EDP/notifications.php', 'fa-bell'],
    'Audit Logs'        => ['/EDP/admin/audit_logs.php', 'fa-clipboard-list'],
    'Backup & Recovery' => ['/EDP/admin/backup.php', 'fa-database'],
    'System Settings'   => ['/EDP/admin/settings.php', 'fa-gear'],
];
?>
<div class="app-shell">
  <header class="app-topbar">
    <a href="/EDP/admin/dashboard.php" class="brand">StockSentry</a>
    <span class="nav-ref">
      <span class="tag tag-orange" style="margin-right:8px;">ADMIN</span>
      Signed in as <?php echo htmlspecialchars($_SESSION['username']); ?>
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
