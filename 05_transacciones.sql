- ============================================
-- TRANSACCIÓN
-- ============================================

-- 1. Limpiar
ROLLBACK;

-- 2. Verificar estado
SELECT 'Antes de la transacción:' AS momento;
SELECT * FROM mascota;

-- 3. Ejecutar transacción
BEGIN;

WITH nueva_mascota AS (
    INSERT INTO mascota (nombre, tipo, fecha_nacimiento, id_dueno) 
    VALUES ('Bobby', 'Perro', '2022-08-15', 1)
    RETURNING id_mascota
)
INSERT INTO atencion (fecha_atencion, descripcion, id_mascota, id_profesional) 
SELECT CURRENT_DATE, 'Vacunación anual', id_mascota, 1
FROM nueva_mascota;

UPDATE dueno SET telefono = '555-9999' WHERE id_dueno = 1;

COMMIT;

-- 4. Verificar
SELECT 'Después de la transacción:' AS momento;
SELECT m.id_mascota, m.nombre, m.tipo, a.fecha_atencion, a.descripcion, d.telefono
FROM mascota m
LEFT JOIN atencion a ON m.id_mascota = a.id_mascota
JOIN dueno d ON m.id_dueno = d.id_dueno
WHERE m.nombre = 'Bobby';