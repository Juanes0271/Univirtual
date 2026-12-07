# Prueba técnica – Área de Sistemas Univirtual

**Proyecto:** Análisis de datos académicos de Moodle  
**Fecha de corte de los datos:** 15 de noviembre de 2026

## 1. Descripción

Este proyecto permite analizar la información académica de cursos, estudiantes y matrículas mediante PostgreSQL. Se identifican estudiantes en riesgo académico, se calculan indicadores por curso y se realizan validaciones de calidad de datos.

También incluye una página web para consultar los estudiantes que llevan más de 14 días sin ingresar a sus cursos o que nunca han ingresado.

## 2. Tecnologías utilizadas

- **PostgreSQL:** almacenamiento y consulta de los datos.
- **SQL:** creación de tablas, consultas y validación de información.
- **HTML, CSS y JavaScript:** desarrollo de la página web.
- **Git y GitHub:** control de versiones y almacenamiento del proyecto.
- **GitHub Pages:** publicación de la página web.

## 3. Estructura del proyecto

```text
Datos_de_la_prueba_20261203/
├── Data/       # Archivos CSV originales
├── sql/        # Scripts SQL
├── web/        # Desarrollo de la página web
├── docs/       # Archivos publicados en GitHub Pages
└── README.md   # Documentación del proyecto
```

## 4. Instalación y ejecución

1. Crear una base de datos en PostgreSQL llamada `univirtual_db`.
2. Ejecutar el script `sql/01_CrearTablas.sql` para crear las tablas.
3. Ejecutar `sql/02_ImportarDatos.sql` desde PostgreSQL para cargar los archivos CSV.
4. Ejecutar los scripts de las consultas:
   - `04_pregunta_a.sql`: estudiantes con más de 14 días sin ingresar o sin registro de acceso.
   - `05_pregunta_b.sql`: indicadores de matrículas y notas por curso.
   - `06_pregunta_c.sql`: clasificación de los tres cursos con mayor porcentaje de estudiantes en riesgo.
   - `07_calidad_datos.sql`: validaciones de calidad de los datos.
5. Ejecutar `sql/08_exportar_riesgo.sql` para generar el archivo JSON utilizado por la página web.

**Nota:** Los scripts de importación y exportación utilizan rutas locales que deben ajustarse según la ubicación de los archivos en cada equipo.

## 5. Página web

La página permite consultar los estudiantes identificados en la pregunta A mediante una tabla con los siguientes campos:

- Nombre del estudiante.
- Correo electrónico.
- Curso.
- Último acceso.
- Días sin ingresar.

Incluye un filtro por curso y se alimenta del archivo `estudiantes_riesgo.json`.

**Página publicada:** [Agregar aquí el enlace de GitHub Pages]

## 6. Consideraciones

- Los cálculos utilizan como fecha de referencia el 15 de noviembre de 2026.
- Se utiliza `NULL` para representar los registros sin fecha de último acceso o sin nota.
- Las validaciones de calidad permiten identificar posibles inconsistencias y duplicados para su revisión, sin eliminar registros automáticamente.

## 7. Uso de inteligencia artificial

Se utilizó inteligencia artificial como apoyo para la orientación técnica, desarrollo de la página web y documentación del proyecto. La implementación y las pruebas se realizaron durante el desarrollo de la solución.