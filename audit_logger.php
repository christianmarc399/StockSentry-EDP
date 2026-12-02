<?php



require_once 'includes/db.php';
header('Content-Type: application/json');

$response = ['status' => 'error'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username  = trim($_POST['username'] ?? '');
    $timestamp = trim($_POST['timestamp'] ?? '');

    if ($username !== '') {
        $stmt = $conn->prepare(
            "INSERT INTO login_audit (username, attempted_at) VALUES (?, ?)"
        );
        $stmt->bind_param("ss", $username, $timestamp);

        if ($stmt->execute()) {
            $response = ['status' => 'success'];
        } else {
            $response['message'] = 'Could not write audit entry.';
        }
        $stmt->close();
    } else {
        $response['message'] = 'Missing username.';
    }
}

$conn->close();
echo json_encode($response);
