-- Selecciona la base de destino en phpMyAdmin antes de importar este archivo.
-- Ejemplo local: CREATE DATABASE dblibreria CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS tiendas (
    id_tienda INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre_tienda VARCHAR(120) NOT NULL,
    direccion VARCHAR(160) NOT NULL DEFAULT '',
    ciudad VARCHAR(80) NOT NULL DEFAULT '',
    telefono VARCHAR(30) NOT NULL DEFAULT '',
    CONSTRAINT chk_tienda_nombre CHECK (CHAR_LENGTH(TRIM(nombre_tienda)) > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS publicadores (
    id_pub INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre_pub VARCHAR(120) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS titulos (
    id_titulo INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    genero VARCHAR(60) NOT NULL DEFAULT '',
    anio_publicacion SMALLINT UNSIGNED NULL,
    precio DECIMAL(10,2) NOT NULL,
    id_pub INT UNSIGNED NOT NULL,
    CONSTRAINT chk_titulo_nombre CHECK (CHAR_LENGTH(TRIM(titulo)) > 0),
    CONSTRAINT chk_titulo_autor CHECK (CHAR_LENGTH(TRIM(autor)) > 0),
    CONSTRAINT chk_titulo_anio CHECK (anio_publicacion BETWEEN 1 AND 9999),
    CONSTRAINT chk_titulo_precio CHECK (precio >= 0),
    CONSTRAINT fk_titulo_publicador FOREIGN KEY (id_pub) REFERENCES publicadores (id_pub)
        ON UPDATE RESTRICT ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS titulo_tienda (
    id_titulo INT UNSIGNED NOT NULL,
    id_tienda INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_titulo, id_tienda),
    KEY idx_titulo_tienda_tienda (id_tienda),
    CONSTRAINT fk_disponibilidad_titulo FOREIGN KEY (id_titulo) REFERENCES titulos (id_titulo) ON DELETE CASCADE,
    CONSTRAINT fk_disponibilidad_tienda FOREIGN KEY (id_tienda) REFERENCES tiendas (id_tienda) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Editoriales disponibles en el selector tras la primera importación.
INSERT INTO publicadores (nombre_pub) VALUES
    ('Ediciones de la Isla'),
    ('Editorial Horizonte'),
    ('Páginas del Caribe')
ON DUPLICATE KEY UPDATE nombre_pub = publicadores.nombre_pub;
