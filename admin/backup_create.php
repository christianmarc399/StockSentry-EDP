<?php
$allowedRoles=['Admin']; require_once '../includes/auth_check.php'; require_once '../includes/db.php'; require_once '../includes/backup_lib.php';
if($_SERVER['REQUEST_METHOD']!=='POST'){header('Location: backup.php');exit;}
$type=$_POST['backup_type']??'';
try{$result=backupCreate($conn,$type,$_SESSION['username']??'Admin'); $_SESSION['backup_flash']='Backup created: '.$result['filename']; $_SESSION['backup_flash_type']='success'; logActivity($conn,'backup.'.$type,'Created '.$result['filename']);}
catch(Throwable $e){$_SESSION['backup_flash']='Backup failed: '.$e->getMessage();$_SESSION['backup_flash_type']='error';}
header('Location: backup.php');exit;
