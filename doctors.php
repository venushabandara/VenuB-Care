<?php $page_title='Doctors - VenuB Care'; include 'includes/header.php';
$q = trim($_GET['q'] ?? '');
$sql = 'SELECT d.*, dep.name department FROM doctors d JOIN departments dep ON dep.id=d.department_id WHERE d.name LIKE ? OR dep.name LIKE ? ORDER BY d.name';
$stmt=$pdo->prepare($sql); $stmt->execute(["%$q%","%$q%"]); $doctors=$stmt->fetchAll(); ?>
<section class="section"><div class="container"><div class="section-title"><h2>Our Doctors</h2><p class="muted">Consultation fees are shown in Sri Lankan Rupees (Rs.).</p></div><form class="searchbar"><input name="q" value="<?= e($q) ?>" placeholder="Search doctor or department"><button class="btn">Search</button></form><div class="grid grid-4"><?php foreach($doctors as $doc): ?><div class="card doctor-card"><div class="avatar">👨‍⚕️</div><h3><?= e($doc['name']) ?></h3><p><?= e($doc['qualification']) ?></p><p><?= e($doc['department']) ?> • <?= e($doc['experience']) ?> years</p><p class="fee">Rs. <?= number_format($doc['consultation_fee']) ?></p><a class="btn small" href="appointment.php?doctor_id=<?= $doc['id'] ?>">Book</a></div><?php endforeach; ?></div></div></section>
<?php include 'includes/footer.php'; ?>
