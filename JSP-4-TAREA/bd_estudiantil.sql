-- Creación del Esquema (Base de Datos)
CREATE SCHEMA IF NOT EXISTS sistema_estudiantil;

-- Usar el esquema recién creado
USE sistema_estudiantil;


-- 1. Creación de la tabla 'tipos_sangre' (Tabla Principal)
-- Esta tabla almacena los posibles tipos de sangre (ej: 'A+', 'O-').
CREATE TABLE tipos_sangre (
    id_tipo_sangre INT NOT NULL AUTO_INCREMENT, -- Clave Primaria (PK)
    sangre VARCHAR(10) NOT NULL UNIQUE,          -- Nombre del tipo de sangre
    PRIMARY KEY (id_tipo_sangre)
);

---
-- 2. Creación de la tabla 'estudiantes' (Tabla Detalle)
-- Esta tabla almacena los datos de los estudiantes y se relaciona con 'tipos_sangre'.
CREATE TABLE estudiantes (
    id_estudiante INT NOT NULL AUTO_INCREMENT,
    carne VARCHAR(20) UNIQUE NOT NULL,             -- Número de carné (Debe ser único)
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    direccion VARCHAR(255),
    telefono VARCHAR(15),
    correo_electronico VARCHAR(100) UNIQUE,
    id_tipo_sangre INT NOT NULL,                   -- Clave Foránea (FK) para relacionar
    fecha_nacimiento DATE,
    PRIMARY KEY (id_estudiante),                   -- Define la clave primaria de esta tabla
    
    -- Definición de la Relación (Clave Foránea)
    FOREIGN KEY (id_tipo_sangre) 
        REFERENCES tipos_sangre(id_tipo_sangre)
        -- Restricciones de integridad referencial:
        ON DELETE RESTRICT  -- No permite eliminar un tipo de sangre si hay estudiantes asociados
        ON UPDATE CASCADE   -- Si el ID de tipo de sangre cambia, actualiza automáticamente la FK en 'estudiantes'
);