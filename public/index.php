<?php
require __DIR__ . '/../app/bootstrap.php';

$books = list_books(database());
$flash = $_SESSION['flash'] ?? null;
unset($_SESSION['flash']);
require __DIR__ . '/../app/header.php';
?>
<p class="hint">Consulta y organiza los libros de tu colección.</p>
<?php if ($flash): ?><div class="alert" role="status"><?= e($flash) ?></div><?php endif; ?>
<div class="toolbar"><span class="count"><?= count($books) ?> libro(s)</span><a class="button" href="form.php">+ Registrar libro</a></div>

<section class="card table-wrap">
<?php if (!$books): ?><p class="empty">No hay libros para mostrar.</p><?php else: ?>
<table><thead><tr><th>Título</th><th>Autor</th><th>Género</th><th>Año</th><th>Acciones</th></tr></thead><tbody>
<?php foreach ($books as $book): ?>
<tr><td><?= e($book['titulo']) ?></td><td><?= e($book['autor']) ?></td><td><?= e($book['genero'] ?: '—') ?></td><td><?= e($book['anio_publicacion'] ?? '—') ?></td><td class="actions"><a href="form.php?id=<?= e($book['id']) ?>">Editar</a><a class="delete-link" href="delete.php?id=<?= e($book['id']) ?>">Eliminar</a></td></tr>
<?php endforeach; ?>
</tbody></table><?php endif; ?></section>
<?php require __DIR__ . '/../app/footer.php'; ?>
