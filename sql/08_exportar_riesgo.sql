
-- ==========================================
-- PROYECTO: PRUEBA TECNICA UNIVIRTUAL
-- EXPORTAR RESULTADOS DE PREGUNTA A A JSON
-- ==========================================

\copy (SELECT COALESCE(json_agg(row_to_json(t)), '[]'::json) FROM (SELECT e.id_estudiante, e.nombres || ' ' || e.apellidos AS nombre_estudiante, e.correo, c.nombre AS curso, m.ultimo_acceso, CASE WHEN m.ultimo_acceso IS NULL THEN NULL ELSE DATE '2026-11-15' - m.ultimo_acceso END AS dias_sin_ingresar FROM matriculas m INNER JOIN estudiantes e ON m.id_estudiante = e.id_estudiante INNER JOIN cursos c ON m.id_curso = c.id_curso WHERE m.ultimo_acceso IS NULL OR DATE '2026-11-15' - m.ultimo_acceso > 14 ORDER BY dias_sin_ingresar DESC NULLS FIRST) AS t) TO 'C:/Users/juan2/OneDrive/Desktop/Datos_de_la_prueba_20261203/web/estudiantes_riesgo.json';
