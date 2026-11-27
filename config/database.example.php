<?php
return [
    // Copia exactamente el Server name utilizado en SSMS.
    'server' => '.\\SQLEXPRESS',
    'database' => 'crud_registrar_libros',
    // Windows Authentication: deja ambos valores en null.
    'username' => null,
    'password' => null,
    // Solo para la instancia local con certificado autofirmado.
    'trust_server_certificate' => true,
];
