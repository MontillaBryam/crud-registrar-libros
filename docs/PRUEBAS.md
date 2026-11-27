# Pruebas antes de fusionar

Arranca la aplicación desde la rama feature que vas a integrar. Comprueba únicamente las funcionalidades existentes en esa etapa. No marques una prueba como aprobada sin ejecutarla.

1. **Listado y base:** ejecutar SQL, conectar y comprobar tres ejemplos. Reejecutar SQL no debe duplicarlos.
2. **Registro:** crear un libro con tildes, verificar que aparece y que persiste al recargar. Refrescar no repite el envío. Título y autor vacíos deben rechazarse.
3. **Edición:** cambiar el título y el año, comprobar persistencia sin crear otra fila. ID inexistente devuelve 404; ID no válido devuelve 400.
4. **Eliminación:** cancelar conserva el libro; confirmar elimina solo el elegido. Abrir la confirmación por GET nunca elimina. Un POST sin token devuelve 403.
5. **Validación y búsqueda:** probar año negativo, futuro, decimal y no numérico; título de 151 caracteres; autor vacío; arreglo en un campo enviado por POST. Deben rechazarse sin cambios en BD. Buscar por título y autor, limpiar búsqueda y probar texto sin coincidencias. El texto `<script>alert(1)</script>` debe verse como texto sin ejecutarse al guardarlo o buscarlo. Una búsqueda con comillas no debe romper la consulta.

Consulta final en SSMS: `USE crud_registrar_libros; SELECT * FROM dbo.libros ORDER BY id DESC;`.
