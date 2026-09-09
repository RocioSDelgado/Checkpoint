<?php require_once __DIR__.'/includes/header.php'; ?>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Orbitron:wght@700;900&display=swap" rel="stylesheet">

<div class="container">
<section class="hero" aria-labelledby="hero-title">
<div class="hero-inner">
<h1 id="hero-title">Checkpoint</h1>
<p>Track your progress, one checkpoint at a time.</p>
<?php if (!is_logged()): ?>
<a class="btn-primary" href="/checkpoint/login.php" aria-label="Comenzar a usar Checkpoint">Comenzar</a>
<?php else: ?>
<a class="btn-primary" href="/checkpoint/pages/biblioteca.php" aria-label="Ir a mi biblioteca">Comenzar</a>
<?php endif; ?>
</div>
</section>


<section class="section" aria-labelledby="features-title">
<h2 id="features-title">Qué puedes hacer</h2>


<div class="grid">
<article class="card card--1">
<div class="icon" aria-hidden="true">📚</div>
<h3>Tu biblioteca</h3>
<p>Gestiona listas de <strong>Pendientes</strong>, <strong>En progreso</strong> y <strong>Completados</strong>. Explora y filtra por plataforma o nombre.</p>
</article>



<article class="card card--2">
<div class="icon" aria-hidden="true">⭐</div>
<h3>Reseñas y notas</h3>
<p>Escribe reseñas, guarda impresiones rápidas y puntúa tus juegos favoritos.</p>
</article>

<article class="card card--3">
<div class="icon" aria-hidden="true">📈</div>
<h3>Estadísticas</h3>
<p>Descubre tus géneros más jugados, plataformas favoritas y media de reseñas.</p>
</article>
</div>
</section>
</div>

<?php require_once __DIR__.'/includes/footer.php'; ?>
