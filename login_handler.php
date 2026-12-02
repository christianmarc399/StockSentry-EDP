<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

require_once 'includes/db.php';
header('Content-Type: application/json');

$response = ['status' => 'error', 'message' => 'Invalid request.'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username'] ?? '');
    $password = trim($_POST['password'] ?? '');

    if ($username === '' || $password === '') {
        $response['message'] = 'Username and password are required.';
        echo json_encode($response);
        exit;
    }

    $stmt = $conn->prepare("SELECT id, username, password, role, supplier_id FROM users WHERE username = ? LIMIT 1");
    $stmt->bind_param("s", $username);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 1) {
        $user = $result->fetch_assoc();

        if (password_verify($password, $user['password'])) {
            if (!in_array($user['role'], ['Admin', 'Manager', 'Supplier'], true)) {
                $response['message'] = 'This account is not assigned a supported role. Please contact an administrator.';
                echo json_encode($response);
                exit;
            }
            $_SESSION['user_id']  = $user['id'];
            $_SESSION['username'] = $user['username'];
            $_SESSION['role']     = $user['role'];
            $_SESSION['supplier_id'] = (int)($user['supplier_id'] ?? 0);

            $response = [
                'status'   => 'success',
                'message'  => 'Login successful.',
                'username' => $user['username'],
                'role'     => $_SESSION['role']
            ];
        } else {
            $response['message'] = 'Incorrect username or password.';
        }
    } else {
        $response['message'] = 'Incorrect username or password.';
    }

    $stmt->close();
}

$conn->close();
echo json_encode($response);
