<?php








if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
header("Pragma: no-cache");
header("Expires: 0");

function roleHomePath($role) {
    switch ($role) {
        case 'Admin':   return 'admin/dashboard.php';
        case 'Manager': return 'manager/dashboard.php';
        case 'Supplier': return 'supplier/dashboard.php';
        default:        return 'login.php';
    }
}

if (!isset($_SESSION['user_id'])) {
    header("Location: /EDP/login.php");
    exit;
}

if (isset($allowedRoles) && is_array($allowedRoles)) {
    $role = $_SESSION['role'] ?? '';
    if (!in_array($role, ['Admin', 'Manager', 'Supplier'], true)) {
        session_unset();
        session_destroy();
        header('Location: /EDP/login.php');
        exit;
    }
    if (!in_array($role, $allowedRoles, true)) {
        header("Location: /EDP/" . roleHomePath($role));
        exit;
    }
}
