<?php
$allowedRoles=['Manager']; require_once '../includes/auth_check.php'; require_once '../includes/db.php';
$group=trim($_GET['group_id']??''); if($group===''){http_response_code(400);exit('Missing purchase.');}
$g=$conn->real_escape_string($group); $where=strpos($group,'purchase-')===0?'po.id='.(int)substr($group,9):"po.order_group_id='$g'";
$check=$conn->query("SELECT COUNT(*) n FROM purchase_orders po WHERE $where AND po.manager_id=".(int)$_SESSION['user_id'])->fetch_assoc();
if(!$check||(int)$check['n']===0){http_response_code(403);exit('Access denied.');}
$stmt=$conn->prepare('SELECT invoice_path,invoice_original_name,invoice_mime_type FROM purchase_receipts WHERE order_group_id=?');$stmt->bind_param('s',$group);$stmt->execute();$file=$stmt->get_result()->fetch_assoc();$stmt->close();
if(!$file||empty($file['invoice_path'])){http_response_code(404);exit('Invoice not found.');}
$base=realpath(__DIR__.'/../private_uploads/invoices');$path=realpath(__DIR__.'/../'.$file['invoice_path']);
if(!$base||!$path||strpos($path,$base.DIRECTORY_SEPARATOR)!==0||!is_file($path)){http_response_code(404);exit('Invoice file unavailable.');}
$mime=$file['invoice_mime_type']?:'application/octet-stream';$name=preg_replace('/[^A-Za-z0-9._ -]/','_',basename($file['invoice_original_name']?:'invoice'));
header('Content-Type: '.$mime);header('Content-Length: '.filesize($path));header('X-Content-Type-Options: nosniff');header('Content-Disposition: '.(isset($_GET['download'])?'attachment':'inline').'; filename="'.$name.'"');readfile($path);exit;
