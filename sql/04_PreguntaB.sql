
-- ==========================================
-- PROYECTO: PRUEBA TECNICA UNIVIRTUAL
-- PREGUNTA B: ESTADISTICAS POR CURSO
-- ==========================================

SELECT
    c.id_curso,
    c.nombre AS curso,

    COUNT(m.id_matricula) AS total_matriculados,

    ROUND(AVG(m.nota_actual), 2) AS nota_promedio,

    COUNT(m.id_matricula) FILTER (
        WHERE m.nota_actual IS NULL
    ) AS estudiantes_sin_nota

FROM cursos c

LEFT JOIN matriculas m
    ON c.id_curso = m.id_curso

GROUP BY
    c.id_curso,
    c.nombre

ORDER BY
    c.id_curso;
