<?php
declare(strict_types=1);
function list_books(PDO $db): array {
    return $db->query('SELECT id, titulo, autor, genero, anio_publicacion FROM libros ORDER BY id DESC')->fetchAll();
}
function create_book(PDO $db, array $data): void {
    $statement = $db->prepare('INSERT INTO libros (titulo, autor, genero, anio_publicacion) VALUES (?, ?, ?, ?)');
    $statement->execute([$data['titulo'], $data['autor'], $data['genero'] ?: null, $data['anio_publicacion'] === '' ? null : (int)$data['anio_publicacion']]);
}
