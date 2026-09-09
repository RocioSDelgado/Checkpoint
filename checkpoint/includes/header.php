<?php require_once __DIR__.'/db.php'; require_once __DIR__.'/auth.php'; ?>
<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Checkpoint</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="/checkpoint/css/estilos.css" rel="stylesheet">
<script src="/checkpoint/js/app.js" defer></script>
<link rel="icon" type="image/png" sizes="32x32" href="/checkpoint/assets/favicon.png">
<link rel="apple-touch-icon" href="/checkpoint/assets/favicon.png">
<meta name="theme-color" content="#0b1520">

</head>
<body>
<?php
$current = basename($_SERVER['PHP_SELF']);
?>
<header class="appbar py-3 mb-4">
<div class="container d-flex align-items-center justify-content-between">

<a href="/checkpoint/index.php" class="brand h4 m-0 text-decoration-none">Checkpoint</a>

<nav class="d-flex align-items-center">
<?php if (is_logged()): ?>
<a class="nav-link <?= $current==='biblioteca.php' ? 'active' : '' ?>"
href="/checkpoint/pages/biblioteca.php">Mi Biblioteca</a>
<a class="nav-link <?= $current==='explorar.php' ? 'active' : '' ?>"
href="/checkpoint/pages/explorar.php">Explorar</a>
<?php endif; ?>
</nav>

<div class="d-flex align-items-center gap-2">
<?php if (is_logged()): ?>
<span class="text-secondary small">Hola, <?= htmlspecialchars($_SESSION['user']['nombre'] ?? 'usuario') ?></span>
<a class="btn btn-outline-primary btn-sm" href="/checkpoint/logout.php">Salir</a>
<?php else: ?>
<a class="btn btn-outline-primary btn-sm <?= $current==='login.php' ? 'active' : '' ?>"
href="/checkpoint/login.php">Entrar</a>
<a class="btn btn-outline-primary btn-sm <?= $current==='register.php' ? 'active' : '' ?>"
href="/checkpoint/register.php">Registrarse</a>
<?php endif; ?>
</div>

</div>
</header>
<main class="container">
