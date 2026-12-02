<?php
$allowedRoles=['Admin']; require_once '../includes/auth_check.php'; require_once '../includes/backup_lib.php';
if($_SERVER['REQUEST_METHOD']==='POST'){$config=['full_enabled'=>isset($_POST['full_enabled']),'full_every_days'=>max(1,min(365,(int)($_POST['full_every_days']??7))),'differential_enabled'=>isset($_POST['differential_enabled'])]; backupJsonWrite('backup_schedule.json',$config); $_SESSION['backup_flash']='Automatic backup preferences saved.';$_SESSION['backup_flash_type']='success';}
header('Location: backup.php');exit;
