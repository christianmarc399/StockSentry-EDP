<?php
$allowedRoles=['Supplier']; require_once '../includes/auth_check.php'; require_once '../includes/db.php';
$activePage='Purchase Orders';
$supplierId=(int)($_SESSION['supplier_id']??0);
if(!$supplierId){$r=$conn->query("SELECT supplier_id FROM users WHERE id=".(int)$_SESSION['user_id'])->fetch_assoc();$supplierId=(int)($r['supplier_id']??0);}

$orders=$conn->query("SELECT po.*,si.name item_name,si.generic_name,si.brand_name,si.sku,si.dosage,si.specifications,si.packaging,
    u.full_name AS manager_full_name,u.username AS manager_username,
    ss.setting_value AS organization_name
    FROM purchase_orders po
    JOIN stock_items si ON si.id=po.stock_item_id
    LEFT JOIN users u ON u.id=po.manager_id AND u.role='Manager'
    LEFT JOIN system_settings ss ON ss.setting_key='company_name'
    WHERE po.supplier_id=$supplierId
    ORDER BY po.created_at DESC");
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StockSentry — Supplier Purchase Orders</title>
<link rel="stylesheet" href="../assets/css/style.css?v=24">
</head>
<body>
<?php require '../includes/nav_supplier.php'; ?>
<div class="app-header"><h1>Purchase Orders</h1><p>Review orders sent to your company and update their fulfilment status.</p></div>
<div class="table-frame">
  <table class="data-table" id="supplierPoTable">
<thead><tr><th>PO #</th><th>ITEM</th><th>SKU</th><th>DOSAGE</th><th>SPECIFICATIONS</th><th>PACKAGING</th><th>QTY</th><th>CREATED</th><th>FROM</th><th>STATUS</th><th>ACTION</th></tr></thead>
<tbody>
<?php if(!$orders||$orders->num_rows===0): ?>
<tr><td colspan="11">No purchase orders yet.</td></tr>
<?php else: while($po=$orders->fetch_assoc()):
    $managerName=trim((string)($po['manager_full_name']??''));
    if($managerName==='') $managerName=trim((string)($po['manager_username']??''));
    if($managerName==='') $managerName='Manager not specified';
    $organization=trim((string)($po['organization_name']??''));
    if($organization==='') $organization='Organization not specified';
?>
<tr id="po-<?php echo (int)$po['id']; ?>" data-po-id="<?php echo $po['id']; ?>">
<td>#<?php echo str_pad($po['id'],4,'0',STR_PAD_LEFT); ?></td>
<td><?php if(!empty($po['brand_name'])): ?><strong><?php echo htmlspecialchars($po['brand_name']); ?></strong><div class="muted">Generic: <?php echo htmlspecialchars($po['generic_name']?:$po['item_name']); ?></div><?php else: ?><strong><?php echo htmlspecialchars($po['generic_name']?:$po['item_name']); ?></strong><?php endif; ?></td>
<td><?php echo htmlspecialchars($po['sku']); ?></td>
<td><?php echo htmlspecialchars($po['dosage'] ?: '—'); ?></td>
<td><?php echo htmlspecialchars($po['specifications'] ?: '—'); ?></td>
<td><?php echo htmlspecialchars($po['packaging'] ?: '—'); ?></td>
<td><?php echo (int)$po['quantity_ordered']; ?></td>
<td><?php echo htmlspecialchars($po['created_at']); ?></td>
<td>
  <strong><?php echo htmlspecialchars($managerName); ?></strong><br>
  <span class="muted"><?php echo htmlspecialchars($organization); ?></span>
</td>
<td class="po-status"><?php $statusClasses=['pending'=>'tag-status-pending','sent'=>'tag-status-sent','acknowledged'=>'tag-status-acknowledged','shipped'=>'tag-status-shipped','received'=>'tag-status-received','rejected'=>'tag-status-rejected']; $statusClass=$statusClasses[$po['status']]??'tag-status-neutral'; ?><span class="tag tag-status <?php echo $statusClass; ?>"><?php echo strtoupper($po['status']); ?></span></td>
<td class="po-action">
<?php if($po['status']==='sent'): ?><div class="po-actions"><button class="btn-mini btn-mini-orange supplier-po-page-btn" data-po-id="<?php echo $po['id']; ?>" data-action="acknowledge">Acknowledge</button><button class="btn-mini btn-mini-outline supplier-po-page-btn" data-po-id="<?php echo $po['id']; ?>" data-action="reject">Reject Order</button></div>
<?php elseif($po['status']==='acknowledged'): ?><button class="btn-mini btn-mini-outline supplier-po-page-btn" data-po-id="<?php echo $po['id']; ?>" data-action="ship">Mark Shipped</button>
<?php elseif($po['status']==='shipped'): ?>Awaiting receipt<?php elseif($po['status']==='rejected'): ?>Order rejected
<?php else: ?>—<?php endif; ?>
</td>
</tr>
<?php endwhile; endif; ?>
</tbody></table>
  </div>
<?php require '../includes/nav_end.php'; ?>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script><script src="../assets/js/app.js?v=15"></script>
<style>.po-actions{display:flex;gap:8px;align-items:center;flex-wrap:wrap}.po-actions .btn-mini{white-space:nowrap}</style><script>
document.addEventListener('click',async function(e){const b=e.target.closest('.supplier-po-page-btn');if(!b)return;e.preventDefault();const action=b.dataset.action,poId=b.dataset.poId;let reason='';if(action==='reject'){const r=await Swal.fire({title:'Reject this order?',text:'The Manager will be notified that you cannot fulfil this order.',icon:'warning',input:'text',inputLabel:'Reason (optional)',inputPlaceholder:'e.g. Out of stock',showCancelButton:true,confirmButtonText:'Reject Order',confirmButtonColor:'#D9591E',allowOutsideClick:false,allowEscapeKey:false});if(!r.isConfirmed)return;reason=r.value||'';}else{const r=await Swal.fire({title:action==='acknowledge'?'Acknowledge order?':'Mark as shipped?',text:action==='acknowledge'?'Available supplier stock will be reserved for this order.':'Confirm that this order has shipped.',icon:'question',showCancelButton:true,confirmButtonText:'Continue',confirmButtonColor:'#D9591E',allowOutsideClick:false,allowEscapeKey:false});if(!r.isConfirmed)return;}const fd=new FormData();fd.append('action',action);fd.append('po_id',poId);fd.append('reason',reason);try{const res=await fetch('po_actions.php',{method:'POST',body:fd});const data=await res.json();await Swal.fire({icon:data.status==='success'?'success':'error',title:data.status==='success'?'Updated':'Unable to update',text:data.message,confirmButtonColor:'#D9591E',allowOutsideClick:false,allowEscapeKey:false});if(data.status==='success')location.reload();}catch(err){await Swal.fire({icon:'error',title:'Unable to update',text:'Could not update this order. Please try again.',confirmButtonColor:'#D9591E'});}});</script></body></html>
