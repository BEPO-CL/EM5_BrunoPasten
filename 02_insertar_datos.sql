-- Insertar DUEÑOS
INSERT INTO dueno (id_dueno, nombre, direccion, telefono) VALUES
(1, 'Juan Pérez', 'Calle Falsa 123', '555-1234'),
(2, 'Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
(3, 'Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

-- Insertar PROFESIONALES
INSERT INTO profesional (id_profesional, nombre, especialidad) VALUES
(1, 'Dr. Martínez', 'Veterinario'),
(2, 'Dr. Pérez', 'Especialista en dermatología'),
(3, 'Dr. López', 'Cardiólogo veterinario');

-- Insertar MASCOTAS
INSERT INTO mascota (id_mascota, nombre, tipo, fecha_nacimiento, id_dueno) VALUES
(1, 'Rex', 'Perro', '2020-05-10', 1),
(2, 'Luna', 'Gato', '2019-02-20', 2),
(3, 'Fido', 'Perro', '2021-03-15', 3);

-- Insertar ATENCIONES
INSERT INTO atencion (id_atencion, fecha_atencion, descripcion, id_mascota, id_profesional) VALUES
(1, '2025-03-01', 'Chequeo general', 1, 1),
(2, '2025-03-05', 'Tratamiento dermatológico', 2, 2),
(3, '2025-03-07', 'Consulta cardiológica', 3, 3);