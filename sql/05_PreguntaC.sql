
-- ==========================================
-- PROYECTO: PRUEBA TECNICA UNIVIRTUAL
-- PREGUNTA C: CURSOS CON MAYOR RIESGO
-- Fecha de corte: 15/11/2026
-- ==========================================

SELECT
    c.id_curso,
    c.nombre AS curso,

    COUNT(m.id_matricula) AS total_matriculados,

    COUNT(m.id_matricula) FILTER (
        WHERE
            m.nota_actual < 3.0
            OR m.ultimo_acceso IS NULL
            OR DATE '2026-11-15' - m.ultimo_acceso > 14
    ) AS estudiantes_en_riesgo,

    ROUND(
        100.0 * COUNT(m.id_matricula) FILTER (
            WHERE
                m.nota_actual < 3.0
                OR m.ultimo_acceso IS NULL
                OR DATE '2026-11-15' - m.ultimo_acceso > 14
        )
        / NULLIF(COUNT(m.id_matricula), 0),
        2
    ) AS porcentaje_riesgo

FROM cursos c

INNER JOIN matriculas m
    ON c.id_curso = m.id_curso

GROUP BY
    c.id_curso,
    c.nombre

ORDER BY
    porcentaje_riesgo DESC,
    estudiantes_en_riesgo DESC

LIMIT 3;
