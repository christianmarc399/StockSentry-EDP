<?php
$allowedRoles=['Admin']; require_once '../includes/auth_check.php'; require_once '../includes/backup_lib.php';
$name=basename($_GET['file']??'');
if($name==='' || !preg_match('/^stocksentry_(full|differential)_\d{8}_\d{6}\.sql$/',$name)){http_response_code(400);exit('Invalid backup file.');}
$path=backupDir().DIRECTORY_SEPARATOR.$name;
if(!is_file($path)){http_response_code(404);exit('Backup file not found.');}
header('Content-Type: application/sql');header('Content-Disposition: attachment; filename="'.$name.'"');header('Content-Length: '.filesize($path));header('X-Content-Type-Options: nosniff');readfile($path);exit;
