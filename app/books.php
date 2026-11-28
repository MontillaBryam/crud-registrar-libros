<?php
declare(strict_types=1);
function list_books(PDO $db): array {
    return $db->query('SELECT id, titulo, autor, genero, anio_publicacion FROM libros ORDER BY id DESC')->fetchAll();
}
