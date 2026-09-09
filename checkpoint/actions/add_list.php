<?php
require_once __DIR__.'/../includes/db.php';
require_once __DIR__.'/../includes/auth.php'; require_login();
$uid = $_SESSION['user']['id'] ?? 0;
$nombre = trim($_POST['nombre'] ?? '');
if ($uid && $nombre) {
$ins = $pdo->prepare("INSERT INTO lista (id_usuario, nombre) VALUES (?,?)");
$ins->execute([$uid, $nombre]);
}
header('Location: /checkpoint/pages/biblioteca.php'); exit;
