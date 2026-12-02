<?php


if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
header("Pragma: no-cache");
header("Expires: 0");




if (isset($_SESSION['user_id'])) {
    $role = $_SESSION['role'] ?? '';
    if ($role === 'Admin') { $home = 'admin/dashboard.php'; }
    elseif ($role === 'Manager') { $home = 'manager/dashboard.php'; }
    elseif ($role === 'Supplier') { $home = 'supplier/dashboard.php'; }
    else {
        session_unset();
        session_destroy();
        header('Location: login.php');
        exit;
    }
    header("Location: $home");
    exit;
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Log In</title>
  <link rel="stylesheet" href="assets/css/style.css?v=24">
</head>
<body class="page-fade">

  <nav class="site-nav">
    <a href="index.php" class="brand">StockSentry</a>
    <span class="nav-ref"></span>
    <a href="index.php" class="nav-cta">Back</a>
  </nav>

  <div class="login-shell">
    <div class="login-container" id="loginContainer">
      <h2>Welcome back</h2>
      <p class="subtext">Log in to your StockSentry dashboard</p>

      <form id="loginForm" action="" method="POST">
        <div class="form-group">
          <label for="username">Username</label>
          <input type="text" id="username" name="username" placeholder="Enter your username" autocomplete="off">
        </div>

        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" placeholder="Enter your password">
        </div>

        <button type="submit" id="loginBtn">Login</button>

        
        <div id="message" class="message"></div>
      </form>
    </div>
  </div>

  <script src="assets/js/script.js?v=8"></script>
</body>
</html>
