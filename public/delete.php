<?php
require __DIR__ . '/../app/bootstrap.php';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verify_post();
    $id = positive_id($_POST['id'] ?? null);
    if (!find_book(database(), $id)) { http_response_code(404); exit('Libro no encontrado.'); }
    delete_book(database(), $id);
    $_SESSION['flash'] = 'Libro eliminado correctamente.';
    redirect('index.php');
}
if ($_SERVER['REQUEST_METHOD'] !== 'GET') { http_response_code(405); header('Allow: GET, POST'); exit('Método no permitido.'); }
$id = positive_id($_GET['id'] ?? null);
$book = find_book(database(), $id);
if (!$book) { http_response_code(404); exit('Libro no encontrado.'); }
require __DIR__ . '/../app/header.php';
?>
<section class="card form-card"><h2>Eliminar libro</h2><p>¿Quieres eliminar <strong><?= e($book['titulo']) ?></strong> de <?= e($book['autor']) ?>?</p><p class="hint">Esta acción elimina el registro de la base de datos.</p>
<form method="post" action="delete.php"><input type="hidden" name="csrf" value="<?= e(csrf()) ?>"><input type="hidden" name="id" value="<?= e($id) ?>"><div class="toolbar"><button class="danger">Sí, eliminar</button><a class="button secondary" href="index.php">Cancelar</a></div></form></section>
<?php require __DIR__ . '/../app/footer.php'; ?>
