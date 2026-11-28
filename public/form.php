<?php
require __DIR__ . '/../app/bootstrap.php';
$id = isset($_GET['id']) ? positive_id($_GET['id']) : null;
$book = $id ? find_book(database(), $id) : null;
if ($id && !$book) { http_response_code(404); exit('Libro no encontrado.'); }
$errors = $_SESSION['errors'] ?? [];
$data = $_SESSION['old'] ?? $book ?? ['titulo' => '', 'autor' => '', 'genero' => '', 'anio_publicacion' => ''];
unset($_SESSION['errors'], $_SESSION['old']);
require __DIR__ . '/../app/header.php';
?>
<section class="card form-card"><h2><?= $id ? 'Editar libro' : 'Registrar libro' ?></h2>
<?php if ($errors): ?><div class="alert error" role="alert"><ul><?php foreach ($errors as $error): ?><li><?= e($error) ?></li><?php endforeach; ?></ul></div><?php endif; ?>
<form action="save.php" method="post">
    <input type="hidden" name="csrf" value="<?= e(csrf()) ?>">
    <?php if ($id): ?><input type="hidden" name="id" value="<?= e($id) ?>"><?php endif; ?>
    <label for="titulo">Título *</label><input id="titulo" name="titulo" required maxlength="150" value="<?= e($data['titulo']) ?>">
    <label for="autor">Autor *</label><input id="autor" name="autor" required maxlength="100" value="<?= e($data['autor']) ?>">
    <label for="genero">Género</label><input id="genero" name="genero" maxlength="60" value="<?= e($data['genero']) ?>">
    <label for="anio">Año de publicación</label><input id="anio" type="number" name="anio_publicacion" min="1" max="<?= date('Y') ?>" value="<?= e($data['anio_publicacion']) ?>">
    <p class="hint">* Campos obligatorios.</p>
    <div class="toolbar"><button type="submit">Guardar libro</button><a class="button secondary" href="index.php">Cancelar</a></div>
</form></section>
<?php require __DIR__ . '/../app/footer.php'; ?>
