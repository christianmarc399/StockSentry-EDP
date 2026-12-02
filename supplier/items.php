<?php
$allowedRoles = ['Supplier'];
require_once '../includes/auth_check.php';
require_once '../includes/db.php';
$activePage = 'My Items';
$supplierId = 0;
if (isset($_SESSION['user_id'])) {
    $userStmt = $conn->prepare('SELECT supplier_id FROM users WHERE id=?');
    $userStmt->bind_param('i', $_SESSION['user_id']);
    $userStmt->execute();
    $userRow = $userStmt->get_result()->fetch_assoc();
    $userStmt->close();
    $supplierId = (int)($userRow['supplier_id'] ?? 0);
}
$flash = ''; $flashType = 'success';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_item'])) {
    $sku=trim($_POST['new_sku']??''); $name=trim($_POST['new_name']??'');
    $brand=trim($_POST['new_brand_name']??''); $ingredient=trim($_POST['new_active_ingredient']??'');
    $dosage=trim($_POST['new_dosage']??''); $specifications=trim($_POST['new_specifications']??''); $packaging=trim($_POST['new_packaging']??'');
    $expiry=trim($_POST['new_expiry_date']??''); $available=(int)($_POST['new_supplier_quantity']??0);
    if ($sku==='' || $name==='' || $available<0 || ($expiry!=='' && !preg_match('/^\d{4}-\d{2}-\d{2}$/',$expiry))) { $flash='Please enter valid item details and available quantity.'; $flashType='error'; }
    else {
        $check=$conn->prepare('SELECT id FROM stock_items WHERE sku=? LIMIT 1'); $check->bind_param('s',$sku); $check->execute(); $exists=$check->get_result()->fetch_assoc(); $check->close();
        if ($exists) { $flash='That SKU already exists. Please use a unique SKU.'; $flashType='error'; }
        else {
            $stmt=$conn->prepare("INSERT INTO stock_items (sku,name,generic_name,brand_name,active_ingredient,dosage,specifications,packaging,pack_specification,quantity,reorder_threshold,expiry_date,supplier_id,supplier_quantity,manager_tracked) VALUES (?,?,?,?,?,?,?,?,?,0,0,NULLIF(?,''),?,?,0)");
            if (!$stmt) { $flash='Could not add item. Please try again or contact the administrator.'; $flashType='error'; }
            else { $legacyPack=$packaging; $stmt->bind_param('ssssssssssii',$sku,$name,$name,$brand,$ingredient,$dosage,$specifications,$packaging,$legacyPack,$expiry,$supplierId,$available); if ($stmt->execute()) { $newId=$stmt->insert_id; logActivity($conn,'supplier.item.create',"Supplier added catalogue item #$newId"); $flash='Item added to your catalogue.'; } else { $flash='Could not add item. Please try again or contact the administrator.'; $flashType='error'; } $stmt->close(); }
        }
    }
}
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['save_item'])) {
    $id=(int)($_POST['item_id']??0); $sku=trim($_POST['sku']??''); $name=trim($_POST['name']??'');
    $brand=trim($_POST['brand_name']??''); $ingredient=trim($_POST['active_ingredient']??'');
    $dosage=trim($_POST['dosage']??''); $specifications=trim($_POST['specifications']??''); $packaging=trim($_POST['packaging']??'');
    $expiry=trim($_POST['expiry_date']??''); $available=(int)($_POST['supplier_quantity']??0);
    if ($id<=0 || $sku==='' || $name==='' || $available<0 || ($expiry!=='' && !preg_match('/^\d{4}-\d{2}-\d{2}$/',$expiry))) { $flash='Please enter valid item details and availability.'; $flashType='error'; }
    else {
        $stmt=$conn->prepare("UPDATE stock_items SET sku=?,name=?,generic_name=?,brand_name=?,active_ingredient=?,dosage=?,specifications=?,packaging=?,pack_specification=?,expiry_date=NULLIF(?,''),supplier_quantity=? WHERE id=? AND supplier_id=?");
        $legacyPack=$packaging; $stmt->bind_param('ssssssssssiii',$sku,$name,$name,$brand,$ingredient,$dosage,$specifications,$packaging,$legacyPack,$expiry,$available,$id,$supplierId);
        if ($stmt->execute() && $stmt->affected_rows>=0) { logActivity($conn,'supplier.item.update',"Supplier updated catalogue details for item #$id"); $flash='Item details updated successfully.'; } else { $flash='Could not update this item. Check that the SKU is unique.'; $flashType='error'; }
        $stmt->close();
    }
}
$items=$conn->query("SELECT id,sku,name,generic_name,brand_name,active_ingredient,dosage,specifications,packaging,supplier_quantity,expiry_date FROM stock_items WHERE supplier_id=$supplierId ORDER BY COALESCE(NULLIF(brand_name,''),name)");
?>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>StockSentry — My Items</title><link rel="stylesheet" href="../assets/css/style.css?v=24"></head><body>
<?php require '../includes/nav_supplier.php'; ?>
<div class="app-header"><h1>My Items</h1><p>Manage your medicine and medical-supply catalogue and available supplier quantities.</p></div>
<?php if($flash): ?><div class="flash <?php echo $flashType==='error'?'error':''; ?>" data-swal-flash="<?php echo $flashType==='error'?'error':'success'; ?>"><?php echo htmlspecialchars($flash); ?></div><?php endif; ?>
<div style="display:flex;justify-content:flex-end;margin:0 0 14px"><button type="button" class="btn-mini btn-mini-orange" onclick="document.getElementById('addWrap').classList.remove('hidden');document.body.style.overflow='hidden'">＋ Add Item</button></div>
<div class="toolbar" style="margin-bottom:14px"><input type="search" id="supplierItemsSearch" placeholder="Search brand, generic name, ingredient, SKU, dosage, specifications, or packaging..."></div>
<div class="table-frame"><table class="data-table" id="supplierItemsTable"><thead><tr><th>SKU</th><th>Medicine / Supply</th><th>Dosage</th><th>Specifications</th><th>Packaging</th><th>Available Qty</th><th>Expiry</th><th>Action</th></tr></thead><tbody>
<?php if(!$items||$items->num_rows===0): ?><tr><td colspan="8">No items are assigned to this supplier.</td></tr><?php else: while($i=$items->fetch_assoc()): ?>
<tr data-search="<?php echo htmlspecialchars(strtolower($i['sku'].' '.$i['name'].' '.($i['generic_name']??'').' '.($i['brand_name']??'').' '.($i['active_ingredient']??'').' '.($i['dosage']??'').' '.($i['specifications']??'').' '.($i['packaging']??'')), ENT_QUOTES); ?>"><td><?php echo htmlspecialchars($i['sku']); ?></td><td><?php if($i['brand_name']): ?><strong><?php echo htmlspecialchars($i['brand_name']); ?></strong><div class="muted">Generic: <?php echo htmlspecialchars($i['generic_name']?:$i['name']); ?></div><?php else: ?><strong><?php echo htmlspecialchars($i['generic_name']?:$i['name']); ?></strong><?php endif; ?><?php if($i['active_ingredient']): ?><div class="muted">Ingredient: <?php echo htmlspecialchars($i['active_ingredient']); ?></div><?php endif; ?></td><td><?php echo htmlspecialchars($i['dosage']?:'—'); ?></td><td><?php echo htmlspecialchars($i['specifications']?:'—'); ?></td><td><?php echo htmlspecialchars($i['packaging']?:'—'); ?></td><td><?php echo (int)$i['supplier_quantity']; ?></td><td><?php echo $i['expiry_date']?htmlspecialchars($i['expiry_date']):'—'; ?></td><td><button type="button" class="btn-mini btn-mini-orange" onclick='editItem(<?php echo json_encode($i,JSON_HEX_TAG|JSON_HEX_APOS|JSON_HEX_AMP|JSON_HEX_QUOT); ?>)'>Edit Details</button></td></tr>
<?php endwhile; endif; ?></tbody></table></div>
<div id="addWrap" class="modal-overlay hidden"><form method="post" class="modal-card" data-confirm="Add this item to your supplier catalogue?" data-confirm-text="The item will be available for managers to order from your supplier inventory." data-confirm-button="Add Item"><div class="ss-form-popup-header"><h2>Add Item to My Items</h2><button type="button" class="ss-form-popup-close" aria-label="Close form" onclick="closeItemModal('addWrap')">×</button></div>
<div class="form-group"><label>SKU</label><input name="new_sku" required maxlength="30"></div><div class="form-group"><label>Brand Name (optional)</label><input name="new_brand_name" maxlength="150"></div><div class="form-group"><label>Generic / Medicine Name</label><input name="new_name" required maxlength="100"></div><div class="form-group"><label>Active Ingredient / Chemical Name</label><input name="new_active_ingredient" maxlength="255"></div><div class="form-group"><label>Dosage</label><input name="new_dosage" maxlength="120" placeholder="e.g. 500 mg"></div><div class="form-group"><label>Specifications</label><input name="new_specifications" maxlength="150" placeholder="e.g. 10 tablets per blister; 10 blisters per box"></div><div class="form-group"><label>Packaging</label><input name="new_packaging" maxlength="120" placeholder="e.g. Box, bottle, bundle, blister"></div><div class="form-group"><label>Available supplier quantity</label><input type="number" min="0" name="new_supplier_quantity" value="0" required></div><div class="form-group"><label>Expiry date (if applicable)</label><input type="date" name="new_expiry_date"></div><div class="modal-actions"><button type="submit" name="add_item" class="btn-mini btn-mini-orange">Add Item</button></div></form></div>
<div id="editWrap" class="modal-overlay hidden"><form method="post" class="modal-card" data-confirm="Save these item details?" data-confirm-text="Your supplier catalogue details and available quantity will be updated." data-confirm-button="Save Changes"><div class="ss-form-popup-header"><h2>Edit Item Details</h2><button type="button" class="ss-form-popup-close" aria-label="Close edit item" onclick="closeItemModal('editWrap')">×</button></div><input type="hidden" name="item_id" id="itemId">
<div class="form-group"><label>SKU</label><input name="sku" id="itemSku" required maxlength="30"></div><div class="form-group"><label>Brand Name</label><input name="brand_name" id="itemBrand" maxlength="150"></div><div class="form-group"><label>Generic / Medicine Name</label><input name="name" id="itemName" required maxlength="100"></div><div class="form-group"><label>Active Ingredient / Chemical Name</label><input name="active_ingredient" id="itemIngredient" maxlength="255"></div><div class="form-group"><label>Dosage</label><input name="dosage" id="itemDosage" maxlength="120"></div><div class="form-group"><label>Specifications</label><input name="specifications" id="itemSpecifications" maxlength="150"></div><div class="form-group"><label>Packaging</label><input name="packaging" id="itemPackaging" maxlength="120"></div><div class="form-group"><label>Supplier available quantity</label><input type="number" min="0" name="supplier_quantity" id="itemQty" required></div><div class="form-group"><label>Expiry date (if applicable)</label><input type="date" name="expiry_date" id="itemExpiry"></div><div class="modal-actions"><button type="submit" name="save_item" class="btn-mini btn-mini-orange">Save Changes</button></div></form></div>
<?php require '../includes/nav_end.php'; ?>
<script>const supplierSearch=document.getElementById("supplierItemsSearch");if(supplierSearch)supplierSearch.addEventListener("input",()=>{const q=supplierSearch.value.trim().toLowerCase();document.querySelectorAll("#supplierItemsTable tbody tr[data-search]").forEach(row=>row.style.display=row.dataset.search.includes(q)?"":"none")});function closeItemModal(id){document.getElementById(id).classList.add('hidden');document.body.style.overflow=''}function editItem(i){document.getElementById('itemId').value=i.id;document.getElementById('itemSku').value=i.sku||'';document.getElementById('itemName').value=i.name||'';document.getElementById('itemBrand').value=i.brand_name||'';document.getElementById('itemIngredient').value=i.active_ingredient||'';document.getElementById('itemDosage').value=i.dosage||'';document.getElementById('itemSpecifications').value=i.specifications||'';document.getElementById('itemPackaging').value=i.packaging||'';document.getElementById('itemQty').value=i.supplier_quantity||0;document.getElementById('itemExpiry').value=i.expiry_date||'';document.getElementById('editWrap').classList.remove('hidden');document.body.style.overflow='hidden'}</script>
<style>.modal-overlay{position:fixed;inset:0;background:#211b1580;z-index:1000;display:flex;align-items:center;justify-content:center;padding:16px;overflow-y:auto}.modal-card{background:#fff;border-radius:18px;padding:24px;width:min(620px,100%);max-height:calc(100dvh - 32px);overflow-y:auto;overscroll-behavior:contain;box-shadow:0 20px 60px #0002;position:relative}.modal-card h2{margin-top:0}.modal-actions{position:sticky;bottom:-24px;background:#fff;padding:14px 0 4px;z-index:2;display:flex;justify-content:flex-end;gap:10px;margin-top:18px}.modal-overlay.hidden{display:none}</style><script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script><script src="../assets/js/app.js?v=15"></script></body></html>
