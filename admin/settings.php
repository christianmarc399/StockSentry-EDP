<?php

$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'System Settings';
$flash = '';
$flashType = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['save_settings'])) {
    $incoming = [
        'company_name'              => trim($_POST['company_name'] ?? ''),
        'default_reorder_threshold' => (string)(int)($_POST['default_reorder_threshold'] ?? 20),
        'expiry_warning_days'       => (string)(int)($_POST['expiry_warning_days'] ?? 90),
    ];

    if ($incoming['company_name'] === '') {
        $flash = 'Company name cannot be empty.';
        $flashType = 'error';
    } elseif ((int)$incoming['expiry_warning_days'] < 1) {
        $flash = 'Expiry warning window must be at least 1 day.';
        $flashType = 'error';
    } else {
        $previousCompany = (string)getSetting($conn, 'company_name', 'StockSentry');
        $stmt = $conn->prepare("
            INSERT INTO system_settings (setting_key, setting_value) VALUES (?, ?)
            ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value)
        ");
        foreach ($incoming as $key => $value) {
            $stmt->bind_param("ss", $key, $value);
            $stmt->execute();
        }
        $stmt->close();
        logActivity($conn, 'settings.update', 'Updated system settings');
        if ($previousCompany !== $incoming['company_name']) {
            notifyRole($conn, 'Manager', 'Company details updated', 'The system company name is now ' . $incoming['company_name'] . '.', 'info');
            notifyRole($conn, 'Supplier', 'Buying organization updated', 'The organization you supply to is now ' . $incoming['company_name'] . '.', 'info');
        }
        $flash = 'Settings saved.';
        $flashType = 'success';
    }
}



@$conn->query("DELETE FROM system_settings WHERE setting_key = 'auto_order_enabled'");
$settings = [];
$res = $conn->query("SELECT setting_key, setting_value FROM system_settings");
while ($row = $res->fetch_assoc()) {
    $settings[$row['setting_key']] = $row['setting_value'];
}
function setting($settings, $key, $fallback = '') {
    return htmlspecialchars($settings[$key] ?? $fallback);
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — System Settings</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_admin.php'; ?>

  <div class="app-header">
    <h1>System Settings</h1>
    <p>Set organization details and stock alert defaults. Purchase orders are created manually by Managers.</p>
  </div>

  <?php if ($flash): ?>
    <div class="flash <?php echo $flashType === 'error' ? 'error' : ''; ?>" data-swal-flash="<?php echo $flashType === 'error' ? 'error' : 'success'; ?>"><?php echo htmlspecialchars($flash); ?></div>
  <?php endif; ?>

  <button type="button" class="btn-mini btn-mini-orange" onclick="openStockSentryForm('systemSettingsForm')">Edit System Settings</button>
  <form id="systemSettingsForm" class="mini-form hidden" method="POST" action="settings.php" style="max-width:520px;" data-confirm="Save system settings?" data-confirm-text="These organization and stock alert defaults affect the whole system." data-confirm-button="Save Settings">
    <div class="form-group">
      <label>Company Name</label>
      <input type="text" name="company_name" value="<?php echo setting($settings, 'company_name', 'StockSentry'); ?>" required>
    </div>

    <div class="form-group">
      <label>Default Low-Stock Alert Threshold (units)</label>
      <input type="number" name="default_reorder_threshold" min="0"
             value="<?php echo setting($settings, 'default_reorder_threshold', '20'); ?>">
    </div>

    <div class="form-group">
      <label>Expiry Warning Window (days)</label>
      <input type="number" name="expiry_warning_days" min="1"
             value="<?php echo setting($settings, 'expiry_warning_days', '90'); ?>">
    </div>


    <button type="submit" name="save_settings" class="btn-mini btn-mini-orange">Save Settings</button>
  </form>

<?php require '../includes/nav_end.php'; ?>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="../assets/js/app.js?v=15"></script>
</body>
</html>
