
-- ==========================================
-- PROYECTO: PRUEBA TECNICA UNIVIRTUAL
-- ARCHIVO: 02_import_data.sql
-- ==========================================

-- 1. Importar cursos
\copy cursos (id_curso, codigo, nombre, programa, docente) FROM 'C:/Users/juan2/OneDrive/Desktop/Datos_de_la_prueba_20261203/Data/cursos.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

-- 2. Importar estudiantes
\copy estudiantes (id_estudiante, nombres, apellidos, correo, ciudad) FROM 'C:/Users/juan2/OneDrive/Desktop/Datos_de_la_prueba_20261203/Data/estudiantes.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

-- 3. Importar matriculas
\copy matriculas (id_matricula, id_estudiante, id_curso, fecha_matricula, ultimo_acceso, nota_actual) FROM 'C:/Users/juan2/OneDrive/Desktop/Datos_de_la_prueba_20261203/Data/matriculas.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
