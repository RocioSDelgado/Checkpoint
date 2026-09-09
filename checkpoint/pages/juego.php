<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/db.php';
require_once __DIR__.'/../includes/header.php';
require_login();

// Helpers opcionales
//$auth_path = __DIR__.'/../includes/auth.php';
//$listas_path = __DIR__.'/../includes/listas.php';
//if (file_exists($auth_path)) require_once $auth_path;
//if (file_exists($listas_path)) require_once $listas_path;

function e($s){ return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8'); }
$uid = (function () {
if (function_exists('current_user_id')) return (int)current_user_id();
return isset($_SESSION['user']['id']) ? (int)$_SESSION['user']['id'] : 0;
})();


$id_juego = (int)($_GET['id'] ?? 0);
if ($id_juego <= 0) {
echo '<div class="container py-4"><div class="alert alert-warning">Juego no especificado.</div></div>';
require_once __DIR__.'/../includes/footer.php'; exit;
}

if (empty($_SESSION['csrf_token'])) {
$_SESSION['csrf_token'] = bin2hex(random_bytes(16));
}
$csrf = $_SESSION['csrf_token'];
if (($_POST['toggle_plat'] ?? '') === '1') {
$posted_uid = $uid ?? 0;
$post_juego = (int)($_POST['id_juego'] ?? 0);
$post_plata = (int)($_POST['id_plataforma'] ?? 0);
$token = (string)($_POST['csrf_token'] ?? '');

if ($posted_uid > 0 && $post_juego > 0 && $post_plata > 0 && hash_equals($_SESSION['csrf_token'], $token)) {
$chk = $pdo->prepare("SELECT 1 FROM juego_plataforma WHERE id_juego=? AND id_plataforma=?");
$chk->execute([$post_juego, $post_plata]);
if ($chk->fetchColumn()) {
$sel = $pdo->prepare("SELECT 1 FROM usuario_juego_plataforma WHERE id_usuario=? AND id_juego=? AND id_plataforma=?");
$sel->execute([$posted_uid, $post_juego, $post_plata]);
if ($sel->fetchColumn()) {
$del = $pdo->prepare("DELETE FROM usuario_juego_plataforma WHERE id_usuario=? AND id_juego=? AND id_plataforma=?");
$del->execute([$posted_uid, $post_juego, $post_plata]);
} else {
$ins = $pdo->prepare("INSERT INTO usuario_juego_plataforma (id_usuario,id_juego,id_plataforma) VALUES (?,?,?)");
$ins->execute([$posted_uid, $post_juego, $post_plata]);
}
}
}
header("Location: juego.php?id=$post_juego#plats");
exit;
}

$flash = "";
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
if (function_exists('check_csrf') && !isset($_POST['toggle_plat'])) {
try { check_csrf($_POST['csrf'] ?? ''); } catch(Throwable $e){}
}

$action = $_POST['action'] ?? '';

if ($action === 'save_review') {
if (!$uid) { header('Location: /checkpoint/login.php'); exit; }
$puntuacion = (int)($_POST['puntuacion'] ?? 0);
$comentario = trim((string)($_POST['comentario'] ?? ''));
if ($puntuacion < 1 || $puntuacion > 10) {
$flash = "La puntuación debe estar entre 1 y 10.";
} else {
$sel = $pdo->prepare("SELECT 1 FROM resena WHERE id_usuario=? AND id_juego=?");
$sel->execute([$uid, $id_juego]);
if ($sel->fetch()) {
$upd = $pdo->prepare("UPDATE resena SET puntuacion=?, comentario=? WHERE id_usuario=? AND id_juego=?");
$upd->execute([$puntuacion, $comentario !== '' ? $comentario : null, $uid, $id_juego]);
} else {
$ins = $pdo->prepare("INSERT INTO resena (id_usuario,id_juego,puntuacion,comentario,creado_en) VALUES (?,?,?,?,NOW())");
$ins->execute([$uid, $id_juego, $puntuacion, $comentario !== '' ? $comentario : null]);
}
$flash = "Reseña guardada.";
}
}

if ($action === 'delete_review') {
if (!$uid) { header('Location: /checkpoint/login.php'); exit; }
$del = $pdo->prepare("DELETE FROM resena WHERE id_usuario=? AND id_juego=?");
$del->execute([$uid, $id_juego]);
$flash = "Reseña eliminada.";
}

if ($action === 'add_to_list') {
if (!$uid) { header('Location: /checkpoint/login.php'); exit; }
if (function_exists('ensure_default_lists')) ensure_default_lists($pdo, $uid);

$lista_id = (int)($_POST['lista_id'] ?? 0);
$new_list_name = trim((string)($_POST['new_list_name'] ?? ''));

if ($new_list_name !== '') {
$s = $pdo->prepare("SELECT id_lista FROM lista WHERE id_usuario=? AND nombre=?");
$s->execute([$uid, $new_list_name]);
$lista_id = (int)($s->fetchColumn() ?: 0);
if (!$lista_id) {
$c = $pdo->prepare("INSERT INTO lista (id_usuario,nombre,is_default) VALUES (?,?,0)");
$c->execute([$uid, $new_list_name]);
$lista_id = (int)$pdo->lastInsertId();
}
}

if ($lista_id > 0) {

$stmt = $pdo->prepare("
SELECT is_default
FROM lista
WHERE id_lista = ? AND id_usuario = ?
");
$stmt->execute([$lista_id, $uid]);
$lista = $stmt->fetch(PDO::FETCH_ASSOC);

if ($lista) {
if ((int)$lista['is_default'] === 1) {
$del = $pdo->prepare("
DELETE il
FROM item_lista il
JOIN lista l ON l.id_lista = il.id_lista
WHERE il.id_juego = ?
AND l.id_usuario = ?
AND l.is_default = 1
");
$del->execute([$id_juego, $uid]);
}

$ins = $pdo->prepare("
INSERT IGNORE INTO item_lista (id_lista, id_juego, fecha_agregado)
VALUES (?, ?, NOW())
");
$ins->execute([$lista_id, $id_juego]);

$flash = "Añadido a la lista.";
} else {
$flash = "La lista seleccionada no existe.";
}

} else {
$flash = "Selecciona una lista o escribe un nombre.";
}
}

}

$g = $pdo->prepare("SELECT * FROM juego WHERE id_juego = ?");
$g->execute([$id_juego]);
$juego = $g->fetch(PDO::FETCH_ASSOC);
if (!$juego) {
echo '<div class="container py-4"><div class="alert alert-warning">Juego no encontrado.</div></div>';
require_once __DIR__.'/../includes/footer.php'; exit;
}

$st = $pdo->prepare("
SELECT g.nombre
FROM juego_genero jg
JOIN genero g ON g.id_genero = jg.id_genero
WHERE jg.id_juego = ?
ORDER BY g.nombre
");
$st->execute([$id_juego]);
$generos = $st->fetchAll(PDO::FETCH_COLUMN);

$miResena = null;
if ($uid) {
$r = $pdo->prepare("SELECT puntuacion, comentario FROM resena WHERE id_usuario=? AND id_juego=?");
$r->execute([$uid, $id_juego]);
$miResena = $r->fetch(PDO::FETCH_ASSOC);
}

$rec = $pdo->prepare("
SELECT r.id_usuario, r.puntuacion, r.comentario, r.creado_en,
COALESCE(u.nombre, u.email, CONCAT('Usuario #', r.id_usuario)) AS autor
FROM resena r
LEFT JOIN usuario u ON u.id_usuario = r.id_usuario
WHERE r.id_juego = ?
ORDER BY r.creado_en DESC
LIMIT 10
");
$rec->execute([$id_juego]);
$resenas = $rec->fetchAll(PDO::FETCH_ASSOC);

$misListas = [];
if ($uid) {
$ls = $pdo->prepare("SELECT id_lista, nombre FROM lista WHERE id_usuario=? ORDER BY is_default DESC, nombre ASC");
$ls->execute([$uid]);
$misListas = $ls->fetchAll(PDO::FETCH_ASSOC);
}
?>

<div class="container py-4">
<a href="/checkpoint/pages/explorar.php" class="small d-inline-block mb-3 text-decoration-none">← Volver a explorar</a>

<?php if ($flash): ?>
<div class="alert alert-success"><?= e($flash) ?></div>
<?php endif; ?>

<div class="card">
<div class="card-body">
<div class="row g-4">
<div class="col-md-4">
<img src="<?= e($juego['portada_url'] ?: '/checkpoint/assets/cover-placeholder.png') ?>"
alt="Portada de <?= e($juego['titulo']) ?>"
class="img-fluid rounded shadow-sm w-100"
style="aspect-ratio:3/4;object-fit:cover;">
</div>

<div class="col-md-8">
<h1 class="h3 mb-2"><?= e($juego['titulo']) ?></h1>

<?php if ($generos): ?>
<div class="d-flex flex-wrap gap-2 mb-3">
<?php foreach ($generos as $gn): ?>
<span class="badge rounded-pill text-bg-primary-subtle border border-primary"><?= e($gn) ?></span>
<?php endforeach; ?>
</div>
<?php endif; ?>

<?php if (!empty($juego['sinopsis'])): ?>
<h2 class="h6 mb-2">Sinopsis</h2>
<p class="sinopsis lh-lg mb-4"><?= nl2br(e($juego['sinopsis'])) ?></p>
<?php endif; ?>

<h2 class="h6 mb-2">Tu reseña</h2>
<?php if (!$uid): ?>
<div class="alert alert-info">Inicia sesión para guardar tu reseña y usar listas.</div>
<?php else: ?>
<form method="post" id="form-resena" class="mb-3 review-row row g-2 align-items-center">
<input type="hidden" name="action" value="save_review">
<?= function_exists('csrf_field') ? csrf_field() : '' ?>
<div class="col-auto score-col">
<select name="puntuacion" class="form-select">
<?php for($i=1;$i<=10;$i++): ?>
<option value="<?= $i ?>" <?= (($miResena['puntuacion'] ?? 0)===$i)?'selected':''; ?>><?= $i ?></option>
<?php endfor; ?>
</select>
</div>
<div class="col comment-col">
<input name="comentario" class="form-control" placeholder="Escribe tu reseña..."
value="<?= e($miResena['comentario'] ?? '') ?>">
</div>
<div class="col-auto">
<button class="btn btn-primary">Guardar</button>
</div>
</form>
<?php endif; ?>

<div class="mt-3">
<h2 class="h6 mb-2">Reseñas recientes</h2>
<?php if (!$resenas): ?>
<div class="small text-body-secondary">Aquí se muestran las últimas reseñas.</div>
<?php else: ?>
<ul class="list-unstyled">
<?php foreach($resenas as $r): ?>
<li class="mb-2 d-flex align-items-start justify-content-between gap-3">
<div>
<span class="badge bg-primary me-2"><?= (int)$r['puntuacion'] ?></span>
<strong><?= e($r['autor']) ?></strong>
<span class="text-body-secondary small ms-2"><?= e($r['creado_en']) ?></span><br>
<span><?= e($r['comentario'] ?? '') ?></span>
</div>
<?php if ($uid && (int)$r['id_usuario'] === $uid): ?>
<div class="d-flex gap-2">
<button type="button" class="btn btn-sm btn-outline-secondary"
data-edit-review
data-score="<?= (int)$r['puntuacion'] ?>"
data-comment="<?= e($r['comentario'] ?? '') ?>">Editar</button>

<form method="post" onsubmit="return confirm('¿Eliminar tu reseña?')">
<input type="hidden" name="action" value="delete_review">
<?= function_exists('csrf_field') ? csrf_field() : '' ?>
<button class="btn btn-sm btn-outline-danger">Eliminar</button>
</form>
</div>
<?php endif; ?>
</li>
<?php endforeach; ?>
</ul>
<?php endif; ?>
</div>

<?php if ($uid): ?>
<hr class="my-4">

<h2 class="h6 mb-2">Añadir a lista</h2>
<form method="post" class="row g-2 align-items-center">
<input type="hidden" name="action" value="add_to_list">
<?= function_exists('csrf_field') ? csrf_field() : '' ?>
<div class="col-md-4">
<select name="lista_id" class="form-select">
<option value="">Seleccionar lista</option>
<?php foreach ($misListas as $l): ?>
<option value="<?= (int)$l['id_lista'] ?>"><?= e($l['nombre']) ?></option>
<?php endforeach; ?>
</select>
</div>
<div class="col-md-5">
<input name="new_list_name" class="form-control" placeholder="Crear lista">
</div>
<div class="col-md-3">
<button class="btn btn-outline-primary w-100">Añadir</button>
</div>
</form>

<?php
$plQ = $pdo->prepare("
SELECT p.id_plataforma, p.nombre,
EXISTS(SELECT 1 FROM usuario_juego_plataforma u
WHERE u.id_usuario=? AND u.id_juego=? AND u.id_plataforma=p.id_plataforma) AS activa
FROM juego_plataforma jp
JOIN plataforma p ON p.id_plataforma = jp.id_plataforma
WHERE jp.id_juego = ?
ORDER BY p.nombre
");
$plQ->execute([$uid, $id_juego, $id_juego]);
$plataformasJuego = $plQ->fetchAll(PDO::FETCH_ASSOC);
?>

<?php if ($plataformasJuego): ?>
<h2 class="h6 mt-4 mb-2">Plataformas:</h2>
<div class="d-flex flex-wrap gap-2" id="plats">
<?php foreach ($plataformasJuego as $pl): ?>
<form method="post" class="d-inline">
<input type="hidden" name="toggle_plat" value="1">
<input type="hidden" name="id_juego" value="<?= (int)$id_juego ?>">
<input type="hidden" name="id_plataforma" value="<?= (int)$pl['id_plataforma'] ?>">
<input type="hidden" name="csrf_token" value="<?= e($csrf) ?>">
<button type="submit"
class="chip <?= $pl['activa'] ? 'active' : '' ?>"
title="<?= $pl['activa'] ? 'Quitar interés' : 'Marcar interés' ?>">
<?= e($pl['nombre']) ?>
</button>
</form>
<?php endforeach; ?>
</div>
<?php endif; ?>
<?php endif; ?>
</div>
</div>
</div>
</div>
</div>

<script>
document.querySelectorAll('[data-edit-review]').forEach(btn => {
btn.addEventListener('click', () => {
const form = document.getElementById('form-resena');
if (!form) return;
const scoreSel = form.querySelector('select[name="puntuacion"]');
const commentIn = form.querySelector('input[name="comentario"]');
if (scoreSel) scoreSel.value = btn.dataset.score || '1';
if (commentIn) commentIn.value = btn.dataset.comment || '';
form.scrollIntoView({ behavior: 'smooth', block: 'center' });
if (commentIn) commentIn.focus();
});
});
</script>

<?php require_once __DIR__.'/../includes/footer.php'; ?>
