<?php
require_once __DIR__.'/includes/db.php';
require_once __DIR__.'/includes/auth.php';
require_once __DIR__.'/includes/header.php';

$nombre = trim($_POST['nombre'] ?? '');
$email = trim($_POST['email'] ?? '');
$pass = $_POST['pass'] ?? '';

if ($_SERVER['REQUEST_METHOD']==='POST') {
check_csrf($_POST['csrf'] ?? '');

if ($nombre && filter_var($email, FILTER_VALIDATE_EMAIL) && strlen($pass) >= 8) {
try {
$stmt = $pdo->prepare("INSERT INTO usuario (nombre,email,pass_hash) VALUES (?,?,?)");
$stmt->execute([$nombre, $email, password_hash($pass, PASSWORD_DEFAULT)]);
$uid = (int)$pdo->lastInsertId();
$def = ['Pendientes','En progreso','Completados'];
$ins = $pdo->prepare("INSERT INTO lista (id_usuario, nombre) VALUES (?,?)");
foreach ($def as $n) $ins->execute([$uid, $n]);

echo '<div class="alert alert-success">Cuenta creada. Ya puedes <a href="/checkpoint/login.php">iniciar sesión</a>.</div>';
$nombre=$email=$pass='';
} catch (PDOException $e) {
echo '<div class="alert alert-danger">Ese correo ya está registrado.</div>';
}
} else {
echo '<div class="alert alert-danger">Datos inválidos. Email válido y contraseña de 8+ caracteres.</div>';
}
}
?>

<h3 class="mb-3">Crear cuenta</h3>
<form method="post" class="col-md-6">
<input type="hidden" name="csrf" value="<?= htmlspecialchars(csrf_token(), ENT_QUOTES, 'UTF-8') ?>">
<div class="mb-2">
<label class="form-label">Nombre</label>
<input name="nombre" class="form-control" required value="<?= htmlspecialchars($nombre) ?>">
</div>
<div class="mb-2">
<label class="form-label">Email</label>
<input type="email" name="email" class="form-control" required value="<?= htmlspecialchars($email) ?>">
</div>
<div class="mb-3">
<label class="form-label">Contraseña</label>
<input type="password" name="pass" class="form-control" required>
</div>
<button class="btn btn-primary">Crear cuenta</button>
<p class="mt-3 text-muted">
¿Ya tienes cuenta? <a href="/checkpoint/login.php">Inicia sesión</a>
</p>
</form>

<?php require_once __DIR__.'/includes/footer.php'; ?>
