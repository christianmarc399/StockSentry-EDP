<?php
$allowedRoles=['Supplier']; require_once '../includes/auth_check.php'; require_once '../includes/db.php'; $activePage='Contacts';
$company=getCompanyName($conn);
$managers=$conn->query("SELECT id,username,full_name,phone FROM users WHERE role='Manager' ORDER BY COALESCE(NULLIF(full_name,''),username) ASC");
$supplierId=(int)($_SESSION['supplier_id']??0);
?>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>StockSentry — Manager Contacts</title><link rel="stylesheet" href="../assets/css/style.css?v=24"></head><body>
<?php require '../includes/nav_supplier.php'; ?>
<div class="app-header"><h1>Contacts</h1><p>Manager and company contact details for <?php echo htmlspecialchars($company); ?>.</p></div>
<div class="contact-highlight"><span class="tag tag-teal">YOUR BUYING ORGANIZATION</span><strong><?php echo htmlspecialchars($company); ?></strong><span>Use the manager contacts below for order coordination and physical delivery concerns.</span></div>
<div class="contact-grid">
<?php if(!$managers || $managers->num_rows===0): ?><div class="empty-state">No manager contact records are available.</div>
<?php else: while($m=$managers->fetch_assoc()): $display=$m['full_name']?:$m['username']; ?><article class="contact-card"><div class="contact-card__top"><span class="tag tag-teal">MANAGER</span><strong><?php echo htmlspecialchars($display); ?></strong></div><dl><div><dt>Company / Business</dt><dd><?php echo htmlspecialchars($company); ?></dd></div><div><dt>Phone</dt><dd><?php echo htmlspecialchars($m['phone']?:'Not provided'); ?></dd></div><div><dt>Account</dt><dd><?php echo htmlspecialchars($m['username']); ?></dd></div></dl></article><?php endwhile; endif; ?>
</div>
<?php require '../includes/nav_end.php'; ?></body></html>