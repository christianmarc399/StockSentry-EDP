<?php

$allowedRoles = ['Manager'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';

$activePage = 'Purchase Orders';
$flash = '';
$flashType = '';


if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['create_po'])) {
    $supplierId=(int)($_POST['supplier_id']??0); $itemIds=$_POST['stock_item_id']??[]; $quantities=$_POST['quantity']??[];
    if (!is_array($itemIds) || !is_array($quantities) || $supplierId<=0 || count($itemIds)===0 || count($itemIds)!==count($quantities)) { $flash='Choose a supplier and add at least one valid item.'; $flashType='error'; }
    else {
      $supplierStmt=$conn->prepare("SELECT name FROM suppliers WHERE id=? LIMIT 1"); $supplierStmt->bind_param('i',$supplierId); $supplierStmt->execute(); $supplier=$supplierStmt->get_result()->fetch_assoc(); $supplierStmt->close();
      $lines=[]; $valid=(bool)$supplier; $seen=[];
      foreach($itemIds as $idx=>$rawId){ $itemId=(int)$rawId; $qty=(int)($quantities[$idx]??0); if($itemId<=0||$qty<=0||isset($seen[$itemId])){$valid=false;break;} $seen[$itemId]=true; $stmt=$conn->prepare("SELECT name,generic_name,brand_name,active_ingredient,sku,dosage,specifications,packaging,expiry_date,supplier_quantity,supplier_id FROM stock_items WHERE id=? LIMIT 1"); $stmt->bind_param('i',$itemId);$stmt->execute();$item=$stmt->get_result()->fetch_assoc();$stmt->close(); if(!$item||(int)$item['supplier_id']!==$supplierId){$valid=false;break;} $lines[]=['id'=>$itemId,'qty'=>$qty,'name'=>($item['brand_name']?:($item['generic_name']?:$item['name']))]; }
      if(!$valid || !$lines){$flash='One or more items are invalid or do not belong to the selected supplier. Please review the order.';$flashType='error';}
      else { $managerId=(int)$_SESSION['user_id']; $groupId=bin2hex(random_bytes(16)); $conn->begin_transaction(); try { $insert=$conn->prepare("INSERT INTO purchase_orders (stock_item_id,supplier_id,manager_id,order_group_id,quantity_ordered,status) VALUES (?,?,?, ?,?,'pending')"); $created=[]; foreach($lines as $line){$insert->bind_param('iiisi',$line['id'],$supplierId,$managerId,$groupId,$line['qty']);if(!$insert->execute())throw new Exception('Could not create all order lines.');$created[]=['id'=>$conn->insert_id,'name'=>$line['name'],'qty'=>$line['qty']];} $insert->close();$conn->commit(); foreach($created as $line){logActivity($conn,'po.create',"Raised order for {$line['qty']} x \"{$line['name']}\" from \"{$supplier['name']}\"");notifySupplier($conn,$supplierId,'New purchase order draft',"A new PO #{$line['id']} for {$line['qty']} × \"{$line['name']}\" is awaiting manager approval.",'info',$line['id'],$managerId);} $flash='Order submitted with '.count($created).' item line(s) for '.$supplier['name'].'.';$flashType='success'; } catch(Throwable $e){$conn->rollback();$flash='The order could not be completed. No partial order was saved.';$flashType='error';} }
    }
}

$orders = $conn->query("
    SELECT po.id, po.quantity_ordered, po.status, si.sku, si.dosage, si.specifications, si.packaging, si.name AS item_name, si.generic_name, si.brand_name, s.name AS supplier_name
    FROM purchase_orders po
    JOIN stock_items si ON po.stock_item_id = si.id
    JOIN suppliers s ON po.supplier_id = s.id
    ORDER BY po.created_at DESC
");

$suppliers = $conn->query("SELECT id, name FROM suppliers ORDER BY name ASC");
$orderableItems = $conn->query("SELECT id, name, generic_name, brand_name, active_ingredient, sku, dosage, specifications, packaging, expiry_date, supplier_quantity, supplier_id FROM stock_items WHERE supplier_id IS NOT NULL ORDER BY COALESCE(NULLIF(brand_name,''),name) ASC");
$itemsForJs = [];
if ($orderableItems) {
    while ($oi = $orderableItems->fetch_assoc()) {
        $itemsForJs[] = [
            'id' => (int)$oi['id'],
            'name' => $oi['name'],
            'generic_name' => $oi['generic_name'] ?? $oi['name'],
            'brand_name' => $oi['brand_name'] ?? '',
            'active_ingredient' => $oi['active_ingredient'] ?? '',
            'sku' => $oi['sku'],
            'dosage' => $oi['dosage'] ?? '',
            'specifications' => $oi['specifications'] ?? '',
            'packaging' => $oi['packaging'] ?? '',
            'expiry_date' => $oi['expiry_date'] ?? '',
            'supplier_quantity' => (int)$oi['supplier_quantity'],
            'supplier_id' => (int)$oi['supplier_id']
        ];
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>StockSentry — Purchase Orders</title>
  <link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>

<?php require '../includes/nav_manager.php'; ?>

  <div class="app-header">
    <h1>Purchase Orders</h1>
    <p>Replenish pharmacy stock and track supplier orders</p>
  </div>

  <?php if ($flash): ?>
    <div class="flash <?php echo $flashType === 'error' ? 'error' : ''; ?>" data-swal-flash="<?php echo $flashType === 'error' ? 'error' : 'success'; ?>"><?php echo htmlspecialchars($flash); ?></div>
  <?php endif; ?>

  <div class="toolbar">
    <span></span>
    <button class="btn-mini btn-mini-dark" onclick="openStockSentryForm('createPoForm')">+ Raise Order</button>
  </div>

  <form class="mini-form hidden" id="createPoForm" action="javascript:void(0);">
    <div class="form-group">
      <label for="supplierSelect">Supplier</label>
      <select id="supplierSelect" required>
        <option value="">Choose supplier...</option>
        <?php if ($suppliers): while ($supplierRow = $suppliers->fetch_assoc()): ?>
          <option value="<?php echo (int)$supplierRow['id']; ?>"><?php echo htmlspecialchars($supplierRow['name']); ?></option>
        <?php endwhile; endif; ?>
      </select>
    </div>
    <div class="modal-actions">
      <button type="button" class="btn-mini btn-mini-outline" onclick="closeStockSentryForm('createPoForm')">Cancel</button>
      <button type="button" class="btn-mini btn-mini-orange" id="selectSupplierBtn">Select Supplier</button>
    </div>
  </form>

  <form class="mini-form hidden" id="cataloguePoForm" method="POST" action="purchase_orders.php">
    <input type="hidden" name="supplier_id" id="catalogueSupplierId" value="">
    <input type="hidden" name="create_po" value="1">
    <div class="catalogue-stage-heading">
      <div><p class="catalogue-eyebrow">PURCHASE ORDER · ITEM SELECTION</p><h2 id="catalogueSupplierTitle">Supplier Catalogue</h2><p class="muted">Choose the items you need and enter the quantity for each one.</p></div>
      <button type="button" class="btn-mini btn-mini-outline" id="changeSupplierBtn">Change Supplier</button>
    </div>
    <div class="catalogue-toolbar">
      <div class="catalogue-search-wrap"><span aria-hidden="true">⌕</span><input type="search" id="catalogueSearch" placeholder="Search SKU, brand, generic name, ingredient, dosage, specifications, or packaging..."></div>
      <span class="catalogue-result-count" id="catalogueResultCount">0 items</span>
    </div>
    <div class="table-frame catalogue-table-frame">
      <table class="data-table" id="supplierCatalogueTable">
        <thead><tr><th>Select</th><th>SKU</th><th>Brand / Generic Name</th><th>Active Ingredient</th><th>Dosage</th><th>Specifications</th><th>Packaging</th><th>Available Qty</th><th>Expiry</th><th>Order Qty</th></tr></thead>
        <tbody id="supplierCatalogueRows"></tbody>
      </table>
    </div>
    <div class="catalogue-footer">
      <div class="catalogue-selected-summary" id="catalogueSelectedSummary">No items selected</div>
      <div class="catalogue-footer-actions"><button type="button" class="btn-mini btn-mini-outline" onclick="closeStockSentryForm('cataloguePoForm')">Cancel</button><button type="submit" class="btn-mini btn-mini-orange" id="placeOrderBtn">Place Order</button></div>
    </div>
  </form>

  <div class="table-frame">
  <table class="data-table" id="poTable" data-po-endpoint="po_actions.php">
    <thead><tr><th>SKU</th><th>PO #</th><th>Item</th><th>Dosage</th><th>Specifications</th><th>Packaging</th><th>Supplier</th><th>Qty</th><th>Status</th><th>Action</th></tr></thead>
    <tbody>
      <?php if (!$orders || $orders->num_rows === 0): ?>
        <tr><td colspan="10">No purchase orders yet.</td></tr>
      <?php else: while ($po = $orders->fetch_assoc()):
        $statusClasses = ['pending'=>'tag-status-pending','sent'=>'tag-status-sent','acknowledged'=>'tag-status-acknowledged','shipped'=>'tag-status-shipped','received'=>'tag-status-received','rejected'=>'tag-status-rejected'];
        $tagClass = $statusClasses[$po['status']] ?? 'tag-status-neutral';
      ?>
        <tr data-po-id="<?php echo $po['id']; ?>">
          <td><?php echo htmlspecialchars($po['sku']); ?></td>
          <td>#<?php echo str_pad($po['id'], 4, '0', STR_PAD_LEFT); ?></td>
          <td><?php if (!empty($po['brand_name'])): ?><strong><?php echo htmlspecialchars($po['brand_name']); ?></strong><div class="muted">Generic: <?php echo htmlspecialchars($po['generic_name'] ?: $po['item_name']); ?></div><?php else: ?><strong><?php echo htmlspecialchars($po['generic_name'] ?: $po['item_name']); ?></strong><?php endif; ?></td>
          <td><?php echo htmlspecialchars($po['dosage'] ?: '—'); ?></td>
          <td><?php echo htmlspecialchars($po['specifications'] ?: '—'); ?></td>
          <td><?php echo htmlspecialchars($po['packaging'] ?: '—'); ?></td>
          <td><?php echo htmlspecialchars($po['supplier_name']); ?></td>
          <td><?php echo (int)$po['quantity_ordered']; ?></td>
          <td class="po-status"><span class="tag tag-status <?php echo $tagClass; ?>"><?php echo strtoupper($po['status']); ?></span></td>
          <td class="po-action">
            <?php if ($po['status'] === 'pending'): ?>
              <button class="btn-mini btn-mini-orange approve-po-btn" data-po-id="<?php echo $po['id']; ?>">Approve</button>
            <?php elseif ($po['status'] === 'sent'): ?>
              <span class="muted">Awaiting supplier acknowledgement</span>
            <?php elseif ($po['status'] === 'acknowledged'): ?>
              <span class="muted">Supplier preparing shipment</span>
            <?php elseif ($po['status'] === 'rejected'): ?>
              <span class="muted">Rejected by supplier — raise a new order or choose another supplier</span>
            <?php elseif ($po['status'] === 'shipped'): ?>
              <button class="btn-mini btn-mini-outline receive-po-btn" data-po-id="<?php echo $po['id']; ?>">Mark Received</button>
            <?php endif; ?>
          </td>
        </tr>
      <?php endwhile; endif; ?>
    </tbody>
  </table>
  </div>

<?php require '../includes/nav_end.php'; ?>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="../assets/js/app.js?v=15"></script>
<style>
#cataloguePoForm.ss-form-popup{width:min(94vw,1600px)!important;max-width:1600px!important;max-height:calc(100dvh - 36px)!important;padding:30px 34px!important}
#cataloguePoForm .catalogue-stage-heading{display:flex;justify-content:space-between;align-items:center;gap:24px;margin-bottom:22px;padding-bottom:18px;border-bottom:1px solid #eee7e0}
#cataloguePoForm .catalogue-stage-heading h2{margin:4px 0 6px;font-size:25px;color:#24211f}
#cataloguePoForm .catalogue-stage-heading p{margin:0}
#cataloguePoForm .catalogue-eyebrow{font-size:11px;letter-spacing:1.1px;font-weight:800;color:#D9591E}
#cataloguePoForm .catalogue-toolbar{display:flex;align-items:center;justify-content:space-between;gap:18px;margin:0 0 16px}
#cataloguePoForm .catalogue-search-wrap{display:flex;align-items:center;gap:12px;flex:1;max-width:760px;min-height:50px;padding:0 16px;border:1px solid #d9dee7;border-radius:12px;background:#fff}
#cataloguePoForm .catalogue-search-wrap span{font-size:25px;color:#777}
#cataloguePoForm .catalogue-search-wrap input{width:100%;min-height:46px;border:0!important;outline:0!important;box-shadow:none!important;padding:8px 0!important;font-size:15px}
#cataloguePoForm .catalogue-result-count{color:#756d65;font-size:13px;white-space:nowrap}
#cataloguePoForm .catalogue-table-frame{max-height:min(58vh,650px);overflow:auto;border:1px solid #e8e3de;border-radius:14px;margin:0}
#cataloguePoForm .catalogue-table-frame .data-table{min-width:1120px;width:100%;margin:0}
#cataloguePoForm .catalogue-table-frame thead th{position:sticky;top:0;z-index:2;background:#f8f6f3;white-space:nowrap;padding:16px 14px}
#cataloguePoForm .catalogue-table-frame tbody td{padding:17px 14px;vertical-align:middle}
#cataloguePoForm .catalogue-table-frame tbody tr:hover{background:#fffaf6}
#cataloguePoForm .catalogue-check{width:19px;height:19px;accent-color:#D9591E;cursor:pointer}
#cataloguePoForm .catalogue-qty{width:104px;min-width:104px;min-height:40px!important;text-align:center;border:1px solid #d9dee7!important;border-radius:9px;padding:7px!important}
#cataloguePoForm .catalogue-footer{display:flex;align-items:center;justify-content:space-between;gap:18px;margin-top:20px;padding-top:17px;border-top:1px solid #eee7e0}
#cataloguePoForm .catalogue-selected-summary{font-size:14px;font-weight:700;color:#4b443e}
#cataloguePoForm .catalogue-footer-actions{display:flex;gap:10px;align-items:center;justify-content:flex-end;flex-wrap:nowrap}
#cataloguePoForm .catalogue-footer-actions > button{display:inline-flex;align-items:center;justify-content:center;box-sizing:border-box;height:44px;min-height:44px;margin:0;padding:0 20px;line-height:1;vertical-align:middle;white-space:nowrap}
@media(max-width:760px){#cataloguePoForm.ss-form-popup{width:96vw!important;padding:20px 16px!important}#cataloguePoForm .catalogue-stage-heading{align-items:flex-start;flex-direction:column}#cataloguePoForm .catalogue-toolbar{align-items:stretch;flex-direction:column}#cataloguePoForm .catalogue-footer{align-items:stretch;flex-direction:column}#cataloguePoForm .catalogue-footer-actions{justify-content:flex-end;align-items:center}#cataloguePoForm .catalogue-table-frame{max-height:55vh}}
</style>
<script>
(function(){
 const supplierForm=document.getElementById('createPoForm'),supplierSelect=document.getElementById('supplierSelect'),selectBtn=document.getElementById('selectSupplierBtn');
 const catalogueForm=document.getElementById('cataloguePoForm'),supplierIdInput=document.getElementById('catalogueSupplierId'),supplierTitle=document.getElementById('catalogueSupplierTitle');
 const rows=document.getElementById('supplierCatalogueRows'),search=document.getElementById('catalogueSearch'),resultCount=document.getElementById('catalogueResultCount'),summary=document.getElementById('catalogueSelectedSummary');
 const items=<?php echo json_encode($itemsForJs,JSON_HEX_TAG|JSON_HEX_APOS|JSON_HEX_AMP|JSON_HEX_QUOT); ?>;
 if(!supplierForm||!supplierSelect||!catalogueForm||!rows)return;
 const selected=new Map();
 const esc=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 const suppliers=Array.from(supplierSelect.options).reduce((a,o)=>{if(o.value)a[o.value]=o.textContent.trim();return a;},{});
 const supplierItems=()=>items.filter(i=>i.supplier_id===Number(supplierIdInput.value));
 function updateSummary(){const count=selected.size;const total=Array.from(selected.values()).reduce((n,x)=>n+x.qty,0);summary.textContent=count?`${count} item(s) selected · ${total} total unit(s) ordered`:'No items selected';}
 function renderCatalogue(){
  const q=(search.value||'').trim().toLowerCase();
  const list=supplierItems().filter(i=>[i.sku,i.brand_name,i.generic_name,i.name,i.active_ingredient,i.dosage,i.specifications,i.packaging,i.expiry_date].join(' ').toLowerCase().includes(q));
  resultCount.textContent=`${list.length} item${list.length===1?'':'s'}`;
  rows.innerHTML=list.length?list.map(i=>{const choice=selected.get(i.id),checked=!!choice,qty=choice?choice.qty:1;const name=i.brand_name?`<strong>${esc(i.brand_name)}</strong><div class="muted">Generic: ${esc(i.generic_name||i.name)}</div>`:`<strong>${esc(i.generic_name||i.name)}</strong>`;return `<tr data-catalogue-id="${i.id}"><td><input class="catalogue-check" type="checkbox" ${checked?'checked':''} aria-label="Select item"></td><td>${esc(i.sku)}</td><td>${name}</td><td>${esc(i.active_ingredient||'—')}</td><td>${esc(i.dosage||'—')}</td><td>${esc(i.specifications||'—')}</td><td>${esc(i.packaging||'—')}</td><td>${Number(i.supplier_quantity)||0}</td><td>${esc(i.expiry_date||'—')}</td><td><input class="catalogue-qty" type="number" min="1" step="1" value="${qty}" aria-label="Order quantity" ${checked?'':'disabled'}></td></tr>`}).join(''):'<tr><td colspan="10" class="muted">No catalogue items match your search.</td></tr>';
  rows.querySelectorAll('tr[data-catalogue-id]').forEach(row=>{const id=Number(row.dataset.catalogueId),item=items.find(x=>x.id===id),check=row.querySelector('.catalogue-check'),qty=row.querySelector('.catalogue-qty');check.addEventListener('change',()=>{if(check.checked){qty.disabled=false;selected.set(id,{item,qty:Math.max(1,parseInt(qty.value,10)||1)});}else{selected.delete(id);qty.disabled=true;}updateSummary();});qty.addEventListener('input',()=>{const value=Math.max(1,parseInt(qty.value,10)||1);if(selected.has(id)){selected.set(id,{item,qty:value});updateSummary();}});});
 }
 selectBtn.addEventListener('click',async()=>{const id=Number(supplierSelect.value);if(!id){if(window.Swal)await Swal.fire({icon:'warning',title:'Choose a supplier',text:'Select a supplier before browsing their catalogue.',confirmButtonColor:'#D9591E'});else alert('Select a supplier first.');return;}supplierIdInput.value=String(id);supplierTitle.textContent=(suppliers[id]||'Supplier')+' — Catalogue';selected.clear();search.value='';renderCatalogue();closeStockSentryForm('createPoForm');openStockSentryForm('cataloguePoForm');});
 document.getElementById('changeSupplierBtn').addEventListener('click',()=>{closeStockSentryForm('cataloguePoForm');openStockSentryForm('createPoForm');});
 search.addEventListener('input',renderCatalogue);
 catalogueForm.addEventListener('submit',async e=>{
  e.preventDefault();
  // Read current visible row values as well as choices retained while searching.
  rows.querySelectorAll('tr[data-catalogue-id]').forEach(row=>{const id=Number(row.dataset.catalogueId),check=row.querySelector('.catalogue-check'),qty=row.querySelector('.catalogue-qty');if(check.checked){const item=items.find(x=>x.id===id);selected.set(id,{item,qty:Math.max(1,parseInt(qty.value,10)||1)});}else if(selected.has(id))selected.delete(id);});
  if(!selected.size){if(window.Swal)await Swal.fire({icon:'warning',title:'No items selected',text:'Select at least one item and set its order quantity before placing the order.',confirmButtonColor:'#D9591E'});return;}
  catalogueForm.querySelectorAll('.generated-po-line').forEach(el=>el.remove());
  selected.forEach(({qty},id)=>{const itemId=document.createElement('input');itemId.type='hidden';itemId.name='stock_item_id[]';itemId.value=id;itemId.className='generated-po-line';const quantity=document.createElement('input');quantity.type='hidden';quantity.name='quantity[]';quantity.value=qty;quantity.className='generated-po-line';catalogueForm.append(itemId,quantity);});
  const orderList=Array.from(selected.values()).map(({item,qty})=>`<div style="display:flex;justify-content:space-between;gap:14px;padding:7px 0;border-bottom:1px solid #eee"><span>${esc(item.brand_name||item.generic_name||item.name)}</span><strong>Qty: ${qty}</strong></div>`).join('');
  if(window.Swal){const result=await Swal.fire({icon:'question',title:'Confirm purchase order?',html:`<p style="text-align:left;margin:0 0 10px"><strong>Supplier:</strong> ${esc(suppliers[supplierIdInput.value]||'')}</p><div style="text-align:left;max-height:280px;overflow:auto">${orderList}</div>`,showCancelButton:true,confirmButtonText:'Confirm & Place Order',cancelButtonText:'Review Catalogue',confirmButtonColor:'#D9591E',reverseButtons:true});if(!result.isConfirmed)return;}
  HTMLFormElement.prototype.submit.call(catalogueForm);
 });
})();
</script>
</body>
</html>
