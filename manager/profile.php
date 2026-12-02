<?php
$allowedRoles=['Manager']; require_once '../includes/auth_check.php'; require_once '../includes/db.php';
$activePage='Profile'; $userId=(int)$_SESSION['user_id']; $flash=''; $flashType='';
$user=$conn->query("SELECT id,username,full_name,phone FROM users WHERE id=$userId")->fetch_assoc();
$company=getCompanyName($conn);

if($_SERVER['REQUEST_METHOD']==='POST'){
    $action=$_POST['action']??'';
    if($action==='save_profile'){
        $fullName=trim($_POST['full_name']??'');
        $phone=trim($_POST['phone']??'');
        if($fullName===''){ $flash='Full name is required.'; $flashType='error'; }
        elseif(strlen($fullName)>100 || strlen($phone)>30){ $flash='Please keep the contact details within the allowed length.'; $flashType='error'; }
        else{
            $stmt=$conn->prepare("UPDATE users SET full_name=?, phone=? WHERE id=? AND role='Manager'");
            $stmt->bind_param('ssi',$fullName,$phone,$userId); $stmt->execute(); $stmt->close();
            $_SESSION['display_name']=$fullName;
            logActivity($conn,'manager.profile.update','Updated manager contact details');
            $flash='Profile details saved.'; $flashType='success';
            $user['full_name']=$fullName; $user['phone']=$phone;
        }
    } elseif($action==='change_password'){
        $current=trim($_POST['current_password']??''); $new=trim($_POST['new_password']??''); $confirm=trim($_POST['confirm_password']??'');
        $row=$conn->query("SELECT password FROM users WHERE id=$userId")->fetch_assoc();
        if(!$current||!$new||!$confirm){$flash='All password fields are required.';$flashType='error';}
        elseif(!password_verify($current,$row['password'])){$flash='Current password is incorrect.';$flashType='error';}
        elseif(strlen($new)<8){$flash='New password must be at least 8 characters.';$flashType='error';}
        elseif($new!==$confirm){$flash='New passwords do not match.';$flashType='error';}
        else{
            $hash=password_hash($new,PASSWORD_DEFAULT); $stmt=$conn->prepare("UPDATE users SET password=? WHERE id=?");$stmt->bind_param('si',$hash,$userId);$stmt->execute();$stmt->close();
            logActivity($conn,'manager.password.change','Changed manager account password');
            $flash='Password changed successfully.';$flashType='success';
        }
    }
}
$displayName=$user['full_name'] ?: $user['username'];
?>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>StockSentry — Manager Profile</title><link rel="stylesheet" href="../assets/css/style.css?v=24"></head><body>
<?php require '../includes/nav_manager.php'; ?>
<div class="app-header"><h1>Profile</h1><p>Keep your pharmacy contact details and account security up to date.</p></div>
<?php if($flash): ?><div class="flash <?php echo $flashType==='error'?'error':''; ?>" data-swal-flash="<?php echo $flashType==='error'?'error':'success'; ?>"><?php echo htmlspecialchars($flash); ?></div><?php endif; ?>
<div class="profile-grid"><div style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:14px"><button type="button" class="btn-mini btn-mini-orange" onclick="openStockSentryForm('managerProfileForm')">Edit Profile</button><button type="button" class="btn-mini btn-mini-dark" onclick="openStockSentryForm('managerPasswordForm')">Change Password</button></div>
<form id="managerProfileForm" class="mini-form hidden" method="POST" data-confirm="Save your profile changes?" data-confirm-text="Your updated contact details will be saved." data-confirm-button="Save Profile">
<input type="hidden" name="action" value="save_profile">
<div class="form-group"><label>Full Name</label><input name="full_name" maxlength="100" value="<?php echo htmlspecialchars($displayName); ?>" required></div>
<div class="form-group"><label>Phone Number</label><input name="phone" maxlength="30" value="<?php echo htmlspecialchars($user['phone']??''); ?>" placeholder="+63 9XX XXX XXXX"></div>
<div class="form-group"><label>Company / Business</label><input value="<?php echo htmlspecialchars($company); ?>" disabled></div>
<div class="form-group"><label>Username</label><input value="<?php echo htmlspecialchars($user['username']); ?>" disabled></div>
<button class="btn-mini btn-mini-orange" type="submit">Save Profile</button>
</form>
<form id="managerPasswordForm" class="mini-form password-form hidden" method="POST" data-password-form data-confirm="Change your password?" data-confirm-text="You will need to use the new password the next time you sign in." data-confirm-button="Change Password">
<input type="hidden" name="action" value="change_password">
<h2 class="section-title">Change Password</h2>
<div class="form-group"><label>Current Password</label><input type="password" name="current_password" autocomplete="current-password" required></div>
<div class="form-group"><label>New Password</label><input type="password" name="new_password" minlength="8" autocomplete="new-password" required></div>
<div class="form-group"><label>Confirm New Password</label><input type="password" name="confirm_password" minlength="8" autocomplete="new-password" required></div>
<button class="btn-mini btn-mini-dark" type="submit">Change Password</button>
</form>
</div>
<?php require '../includes/nav_end.php'; ?>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script><script src="../assets/js/app.js?v=15"></script>
</body></html>