<?php
$allowedRoles=['Supplier']; require_once '../includes/auth_check.php'; require_once '../includes/db.php';
function invoiceBack($message,$error=false){ $_SESSION['invoice_flash']=$message; $_SESSION['invoice_flash_error']=$error; header('Location: records.php'); exit; }
$supplierId=(int)($_SESSION['supplier_id']??0); if(!$supplierId){$u=$conn->query('SELECT supplier_id FROM users WHERE id='.(int)$_SESSION['user_id'])->fetch_assoc();$supplierId=(int)($u['supplier_id']??0);}
$group=trim($_POST['group_id']??''); if($group==='') invoiceBack('Choose a purchase first.',true);
$groupSql=$conn->real_escape_string($group);
$where=strpos($group,'purchase-')===0?'po.id='.(int)substr($group,9):"po.order_group_id='$groupSql'";
$owned=$conn->query("SELECT COUNT(*) n FROM purchase_orders po WHERE $where AND po.supplier_id=$supplierId")->fetch_assoc();
if(!$owned||(int)$owned['n']===0) invoiceBack('Purchase not found or access denied.',true);
if(!isset($_FILES['invoice'])||$_FILES['invoice']['error']!==UPLOAD_ERR_OK) invoiceBack('Choose an receipt file to upload.',true);
$f=$_FILES['invoice']; if($f['size']>10*1024*1024) invoiceBack('The receipt file must be 10 MB or smaller.',true);
$mime=(new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name']);
$allowed=['application/pdf'=>'pdf','image/jpeg'=>'jpg','image/png'=>'png','image/webp'=>'webp'];
if(!isset($allowed[$mime])) invoiceBack('Upload a PDF, JPG, PNG, or WEBP receipt file.',true);
$dir=__DIR__.'/../private_uploads/invoices'; if(!is_dir($dir)&&!mkdir($dir,0750,true)) invoiceBack('Could not create secure invoice storage.',true);
if(!file_exists($dir.'/.htaccess')) file_put_contents($dir.'/.htaccess',"Require all denied\nDeny from all\n");
$name=basename(str_replace('\\','/',(string)$f['name'])); $stored='invoice_'.bin2hex(random_bytes(16)).'.'.$allowed[$mime];
if(!move_uploaded_file($f['tmp_name'],$dir.'/'.$stored)) invoiceBack('Could not save the receipt file.',true);
// Keep one current invoice per purchase; old files are retained for audit/recovery.
$groupForReceipt=$group;
$stmt=$conn->prepare("INSERT INTO purchase_receipts (order_group_id,invoice_path,invoice_original_name,invoice_mime_type,invoice_uploaded_by,invoice_uploaded_at) VALUES (?,?,?,?,?,NOW()) ON DUPLICATE KEY UPDATE invoice_path=VALUES(invoice_path),invoice_original_name=VALUES(invoice_original_name),invoice_mime_type=VALUES(invoice_mime_type),invoice_uploaded_by=VALUES(invoice_uploaded_by),invoice_uploaded_at=NOW()");
$relative='private_uploads/invoices/'.$stored; $uid=(int)$_SESSION['user_id'];
$stmt->bind_param('ssssi',$groupForReceipt,$relative,$name,$mime,$uid);
if(!$stmt->execute()){ @unlink($dir.'/'.$stored); invoiceBack('The invoice could not be linked to this purchase.',true); }
$stmt->close(); invoiceBack('Receipt uploaded successfully.');
