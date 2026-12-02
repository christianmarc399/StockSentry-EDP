<?php


$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';
header('Content-Type: application/json');

$response = ['status' => 'error', 'message' => 'Invalid request.'];

$action = $_POST['action'] ?? '';
$userId = (int)($_POST['user_id'] ?? 0);

if ($userId <= 0) {
    echo json_encode($response);
    exit;
}


$targetRow = $conn->query("SELECT username, role, supplier_id FROM users WHERE id = $userId")->fetch_assoc();
if (!$targetRow) {
    $response['message'] = 'User not found.';
    echo json_encode($response);
    exit;
}
$targetName = $targetRow['username'];

if ($action === 'update') {
    $newRole     = trim($_POST['role'] ?? 'Manager');
    $newPassword = trim($_POST['password'] ?? '');
    $supplierId = (int)($_POST['supplier_id'] ?? 0);

    if (!in_array($newRole, ['Admin', 'Manager', 'Supplier'], true)) {
        $response['message'] = 'Invalid role.';
        echo json_encode($response);
        exit;
    }

    if ($newRole === 'Supplier' && $supplierId <= 0) {
        $response['message'] = 'A Supplier account must be linked to a supplier record.';
        echo json_encode($response);
        exit;
    }
    $supplierVal = $newRole === 'Supplier' ? $supplierId : null;

    
    
    if ($targetRow['role'] === 'Admin' && $newRole !== 'Admin') {
        $adminCount = $conn->query("SELECT COUNT(*) c FROM users WHERE role = 'Admin'")->fetch_assoc()['c'];
        if ($adminCount <= 1) {
            $response['message'] = 'Cannot change the role of the last remaining Admin.';
            echo json_encode($response);
            exit;
        }
    }

    if ($newPassword !== '') {
        if (strlen($newPassword) < 6) {
            $response['message'] = 'Password must be at least 6 characters.';
            echo json_encode($response);
            exit;
        }
        $hashed = password_hash($newPassword, PASSWORD_DEFAULT);
        $stmt = $conn->prepare("UPDATE users SET role = ?, password = ?, supplier_id = ? WHERE id = ?");
        $stmt->bind_param("ssii", $newRole, $hashed, $supplierVal, $userId);
        $detail = "Updated \"$targetName\" — role set to $newRole, password reset";
    } else {
        $stmt = $conn->prepare("UPDATE users SET role = ?, supplier_id = ? WHERE id = ?");
        $stmt->bind_param("sii", $newRole, $supplierVal, $userId);
        $detail = "Updated \"$targetName\" — role set to $newRole";
    }

    if ($stmt->execute()) {
        logActivity($conn, 'user.update', $detail);
        $response = ['status' => 'success', 'message' => 'User updated.', 'role' => $newRole, 'supplierId' => $supplierVal];

        
        if ($userId === (int)$_SESSION['user_id']) {
            $_SESSION['role'] = $newRole;
            $response['reload'] = true;
        }
    } else {
        $response['message'] = 'Could not update user.';
    }
    $stmt->close();

} elseif ($action === 'delete') {
    if ($userId === (int)$_SESSION['user_id']) {
        $response['message'] = 'You cannot delete your own account while logged in.';
        echo json_encode($response);
        exit;
    }

    if ($targetRow['role'] === 'Admin') {
        $adminCount = $conn->query("SELECT COUNT(*) c FROM users WHERE role = 'Admin'")->fetch_assoc()['c'];
        if ($adminCount <= 1) {
            $response['message'] = 'Cannot delete the last remaining Admin account.';
            echo json_encode($response);
            exit;
        }
    }

    $stmt = $conn->prepare("DELETE FROM users WHERE id = ?");
    $stmt->bind_param("i", $userId);
    if ($stmt->execute()) {
        logActivity($conn, 'user.delete', "Deleted account \"$targetName\"");
        $response = ['status' => 'success', 'message' => 'User deleted.'];
    } else {
        $response['message'] = 'Could not delete user.';
    }
    $stmt->close();
}

$conn->close();
echo json_encode($response);
