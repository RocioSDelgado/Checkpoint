<?php
require_once __DIR__.'/includes/db.php';
require_once __DIR__.'/includes/auth.php';
require_once __DIR__.'/includes/header.php'; if (is_logged()) {
header('Location: /checkpoint/pages/biblioteca.php');
exit;
}
?>

<h3 class="mb-3">Iniciar sesión</h3>
<?php
if ($_SERVER['REQUEST_METHOD']==='POST') {
check_csrf($_POST['csrf'] ?? '');
$email = trim($_POST['email'] ?? '');
$pass = $_POST['pass'] ?? '';
$stmt = $pdo->prepare("SELECT * FROM usuario WHERE email=?");
$stmt->execute([$email]);
$u = $stmt->fetch();
if ($u && password_verify($pass, $u['pass_hash'])) {
$_SESSION['user'] = ['id'=>$u['id_usuario'], 'nombre'=>$u['nombre'], 'email'=>$u['email']];
header('Location: /checkpoint/pages/biblioteca.php'); exit;
} else {
echo '<div class="alert alert-danger">Credenciales incorrectas.</div>';
}
}
?>
<form method="post" class="col-md-6">
<input type="hidden" name="csrf" value="<?= htmlspecialchars(csrf_token()) ?>">
<div class="mb-2"><label class="form-label">Email</label><input type="email" name="email" class="form-control" required></div>
<div class="mb-3"><label class="form-label">Contraseña</label><input type="password" name="pass" class="form-control" required></div>
<button class="btn btn-primary">Entrar</button>
<p class="mt-3 text-muted">
¿No tienes cuenta? <a href="/checkpoint/register.php">Crear una cuenta</a>
</p>

</form>
<?php require_once __DIR__.'/includes/footer.php'; ?>
