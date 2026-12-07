
-- ==========================================
-- PROYECTO: PRUEBA TECNICA UNIVIRTUAL
-- PREGUNTA A: ESTUDIANTES INACTIVOS
-- Fecha de corte: 15/11/2026
-- ==========================================

SELECT
    e.nombres || ' ' || e.apellidos AS nombre_estudiante,
    e.correo,
    c.nombre AS curso,
    m.ultimo_acceso,

    CASE
        WHEN m.ultimo_acceso IS NULL THEN NULL
        ELSE DATE '2026-11-15' - m.ultimo_acceso
    END AS dias_sin_ingresar

FROM matriculas m

INNER JOIN estudiantes e
    ON m.id_estudiante = e.id_estudiante

INNER JOIN cursos c
    ON m.id_curso = c.id_curso

WHERE
    m.ultimo_acceso IS NULL
    OR DATE '2026-11-15' - m.ultimo_acceso > 14

ORDER BY
    dias_sin_ingresar DESC NULLS FIRST;
