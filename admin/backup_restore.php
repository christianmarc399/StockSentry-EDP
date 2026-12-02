<?php




$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

function finish($message, $type) {
    $_SESSION['backup_flash'] = $message;
    $_SESSION['backup_flash_type'] = $type;
    header("Location: backup.php");
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !isset($_FILES['backup_file'])) {
    finish('No file was uploaded.', 'error');
}

$file = $_FILES['backup_file'];

if ($file['error'] !== UPLOAD_ERR_OK) {
    finish('Upload failed. The file may be larger than the server allows.', 'error');
}

$ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
if ($ext !== 'sql') {
    finish('Only .sql files can be restored.', 'error');
}

$sql = file_get_contents($file['tmp_name']);
if ($sql === false || trim($sql) === '') {
    finish('The uploaded file was empty or unreadable.', 'error');
}



$currentUsername = $_SESSION['username'];


if ($conn->multi_query($sql)) {
    
    do {
        if ($result = $conn->store_result()) {
            $result->free();
        }
    } while ($conn->more_results() && $conn->next_result());
}

if ($conn->errno) {
    finish('Restore failed: ' . $conn->error, 'error');
}



$check = $conn->query("SELECT id, role FROM users WHERE username = '" . $conn->real_escape_string($currentUsername) . "' LIMIT 1");
if (!$check || $check->num_rows === 0) {
    $conn->close();
    session_destroy();
    header("Location: ../login.php");
    exit;
}


$row = $check->fetch_assoc();
$_SESSION['user_id'] = $row['id'];
$_SESSION['role']    = $row['role'];

logActivity($conn, 'backup.restore', "Restored database from \"{$file['name']}\"");
$conn->close();

finish('Database restored successfully from "' . htmlspecialchars($file['name']) . '".', 'success');
