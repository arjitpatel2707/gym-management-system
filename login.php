<?php
require_once __DIR__.'/config/database.php'; require_once __DIR__.'/includes/functions.php';
if (!empty($_SESSION['user_id'])) { header('Location: '.(($_SESSION['role']??'')==='admin'?'admin/dashboard.php':'member/dashboard.php')); exit; }
$error='';
if ($_SERVER['REQUEST_METHOD']==='POST') {
    $username=trim($_POST['username']??''); $password=$_POST['password']??'';
    $stmt=$pdo->prepare('SELECT id,username,password,role FROM users WHERE username=? LIMIT 1'); $stmt->execute([$username]); $user=$stmt->fetch();
    if ($user && password_verify($password,$user['password'])) {
        session_regenerate_id(true); $_SESSION['user_id']=(int)$user['id']; $_SESSION['username']=$user['username']; $_SESSION['role']=$user['role'];
        header('Location: '.($user['role']==='admin'?'admin/dashboard.php':'member/dashboard.php')); exit;
    } else $error='Invalid username or password.';
}
$pageTitle='Sign in'; $assetPrefix=''; require __DIR__.'/includes/header.php';
?>
<div class="auth-page"><div class="auth-card"><a class="brand" href="index.php"><span class="brand-mark">IP</span><span>IRON<span class="accent">PULSE</span><small>GYM MANAGEMENT</small></span></a><h1>Welcome back.</h1><p>Sign in to manage your fitness journey.</p><?php if($error):?><div class="alert error"><?=e($error)?></div><?php endif;?><?php show_flash();?><form method="post" data-validate><div class="form-group"><label for="username">Username</label><input class="field" id="username" name="username" required autocomplete="username"></div><div class="form-group"><label for="password">Password</label><input class="field" id="password" name="password" type="password" required autocomplete="current-password"></div><button class="btn" type="submit">Sign in →</button></form><div class="auth-foot">Demo admin: <strong>admin</strong> / <strong>password</strong><br>Change the demo password after first login.</div></div></div>
<?php require __DIR__.'/includes/footer.php'; ?>
