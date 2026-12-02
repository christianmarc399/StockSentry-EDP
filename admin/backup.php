<?php

$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';
require_once '../includes/backup_lib.php';

$activePage = 'Backup & Recovery';

$flash = $_SESSION['backup_flash'] ?? '';
$flashType = $_SESSION['backup_flash_type'] ?? '';
unset($_SESSION['backup_flash'], $_SESSION['backup_flash_type']);


$tables = backupTables($conn);
$counts = [];
foreach ($tables as $t) {
    $res = $conn->query("SELECT COUNT(*) c FROM `$t`");
    $counts[$t] = $res ? $res->fetch_assoc()['c'] : 'n/a';
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Backup &amp; Recovery</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_admin.php'; ?>

  <div class="app-header">
    <h1>Backup &amp; Recovery</h1>
    <p>Export a full snapshot of the database, or restore from a previous one</p>
  </div>

  <?php if ($flash): ?>
    <div class="flash <?php echo $flashType === 'error' ? 'error' : ''; ?>" data-swal-flash="<?php echo $flashType === 'error' ? 'error' : 'success'; ?>"><?php echo htmlspecialchars($flash); ?></div>
  <?php endif; ?>

  <h2 class="section-title">Current Database Contents</h2>
  <div class="table-frame">
  <table class="data-table" style="max-width:520px;">
    <thead><tr><th>Table</th><th>Rows</th></tr></thead>
    <tbody>
      <?php foreach ($counts as $table => $c): ?>
        <tr><td><?php echo htmlspecialchars($table); ?></td><td><?php echo htmlspecialchars((string)$c); ?></td></tr>
      <?php endforeach; ?>
    </tbody>
  </table>
  </div>

  <h2 class="section-title">Create a Backup</h2>
  <p style="color:var(--ink-soft);font-size:14px;max-width:65ch;margin-bottom:16px;">Full backups contain the complete database. Differential backups contain database changes since the most recent full backup and must be kept with that full backup for recovery.</p>
  <div style="display:flex;gap:12px;flex-wrap:wrap;margin-bottom:24px;">
    <form method="POST" action="backup_create.php" data-confirm="Create a Full Backup?" data-confirm-text="A complete snapshot of the current database will be created." data-confirm-button="Create Full Backup"><input type="hidden" name="backup_type" value="full"><button class="btn-mini btn-mini-dark" type="submit">Create Full Backup</button></form>
    <form method="POST" action="backup_create.php" data-confirm="Create a Differential Backup?" data-confirm-text="This backup will contain changes since the latest Full Backup." data-confirm-button="Create Differential Backup"><input type="hidden" name="backup_type" value="differential"><button class="btn-mini btn-mini-orange" type="submit">Create Differential Backup</button></form>
  </div>

  <h2 class="section-title">Automatic Backups</h2>
  <?php $schedule=backupJsonRead('backup_schedule.json',['full_enabled'=>true,'full_every_days'=>7,'differential_enabled'=>true]); ?>
  <button type="button" class="btn-mini btn-mini-dark" onclick="openStockSentryForm('backupScheduleForm')">Configure Automatic Backups</button>
  <form id="backupScheduleForm" class="mini-form hidden" method="POST" action="backup_schedule_save.php" style="max-width:620px;" data-confirm="Save automatic backup settings?" data-confirm-text="The scheduled Full and Differential backup settings will be updated." data-confirm-button="Save Settings">
    <label style="display:flex;align-items:center;gap:10px;margin:10px 0;"><input type="checkbox" name="full_enabled" value="1" <?php echo !empty($schedule['full_enabled'])?'checked':''; ?>> Enable automatic Full Backups</label>
    <div class="form-group"><label>Run a Full Backup every (days)</label><input type="number" name="full_every_days" min="1" max="365" value="<?php echo (int)($schedule['full_every_days']??7); ?>"></div>
    <label style="display:flex;align-items:center;gap:10px;margin:10px 0 16px;"><input type="checkbox" name="differential_enabled" value="1" <?php echo !empty($schedule['differential_enabled'])?'checked':''; ?>> Enable automatic Differential Backups (daily)</label>
    <button type="submit" class="btn-mini btn-mini-dark">Save Automatic Backup Settings</button>
  </form>

  <h2 class="section-title">Backup History</h2>
  <?php $backupLogs=backupJsonRead('backup_logs.json',[]); ?>
  <div class="table-frame"><table class="data-table"><thead><tr><th>Date &amp; Time</th><th>Type</th><th>Status</th><th>File</th><th>Details</th></tr></thead><tbody>
  <?php if(!$backupLogs): ?><tr><td colspan="5">No backups have been recorded yet.</td></tr><?php else: foreach($backupLogs as $entry): ?><tr><td><?php echo htmlspecialchars(backupDisplayTime($entry)); ?></td><td><?php echo htmlspecialchars(ucfirst($entry['type']??'')); ?></td><td><?php echo htmlspecialchars($entry['status']??''); ?></td><td><?php if(!empty($entry['filename']) && ($entry['status']??'')==='Success'): ?><a href="backup_download.php?file=<?php echo rawurlencode(basename($entry['filename'])); ?>"><?php echo htmlspecialchars($entry['filename']); ?></a><?php else: ?><?php echo htmlspecialchars($entry['filename']??''); ?><?php endif; ?></td><td><?php echo htmlspecialchars($entry['message']??''); ?></td></tr><?php endforeach; endif; ?>
  </tbody></table></div>

  <h2 class="section-title">Restore from Backup</h2>
  <div class="flash error" style="max-width:60ch;">
    Restoring replaces the current contents of any table found in the uploaded
    file. This cannot be undone — export a fresh backup first.
  </div>

  <button type="button" class="btn-mini btn-mini-orange" onclick="openStockSentryForm('restoreForm')">Choose Backup to Restore</button>
  <form class="mini-form hidden" id="restoreForm" method="POST" action="backup_restore.php" enctype="multipart/form-data" data-confirm="Restore this database backup?" data-confirm-text="This replaces current database contents for tables in the backup. Create a fresh backup first." data-confirm-button="Restore Database">
    <div class="form-group">
      <label>Backup File (.sql)</label>
      <input type="file" name="backup_file" accept=".sql" required>
    </div>
    <button type="submit" class="btn-mini btn-mini-orange" id="restoreBtn">Restore Database</button>
  </form>

<?php require '../includes/nav_end.php'; ?>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="../assets/js/app.js?v=15"></script>
</body>
</html>
