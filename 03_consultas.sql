-- Consulta 1: Obtener todos los dueños y sus mascotas
SELECT 
    d.id_dueno,
    d.nombre AS dueño,
    d.direccion,
    d.telefono,
    m.id_mascota,
    m.nombre AS mascota,
    m.tipo,
    m.fecha_nacimiento
FROM dueno d
LEFT JOIN mascota m ON d.id_dueno = m.id_dueno
ORDER BY d.nombre, m.nombre;

-- Consulta 2: Obtener las atenciones realizadas con detalles del profesional
SELECT 
    a.id_atencion,
    a.fecha_atencion,
    a.descripcion,
    m.nombre AS mascota,
    m.tipo,
    d.nombre AS dueño,
    p.nombre AS profesional,
    p.especialidad
FROM atencion a
JOIN mascota m ON a.id_mascota = m.id_mascota
JOIN dueno d ON m.id_dueno = d.id_dueno
JOIN profesional p ON a.id_profesional = p.id_profesional
ORDER BY a.fecha_atencion;

-- Consulta 3: Contar la cantidad de atenciones por profesional
SELECT 
    p.id_profesional,
    p.nombre AS profesional,
    p.especialidad,
    COUNT(a.id_atencion) AS total_atenciones
FROM profesional p
LEFT JOIN atencion a ON p.id_profesional = a.id_profesional
GROUP BY p.id_profesional, p.nombre, p.especialidad
ORDER BY total_atenciones DESC;

-- Consulta 4: Actualizar la dirección de un dueño
-- Ver datos actuales de Juan Pérez
SELECT * FROM dueno WHERE nombre = 'Juan Pérez';

-- Actualizar su dirección
UPDATE dueno 
SET direccion = 'Nueva Dirección 456, Santiago'
WHERE nombre = 'Juan Pérez';

-- Verificar el cambio
SELECT * FROM dueno WHERE nombre = 'Juan Pérez';