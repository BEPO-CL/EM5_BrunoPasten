-- Crear tabla DUEÑO
CREATE TABLE dueno (
    id_dueno SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

-- Crear tabla PROFESIONAL
CREATE TABLE profesional (
    id_profesional SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100) NOT NULL
);

-- Crear tabla MASCOTA
CREATE TABLE mascota (
    id_mascota SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL, -- Ejemplo: Perro, Gato
    fecha_nacimiento DATE,
    id_dueno INTEGER NOT NULL,
    FOREIGN KEY (id_dueno) REFERENCES dueno(id_dueno)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- Crear tabla ATENCION
CREATE TABLE atencion (
    id_atencion SERIAL PRIMARY KEY,
    fecha_atencion DATE NOT NULL DEFAULT CURRENT_DATE,
    descripcion TEXT,
    id_mascota INTEGER NOT NULL,
    id_profesional INTEGER NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES mascota(id_mascota)
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    FOREIGN KEY (id_profesional) REFERENCES profesional(id_profesional)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);