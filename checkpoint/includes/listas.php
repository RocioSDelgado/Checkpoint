<?php
require_once __DIR__.'/auth.php';
require_once __DIR__.'/db.php';

function ensure_default_lists(PDO $pdo, int $user_id): void {
$defaults = ['Pendientes', 'En progreso', 'Completados'];

$stmt = $pdo->prepare("SELECT nombre FROM lista WHERE id_usuario = ?");
$stmt->execute([$user_id]);
$existing = array_column($stmt->fetchAll(PDO::FETCH_ASSOC), 'nombre');
$have = array_flip($existing);


$ins = $pdo->prepare("INSERT INTO lista (id_usuario, nombre, is_default) VALUES (?, ?, 1)");
foreach ($defaults as $name) {
if (!isset($have[$name])) {
$ins->execute([$user_id, $name]);
}
}
}
