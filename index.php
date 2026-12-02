<?php
require_once __DIR__.'/config/database.php'; require_once __DIR__.'/includes/functions.php';
if (!empty($_SESSION['user_id'])) { header('Location: '.(($_SESSION['role']??'')==='admin'?'admin/dashboard.php':'member/dashboard.php')); exit; }
header('Location: login.php'); exit;
