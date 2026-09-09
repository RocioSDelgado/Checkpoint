<?php
require_once __DIR__.'/../includes/db.php';
require_once __DIR__.'/../includes/auth.php';
require_login();

$list_id = (int)($_POST['list_id'] ?? 0);
if ($list_id <= 0) {
header('Location: /checkpoint/pages/biblioteca.php');
exit;
}


$stmt = $pdo->prepare("SELECT id_usuario, is_default FROM lista WHERE id_lista=?");
$stmt->execute([$list_id]);
$row = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$row || (int)$row['id_usuario'] !== current_user_id()) {
header('Location: /checkpoint/pages/biblioteca.php');
exit;
}
if ((int)$row['is_default'] === 1) {
header('Location: /checkpoint/pages/biblioteca.php');
exit;
}

$pdo->prepare("DELETE FROM item_lista WHERE id_lista=?")->execute([$list_id]);
$pdo->prepare("DELETE FROM lista WHERE id_lista=?")->execute([$list_id]);

$back = $_SERVER['HTTP_REFERER'] ?? '/checkpoint/pages/biblioteca.php';
header('Location: ' . $back);
exit;
