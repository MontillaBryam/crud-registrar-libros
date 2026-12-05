-- Ejecutar en dblibreria antes de usar la disponibilidad por tienda.
CREATE TABLE IF NOT EXISTS titulo_tienda (
    id_titulo INT UNSIGNED NOT NULL,
    id_tienda INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_titulo, id_tienda),
    KEY idx_titulo_tienda_tienda (id_tienda),
    CONSTRAINT fk_disponibilidad_titulo FOREIGN KEY (id_titulo) REFERENCES titulos (id_titulo) ON DELETE CASCADE,
    CONSTRAINT fk_disponibilidad_tienda FOREIGN KEY (id_tienda) REFERENCES tiendas (id_tienda) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
