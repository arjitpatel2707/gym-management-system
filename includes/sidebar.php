<aside class="sidebar"><a class="brand" href="dashboard.php"><span class="brand-mark">IP</span><span>IRON<span class="accent">PULSE</span><small>GYM MANAGEMENT</small></span></a><div class="nav-label">WORKSPACE</div><nav>
<a href="dashboard.php" class="<?= ($active??'')==='dashboard'?'active':'' ?>">▦ <span>Dashboard</span></a>
<a href="members.php" class="<?= ($active??'')==='members'?'active':'' ?>">♙ <span>Members</span></a>
<a href="plans.php" class="<?= ($active??'')==='plans'?'active':'' ?>">▤ <span>Membership plans</span></a>
<a href="trainers.php" class="<?= ($active??'')==='trainers'?'active':'' ?>">♧ <span>Trainers</span></a>
<a href="payments.php" class="<?= ($active??'')==='payments'?'active':'' ?>">₹ <span>Payments</span></a>
<a href="attendance.php" class="<?= ($active??'')==='attendance'?'active':'' ?>">◷ <span>Attendance</span></a>
<a href="reports.php" class="<?= ($active??'')==='reports'?'active':'' ?>">▥ <span>Reports</span></a>
</nav><div class="sidebar-bottom"><div class="user-mini"><div class="avatar">A</div><div><strong><?= e($_SESSION['username'] ?? 'Admin') ?></strong><small>Administrator</small></div></div><a class="logout-link" href="../logout.php">↪ <span>Sign out</span></a></div></aside>
