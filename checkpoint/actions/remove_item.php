<?php
require_once __DIR__.'/../includes/db.php';
require_once __DIR__.'/../includes/auth.php';
require_login();

$id_item = (int)($_POST['id_item'] ?? 0);
$list_id = (int)($_POST['list_id'] ?? 0);
if ($id_item <= 0) {
header('Location: /checkpoint/pages/biblioteca.php' . ($list_id ? '?l='.$list_id : ''));
exit;
}

$stmt = $pdo->prepare("
SELECT i.id_item, i.id_lista, l.id_usuario
FROM item_lista i
JOIN lista l ON l.id_lista = i.id_lista
WHERE i.id_item = ?
");
$stmt->execute([$id_item]);
$row = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$row || (int)$row['id_usuario'] !== current_user_id()) {
header('Location: /checkpoint/pages/biblioteca.php' . ($list_id ? '?l='.$list_id : ''));
exit;
}

$pdo->prepare("DELETE FROM item_lista WHERE id_item=?")->execute([$id_item]);
$goList = $list_id ?: (int)$row['id_lista'];
header('Location: /checkpoint/pages/biblioteca.php?l=' . $goList);
exit;
