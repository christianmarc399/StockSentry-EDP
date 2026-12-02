<?php






if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
header("Pragma: no-cache");

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Staff</title>
  <link rel="stylesheet" href="assets/css/style.css?v=24">
</head>
<body>

  <nav class="site-nav">
    <a href="index.php" class="brand">StockSentry</a>
    <span class="nav-ref">Signed in as <?php echo htmlspecialchars($_SESSION['username']); ?></span>
    <a href="logout.php" class="nav-cta" data-confirm-logout>Log Out</a>
  </nav>

  <section class="pipeline">
    <h2>Staff Dashboard — Coming Soon</h2>
    <p>The Staff side of StockSentry hasn't been built yet. For now, this is just
    a safe landing spot so your account still works. Check back once the
    Inventory and day-to-day tools for Staff are ready.</p>
  </section>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="assets/js/logout-confirm.js?v=2"></script>
</body>
</html>
