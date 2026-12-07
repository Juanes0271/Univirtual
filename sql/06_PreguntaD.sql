
-- ==========================================
-- PROYECTO: PRUEBA TECNICA UNIVIRTUAL
-- PREGUNTA D: CALIDAD DE LOS DATOS
-- Fecha de corte: 15/11/2026
-- ==========================================


-- 1. CURSOS CON CAMPOS VACIOS

SELECT *
FROM cursos
WHERE
    NULLIF(TRIM(codigo), '') IS NULL
    OR NULLIF(TRIM(nombre), '') IS NULL
    OR NULLIF(TRIM(programa), '') IS NULL
    OR NULLIF(TRIM(docente), '') IS NULL;


-- 2. ESTUDIANTES CON CAMPOS VACIOS

SELECT *
FROM estudiantes
WHERE
    NULLIF(TRIM(nombres), '') IS NULL
    OR NULLIF(TRIM(apellidos), '') IS NULL
    OR NULLIF(TRIM(correo), '') IS NULL
    OR NULLIF(TRIM(ciudad), '') IS NULL;


-- 3. CORREOS DUPLICADOS

SELECT
    LOWER(TRIM(correo)) AS correo,
    COUNT(*) AS cantidad
FROM estudiantes
GROUP BY LOWER(TRIM(correo))
HAVING COUNT(*) > 1;


-- 4. MATRICULAS DUPLICADAS
-- Un estudiante no deberia estar matriculado
-- dos veces en el mismo curso.

SELECT
    id_estudiante,
    id_curso,
    COUNT(*) AS cantidad
FROM matriculas
GROUP BY id_estudiante, id_curso
HAVING COUNT(*) > 1;


-- 5. NOTAS FUERA DEL RANGO ESPERADO
-- Suposicion: escala de calificacion de 0 a 5.

SELECT *
FROM matriculas
WHERE nota_actual < 0
   OR nota_actual > 5;


-- 6. MATRICULAS POSTERIORES A LA FECHA DE CORTE

SELECT *
FROM matriculas
WHERE fecha_matricula > DATE '2026-11-15';


-- 7. ULTIMO ACCESO ANTERIOR A LA MATRICULA

SELECT *
FROM matriculas
WHERE ultimo_acceso < fecha_matricula;


-- 8. ULTIMO ACCESO POSTERIOR A LA FECHA DE CORTE

SELECT *
FROM matriculas
WHERE ultimo_acceso > DATE '2026-11-15';


-- 9. CORREOS CON FORMATO SOSPECHOSO

SELECT *
FROM estudiantes
WHERE correo NOT LIKE '%_@_%._%';
