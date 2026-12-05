-- BookManager: 12 títulos adicionales. Selecciona dblibreria antes de ejecutar.
-- Los precios son de ejemplo en pesos dominicanos. Indica la edición real al registrarla.
-- El año corresponde a la primera publicación en libro; para Don Quijote, la primera parte.
-- Si ya existe el mismo título y autor, se conserva el registro anterior.
-- Fuentes bibliográficas:
-- https://www.cervantesvirtual.com/portales/miguel_de_cervantes/estados_obras_completas/
-- https://julesverne.nantesmetropole.fr/reperes-biographiques/bibliographie/
-- https://janeaustens.house/jane-austen/timeline/
-- https://omeka.parlamento.gub.uy/omeka-s/s/biobibliografias/item/3423

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;
START TRANSACTION;

INSERT INTO publicadores (nombre_pub) VALUES ('Edición por confirmar')
ON DUPLICATE KEY UPDATE nombre_pub = publicadores.nombre_pub;

INSERT INTO titulos (titulo, autor, genero, anio_publicacion, precio, id_pub)
SELECT datos.titulo, datos.autor, datos.genero, datos.anio_publicacion, datos.precio, p.id_pub
FROM (
    SELECT 'Don Quijote de la Mancha' AS titulo, 'Miguel de Cervantes' AS autor, 'Novela' AS genero, 1605 AS anio_publicacion, 950 AS precio
    UNION ALL SELECT 'Novelas ejemplares', 'Miguel de Cervantes', 'Novela corta', 1613, 700
    UNION ALL SELECT 'Los trabajos de Persiles y Sigismunda', 'Miguel de Cervantes', 'Novela', 1617, 750
    UNION ALL SELECT 'Viaje al centro de la Tierra', 'Julio Verne', 'Aventura', 1864, 600
    UNION ALL SELECT 'Veinte mil leguas de viaje submarino', 'Julio Verne', 'Aventura', 1870, 750
    UNION ALL SELECT 'La vuelta al mundo en ochenta días', 'Julio Verne', 'Aventura', 1873, 650
    UNION ALL SELECT 'Sentido y sensibilidad', 'Jane Austen', 'Novela', 1811, 800
    UNION ALL SELECT 'Orgullo y prejuicio', 'Jane Austen', 'Novela', 1813, 850
    UNION ALL SELECT 'Emma', 'Jane Austen', 'Novela', 1815, 800
    UNION ALL SELECT 'Cuentos de amor de locura y de muerte', 'Horacio Quiroga', 'Cuentos', 1917, 550
    UNION ALL SELECT 'Cuentos de la selva', 'Horacio Quiroga', 'Cuentos', 1918, 500
    UNION ALL SELECT 'Los desterrados', 'Horacio Quiroga', 'Cuentos', 1926, 550
) AS datos
JOIN publicadores AS p ON p.nombre_pub = 'Edición por confirmar'
WHERE NOT EXISTS (
    SELECT 1 FROM titulos AS t WHERE t.titulo = datos.titulo AND t.autor = datos.autor
);

COMMIT;
