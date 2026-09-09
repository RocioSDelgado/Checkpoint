<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/auth.php';
require_once __DIR__.'/../includes/db.php';

require_login();

$back = '/checkpoint/pages/biblioteca.php';
$AV_UPLOAD_DIR_FS = __DIR__ . '/../uploads/avatars';
$AV_UPLOAD_DIR_URL = '/checkpoint/uploads/avatars/';

function go_back(string $msg, string $back): never {
header('Location: ' . $back . '?ok=' . urlencode($msg));
exit;
}

function delete_old_avatar(string $oldUrl, string $dirFs, string $dirUrl): void {
if ($oldUrl === '' || strpos($oldUrl, $dirUrl) !== 0) {
return;
}

$fname = basename($oldUrl);
if ($fname === '' || $fname === '.' || $fname === '..') {
return;
}

$path = $dirFs . DIRECTORY_SEPARATOR . $fname;
if (is_file($path)) {
unlink($path);
}
}


$uid = current_user_id();
if (!$uid) {
go_back('Debes iniciar sesión.', $back);
}
if (empty($_FILES['avatar']) || $_FILES['avatar']['error'] !== UPLOAD_ERR_OK) {
go_back('No se recibió imagen.', $back);
}

$f = $_FILES['avatar'];
if ($f['size'] > 2 * 1024 * 1024) {
go_back('El avatar no puede superar 2 MB.', $back);
}
if (!is_uploaded_file($f['tmp_name'])) {
go_back('Carga no válida.', $back);
}

$fi = finfo_open(FILEINFO_MIME_TYPE);
$mime = $fi ? (finfo_file($fi, $f['tmp_name']) ?: null) : null;
if ($fi) {
finfo_close($fi);
}

$ext = match ($mime) {
'image/jpeg' => 'jpg',
'image/png' => 'png',
'image/webp' => 'webp',
default => null
};

if (!$ext) {
go_back('Formato no permitido (JPG, PNG o WEBP).', $back);
}

$imgInfo = getimagesize($f['tmp_name']);
if (!$imgInfo) {
go_back('El archivo no es una imagen válida.', $back);
}

[$w, $h] = [$imgInfo[0] ?? 0, $imgInfo[1] ?? 0];
if ($w > 4000 || $h > 4000) {
go_back('La imagen es demasiado grande (máx. 4000x4000).', $back);
}

if (!is_dir($AV_UPLOAD_DIR_FS)) {
if (!mkdir($AV_UPLOAD_DIR_FS, 0775, true)) {
go_back('No se pudo preparar la carpeta de subida.', $back);
}
}

$filename = sprintf(
'u%d_%d_%s.%s',
$uid,
time(),
bin2hex(random_bytes(4)),
$ext
);

$destFs = $AV_UPLOAD_DIR_FS . DIRECTORY_SEPARATOR . $filename;
$newUrl = $AV_UPLOAD_DIR_URL . $filename;

if (!move_uploaded_file($f['tmp_name'], $destFs)) {
go_back('No se pudo guardar el archivo.', $back);
}


$sel = $pdo->prepare('SELECT avatar_url FROM usuario WHERE id_usuario = ?');
$sel->execute([$uid]);
$oldUrl = (string)($sel->fetchColumn() ?: '');
$upd = $pdo->prepare('UPDATE usuario SET avatar_url = ? WHERE id_usuario = ?');
$upd->execute([$newUrl, $uid]);
$_SESSION['user']['avatar_url'] = $newUrl;


delete_old_avatar($oldUrl, $AV_UPLOAD_DIR_FS, $AV_UPLOAD_DIR_URL);
go_back('Avatar actualizado.', $back);
