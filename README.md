# Registro de libros

Aplicación web para registrar, consultar, editar y eliminar libros. Incluye búsqueda por título o autor y validación de los datos ingresados.

## Datos de cada libro

- Título.
- Autor.
- Género (opcional).
- Año de publicación (opcional).

## Tecnologías

- PHP.
- SQL Server.
- HTML y CSS.

## Requisitos

- PHP 8.3 o una versión posterior compatible con el controlador de SQL Server instalado.
- Extensiones PHP `pdo_sqlsrv` y `mbstring`.
- Microsoft ODBC Driver for SQL Server compatible con el controlador PHP.
- Una instancia de SQL Server en ejecución.
- SQL Server Management Studio u otra herramienta para ejecutar el script de la base de datos.

## Instalación

1. Clonar el repositorio y abrir su carpeta.
2. Ejecutar el archivo `database/database.sql` en SQL Server. El script crea la base `crud_registrar_libros`, la tabla `libros` y tres registros de ejemplo.
3. Copiar `config/database.example.php` con el nombre `config/database.local.php`.
4. Configurar el servidor y la autenticación en el archivo local. Con autenticación de Windows, dejar `username` y `password` en `null`. Con autenticación de SQL Server, indicar las credenciales correspondientes.

El archivo `config/database.local.php` está excluido del control de versiones para evitar publicar credenciales. El controlador PDO_SQLSRV debe corresponder con la versión, arquitectura y configuración Thread Safety de PHP.

## Ejecución

Desde la raíz del proyecto, ejecutar:

    php -S 127.0.0.1:8000 -t public

Abrir http://127.0.0.1:8000 en el navegador. Para detener el servidor, presionar Ctrl+C. Este servidor se utiliza para desarrollo local.

## Estructura del proyecto

| Ruta | Contenido |
|---|---|
| `public/` | Páginas de la aplicación y estilos. |
| `app/` | Conexión, consultas, validaciones y plantillas. |
| `config/` | Configuración de conexión a la base de datos. |
| `database/` | Script de creación de la base de datos. |
| `docs/` | Documentación de pruebas y revisión de cambios. |

## Uso

Desde el listado principal se pueden registrar libros, buscar por título o autor, editar los datos y eliminar registros. La eliminación requiere confirmación.

Los campos título y autor son obligatorios. El año de publicación, cuando se indica, debe ser un número entero entre 1 y el año actual.

