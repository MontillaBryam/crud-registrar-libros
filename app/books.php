<?php
declare(strict_types=1);
function list_books(PDO $db): array {
    return $db->query('SELECT id, titulo, autor, genero, anio_publicacion FROM libros ORDER BY id DESC')->fetchAll();
}
function create_book(PDO $db, array $data): void {
    $statement = $db->prepare('INSERT INTO libros (titulo, autor, genero, anio_publicacion) VALUES (?, ?, ?, ?)');
    $statement->execute([$data['titulo'], $data['autor'], $data['genero'] ?: null, $data['anio_publicacion'] === '' ? null : (int)$data['anio_publicacion']]);
}
function find_book(PDO $db, int $id): ?array {
    $statement = $db->prepare('SELECT id, titulo, autor, genero, anio_publicacion FROM libros WHERE id = ?');
    $statement->execute([$id]);
    return $statement->fetch() ?: null;
}
function update_book(PDO $db, int $id, array $data): void {
    $statement = $db->prepare('UPDATE libros SET titulo = ?, autor = ?, genero = ?, anio_publicacion = ? WHERE id = ?');
    $statement->execute([$data['titulo'], $data['autor'], $data['genero'] ?: null, $data['anio_publicacion'] === '' ? null : (int)$data['anio_publicacion'], $id]);
}
function delete_book(PDO $db, int $id): void {
    $statement = $db->prepare('DELETE FROM libros WHERE id = ?');
    $statement->execute([$id]);
}
