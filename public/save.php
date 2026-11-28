<?php
require __DIR__ . '/../app/bootstrap.php';
verify_post();
$id = isset($_POST['id']) ? positive_id($_POST['id']) : null;
if ($id && !find_book(database(), $id)) { http_response_code(404); exit('Libro no encontrado.'); }
$data = book_input($_POST);
$errors = validate_book($data);
if ($errors) {
    $_SESSION['errors'] = $errors;
    $_SESSION['old'] = $data;
    redirect('form.php' . ($id ? '?id=' . $id : ''));
}
if ($id) update_book(database(), $id, $data); else create_book(database(), $data);
$_SESSION['flash'] = $id ? 'Libro actualizado correctamente.' : 'Libro registrado correctamente.';
redirect('index.php');
