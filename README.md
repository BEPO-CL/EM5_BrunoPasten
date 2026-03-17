# Clínica Veterinaria - Base de Datos Relacional

## Descripción del Proyecto
Base de datos diseñada para una clínica veterinaria que gestiona dueños, mascotas, profesionales y atenciones médicas. Implementa integridad referencial, transacciones y consultas complejas.

## Tecnologías Utilizadas
- **PostgreSQL**: Sistema de gestión de bases de datos relacional
- **pgAdmin 4**: Herramienta de administración gráfica
- **Git/GitHub**: Control de versiones y entrega

## Modelo de Datos
### Tablas Principales
1. **dueño**: Información de los dueños de mascotas
2. **profesional**: Veterinarios y especialistas
3. **mascota**: Pacientes de la clínica
4. **atencion**: Registro de consultas y tratamientos

### Relaciones
- Un dueño → Muchas mascotas (1:N)
- Una mascota → Muchas atenciones (1:N)
- Un profesional → Muchas atenciones (1:N)

## Consultas Implementadas
1. Dueños y sus mascotas (LEFT JOIN)
2. Atenciones con detalles del profesional (MÚLTIPLES JOIN)
3. Conteo de atenciones por profesional (GROUP BY)
4. Actualización de dirección de dueño (UPDATE)
5. Eliminación de atención (DELETE)
6. Transacción completa con COMMIT/ROLLBACK

## Capturas de Pantalla
Las imágenes de los resultados se encuentran en la carpeta `/capturas`

## Cómo Ejecutar
1. Abrir pgAdmin 4
2. Crear base de datos `clinica_veterinaria`
3. Ejecutar scripts en orden:
   - `01_crear_tablas.sql`
   - `02_insertar_datos.sql`
   - `03_consultas.sql`
   - `04_actualizar_eliminar.sql`
   - `05_transacciones.sql`

## Autor
Bruno Pasten
- Fecha: 09/03/2026
- Evaluación Modular 5 - Fundamentos de Bases de Datos Relacionales