<?php

$allowedRoles = ['Admin'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';
header('Content-Type: application/json');

$response = ['status' => 'error', 'message' => 'Invalid request.'];

$action     = $_POST['action'] ?? '';
$supplierId = (int)($_POST['supplier_id'] ?? 0);

if ($supplierId <= 0) {
    echo json_encode($response);
    exit;
}

$target = $conn->query("SELECT name FROM suppliers WHERE id = $supplierId")->fetch_assoc();
if (!$target) {
    $response['message'] = 'Supplier not found.';
    echo json_encode($response);
    exit;
}

if ($action === 'update') {
    $name  = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $phone = trim($_POST['phone'] ?? '');

    if ($name === '') {
        $response['message'] = 'Supplier name cannot be empty.';
        echo json_encode($response);
        exit;
    }

    $stmt = $conn->prepare("UPDATE suppliers SET name = ?, contact_email = ?, contact_phone = ? WHERE id = ?");
    $stmt->bind_param("sssi", $name, $email, $phone, $supplierId);
    if ($stmt->execute()) {
        logActivity($conn, 'supplier.update', "Updated supplier \"$name\"");
        $response = ['status' => 'success', 'message' => 'Supplier updated.',
                     'name' => $name, 'email' => $email, 'phone' => $phone];
    } else {
        $response['message'] = 'Could not update supplier.';
    }
    $stmt->close();

} elseif ($action === 'delete') {
    
    
    $inUse = $conn->query("SELECT COUNT(*) c FROM stock_items WHERE supplier_id = $supplierId")->fetch_assoc()['c'];
    $userInUse = $conn->query("SELECT COUNT(*) c FROM users WHERE supplier_id = $supplierId")->fetch_assoc()['c'];
    if ($inUse > 0) {
        $response['message'] = "Cannot delete — $inUse stock item(s) still reference this supplier.";
        echo json_encode($response);
        exit;
    }
    if ($userInUse > 0) {
        $response['message'] = "Cannot delete — $userInUse user account(s) still represent this supplier.";
        echo json_encode($response);
        exit;
    }

    $stmt = $conn->prepare("DELETE FROM suppliers WHERE id = ?");
    $stmt->bind_param("i", $supplierId);
    if ($stmt->execute()) {
        logActivity($conn, 'supplier.delete', "Deleted supplier \"{$target['name']}\"");
        $response = ['status' => 'success', 'message' => 'Supplier deleted.'];
    } else {
        $response['message'] = 'Could not delete supplier.';
    }
    $stmt->close();
}

$conn->close();
echo json_encode($response);
