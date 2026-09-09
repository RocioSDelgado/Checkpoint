<?php
require_once __DIR__.'/config.php';


if (session_status() === PHP_SESSION_NONE) {
session_start();
}

function is_logged(): bool {
return !empty($_SESSION['user']);
}

function current_user(): ?array {
return $_SESSION['user'] ?? null;
}

function current_user_id(): ?int {
if (!empty($_SESSION['user']['id_usuario'])) return (int)$_SESSION['user']['id_usuario'];
if (!empty($_SESSION['user']['id'])) return (int)$_SESSION['user']['id'];
return null;
}

function require_login(): void {
if (!is_logged()) {
header('Location: /checkpoint/login.php');
exit;
}
}


function csrf_token(): string {
if (empty($_SESSION['csrf'])) {
$key = defined('CSRF_KEY') ? CSRF_KEY : bin2hex(random_bytes(16));
$_SESSION['csrf'] = hash_hmac('sha256', session_id(), $key);
}
return $_SESSION['csrf'];
}

function csrf_field(): void {
echo '<input type="hidden" name="csrf" value="' .
htmlspecialchars(csrf_token(), ENT_QUOTES, 'UTF-8') . '">';
}

function check_csrf(?string $t): void {
if (empty($_SESSION['csrf']) || !hash_equals($_SESSION['csrf'], $t ?? '')) {
http_response_code(400);
exit('CSRF inválido');
}
}
