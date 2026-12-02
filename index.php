<?php

if (session_status() === PHP_SESSION_NONE) { session_start(); }
$loggedIn = isset($_SESSION['user_id']);
$ctaHref = 'login.php';
$ctaLabel = 'Log In to Dashboard';
if ($loggedIn) {
    $role = $_SESSION['role'] ?? '';
    if ($role === 'Admin') { $ctaHref = 'admin/dashboard.php'; }
    elseif ($role === 'Manager') { $ctaHref = 'manager/dashboard.php'; }
    elseif ($role === 'Supplier') { $ctaHref = 'supplier/dashboard.php'; }
    else { $ctaHref = 'login.php'; }
    $ctaLabel = 'Go to Dashboard';
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Pharmacy Stock Management</title>
  <link rel="stylesheet" href="assets/css/style.css?v=24">
</head>
<body class="page-fade">

  <nav class="site-nav">
    <a href="index.php" class="brand">StockSentry</a>
    <span class="nav-ref"></span>
    <a href="<?php echo $ctaHref; ?>" class="nav-cta"><?php echo $loggedIn ? 'Dashboard' : 'Log In'; ?></a>
  </nav>

  <section class="hero">
    <div class="hero-copy">
      <span class="eyebrow">Pharmacy Stock · Expiry Alerts · Reordering</span>
      <h1>Medicine stock,<br><em>under control.</em></h1>
      <p class="lede">
        Keep medicines and medical supplies organized, spot low stock and upcoming expiry dates, and coordinate replenishment with your suppliers before shelves run short.
      </p>
      <div class="hero-actions">
        <a href="<?php echo $ctaHref; ?>" class="btn-primary"><?php echo $ctaLabel; ?></a>
        <span class="fine-print">Clearer stock levels. Fewer missed expiry dates.</span>
      </div>
    </div>

  </section>

  <section class="pipeline">
    <h2>Stay ahead of pharmacy stock</h2>
    <p>From incoming supplies to the next reorder, keep your pharmacy stock visible and easier to manage.</p>

    <div class="ledger">
      <div class="ledger-row">
        <span class="ledger-row__no">01</span>
        <span class="ledger-icon" aria-hidden="true">
          <svg viewBox="0 0 24 24" width="22" height="22"><circle cx="10" cy="10" r="6.5" fill="none" stroke="var(--orange-deep)" stroke-width="2"/><line x1="15" y1="15" x2="21" y2="21" stroke="var(--orange-deep)" stroke-width="2" stroke-linecap="round"/></svg>
        </span>
        <span class="ledger-row__name">Track</span>
        <span class="ledger-row__desc">Keep quantities, suppliers, and expiry dates organized in one place.</span>
      </div>
      <div class="ledger-row">
        <span class="ledger-row__no">02</span>
        <span class="ledger-icon" aria-hidden="true">
          <svg viewBox="0 0 24 24" width="22" height="22"><path d="M12 3a5 5 0 0 0-5 5v3.5L5 15h14l-2-3.5V8a5 5 0 0 0-5-5z" fill="none" stroke="var(--orange-deep)" stroke-width="2" stroke-linejoin="round"/><path d="M9.5 18a2.5 2.5 0 0 0 5 0" fill="none" stroke="var(--orange-deep)" stroke-width="2" stroke-linecap="round"/></svg>
        </span>
        <span class="ledger-row__name">Alert</span>
        <span class="ledger-row__desc">Get a clear warning when stock runs low or an expiry date is approaching.</span>
      </div>
      <div class="ledger-row">
        <span class="ledger-row__no">03</span>
        <span class="ledger-icon" aria-hidden="true">
          <svg viewBox="0 0 24 24" width="22" height="22"><rect x="4" y="8" width="16" height="12" fill="none" stroke="var(--orange-deep)" stroke-width="2" stroke-linejoin="round"/><path d="M4 8l8-4 8 4" fill="none" stroke="var(--orange-deep)" stroke-width="2" stroke-linejoin="round"/><line x1="12" y1="8" x2="12" y2="20" stroke="var(--orange-deep)" stroke-width="1.4" opacity="0.5"/></svg>
        </span>
        <span class="ledger-row__name">Reorder</span>
        <span class="ledger-row__desc">Prepare purchase orders for the right supplier and track each order through fulfillment.</span>
      </div>
    </div>
  </section>

  

</body>
</html>
