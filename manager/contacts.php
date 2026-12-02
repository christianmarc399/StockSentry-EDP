<?php
$allowedRoles=['Manager']; require_once '../includes/auth_check.php'; require_once '../includes/db.php'; $activePage='Contacts';
$company=getCompanyName($conn);
$suppliers=$conn->query("SELECT id,name,contact_email,contact_phone FROM suppliers ORDER BY name ASC");
?>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>StockSentry — Supplier Contacts</title><link rel="stylesheet" href="../assets/css/style.css?v=24"></head><body>
<?php require '../includes/nav_manager.php'; ?>
<div class="app-header"><h1>Contacts</h1><p>Supplier contact details for <?php echo htmlspecialchars($company); ?>. Use these details for physical coordination and delivery follow-up.</p></div>
<div class="contact-grid">
<?php if(!$suppliers || $suppliers->num_rows===0): ?><div class="empty-state">No supplier records are available.</div>
<?php else: while($s=$suppliers->fetch_assoc()): ?><article class="contact-card"><div class="contact-card__top"><span class="tag tag-orange">SUPPLIER</span><strong><?php echo htmlspecialchars($s['name']); ?></strong></div><dl><div><dt>Email</dt><dd><?php echo htmlspecialchars($s['contact_email']?:'—'); ?></dd></div><div><dt>Phone</dt><dd><?php echo htmlspecialchars($s['contact_phone']?:'—'); ?></dd></div></dl></article><?php endwhile; endif; ?>
</div>
<?php require '../includes/nav_end.php'; ?></body></html>