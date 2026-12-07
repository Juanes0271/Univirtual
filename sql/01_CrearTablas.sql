
-- ==========================================
-- PROYECTO: PRUEBA TECNICA UNIVIRTUAL
-- ARCHIVO: 01_create_tables.sql
-- ==========================================

-- 1. TABLA DE CURSOS
CREATE TABLE cursos (
    id_curso INTEGER PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    programa VARCHAR(50) NOT NULL,
    docente VARCHAR(100) NOT NULL
);

-- 2. TABLA DE ESTUDIANTES
CREATE TABLE estudiantes (
    id_estudiante INTEGER PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL,
    ciudad VARCHAR(100) NOT NULL
);

-- 3. TABLA DE MATRICULAS
CREATE TABLE matriculas (
    id_matricula INTEGER PRIMARY KEY,
    id_estudiante INTEGER NOT NULL,
    id_curso INTEGER NOT NULL,
    fecha_matricula DATE NOT NULL,
    ultimo_acceso DATE,
    nota_actual NUMERIC(4,2),

    -- Relacion con estudiantes
    CONSTRAINT fk_matricula_estudiante
        FOREIGN KEY (id_estudiante)
        REFERENCES estudiantes(id_estudiante),

    -- Relacion con cursos
    CONSTRAINT fk_matricula_curso
        FOREIGN KEY (id_curso)
        REFERENCES cursos(id_curso)
);
