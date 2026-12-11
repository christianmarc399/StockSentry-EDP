<?php

$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Inventory';

$id = (int)($_GET['id'] ?? 0);
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['save_item_details'])) {
    $sku=trim($_POST['sku']??''); $name=trim($_POST['name']??'');
    $brand=trim($_POST['brand_name']??''); $ingredient=trim($_POST['active_ingredient']??'');
    $dosage=trim($_POST['dosage']??''); $specifications=trim($_POST['specifications']??''); $packaging=trim($_POST['packaging']??'');
    $supplierId=(int)($_POST['supplier_id']??0); $legacyPack=$packaging;
    if ($sku==='' || $name==='') {
        $_SESSION['item_detail_flash']='SKU and medicine/supply name are required.';
        $_SESSION['item_detail_flash_type']='error';
    } else {
        $check=$conn->prepare('SELECT id FROM stock_items WHERE sku=? AND id<>? LIMIT 1');
        $check->bind_param('si',$sku,$id); $check->execute(); $duplicate=$check->get_result()->fetch_assoc(); $check->close();
        if ($duplicate) { $_SESSION['item_detail_flash']='That SKU is already used by another item.'; $_SESSION['item_detail_flash_type']='error'; }
        else {
            $up=$conn->prepare("UPDATE stock_items SET sku=?,name=?,generic_name=?,brand_name=?,active_ingredient=?,dosage=?,specifications=?,packaging=?,pack_specification=?,supplier_id=NULLIF(?,0) WHERE id=? AND manager_tracked=1");
            $up->bind_param('sssssssssii',$sku,$name,$name,$brand,$ingredient,$dosage,$specifications,$packaging,$legacyPack,$supplierId,$id);
            if ($up->execute() && $up->affected_rows>=0) { logActivity($conn,'stock.catalogue.update',"Updated catalogue details for item #$id"); $_SESSION['item_detail_flash']='Item details updated successfully.'; $_SESSION['item_detail_flash_type']='success'; }
            else { $_SESSION['item_detail_flash']='Could not update item details.'; $_SESSION['item_detail_flash_type']='error'; }
            $up->close();
        }
    }
    header('Location: item_detail.php?id='.$id); exit;
}
$flash=$_SESSION['item_detail_flash']??''; $flashType=$_SESSION['item_detail_flash_type']??'success'; unset($_SESSION['item_detail_flash'],$_SESSION['item_detail_flash_type']);
$stmt = $conn->prepare("SELECT si.*, s.name AS supplier_name, (SELECT MIN(sb.expiry_date) FROM stock_batches sb WHERE sb.stock_item_id=si.id AND sb.is_archived=0 AND sb.quantity_remaining>0 AND sb.expiry_date IS NOT NULL) AS batch_expiry_date FROM stock_items si LEFT JOIN suppliers s ON si.supplier_id = s.id WHERE si.id = ? AND si.manager_tracked=1");
$stmt->bind_param("i", $id);
$stmt->execute();
$item = $stmt->get_result()->fetch_assoc();
$stmt->close();

if (!$item) {
    header("Location: inventory.php");
    exit;
}

$batchStmt = $conn->prepare("SELECT id, batch_number, expiry_date, quantity_received, quantity_remaining, received_at, is_archived FROM stock_batches WHERE stock_item_id=? ORDER BY is_archived ASC, CASE WHEN expiry_date IS NULL THEN 1 ELSE 0 END, expiry_date ASC, received_at ASC");
$batchStmt->bind_param("i", $id);
$batchStmt->execute();
$batches = $batchStmt->get_result();
$hasBatches = $batches->num_rows > 0;
$activeBatchRes = $conn->query("SELECT COUNT(*) c FROM stock_batches WHERE stock_item_id=" . (int)$id . " AND is_archived=0");
$hasActiveBatches = $activeBatchRes && (int)$activeBatchRes->fetch_assoc()['c'] > 0;

$logStmt = $conn->prepare("SELECT message, logged_at FROM stock_log WHERE stock_item_id = ? ORDER BY logged_at DESC LIMIT 10");
$logStmt->bind_param("i", $id);
$logStmt->execute();
$log = $logStmt->get_result();
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — <?php echo htmlspecialchars($item['name']); ?></title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_manager.php'; ?>

  <div class="app-header">
    <div style="margin-bottom:14px;"><a href="inventory.php" class="btn-mini btn-mini-outline">Back to Inventory</a></div>
    <h1><?php echo htmlspecialchars($item['brand_name'] ?: ($item['generic_name'] ?: $item['name'])); ?></h1>
    <p><?php echo htmlspecialchars($item['sku']); ?><?php if (!empty($item['brand_name'])): ?> — Generic: <?php echo htmlspecialchars($item['generic_name'] ?: $item['name']); ?><?php endif; ?> — Medicine / supply details and stock thresholds</p>
  </div>

  <?php if($flash): ?><div class="flash <?php echo $flashType==='error'?'error':''; ?>" data-swal-flash="<?php echo $flashType==='error'?'error':'success'; ?>"><?php echo htmlspecialchars($flash); ?></div><?php endif; ?>

  <div class="table-frame">
  <table class="data-table" style="max-width:520px;">
    <tbody>
      <tr><td>Brand Name</td><td><?php echo htmlspecialchars($item['brand_name'] ?: 'Not set'); ?></td></tr>
      <tr><td>Active Ingredient / Chemical Name</td><td><?php echo htmlspecialchars($item['active_ingredient'] ?: 'Not set'); ?></td></tr>
      <tr><td>Dosage</td><td><?php echo htmlspecialchars($item['dosage'] ?: 'Not set'); ?></td></tr>
      <tr><td>Specifications</td><td><?php echo htmlspecialchars($item['specifications'] ?: 'Not set'); ?></td></tr>
      <tr><td>Packaging</td><td><?php echo htmlspecialchars($item['packaging'] ?: 'Not set'); ?></td></tr>
      <tr><td>Current Quantity</td><td id="fieldQuantity"><strong><?php echo (int)$item['quantity']; ?> units</strong></td></tr>
      <tr><td>Reorder Threshold</td><td id="fieldThreshold"><strong><?php echo (int)$item['reorder_threshold']; ?> units</strong></td></tr>
      <tr><td>Expiry Date</td><td id="fieldExpiry"><?php $displayExpiry=$item['batch_expiry_date'] ?: $item['expiry_date']; echo $displayExpiry ? htmlspecialchars($displayExpiry) : 'Not set'; ?></td></tr>
      <tr><td>Assigned Supplier</td><td><?php echo $item['supplier_name'] ? htmlspecialchars($item['supplier_name']) : 'Unassigned'; ?></td></tr>
    </tbody>
  </table>
  </div>

  <div style="margin:20px 0; display:flex; gap:14px;">
    <button class="btn-mini btn-mini-orange" onclick="openStockSentryForm('editItemDetailsForm')">Edit Item Details</button>
    <?php if (!$hasActiveBatches): ?><button class="btn-mini btn-mini-orange" onclick="openStockSentryForm('qtyForm')">Adjust Quantity</button><?php endif; ?>
    <button class="btn-mini btn-mini-outline" onclick="openStockSentryForm('thresholdForm')">Edit Threshold</button>
    <?php if (!$hasBatches): ?><button class="btn-mini btn-mini-outline" onclick="openStockSentryForm('expiryForm')">Edit Expiry Date</button><?php endif; ?>
  </div>


  <form id="editItemDetailsForm" class="mini-form hidden" method="POST" action="item_detail.php?id=<?php echo (int)$item['id']; ?>" data-confirm="Save these item details?" data-confirm-text="The catalogue details will be updated without changing current stock or batch quantities." data-confirm-button="Save Changes">
    <div class="form-group"><label>SKU</label><input type="text" name="sku" value="<?php echo htmlspecialchars($item['sku']); ?>" maxlength="30" required></div>
    <div class="form-group"><label>Brand Name (optional)</label><input type="text" name="brand_name" value="<?php echo htmlspecialchars($item['brand_name'] ?? ''); ?>" maxlength="150"></div>
    <div class="form-group"><label>Generic / Medicine Name</label><input type="text" name="name" value="<?php echo htmlspecialchars($item['generic_name'] ?: $item['name']); ?>" maxlength="150" required></div>
    <div class="form-group"><label>Active Ingredient / Chemical Name</label><input type="text" name="active_ingredient" value="<?php echo htmlspecialchars($item['active_ingredient'] ?? ''); ?>" maxlength="255"></div>
    <div class="form-group"><label>Dosage</label><input type="text" name="dosage" value="<?php echo htmlspecialchars($item['dosage'] ?? ''); ?>" maxlength="120" placeholder="e.g. 500 mg"></div>
    <div class="form-group"><label>Specifications</label><input type="text" name="specifications" value="<?php echo htmlspecialchars($item['specifications'] ?? ''); ?>" maxlength="150" placeholder="e.g. 10 tablets per blister; 10 blisters per box"></div>
    <div class="form-group"><label>Packaging</label><input type="text" name="packaging" value="<?php echo htmlspecialchars($item['packaging'] ?? ''); ?>" maxlength="120" placeholder="e.g. Box, bottle, bundle, blister"></div>
    <div class="form-group"><label>Supplier</label><select name="supplier_id"><option value="0">— Unassigned —</option><?php $supplierChoices=$conn->query("SELECT id,name FROM suppliers ORDER BY name"); while($sp=$supplierChoices->fetch_assoc()): ?><option value="<?php echo (int)$sp['id']; ?>" <?php echo (int)$item['supplier_id']===(int)$sp['id']?'selected':''; ?>><?php echo htmlspecialchars($sp['name']); ?></option><?php endwhile; ?></select></div>
    <button type="submit" name="save_item_details" class="btn-mini btn-mini-orange">Save Changes</button>
  </form>

  <?php if (!$hasActiveBatches): ?>
  <form id="qtyForm" class="mini-form hidden item-action-form" data-action="adjust_quantity" data-item-id="<?php echo $item['id']; ?>">
    <div class="form-group"><label>Updated Stock Quantity</label><input type="number" name="value" min="0" value="<?php echo (int)$item['quantity']; ?>" required></div>
    <button type="submit" class="btn-mini btn-mini-dark">Save Quantity</button>
  </form>
  <?php endif; ?>

  <form id="thresholdForm" class="mini-form hidden item-action-form" data-action="adjust_threshold" data-item-id="<?php echo $item['id']; ?>">
    <div class="form-group"><label>Low-stock Alert Threshold</label><input type="number" name="value" min="0" value="<?php echo (int)$item['reorder_threshold']; ?>" required></div>
    <button type="submit" class="btn-mini btn-mini-dark">Save Threshold</button>
  </form>

  <?php if (!$hasBatches): ?><form id="expiryForm" class="mini-form hidden item-action-form" data-action="adjust_expiry" data-item-id="<?php echo $item['id']; ?>">
    <div class="form-group"><label for="expiryValue">Expiry Date</label><input id="expiryValue" type="date" name="value" value="<?php echo htmlspecialchars($item['expiry_date'] ?? ''); ?>"><small>Leave blank only if this item does not have an applicable expiry date.</small></div>
    <button type="submit" class="btn-mini btn-mini-dark">Save Expiry Date</button>
  </form><?php else: ?><p class="muted">Expiry dates are managed per batch below so different deliveries keep their own dates.</p><?php endif; ?>

  <h2 class="section-title">Inventory Batches</h2>
  <p class="muted">Edit batch/lot details, correct remaining quantities, or remove a batch from active stock. Removed batches stay in history for audit purposes.</p>
  <div class="table-frame">
  <table class="data-table"><thead><tr><th>Batch / Lot</th><th>Expiry Date</th><th>Received</th><th>Remaining</th><th>Received On</th><th>Actions</th></tr></thead><tbody id="batchRows">
  <?php if ($batches->num_rows === 0): ?><tr><td colspan="6">No batch records yet. New deliveries will appear here when marked received.</td></tr>
  <?php else: while ($batch = $batches->fetch_assoc()): $archived = (int)$batch['is_archived'] === 1; $batchExpiry = $batch['expiry_date'] ?? ''; $todayDate = date('Y-m-d'); $warningDate = date('Y-m-d', strtotime('+' . max(0, (int)getSetting($conn, 'expiry_warning_days', 90)) . ' days')); $batchExpired = !$archived && $batchExpiry !== '' && $batchExpiry < $todayDate && (int)$batch['quantity_remaining'] > 0; $batchExpiring = !$archived && !$batchExpired && $batchExpiry !== '' && $batchExpiry <= $warningDate && (int)$batch['quantity_remaining'] > 0; ?><tr data-batch-id="<?php echo (int)$batch['id']; ?>" data-archived="<?php echo $archived ? '1' : '0'; ?>">
    <td class="batch-number-cell"><?php echo htmlspecialchars($batch['batch_number']); ?><?php if ($archived): ?><br><span class="tag tag-status">REMOVED</span><?php endif; ?></td>
    <td class="batch-expiry-cell"><?php echo htmlspecialchars($batch['expiry_date'] ?: 'Not set'); ?></td>
    <td><?php echo (int)$batch['quantity_received']; ?></td>
    <td class="batch-qty-cell"><?php echo (int)$batch['quantity_remaining']; ?></td>
    <td><?php echo htmlspecialchars($batch['received_at']); ?></td>
    <td><?php if (!$archived): ?>
      <div class="batch-actions">
        <button type="button" class="btn-mini btn-mini-outline batch-edit-btn" data-id="<?php echo (int)$batch['id']; ?>" data-number="<?php echo htmlspecialchars($batch['batch_number'], ENT_QUOTES); ?>" data-expiry="<?php echo htmlspecialchars($batch['expiry_date'] ?? '', ENT_QUOTES); ?>">Edit Details</button>
        <button type="button" class="btn-mini btn-mini-outline batch-qty-btn" data-id="<?php echo (int)$batch['id']; ?>" data-qty="<?php echo (int)$batch['quantity_remaining']; ?>">Adjust Qty</button>
        <button type="button" class="btn-mini btn-mini-danger batch-remove-btn" data-id="<?php echo (int)$batch['id']; ?>" data-number="<?php echo htmlspecialchars($batch['batch_number'], ENT_QUOTES); ?>">Remove</button>
        <?php if ($batchExpired): ?><span class="tag tag-status tag-status-expired batch-expiry-tag">EXPIRED</span><?php elseif ($batchExpiring): ?><span class="tag tag-status tag-status-expiring batch-expiry-tag">EXPIRING</span><?php endif; ?>
      </div>
    <?php else: ?><span class="muted">Historical record</span><?php endif; ?></td>
  </tr><?php endwhile; endif; ?>
  </tbody></table></div>

  <h2 class="section-title">Activity Log</h2>
  <table class="data-table" id="activityLog">
    <tbody>
      <?php if ($log->num_rows === 0): ?>
        <tr><td>No activity recorded yet.</td></tr>
      <?php else: while ($entry = $log->fetch_assoc()): ?>
        <tr><td><?php echo htmlspecialchars($entry['logged_at']); ?> — <?php echo htmlspecialchars($entry['message']); ?></td></tr>
      <?php endwhile; endif; ?>
    </tbody>
  </table>

<style>.btn-mini-danger{background:#FDE2E2;color:#A21D2B;border:1px solid #F5B7B7;border-radius:999px;cursor:pointer}.batch-edit-btn,.batch-qty-btn,.batch-remove-btn{border-radius:999px;box-sizing:border-box;display:inline-flex;align-items:center;justify-content:center;height:34px;min-width:104px;padding:0 12px;line-height:1.2;white-space:nowrap}.batch-expiry-tag{display:inline-flex;align-items:center;align-self:center;margin:0 0 0 2px;vertical-align:middle;box-sizing:border-box;min-height:26px}.tag-status-expired{background:#FDE2E2;color:#A21D2B;border-color:#F5B7B7}.inventory-actions{white-space:nowrap}.batch-actions{display:flex;align-items:center;gap:6px;flex-wrap:wrap}</style>
<script>
(function(){
 const itemId=<?php echo (int)$item['id']; ?>;
 async function send(params){return await postAction('item_actions.php',Object.assign({item_id:itemId},params));}
 async function report(data){if(data.status==='success'){await Swal.fire({icon:'success',title:'Batch updated',text:data.message,confirmButtonColor:'#D9591E'});location.reload();}else Swal.fire({icon:'error',title:'Unable to update batch',text:data.message||'Please try again.',confirmButtonColor:'#D9591E'});}
 document.querySelectorAll('.batch-edit-btn').forEach(btn=>btn.addEventListener('click',async()=>{const r=await Swal.fire({title:'Edit batch details',html:'<label style="display:block;text-align:left;margin:8px 0 4px">Batch / lot number</label><input id="swalBatchNo" class="swal2-input" maxlength="100"><label style="display:block;text-align:left;margin:8px 0 4px">Expiry date (optional)</label><input id="swalBatchExpiry" class="swal2-input" type="date">',didOpen:()=>{document.getElementById('swalBatchNo').value=btn.dataset.number;document.getElementById('swalBatchExpiry').value=btn.dataset.expiry;},showCloseButton:true,allowOutsideClick:false,allowEscapeKey:false,confirmButtonText:'Save details',confirmButtonColor:'#D9591E',preConfirm:()=>{const n=document.getElementById('swalBatchNo').value.trim();if(!n){Swal.showValidationMessage('Batch number is required.');return false;}return {batch_number:n,expiry_date:document.getElementById('swalBatchExpiry').value};}});if(r.isConfirmed)try{await report(await send({action:'batch_update',batch_id:btn.dataset.id,batch_number:r.value.batch_number,expiry_date:r.value.expiry_date}));}catch(e){Swal.fire('Error','Could not contact the server.','error');}}));
 document.querySelectorAll('.batch-qty-btn').forEach(btn=>btn.addEventListener('click',async()=>{const r=await Swal.fire({title:'Adjust remaining quantity',text:'The pharmacy total will change by the same amount.',input:'number',inputAttributes:{min:0,step:1},inputValue:btn.dataset.qty,showCloseButton:true,allowOutsideClick:false,allowEscapeKey:false,confirmButtonText:'Update quantity',confirmButtonColor:'#D9591E',inputValidator:v=>(v===''||!Number.isInteger(Number(v))||Number(v)<0)?'Enter a whole quantity of zero or more.':undefined});if(r.isConfirmed)try{await report(await send({action:'batch_adjust_quantity',batch_id:btn.dataset.id,quantity_remaining:r.value}));}catch(e){Swal.fire('Error','Could not contact the server.','error');}}));
 document.querySelectorAll('.batch-remove-btn').forEach(btn=>btn.addEventListener('click',async()=>{const r=await Swal.fire({title:'Remove this batch?',text:`${btn.dataset.number}: remaining stock will be removed from the pharmacy total. The batch history will be retained.`,icon:'warning',showCancelButton:true,allowOutsideClick:false,allowEscapeKey:false,confirmButtonText:'Remove batch',confirmButtonColor:'#B42318'});if(r.isConfirmed)try{await report(await send({action:'batch_archive',batch_id:btn.dataset.id}));}catch(e){Swal.fire('Error','Could not contact the server.','error');}}));
})();
</script>
<?php require '../includes/nav_end.php'; ?>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="../assets/js/app.js?v=15"></script>
</body>
</html>
