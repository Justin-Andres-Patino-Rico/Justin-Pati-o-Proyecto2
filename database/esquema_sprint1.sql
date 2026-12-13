-- Vitrina - Esquema de la base de datos SQLite (Sprint 1, versión 1)
-- Este script es SOLO DOCUMENTACIÓN: la aplicación crea las tablas por sí sola
-- la primera vez que se abre (ver lib/data/base_datos.dart).

PRAGMA foreign_keys = ON;   -- SQLite no activa las claves foráneas por defecto

CREATE TABLE colecciones (
    id        INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre    TEXT    NOT NULL,
    tipo      TEXT    NOT NULL,          -- Cartas, Vinilos, Figuras, Videojuegos, Libros y cómics, Otros
    color     INTEGER NOT NULL,          -- color ARGB elegido para la colección
    creado_en TEXT    NOT NULL           -- fecha y hora ISO 8601
);

CREATE TABLE objetos (
    id                 INTEGER PRIMARY KEY AUTOINCREMENT,
    coleccion_id       INTEGER NOT NULL,
    nombre             TEXT    NOT NULL,
    descripcion        TEXT,
    cantidad           INTEGER NOT NULL DEFAULT 1 CHECK (cantidad >= 1),
    precio_compra_cent INTEGER,          -- precio en CÉNTIMOS (evita errores de redondeo con decimales)
    fecha_compra       TEXT,             -- aaaa-mm-dd
    lugar_compra       TEXT,
    estado             TEXT    NOT NULL DEFAULT 'excelente'
                       CHECK (estado IN ('sellado', 'mint', 'excelente', 'bueno', 'usado')),
    creado_en          TEXT    NOT NULL,
    FOREIGN KEY (coleccion_id) REFERENCES colecciones (id) ON DELETE CASCADE
);

CREATE INDEX idx_objetos_coleccion ON objetos (coleccion_id);
CREATE INDEX idx_objetos_nombre    ON objetos (nombre);

-- Consulta usada para la lista de colecciones (HU-02)
SELECT c.*, COUNT(o.id) AS num_objetos,
       COALESCE(SUM(o.cantidad * o.precio_compra_cent), 0) AS coste_total_cent
FROM colecciones c LEFT JOIN objetos o ON o.coleccion_id = c.id
GROUP BY c.id
ORDER BY c.nombre COLLATE NOCASE;
