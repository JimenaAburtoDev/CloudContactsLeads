-- Crear base de datos
CREATE DATABASE IF NOT EXISTS cloudcontacts;

-- Usar base de datos
USE cloudcontacts;

-- Crear tabla leads
CREATE TABLE IF NOT EXISTS leads (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    interes VARCHAR(100) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- INSERT (Crear registro)
-- =========================

INSERT INTO leads (
    nombre,
    correo,
    telefono,
    interes
)
VALUES (
    'Jimena Rodriguez',
    'jimena@gmail.com',
    '999999999',
    'Desarrollo Web'
);

-- =========================
-- SELECT (Consultar)
-- =========================

SELECT * FROM leads;

SELECT * FROM leads
WHERE id = 1;

-- =========================
-- UPDATE (Actualizar)
-- =========================

UPDATE leads
SET telefono = '987654321'
WHERE id = 1;

-- =========================
-- DELETE (Eliminar)
-- =========================

DELETE FROM leads
WHERE id = 1;