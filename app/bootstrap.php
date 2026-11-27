<?php
declare(strict_types=1);
session_start(['cookie_httponly' => true, 'cookie_samesite' => 'Lax']);
require_once __DIR__ . '/database.php';
if (is_file(__DIR__ . '/books.php')) require_once __DIR__ . '/books.php';
if (is_file(__DIR__ . '/validation.php')) require_once __DIR__ . '/validation.php';
function e(mixed $value): string { return htmlspecialchars((string)$value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'); }
function redirect(string $url): never { header('Location: ' . $url, true, 303); exit; }
function csrf(): string { return $_SESSION['csrf'] ??= bin2hex(random_bytes(32)); }
function verify_post(): void {
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') { http_response_code(405); header('Allow: POST'); exit('Método no permitido.'); }
    $token = $_POST['csrf'] ?? '';
    if (!is_string($token) || !hash_equals(csrf(), $token)) { http_response_code(403); exit('Formulario vencido. Regresa y vuelve a intentarlo.'); }
}
function positive_id(mixed $value): int {
    $id = filter_var($value, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if ($id === false) { http_response_code(400); exit('Identificador inválido.'); }
    return $id;
}
set_exception_handler(function (Throwable $error): void {
    error_log((string)$error);
    http_response_code(500);
    $message = $error instanceof RuntimeException && !$error instanceof PDOException
        ? $error->getMessage() : 'No se pudo completar la operación. Revisa la conexión y los registros de PHP.';
    require __DIR__ . '/header.php';
    echo '<div class="alert error">' . e($message) . '</div><a href="index.php">Volver al inicio</a>';
    require __DIR__ . '/footer.php';
});
