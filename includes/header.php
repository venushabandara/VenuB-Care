<?php require_once __DIR__ . '/functions.php'; ?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= e($page_title ?? APP_NAME) ?></title>
    <link rel="stylesheet" href="<?= url('assets/css/style.css') ?>">
</head>
<body>
<header class="topbar">
    <div class="container topbar-inner">
        <span>No. 125, Galle Road, Colombo 03, Sri Lanka</span>
        <span>Emergency: <strong><?= EMERGENCY_HOTLINE ?></strong> | <?= HOSPITAL_PHONE ?></span>
    </div>
</header>
<nav class="navbar">
    <div class="container nav-inner">
        <a class="brand" href="<?= url('index.php') ?>"><span class="brand-icon">✚</span> VenuB Care</a>
        <button class="nav-toggle" aria-label="Open menu">☰</button>
        <div class="nav-links">
            <a href="<?= url('index.php') ?>">Home</a>
            <a href="<?= url('about.php') ?>">About</a>
            <a href="<?= url('departments.php') ?>">Departments</a>
            <a href="<?= url('doctors.php') ?>">Doctors</a>
            <a href="<?= url('appointment.php') ?>">Appointment</a>
            <a href="<?= url('contact.php') ?>">Contact</a>
            <?php if (is_logged_in()): ?>
                <?php $role = current_user()['role']; ?>
                <a class="btn small" href="<?= url($role . '/dashboard.php') ?>">Dashboard</a>
                <a class="btn outline small" href="<?= url('logout.php') ?>">Logout</a>
            <?php else: ?>
                <a class="btn small" href="<?= url('login.php') ?>">Login</a>
                <a class="btn outline small" href="<?= url('register.php') ?>">Register</a>
            <?php endif; ?>
        </div>
    </div>
</nav>
<main>
<?php show_flash(); ?>
