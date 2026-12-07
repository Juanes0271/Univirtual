SELECT
    LOWER(TRIM(correo)) AS correo,
    COUNT(*) AS cantidad
FROM estudiantes
GROUP BY LOWER(TRIM(correo))
HAVING COUNT(*) > 1
ORDER BY cantidad DESC;


SELECT *
FROM estudiantes
WHERE LOWER(TRIM(correo)) IN (
    SELECT LOWER(TRIM(correo))
    FROM estudiantes
    GROUP BY LOWER(TRIM(correo))
    HAVING COUNT(*) > 1
)
ORDER BY correo;