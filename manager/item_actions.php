<?php

$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';
header('Content-Type: application/json');

$response = ['status' => 'error', 'message' => 'Invalid request.'];

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode($response);
    exit;
}

$itemId = (int)($_POST['item_id'] ?? 0);
$action = $_POST['action'] ?? '';

if ($itemId <= 0) {
    echo json_encode($response);
    exit;
}

$targetStmt = $conn->prepare("SELECT COALESCE(NULLIF(brand_name,''), NULLIF(generic_name,''), name) AS name, sku FROM stock_items WHERE id = ? AND manager_tracked=1");
$targetStmt->bind_param("i", $itemId);
$targetStmt->execute();
$target = $targetStmt->get_result()->fetch_assoc();
$targetStmt->close();
if (!$target) {
    $response['message'] = 'Item not found.';
    echo json_encode($response);
    exit;
}

if ($action === 'adjust_quantity' || $action === 'adjust_threshold') {
    $value = (int)($_POST['value'] ?? -1);
    if ($value < 0) {
        $response['message'] = 'Value must be zero or higher.';
        echo json_encode($response);
        exit;
    }

    $column = $action === 'adjust_quantity' ? 'quantity' : 'reorder_threshold';
    if ($action === 'adjust_quantity') {
        
        $conn->begin_transaction();
        try {
            $currentStmt=$conn->prepare("SELECT quantity FROM stock_items WHERE id=? FOR UPDATE");
            $currentStmt->bind_param('i',$itemId); $currentStmt->execute(); $current=(int)$currentStmt->get_result()->fetch_assoc()['quantity']; $currentStmt->close();
            $batchCountRes=$conn->query("SELECT COUNT(*) c FROM stock_batches WHERE stock_item_id=$itemId AND is_archived=0");
            $batchCount=(int)$batchCountRes->fetch_assoc()['c'];
            if ($batchCount>0) throw new Exception('Stock quantity is calculated from the batches. Use Adjust Qty on a batch instead.');
            if ($batchCount>0 && $value<$current) {
                $remaining=$current-$value;
                $batches=$conn->query("SELECT id,quantity_remaining FROM stock_batches WHERE stock_item_id=$itemId AND is_archived=0 AND quantity_remaining>0 ORDER BY CASE WHEN expiry_date IS NULL THEN 1 ELSE 0 END,expiry_date ASC,received_at ASC,id ASC FOR UPDATE");
                while($b=$batches->fetch_assoc()) { if($remaining<=0) break; $take=min($remaining,(int)$b['quantity_remaining']); $bid=(int)$b['id']; $conn->query("UPDATE stock_batches SET quantity_remaining=quantity_remaining-$take WHERE id=$bid"); $remaining-=$take; }
                if($remaining>0) throw new Exception('Batch quantities do not match the stock total. Please reconcile batches before reducing stock.');
            } elseif ($value>$current) {
                $increase=$value-$current; $batchNo='ADJ-'.date('Ymd-His').'-'.random_int(100,999);
                $adj=$conn->prepare("INSERT INTO stock_batches (stock_item_id,purchase_order_id,batch_number,expiry_date,quantity_received,quantity_remaining) VALUES (?,NULL,?,NULL,?,?)");
                $adj->bind_param('isii',$itemId,$batchNo,$increase,$increase); if(!$adj->execute()) throw new Exception('Could not record the stock adjustment batch.'); $adj->close();
            }
            $stmt=$conn->prepare("UPDATE stock_items SET quantity=? WHERE id=?"); $stmt->bind_param('ii',$value,$itemId); if(!$stmt->execute()) throw new Exception('Could not update item quantity.'); $stmt->close();
            $conn->commit();
        } catch(Throwable $e) { $conn->rollback(); $response['message']=$e->getMessage(); echo json_encode($response); $conn->close(); exit; }
    } else {
        $stmt = $conn->prepare("UPDATE stock_items SET reorder_threshold = ? WHERE id = ?");
        $stmt->bind_param("ii", $value, $itemId);
        if (!$stmt->execute()) { $response['message']='Could not update item.'; echo json_encode($response); $conn->close(); exit; }
        $stmt->close();
    }
    $label = $action === 'adjust_quantity' ? 'Quantity' : 'Reorder threshold';
    $message = "$label set to $value units";
    $logStmt = $conn->prepare("INSERT INTO stock_log (stock_item_id, message) VALUES (?, ?)");
    $logStmt->bind_param("is", $itemId, $message); $logStmt->execute(); $logStmt->close();
    logActivity($conn, 'stock.adjust', "\"{$target['name']}\" — $message");
    $response = ['status' => 'success', 'message' => $message, 'value' => $value, 'column' => $column];

} elseif ($action === 'adjust_expiry') {
    $value = trim((string)($_POST['value'] ?? ''));
    $expiryVal = null;
    if ($value !== '') {
        $date = DateTime::createFromFormat('!Y-m-d', $value);
        if (!$date || $date->format('Y-m-d') !== $value) {
            $response['message'] = 'Please enter a valid expiry date.';
            echo json_encode($response);
            $conn->close();
            exit;
        }
        $expiryVal = $value;
    }

    $stmt = $conn->prepare("UPDATE stock_items SET expiry_date = ? WHERE id = ?");
    $stmt->bind_param("si", $expiryVal, $itemId);
    if ($stmt->execute()) {
        $message = $expiryVal === null ? 'Expiry date cleared' : "Expiry date updated to $expiryVal";
        $logStmt = $conn->prepare("INSERT INTO stock_log (stock_item_id, message) VALUES (?, ?)");
        $logStmt->bind_param("is", $itemId, $message);
        $logStmt->execute();
        $logStmt->close();
        logActivity($conn, 'stock.expiry.update', "\"{$target['name']}\" — $message");
        $response = ['status' => 'success', 'message' => $message, 'value' => $expiryVal ?? '', 'column' => 'expiry_date'];
    } else {
        $response['message'] = 'Could not update expiry date.';
    }
    $stmt->close();

 } elseif (in_array($action, ['batch_update', 'batch_adjust_quantity', 'batch_archive'], true)) {
    $batchId = (int)($_POST['batch_id'] ?? 0);
    if ($batchId <= 0) { $response['message'] = 'Invalid batch.'; echo json_encode($response); $conn->close(); exit; }
    $conn->begin_transaction();
    try {
        $bs = $conn->prepare("SELECT * FROM stock_batches WHERE id=? AND stock_item_id=? FOR UPDATE");
        $bs->bind_param('ii', $batchId, $itemId); $bs->execute(); $batchRow = $bs->get_result()->fetch_assoc(); $bs->close();
        if (!$batchRow) throw new Exception('Batch not found. Refresh the page and try again.');
        if ((int)($batchRow['is_archived'] ?? 0) === 1) throw new Exception('This batch has already been removed from active inventory.');
        $oldQty = (int)$batchRow['quantity_remaining'];
        if ($action === 'batch_update') {
            $number = trim((string)($_POST['batch_number'] ?? ''));
            $expiry = trim((string)($_POST['expiry_date'] ?? ''));
            if ($number === '' || strlen($number) > 100) throw new Exception('Enter a batch/lot number up to 100 characters.');
            $expiryVal = null;
            if ($expiry !== '') {
                $d = DateTime::createFromFormat('!Y-m-d', $expiry);
                if (!$d || $d->format('Y-m-d') !== $expiry) throw new Exception('Enter a valid expiry date.');
                $expiryVal = $expiry;
            }
            $up = $conn->prepare('UPDATE stock_batches SET batch_number=?, expiry_date=? WHERE id=? AND stock_item_id=?');
            $up->bind_param('ssii', $number, $expiryVal, $batchId, $itemId);
            if (!$up->execute()) throw new Exception('Could not update this batch.'); $up->close();
            $message = "Batch $number details updated";
            $response = ['status'=>'success','message'=>$message];
        } elseif ($action === 'batch_adjust_quantity') {
            $newQty = filter_var($_POST['quantity_remaining'] ?? null, FILTER_VALIDATE_INT);
            if ($newQty === false || $newQty < 0) throw new Exception('Remaining quantity must be zero or greater.');
            $delta = $newQty - $oldQty;
            $up = $conn->prepare('UPDATE stock_batches SET quantity_remaining=? WHERE id=? AND stock_item_id=?');
            $up->bind_param('iii', $newQty, $batchId, $itemId); if (!$up->execute()) throw new Exception('Could not update batch quantity.'); $up->close();
            if ($delta !== 0) { $stock = $conn->prepare('UPDATE stock_items SET quantity=quantity+? WHERE id=? AND manager_tracked=1 AND quantity+?>=0');
                $stock->bind_param('iii', $delta, $itemId, $delta); if (!$stock->execute() || $stock->affected_rows !== 1) throw new Exception('Could not synchronize the pharmacy stock total.'); $stock->close(); }
            $message = "Batch {$batchRow['batch_number']} remaining quantity adjusted from $oldQty to $newQty";
            $response = ['status'=>'success','message'=>$message,'quantity'=>$newQty];
        } else {
            
            $up = $conn->prepare('UPDATE stock_batches SET quantity_remaining=0, is_archived=1 WHERE id=? AND stock_item_id=?');
            $up->bind_param('ii', $batchId, $itemId); if (!$up->execute()) throw new Exception('Could not remove this batch.'); $up->close();
            if ($oldQty > 0) {
                $stock = $conn->prepare('UPDATE stock_items SET quantity=GREATEST(0, quantity-?) WHERE id=? AND manager_tracked=1 AND quantity>=?');
                $stock->bind_param('iii', $oldQty, $itemId, $oldQty); if (!$stock->execute() || $stock->affected_rows !== 1) throw new Exception('Stock totals do not match this batch. Reconcile the inventory quantity before removing it.'); $stock->close();
            }
            $message = "Batch {$batchRow['batch_number']} removed from active inventory; history retained";
            $response = ['status'=>'success','message'=>$message,'archived'=>true];
        }
        
        $sync = $conn->prepare("UPDATE stock_items SET expiry_date=IF(supplier_id IS NULL,(SELECT MIN(expiry_date) FROM stock_batches WHERE stock_item_id=? AND is_archived=0 AND quantity_remaining>0 AND expiry_date IS NOT NULL),expiry_date) WHERE id=?");
        $sync->bind_param('ii', $itemId, $itemId); if (!$sync->execute()) throw new Exception('Batch saved, but the summary expiry date could not be synchronized.'); $sync->close();
        $logMessage = $message;
        $ls = $conn->prepare('INSERT INTO stock_log (stock_item_id, message) VALUES (?, ?)'); $ls->bind_param('is', $itemId, $logMessage); if (!$ls->execute()) throw new Exception('Could not record the inventory activity.'); $ls->close();
        $conn->commit();
        logActivity($conn, 'stock.batch.manage', "{$target['name']} — $message");
    } catch (Throwable $e) { $conn->rollback(); $response=['status'=>'error','message'=>$e->getMessage()]; }

} elseif ($action === 'delete') {
    
    
    $conn->query("DELETE FROM stock_batches WHERE stock_item_id = $itemId");
    $conn->query("DELETE FROM purchase_orders WHERE stock_item_id = $itemId");
    $conn->query("DELETE FROM stock_log WHERE stock_item_id = $itemId");

    $stmt = $conn->prepare("DELETE FROM stock_items WHERE id = ?");
    $stmt->bind_param("i", $itemId);
    if ($stmt->execute()) {
        logActivity($conn, 'stock.delete', "Deleted item \"{$target['name']}\" ({$target['sku']})");
        $response = ['status' => 'success', 'message' => "\"{$target['name']}\" deleted."];
    } else {
        $response['message'] = 'Could not delete item.';
    }
    $stmt->close();
}

$conn->close();
echo json_encode($response);
