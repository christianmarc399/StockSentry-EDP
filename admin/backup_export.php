<?php





$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$tables = ['users', 'suppliers', 'stock_items', 'purchase_orders',
           'stock_log', 'login_audit', 'activity_log', 'system_settings'];

$filename = 'stocksentry_backup_' . date('Y-m-d_His') . '.sql';

header('Content-Type: application/octet-stream');
header('Content-Disposition: attachment; filename="' . $filename . '"');
header('Pragma: no-cache');
header('Expires: 0');

$out  = "-- StockSentry database backup\n";
$out .= "-- Generated: " . date('Y-m-d H:i:s') . "\n";
$out .= "-- By: " . ($_SESSION['username'] ?? 'unknown') . "\n\n";
$out .= "SET FOREIGN_KEY_CHECKS=0;\n\n";
echo $out;

foreach ($tables as $table) {
    
    $createRes = $conn->query("SHOW CREATE TABLE `$table`");
    if (!$createRes) continue;
    $createRow = $createRes->fetch_assoc();
    $createSql = $createRow['Create Table'] ?? '';

    echo "-- ------------------------------------------------\n";
    echo "-- Table: $table\n";
    echo "-- ------------------------------------------------\n";
    echo "DROP TABLE IF EXISTS `$table`;\n";
    echo $createSql . ";\n\n";

    
    $rows = $conn->query("SELECT * FROM `$table`");
    if ($rows && $rows->num_rows > 0) {
        while ($row = $rows->fetch_assoc()) {
            $cols = array_map(function ($c) { return "`$c`"; }, array_keys($row));

            $vals = array_map(function ($v) use ($conn) {
                if ($v === null) return 'NULL';
                return "'" . $conn->real_escape_string($v) . "'";
            }, array_values($row));

            echo "INSERT INTO `$table` (" . implode(', ', $cols) . ") VALUES (" . implode(', ', $vals) . ");\n";
        }
        echo "\n";
    }
}

echo "SET FOREIGN_KEY_CHECKS=1;\n";

logActivity($conn, 'backup.export', "Exported database backup ($filename)");
$conn->close();
exit;
