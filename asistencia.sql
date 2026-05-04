-- 1. Tablas Maestras (Independientes)
CREATE TABLE roles (
    id_rol INT PRIMARY KEY AUTO_INCREMENT,
    nom_rol VARCHAR(100) NOT NULL
);

CREATE TABLE carreras (
    id_carrera INT PRIMARY KEY AUTO_INCREMENT,
    nom_carrera VARCHAR(100) NOT NULL,
    id_jefe_carrera INT
);

CREATE TABLE alumnos (
    id_alumno INT PRIMARY KEY AUTO_INCREMENT,
    dni VARCHAR(15) UNIQUE,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    id_carrera INT,
    FOREIGN KEY (id_carrera) REFERENCES carreras(id_carrera)
);

-- 2. Gestión de Usuarios y Personal
CREATE TABLE usuarios (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nombres VARCHAR(50),
    apellidos VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    id_rol INT,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
);

CREATE TABLE docente (
    id_docente INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT,
    id_carrera INT,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_carrera) REFERENCES carreras(id_carrera)
);

-- 3. Materias y Planificación
CREATE TABLE materias (
    id_materia INT PRIMARY KEY AUTO_INCREMENT,
    nom_materia VARCHAR(100),
    id_docente INT,
    id_carrera INT,
    FOREIGN KEY (id_docente) REFERENCES docente(id_docente),
    FOREIGN KEY (id_carrera) REFERENCES carreras(id_carrera)
);

-- 4. Inscripciones y Seguimiento (Aquí está TENDO)
CREATE TABLE tendo (
    id_inscripcion INT PRIMARY KEY AUTO_INCREMENT,
    id_alumno INT,
    id_materia INT,
    ciclo VARCHAR(7),  -- Ej: '2026-IV'
    semestre CHAR(1),  -- Ej: '1', '2' o '3'
    FOREIGN KEY (id_alumno) REFERENCES alumnos(id_alumno),
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia),
    CONSTRAINT chk_semestre CHECK (semestre IN ('1', '2', '3'))
);

-- 5. Tabla de Asistencias
CREATE TABLE asistencias (
    id_asistencia INT PRIMARY KEY AUTO_INCREMENT,
    id_inscripcion INT,
    fecha DATE,
    hora TIME,
    tipo_asistencia ENUM('presente', 'falta', 'tardanza', 'justificado'),
    estado BOOLEAN DEFAULT TRUE,
    observacion TEXT,
    FOREIGN KEY (id_inscripcion) REFERENCES tendo(id_inscripcion)
);
