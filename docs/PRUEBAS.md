# Pruebas locales de BookManager

Importa `database/database.sql` en una base MySQL vacía y levanta PHP con `php -S 127.0.0.1:8000 -t public`.

| Módulo | Comprobar | Resultado esperado |
| --- | --- | --- |
| Inicio | Abrir el dashboard y recorrer el menú. | Las dos tarjetas muestran los conteos y los enlaces abren sus módulos. |
| Tiendas | Crear una tienda, editar su ciudad, abrir la confirmación y cancelar. | El listado refleja la edición y la fila sigue disponible al cancelar. |
| Tiendas | Confirmar la eliminación de la tienda. | La fila desaparece y el contador baja. |
| Tiendas | Enviar el nombre compuesto solo por espacios. | PHP indica que el nombre es obligatorio. |
| Títulos | Crear un título con una editorial y un precio de 120.50. Editar el registro. | El listado muestra la editorial y el precio. El formulario carga la editorial seleccionada. |
| Títulos | Buscar por título o autor. | El listado muestra las coincidencias. |
| Títulos | Enviar un precio negativo. | PHP rechaza el formulario y conserva los datos para corregirlos. |
| Títulos | Confirmar la eliminación del título. | La fila desaparece y el contador baja. |

Para las capturas de la entrega local, toma una del inicio, una del listado de tiendas con datos y otra del formulario de títulos con el selector de editorial abierto.
