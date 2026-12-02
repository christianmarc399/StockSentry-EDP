<?php
$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';
header('Content-Type: application/json');

$response = ['status' => 'error', 'message' => 'Invalid request.'];
$action = $_POST['action'] ?? '';
$poId = (int)($_POST['po_id'] ?? 0);

if ($poId <= 0) { echo json_encode($response); exit; }

$stmt = $conn->prepare("SELECT po.*, si.name AS item_name, si.generic_name, si.brand_name, COALESCE(NULLIF(si.brand_name,''), NULLIF(si.generic_name,''), si.name) AS display_item_name, s.name AS supplier_name FROM purchase_orders po JOIN stock_items si ON si.id = po.stock_item_id JOIN suppliers s ON s.id = po.supplier_id WHERE po.id = ?");
$stmt->bind_param('i', $poId); $stmt->execute(); $po = $stmt->get_result()->fetch_assoc(); $stmt->close();
if (!$po) { $response['message']='Purchase order not found.'; echo json_encode($response); exit; }

if ($action === 'approve') {
    $stmt = $conn->prepare("UPDATE purchase_orders SET status='sent' WHERE id=? AND status='pending'");
    $stmt->bind_param('i',$poId);
    if ($stmt->execute() && $stmt->affected_rows > 0) {
        logActivity($conn,'po.approve',"Approved PO #$poId for \"{$po['display_item_name']}\"");
        notifySupplier($conn,(int)$po['supplier_id'],'New purchase order',"PO #$poId for {$po['quantity_ordered']} × \"{$po['display_item_name']}\" is ready for acknowledgement.",'info',$poId,(int)$_SESSION['user_id']);
        $response=['status'=>'success','message'=>"PO #$poId approved and sent.",'newStatus'=>'SENT'];
    } else $response['message']='Order already processed.';
    $stmt->close();
} elseif ($action === 'receive') {
    $batchNumber = trim($_POST['batch_number'] ?? '');
    
    
    
    if ($batchNumber === '') {
        $response['message'] = 'Enter the batch or lot number before receiving this delivery.';
        echo json_encode($response); $conn->close(); exit;
    }
    $qty=(int)$po['quantity_ordered']; $itemId=(int)$po['stock_item_id'];
    $conn->begin_transaction();
    try {
        $lock=$conn->prepare("SELECT status FROM purchase_orders WHERE id=? FOR UPDATE");
        $lock->bind_param('i',$poId); $lock->execute(); $locked=$lock->get_result()->fetch_assoc(); $lock->close();
        if (!$locked || !in_array($locked['status'], ['shipped','sent'], true)) throw new Exception('This order is not awaiting delivery, or it has already been received.');
        
        
        
        $catalogue=$conn->prepare("SELECT expiry_date FROM stock_items WHERE id=? AND supplier_id=? FOR UPDATE");
        $catalogue->bind_param('ii',$itemId,$po['supplier_id']);
        if (!$catalogue->execute()) throw new Exception('Could not verify the supplier catalogue expiry date.');
        $catalogueRow=$catalogue->get_result()->fetch_assoc(); $catalogue->close();
        if (!$catalogueRow) throw new Exception('The ordered item is no longer available in this supplier catalogue.');
        $expiryDate = !empty($catalogueRow['expiry_date']) ? $catalogueRow['expiry_date'] : null;

        $existing=$conn->prepare("SELECT id FROM stock_batches WHERE purchase_order_id=? LIMIT 1");
        $existing->bind_param('i',$poId); $existing->execute(); $duplicate=$existing->get_result()->fetch_assoc(); $existing->close();
        if ($duplicate) throw new Exception('A batch has already been recorded for this purchase order.');
        $batch=$conn->prepare("INSERT INTO stock_batches (stock_item_id,purchase_order_id,batch_number,expiry_date,quantity_received,quantity_remaining) VALUES (?,?,?,?,?,?)");
        $batch->bind_param('iissii',$itemId,$poId,$batchNumber,$expiryDate,$qty,$qty);
        if (!$batch->execute()) throw new Exception('Could not record the inventory batch.'); $batch->close();
        $up=$conn->prepare("UPDATE purchase_orders SET status='received' WHERE id=? AND status IN ('shipped','sent')"); $up->bind_param('i',$poId);
        if (!$up->execute() || $up->affected_rows!==1) throw new Exception('This order was already processed.'); $up->close();
        $defaultThreshold=(int)getSetting($conn, 'default_reorder_threshold', 20);
        $stock=$conn->prepare("UPDATE stock_items SET quantity=quantity+?,manager_tracked=1,reorder_threshold=IF(reorder_threshold<=0,?,reorder_threshold),expiry_date=IF(supplier_id IS NULL,(SELECT MIN(sb.expiry_date) FROM stock_batches sb WHERE sb.stock_item_id=stock_items.id AND sb.is_archived=0 AND sb.quantity_remaining>0 AND sb.expiry_date IS NOT NULL),expiry_date) WHERE id=?");
        $stock->bind_param('iii',$qty,$defaultThreshold,$itemId); if (!$stock->execute()) throw new Exception('Could not update pharmacy stock.'); $stock->close();
        $msg="Received $qty units from PO #$poId into batch $batchNumber".($expiryDate?" (expires $expiryDate)":'');
        $logStmt=$conn->prepare("INSERT INTO stock_log (stock_item_id,message) VALUES (?,?)"); $logStmt->bind_param('is',$itemId,$msg); if(!$logStmt->execute()) throw new Exception('Could not record stock history.'); $logStmt->close();
        recordTransaction($conn,$poId,'receipt',(int)$_SESSION['user_id'],'',$msg);
        $conn->commit();
        logActivity($conn,'po.receive',"Received PO #$poId — +$qty units of {$po['display_item_name']} (batch $batchNumber)");
        notifySupplier($conn,(int)$po['supplier_id'],'Delivery received',"PO #$poId for \"{$po['display_item_name']}\" has been received by the stockroom.",'success',$poId,(int)$_SESSION['user_id']);
        $response=['status'=>'success','message'=>"Received $qty units of {$po['display_item_name']} into batch $batchNumber.",'newStatus'=>'RECEIVED'];
    } catch(Throwable $e) { $conn->rollback(); $response['message']=$e->getMessage(); }
    echo json_encode($response); $conn->close(); exit;

}
$conn->close(); echo json_encode($response);
