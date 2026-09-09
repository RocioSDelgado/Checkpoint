<?php
require_once __DIR__.'/../includes/db.php';
require_once __DIR__.'/../includes/auth.php';
require_login();

require_once __DIR__.'/../includes/listas.php';
ensure_default_lists($pdo, current_user_id());

require_once __DIR__.'/../includes/header.php';

function e($s){ return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }
$uid = (int)current_user_id();
$p = trim((string)($_GET['platform'] ?? ''));
$sort = (string)($_GET['sort'] ?? 'titulo_asc');

/* Parámetros */
$sortMap = [
'titulo_asc' => 'j.titulo ASC',
'titulo_desc' => 'j.titulo DESC',
'nuevo' => 'j.creado_en DESC',
'antiguo' => 'j.creado_en ASC',
];
$orderBy = $sortMap[$sort] ?? $sortMap['titulo_asc'];

/* Lista de plataformas para el filtro */
$plats = $pdo->query("SELECT nombre FROM plataforma ORDER BY nombre")->fetchAll(PDO::FETCH_COLUMN);

/* Data principal (con agregación de plataformas)*/
$where = '';
$params = [];
if ($p !== '') {
$where = "WHERE p.nombre = ?";
$params[] = $p;
}

$sql = "
SELECT j.id_juego, j.titulo, j.portada_url, j.creado_en,
GROUP_CONCAT(DISTINCT p.nombre ORDER BY p.nombre SEPARATOR ', ') AS plataformas
FROM juego j
LEFT JOIN juego_plataforma jp ON jp.id_juego = j.id_juego
LEFT JOIN plataforma p ON p.id_plataforma = jp.id_plataforma
$where
GROUP BY j.id_juego
ORDER BY $orderBy
";

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$games = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<div class="container py-4">


<div class="row g-3 mb-3">
<div class="col-12">
<form method="get" class="row g-2 align-items-center">
<div class="col-12 col-lg-4">
<input id="quickFilter" class="form-control" placeholder="Filtro rápido por título/plataforma">
</div>

<div class="col-6 col-lg-3">
<select name="platform" class="form-select">
<option value="">Todas las plataformas</option>
<?php foreach ($plats as $pl): ?>
<option value="<?= e($pl) ?>" <?= ($p===$pl?'selected':'') ?>><?= e($pl) ?></option>
<?php endforeach; ?>
</select>
</div>

<div class="col-6 col-lg-3">
<select name="sort" class="form-select">
<option value="titulo_asc" <?= $sort==='titulo_asc'?'selected':'' ?>>Título A-Z</option>
<option value="titulo_desc" <?= $sort==='titulo_desc'?'selected':'' ?>>Título Z-A</option>
<option value="nuevo" <?= $sort==='nuevo'?'selected':'' ?>>Añadidos (más nuevos)</option>
<option value="antiguo" <?= $sort==='antiguo'?'selected':'' ?>>Añadidos (más antiguos)</option>
</select>
</div>

<div class="col-12 col-lg-2 d-flex gap-2">
<button class="btn btn-primary w-100">Aplicar</button>
<a href="/checkpoint/pages/explorar.php" class="btn btn-outline-secondary w-100">Limpiar</a>
</div>
</form>
</div>
</div>

<?php if (!$games): ?>
<div class="alert alert-info">No hay juegos que coincidan con el filtro.</div>
<?php endif; ?>


<div class="row g-3">
<?php foreach ($games as $row): ?>
<?php $t = e($row['titulo']); $platsTxt = e($row['plataformas'] ?: ''); ?>
<div class="col-6 col-md-4 col-lg-3" data-game-card
data-title="<?= $t ?>"
data-platform="<?= $platsTxt ?>">
<div class="card game-card h-100">
<a class="game-cover-link" href="/checkpoint/pages/juego.php?id=<?= (int)$row['id_juego'] ?>">
<div class="cover-box">
<img class="cover-img"
src="<?= e($row['portada_url'] ?: '/checkpoint/assets/cover-placeholder.png') ?>"
alt="Portada de <?= $t ?>">
</div>
</a>
<div class="card-body p-2">
<div class="fw-semibold text-truncate"><?= $t ?></div>
<div class="small text-muted text-truncate" title="<?= $platsTxt ?>">
<?= $platsTxt !== '' ? $platsTxt : '-' ?>
</div>
<div class="mt-2">
<a class="btn btn-sm btn-outline-primary w-100"
href="/checkpoint/pages/juego.php?id=<?= (int)$row['id_juego'] ?>">
Ver ficha
</a>
</div>
</div>
</div>
</div>
<?php endforeach; ?>
</div>

</div>

<script>

/* Filtro rápido por título/plataforma */
(function(){
const q = document.getElementById('quickFilter');
if(!q) return;
const cards = Array.from(document.querySelectorAll('[data-game-card]'));

const norm = s => (s||'').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').trim();

q.addEventListener('input', () => {
const needle = norm(q.value);
cards.forEach(card => {
const hay =
norm(card.dataset.title).includes(needle) ||
norm(card.dataset.platform).includes(needle);
card.style.display = hay ? '' : 'none';
});
});
})();
</script>

<?php require_once __DIR__.'/../includes/footer.php'; ?>
