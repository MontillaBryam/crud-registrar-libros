<?php
require __DIR__ . '/../app/bootstrap.php';
verify_post();
$id = null;
$data = book_input($_POST);
$errors = validate_book($data);
if ($errors) {
    $_SESSION['errors'] = $errors;
    $_SESSION['old'] = $data;
    redirect('form.php' . ($id ? '?id=' . $id : ''));
}
create_book(database(), $data);
$_SESSION['flash'] = $id ? 'Libro actualizado correctamente.' : 'Libro registrado correctamente.';
redirect('index.php');
