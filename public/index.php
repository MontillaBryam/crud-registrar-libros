<?php
require __DIR__ . '/../app/bootstrap.php';
$search = is_string($_GET['q'] ?? null) ? trim($_GET['q']) : '';
$books = list_books(database(), $search);
$flash = $_SESSION['flash'] ?? null;
unset($_SESSION['flash']);
require __DIR__ . '/../app/header.php';
?>
<p class="hint">Consulta y organiza los libros de tu colección.</p>
<?php if ($flash): ?><div class="alert" role="status"><?= e($flash) ?></div><?php endif; ?>
<div class="toolbar"><span class="count"><?= count($books) ?> libro(s)</span><a class="button" href="form.php">+ Registrar libro</a></div>
<form class="search" method="get"><input name="q" aria-label="Buscar por título o autor" placeholder="Buscar título o autor" maxlength="150" value="<?= e($search) ?>"><button>Buscar</button><a class="button secondary" href="index.php">Limpiar</a></form>
<section class="card table-wrap">
<?php if (!$books): ?><p class="empty">No hay libros para mostrar.</p><?php else: ?>
<table><thead><tr><th>Título</th><th>Autor</th><th>Género</th><th>Año</th><th>Acciones</th></tr></thead><tbody>
<?php foreach ($books as $book): ?>
<tr><td><?= e($book['titulo']) ?></td><td><?= e($book['autor']) ?></td><td><?= e($book['genero'] ?: '—') ?></td><td><?= e($book['anio_publicacion'] ?? '—') ?></td><td class="actions"><a href="form.php?id=<?= e($book['id']) ?>">Editar</a><a class="delete-link" href="delete.php?id=<?= e($book['id']) ?>">Eliminar</a></td></tr>
<?php endforeach; ?>
</tbody></table><?php endif; ?></section>
<?php require __DIR__ . '/../app/footer.php'; ?>
