<?php $page_title='Departments - VenuB Care'; include 'includes/header.php'; $departments=get_departments($pdo); ?>
<section class="section"><div class="container"><div class="section-title"><h2>Medical Departments</h2><p class="muted">Specialised healthcare services in Colombo.</p></div><div class="grid grid-4"><?php foreach($departments as $dep): ?><div class="card department-card"><div class="icon"><?= e($dep['icon']) ?></div><h3><?= e($dep['name']) ?></h3><p><?= e($dep['description']) ?></p></div><?php endforeach; ?></div></div></section>
<?php include 'includes/footer.php'; ?>
