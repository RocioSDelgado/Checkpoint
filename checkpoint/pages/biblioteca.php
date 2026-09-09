<?php
require_once __DIR__.'/../includes/db.php';
require_once __DIR__.'/../includes/auth.php';
require_login();

require_once __DIR__.'/../includes/listas.php';
ensure_default_lists($pdo, current_user_id());

require_once __DIR__.'/../includes/header.php';

/* Usuario */
$uid = (function () {
if (function_exists('current_user_id')) {
$x = current_user_id();
if ($x) return (int)$x;
}
return (int)($_SESSION['user']['id_usuario'] ?? $_SESSION['user']['id'] ?? 0);
})();

$flash = "";

/* Cambiar nombre */
if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'update_name') {
$nombreNuevo = trim((string)($_POST['nombre'] ?? ''));
if ($nombreNuevo === '' || mb_strlen($nombreNuevo) < 2 || mb_strlen($nombreNuevo) > 50) {
$flash = "El nombre debe tener entre 2 y 50 caracteres.";
} else {
$upd = $pdo->prepare("UPDATE usuario SET nombre=? WHERE id_usuario=?");
$upd->execute([$nombreNuevo, $uid]);
$_SESSION['user']['nombre'] = $nombreNuevo;
$flash = "Nombre actualizado.";
}
}

if (isset($_GET['m']) && !$flash) $flash = (string)$_GET['m'];

/* Listas */
$ls = $pdo->prepare("SELECT id_lista, nombre, is_default FROM lista WHERE id_usuario=? ORDER BY id_lista");
$ls->execute([$uid]);
$listas = $ls->fetchAll(PDO::FETCH_ASSOC);

/* Lista seleccionada */
$id_lista = isset($_GET['l']) ? (int)$_GET['l'] : 0;
$lista_ids = array_column($listas, 'id_lista');
if (!$id_lista && !empty($listas)) $id_lista = (int)$listas[0]['id_lista'];
if ($id_lista && !in_array($id_lista, $lista_ids, true)) $id_lista = 0;

/* Juegos de la lista seleccionada */
$juegos = [];
if ($id_lista) {
$q = $pdo->prepare("
SELECT
j.id_juego,
j.titulo,
j.portada_url,
i.id_item,
(
SELECT GROUP_CONCAT(p2.nombre ORDER BY p2.nombre SEPARATOR ', ')
FROM juego_plataforma jp2
JOIN plataforma p2 ON p2.id_plataforma = jp2.id_plataforma
WHERE jp2.id_juego = j.id_juego
) AS plataformas
FROM item_lista i
JOIN juego j ON j.id_juego = i.id_juego
WHERE i.id_lista = ?
ORDER BY j.titulo
");
$q->execute([$id_lista]);
$juegos = $q->fetchAll(PDO::FETCH_ASSOC);
}

/* Estadísticas */

/* Totales por listas por defecto */
$def = $pdo->prepare("
SELECT l.nombre, COUNT(i.id_item) total
FROM lista l
LEFT JOIN item_lista i ON i.id_lista = l.id_lista
WHERE l.id_usuario = ? AND l.is_default = 1
GROUP BY l.nombre
");
$def->execute([$uid]);
$porDefecto = [];
foreach ($def as $r) $porDefecto[$r['nombre']] = (int)$r['total'];
$pend = $porDefecto['Pendientes'] ?? 0;
$prog = $porDefecto['En progreso'] ?? 0;
$comp = $porDefecto['Completados'] ?? 0;

/* Total de juegos en cualquier lista */
$st = $pdo->prepare("
SELECT COUNT(DISTINCT i.id_juego) AS total
FROM lista l
JOIN item_lista i ON i.id_lista = l.id_lista
WHERE l.id_usuario = ?
");
$st->execute([$uid]);
$totalJuegos = (int)($st->fetchColumn() ?: 0);

/* Media de reseñas */
$st = $pdo->prepare("SELECT AVG(puntuacion) AS media, COUNT(*) AS n FROM resena WHERE id_usuario = ?");
$st->execute([$uid]);
$row = $st->fetch(PDO::FETCH_ASSOC);
$media = ($row && $row['media']) ? round((float)$row['media'], 1) : null;
$nRes = (int)($row['n'] ?? 0);

/* Ránkings */

/* Plataformas favoritas */
$rp = $pdo->prepare("
SELECT p.nombre, COUNT(DISTINCT i.id_juego) AS juegos
FROM lista l
JOIN item_lista i ON i.id_lista = l.id_lista
JOIN usuario_juego_plataforma ujp ON ujp.id_usuario = l.id_usuario
AND ujp.id_juego = i.id_juego
JOIN plataforma p ON p.id_plataforma = ujp.id_plataforma
WHERE l.id_usuario = ?
GROUP BY p.id_plataforma, p.nombre
ORDER BY juegos DESC, p.nombre
LIMIT 3
");
$rp->execute([$uid]);
$rankPlats = $rp->fetchAll(PDO::FETCH_ASSOC);

/* Géneros más jugados */
$rg = $pdo->prepare("
SELECT g.nombre, COUNT(DISTINCT i.id_juego) AS juegos
FROM lista l
JOIN item_lista i ON i.id_lista = l.id_lista
JOIN juego_genero jg ON jg.id_juego = i.id_juego
JOIN genero g ON g.id_genero = jg.id_genero
WHERE l.id_usuario = ?
GROUP BY g.id_genero, g.nombre
ORDER BY juegos DESC, g.nombre
LIMIT 5
");
$rg->execute([$uid]);
$rankGeneros = $rg->fetchAll(PDO::FETCH_ASSOC);

/* Datos del usuario + avatar */
$u = $pdo->prepare("SELECT nombre, avatar_url FROM usuario WHERE id_usuario = ?");
$u->execute([$uid]);
$user = $u->fetch(PDO::FETCH_ASSOC);
$avatar = $user['avatar_url'] ?? '';
$nombre = $user['nombre'] ?? 'Usuario';
?>

<div class="row g-4">
<!-- Columna izquierda: perfil -->
<div class="col-lg-4">
<div class="card profile-hero p-3 mb-3">
<!-- Cabecera perfil -->
<div class="d-flex align-items-center gap-3">
<img class="avatar-lg" src="<?= $avatar ?: '/checkpoint/assets/avatar-placeholder.png' ?>" alt="Avatar">
<div>
<div class="text-high small mb-1">PERFIL</div>
<h2 class="m-0"><?= htmlspecialchars($nombre) ?></h2>
</div>
</div>

<?php if (!empty($flash)): ?>
<div id="toastNotice" class="toast-notice" role="status" aria-live="polite">
<span class="toast-icon">✓</span>
<span class="toast-msg"><?= htmlspecialchars($flash, ENT_QUOTES, 'UTF-8') ?></span>
<button class="toast-close" aria-label="Cerrar">×</button>
</div>
<?php endif; ?>

<!-- Acciones perfil -->
<div class="mt-3 d-flex align-items-center gap-2 flex-wrap">
<form id="avatarForm" class="d-inline-block m-0" action="/checkpoint/actions/upload_avatar.php" method="post" enctype="multipart/form-data">
<input id="avatarFile" type="file" name="avatar" accept="image/*" class="visually-hidden">
<label for="avatarFile" class="btn btn-outline-primary btn-sm mb-0">Cambiar avatar</label>
</form>

<button class="btn btn-outline-primary btn-sm" data-bs-toggle="modal" data-bs-target="#editNameModal">
Editar nombre
</button>
</div>
</div>

<!-- KPIs -->
<div class="row g-3">
<div class="col-6">
<div class="card stat-card p-3">
<div class="text-high small">COMPLETADOS</div>
<div class="display-6 mb-1"><?= $comp ?></div>
<div class="text-muted small">de <?= $totalJuegos ?> juegos</div>
</div>
</div>
<div class="col-6">
<div class="card stat-card p-3">
<div class="text-high small">EN PROGRESO</div>
<div class="display-6 mb-1"><?= $prog ?></div>
<div class="text-muted small">ahora mismo</div>
</div>
</div>

<div class="col-6">
<div class="card stat-card p-3">
<div class="text-high small">PENDIENTES</div>
<div class="display-6 mb-1"><?= $pend ?></div>
<div class="text-muted small">por empezar</div>
</div>
</div>

<div class="col-6">
<div class="card stat-card p-3">
<div class="text-high small">MEDIA RESEÑAS</div>
<div class="display-6 mb-1"><?= $media !== null ? $media : '-' ?></div>
<div class="text-muted small"><?= $nRes ?> valoraciones</div>
</div>
</div>
</div>

<!-- Plataformas favoritas -->
<div class="card p-3 mt-3">
<div class="text-high small mb-2">PLATAFORMAS FAVORITAS</div>
<?php if (!$rankPlats): ?>
<div class="text-muted small">Aún no hay datos (añade juegos a tus listas).</div>
<?php else: ?>
<ul class="list-unstyled m-0">
<?php foreach ($rankPlats as $i => $row): ?>
<li class="d-flex justify-content-between align-items-center py-1 border-bottom border-0 border-opacity-10">
<span class="d-inline-flex align-items-center gap-2">
<span class="cp-num">#<?= $i+1 ?></span>
<span class="cp-name"><?= htmlspecialchars($row['nombre']) ?></span>
</span>
<span class="cp-count"><?= (int)$row['juegos'] ?> juego<?= $row['juegos']==1?'':'s' ?></span>
</li>
<?php endforeach; ?>
</ul>
<?php endif; ?>
</div>

<!-- Géneros más jugados -->
<div class="card p-3 mt-3">
<div class="text-high small mb-2">GÉNEROS MÁS JUGADOS</div>
<?php if (!$rankGeneros): ?>
<div class="text-muted small">Aún no hay datos (añade juegos a tus listas).</div>
<?php else: ?>
<ul class="list-unstyled m-0">
<?php foreach ($rankGeneros as $i => $row): ?>
<li class="d-flex justify-content-between align-items-center py-1 border-bottom border-0 border-opacity-10">
<span class="d-inline-flex align-items-center gap-2">
<span class="cp-num">#<?= $i+1 ?></span>
<span class="cp-name"><?= htmlspecialchars($row['nombre']) ?></span>
</span>
<span class="cp-count"><?= (int)$row['juegos'] ?> juego<?= $row['juegos']==1?'':'s' ?></span>
</li>
<?php endforeach; ?>
</ul>
<?php endif; ?>
</div>
</div>

<!-- Columna derecha -->
<div class="col-lg-8">
<div class="card">
<div class="card-header d-flex justify-content-between align-items-center">
<span>Mis listas</span>
<form class="d-flex gap-2" action="/checkpoint/actions/add_list.php" method="post">
<input name="nombre" class="form-control form-control-sm" placeholder="Nueva lista" required>
<button class="btn btn-primary btn-sm">Añadir</button>
</form>
</div>

<div class="card-body">
<ul class="list-group mb-3">
<?php foreach ($listas as $li): ?>
<li class="list-group-item d-flex justify-content-between align-items-center <?= ($li['id_lista'] == $id_lista ? 'active' : '') ?>">
<a class="<?= ($li['id_lista'] == $id_lista ? 'text-white' : '') ?>"
href="?l=<?= (int)$li['id_lista'] ?>">
<?= htmlspecialchars($li['nombre']) ?>
</a>

<?php if ((int)$li['is_default'] !== 1): ?>
<form method="post" action="/checkpoint/actions/delete_list.php"
class="ms-2" onsubmit="return confirm('¿Eliminar esta lista?');">
<input type="hidden" name="list_id" value="<?= (int)$li['id_lista'] ?>">
<button class="btn btn-outline-danger btn-sm">Eliminar</button>
</form>
<?php endif; ?>
</li>
<?php endforeach; ?>
</ul>

<?php if ($id_lista): ?>
<div class="card">
<div class="card-header">Juegos en la lista</div>
<div class="card-body">
<?php if ($juegos): ?>
<table class="table table-sm align-middle">
<thead>
<tr>
<th> </th>
<th style="width:160px"> </th>
</tr>
</thead>
<tbody>
<?php foreach ($juegos as $j): ?>
<tr>
<td>
<div class="d-flex align-items-center gap-3">
<a href="/checkpoint/pages/juego.php?id=<?= (int)$j['id_juego'] ?>">
<img
class="thumb-rect-sm"
src="<?= htmlspecialchars($j['portada_url'] ?: '/checkpoint/assets/cover-placeholder.png') ?>"
alt="<?= htmlspecialchars($j['titulo']) ?>">
</a>
<div>
<a href="/checkpoint/pages/juego.php?id=<?= (int)$j['id_juego'] ?>" class="fw-semibold">
<?= htmlspecialchars($j['titulo']) ?>
</a>
<?php if (!empty($j['plataformas'])): ?>
<div class="text-muted small"><?= htmlspecialchars($j['plataformas']) ?></div>
<?php endif; ?>
</div>
</div>
</td>
<td>
<form method="post" action="/checkpoint/actions/remove_item.php" class="d-inline">
<input type="hidden" name="id_item" value="<?= (int)$j['id_item'] ?>">
<input type="hidden" name="list_id" value="<?= (int)$id_lista ?>">
<button class="btn btn-outline-danger btn-sm">Eliminar</button>
</form>
</td>
</tr>
<?php endforeach; ?>
</tbody>
</table>
<?php else: ?>
<p class="text-muted m-0">No hay juegos en esta lista todavía.</p>
<?php endif; ?>
</div>
</div>
<?php else: ?>
<div class="alert alert-info mt-3">Crea una lista y selecciónala para ver sus juegos.</div>
<?php endif; ?>
</div>
</div>
</div>

</div>

<!-- Editar nombre -->
<div class="modal fade cp-modal" id="editNameModal" tabindex="-1" aria-hidden="true">
<div class="modal-dialog modal-dialog-centered">
<form method="post" class="modal-content">
<input type="hidden" name="action" value="update_name">
<div class="modal-header">
<h5 class="modal-title">Editar nombre</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
</div>
<div class="modal-body">
<label for="nombreModal" class="form-label">Nombre</label>
<input id="nombreModal" name="nombre" class="form-control" maxlength="50"
value="<?= htmlspecialchars($nombre, ENT_QUOTES, 'UTF-8') ?>" required>
<div class="form-text">Entre 2 y 50 caracteres.</div>
</div>
<div class="modal-footer">
<button type="button" class="btn btn-outline-primary" data-bs-dismiss="modal">Cancelar</button>
<button class="btn btn-primary">Guardar</button>
</div>
</form>
</div>
</div>

<script>
(function () {
// Avatar: subir automáticamente al elegir archivo
const avatarFile = document.getElementById('avatarFile');
const avatarForm = document.getElementById('avatarForm');
if (avatarFile && avatarForm) {
avatarFile.addEventListener('change', () => {
if (avatarFile.files && avatarFile.files.length) avatarForm.submit();
});
}

// Autofocus dentro del modal al abrir
const modalEl = document.getElementById('editNameModal');
if (modalEl) {
modalEl.addEventListener('shown.bs.modal', () => {
const input = document.getElementById('nombreModal');
input && input.focus();
});
}

// Toast de notificación
const t = document.getElementById('toastNotice');
if (t){
requestAnimationFrame(()=>t.classList.add('show'));
const c=t.querySelector('.toast-close');
const tm=setTimeout(()=>t.classList.remove('show'),2800);
c && c.addEventListener('click',()=>{clearTimeout(tm); t.classList.remove('show');});
}
})();
</script>

<?php require_once __DIR__.'/../includes/footer.php'; ?>
