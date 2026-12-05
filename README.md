# BookManager

Dashboard para administrar títulos y tiendas de una librería. Incluye búsqueda por título o autor, formularios de edición, confirmación de eliminación y selección de editorial desde MySQL.

## Requisitos

- PHP 8.1 o superior con `pdo_mysql`.
- MySQL compatible con InnoDB y `utf8mb4`.
- phpMyAdmin o el cliente `mysql` para importar el esquema.

## Ejecución local

1. Inicia MySQL desde Laragon u otro entorno local.
2. Crea la base ejecutando `CREATE DATABASE dblibreria CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;` en MySQL. Selecciónala e importa `database/database.sql`. El script crea las tres tablas y carga tres editoriales de ejemplo.
3. El proyecto usa `127.0.0.1:3306`, base `dblibreria`, usuario `root` y contraseña vacía como configuración local de ejemplo. Si tu entorno usa otros datos, copia `config/database.example.php` a `config/bookmanager.local.php` y ajusta sus valores.
4. Desde la terminal de Laragon en la raíz del proyecto, ejecuta `php -S 127.0.0.1:8000 -t public` y abre [BookManager local](http://127.0.0.1:8000/).

El proyecto anterior usaba SQL Server. Si necesitas conservar sus registros, expórtalos desde SQL Server e incorpóralos a `titulos` con un precio y un `id_pub` válido. El script de MySQL crea el esquema nuevo y carga las editoriales de ejemplo.

## Arquitectura

- `config/database.php` define la clase `Database` y configura PDO.
- `models/Tienda.php` y `models/Titulo.php` encapsulan la persistencia. Las consultas se ejecutan mediante sentencias preparadas.
- `app/Crud.php` coordina los formularios y listados. `app/Web.php` gestiona sesiones, protección CSRF, redirecciones y escape de texto.
- `public/index.php` es el inicio. `public/views/tiendas` y `public/views/titulos` tienen las páginas de cada operación.
- `includes/` contiene las vistas compartidas. El estilo adapta la [plantilla Dashboard de Bootstrap 5](https://getbootstrap.com/docs/5.3/examples/dashboard/).

## Preparación para InfinityFree

1. Selecciona la base de destino en phpMyAdmin e importa `database/database.sql`. Para cargar el catálogo de ejemplo, importa después `database/libros-y-librerias.sql` y `database/12-libros-adicionales.sql`, en ese orden. Los scripts usan la base seleccionada.
2. Copia `config/database.example.php` a `config/bookmanager.local.php`. Usa el servidor MySQL del panel de InfinityFree, el puerto 3306, el nombre completo de la base, el usuario MySQL y la contraseña de hosting. El archivo con credenciales se configura en el servidor.
3. Sube `index.php`, `.htaccess` y las carpetas `app`, `config`, `includes`, `models` y `public` dentro de `htdocs`. Incluye los archivos `.htaccess` de las carpetas privadas. La entrada directa es `/public/index.php`.
4. Prueba crear, editar y eliminar un registro en cada módulo usando datos de demostración. El acceso al CRUD se ofrece a cualquier visitante de la URL mientras el alojamiento no exija autenticación.


[Guía oficial de migración de InfinityFree](https://forum.infinityfree.com/t/how-to-migrate-your-website-to-infinityfree/49315)
