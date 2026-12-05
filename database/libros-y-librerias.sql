-- BookManager: 12 títulos y 12 librerías/sucursales. Selecciona dblibreria antes de ejecutar.
-- Valores bibliográficos: año de la primera publicación. Precios de ejemplo en pesos dominicanos.
-- La editorial se deja como Edición por confirmar porque depende del ejemplar.
-- Los datos de contacto son públicos. El SQL no afirma disponibilidad en ninguna librería.
-- Volver a ejecutar omite coincidencias por título y autor, o por nombre y ciudad de la tienda.
-- Fuentes bibliográficas:
-- https://juanbosch.org/obras-publicadas/
-- https://enciclopedia.banrepcultural.org/Gabriel_Garc%C3%ADa_M%C3%A1rquez
-- https://www.isabelallende.com/es/timeline
-- Fuentes de las tiendas:
-- Cuesta Libros - Santo Domingo: https://www.cuestalibros.com/ourshops
-- Cuesta Libros - Santiago: https://www.cuestalibros.com/ourshops
-- Librería Paulinas - Santo Domingo: https://www.annunziatine.org/agenda/2024/2024%20Indirizzi%20della%20Famiglia%20Paolina.pdf#page=210
-- Librería Paulinas - Santiago: https://www.annunziatine.org/agenda/2024/2024%20Indirizzi%20della%20Famiglia%20Paolina.pdf#page=210
-- SDQ Lee - Ágora Mall: https://sdqlee.com/pages/sucursales
-- Librería San Pablo: https://www.sanpablo.do/
-- Librería Avante: https://www.1411.com.do/otras-categorias-i-j-k-y-l/librerias/libreria-avante-s-a-96369.html
-- Librería La Trinitaria: https://directoriodominicano.net/negocio/libreria-la-trinitaria/
-- Mamey Librería Café: https://ubicalord.com/mamey-libreria-cafe/
-- Librería Cristiana El Camino: https://editorialclc.com/distribuidores/republica-dominicana
-- Librería Cristiana DELE: https://editorialclc.com/distribuidores/republica-dominicana
-- New Horizons Bookshop: https://shopatnewhorizons.com/contacto/

SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO publicadores (nombre_pub) VALUES ('Edición por confirmar')
ON DUPLICATE KEY UPDATE nombre_pub = publicadores.nombre_pub;

INSERT INTO titulos (titulo, autor, genero, anio_publicacion, precio, id_pub)
SELECT datos.titulo, datos.autor, datos.genero, datos.anio_publicacion, datos.precio, p.id_pub
FROM (
    SELECT 'Camino real' AS titulo, 'Juan Bosch' AS autor, 'Cuentos' AS genero, 1933 AS anio_publicacion, 550 AS precio
    UNION ALL SELECT 'Cuentos escritos en el exilio', 'Juan Bosch', 'Cuentos', 1962, 650
    UNION ALL SELECT 'Cuentos escritos antes del exilio', 'Juan Bosch', 'Cuentos', 1974, 650
    UNION ALL SELECT 'La muchacha de La Guaira', 'Juan Bosch', 'Cuentos', 1955, 500
    UNION ALL SELECT 'Cien años de soledad', 'Gabriel García Márquez', 'Novela', 1967, 950
    UNION ALL SELECT 'El otoño del patriarca', 'Gabriel García Márquez', 'Novela', 1975, 900
    UNION ALL SELECT 'Crónica de una muerte anunciada', 'Gabriel García Márquez', 'Novela', 1981, 700
    UNION ALL SELECT 'El amor en los tiempos del cólera', 'Gabriel García Márquez', 'Novela', 1985, 950
    UNION ALL SELECT 'La casa de los espíritus', 'Isabel Allende', 'Novela', 1982, 1000
    UNION ALL SELECT 'Eva Luna', 'Isabel Allende', 'Novela', 1987, 850
    UNION ALL SELECT 'Paula', 'Isabel Allende', 'Memorias', 1994, 900
    UNION ALL SELECT 'El amante japonés', 'Isabel Allende', 'Novela', 2015, 950
) AS datos
JOIN publicadores AS p ON p.nombre_pub = 'Edición por confirmar'
WHERE NOT EXISTS (
    SELECT 1 FROM titulos AS t WHERE t.titulo = datos.titulo AND t.autor = datos.autor
);

INSERT INTO tiendas (nombre_tienda, direccion, ciudad, telefono)
SELECT datos.nombre_tienda, datos.direccion, datos.ciudad, datos.telefono
FROM (
    SELECT 'Cuesta Libros - Santo Domingo' AS nombre_tienda, 'Av. 27 de Febrero esq. Abraham Lincoln' AS direccion, 'Santo Domingo' AS ciudad, '809-473-4020' AS telefono
    UNION ALL SELECT 'Cuesta Libros - Santiago', 'Av. Estrella Sadhalá', 'Santiago de los Caballeros', '809-583-0033'
    UNION ALL SELECT 'Librería Paulinas - Santo Domingo', 'Av. Bolívar 203, Gazcue', 'Santo Domingo', '809-685-7542'
    UNION ALL SELECT 'Librería Paulinas - Santiago', 'Calle 16 de Agosto 121', 'Santiago de los Caballeros', '809-583-6452'
    UNION ALL SELECT 'SDQ Lee - Ágora Mall', 'Ágora Mall, segundo nivel', 'Santo Domingo', '849-850-7354'
    UNION ALL SELECT 'Librería San Pablo', 'Av. Abraham Lincoln esq. José Contreras, Zona Universitaria', 'Santo Domingo', '809-563-1148'
    UNION ALL SELECT 'Librería Avante', 'Calle Arzobispo Nouel 53, Ciudad Colonial', 'Santo Domingo', '809-687-1481'
    UNION ALL SELECT 'Librería La Trinitaria', 'Calle Arzobispo Nouel 160, Ciudad Colonial', 'Santo Domingo', '809-682-1032'
    UNION ALL SELECT 'Mamey Librería Café', 'Calle Las Mercedes 315, Ciudad Colonial', 'Santo Domingo', '809-688-9111'
    UNION ALL SELECT 'Librería Cristiana El Camino', 'Av. 27 de Febrero 424, Mirador Norte', 'Santo Domingo', '809-565-2282'
    UNION ALL SELECT 'Librería Cristiana DELE', 'Calle Santiago 454, Gazcue', 'Santo Domingo', '809-689-8462'
    UNION ALL SELECT 'New Horizons Bookshop', 'Av. Sarasota 51, Bella Vista', 'Santo Domingo', '809-533-4915 ext. 501'
) AS datos
WHERE NOT EXISTS (
    SELECT 1 FROM tiendas AS t WHERE t.nombre_tienda = datos.nombre_tienda AND t.ciudad = datos.ciudad
);

COMMIT;
