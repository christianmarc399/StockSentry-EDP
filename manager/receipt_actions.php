<?php
$allowedRoles=['Manager']; require_once '../includes/auth_check.php';
header('Content-Type: application/json; charset=utf-8');
http_response_code(403);
echo json_encode(['status'=>'error','message'=>'Suppliers manage digital receipts. Managers can preview and download receipts from Receipts & Records.']);
