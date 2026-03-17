-- Consulta 5: Eliminar una atención
-- Ver atención con id 2 antes de eliminar
SELECT * FROM atencion WHERE id_atencion = 2;

-- Eliminar la atención
DELETE FROM atencion WHERE id_atencion = 2;

-- Verificar que ya no existe
SELECT * FROM atencion WHERE id_atencion = 2;

-- Ver todas las atenciones restantes
SELECT * FROM atencion;