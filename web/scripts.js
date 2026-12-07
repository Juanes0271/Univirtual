
const tabla = document.getElementById("tablaEstudiantes");
const filtroCurso = document.getElementById("filtroCurso");
const totalEstudiantes = document.getElementById("totalEstudiantes");
const mensajeError = document.getElementById("mensajeError");

let estudiantes = [];

// Cargar datos desde el archivo JSON
async function cargarEstudiantes() {
    try {
        const respuesta = await fetch("./estudiantes_riesgo.json");

        if (!respuesta.ok) {
            throw new Error("No se pudo cargar el archivo JSON.");
        }

        estudiantes = await respuesta.json();

        if (!Array.isArray(estudiantes)) {
            throw new Error("El archivo JSON no contiene una lista válida.");
        }

        cargarCursos();
        mostrarEstudiantes(estudiantes);

    } catch (error) {
        tabla.innerHTML = `
            <tr>
                <td colspan="5">No fue posible cargar los datos.</td>
            </tr>
        `;

        mensajeError.textContent = error.message;
    }
}

// Crear las opciones del filtro
function cargarCursos() {

    const cursos = [...new Set(
        estudiantes.map(estudiante => estudiante.curso)
    )].sort();

    cursos.forEach(curso => {

        const opcion = document.createElement("option");

        opcion.value = curso;
        opcion.textContent = curso;

        filtroCurso.appendChild(opcion);
    });
}

// Mostrar los estudiantes en la tabla
function mostrarEstudiantes(lista) {

    tabla.innerHTML = "";

    totalEstudiantes.textContent = lista.length;

    if (lista.length === 0) {

        tabla.innerHTML = `
            <tr>
                <td colspan="5">
                    No se encontraron estudiantes.
                </td>
            </tr>
        `;

        return;
    }

    lista.forEach(estudiante => {

        const fila = document.createElement("tr");

        const valores = [
            estudiante.nombre_estudiante,
            estudiante.correo,
            estudiante.curso,
            estudiante.ultimo_acceso || "Nunca ha ingresado",
            estudiante.dias_sin_ingresar === null
                ? "Sin registro"
                : estudiante.dias_sin_ingresar + " días"
        ];

        valores.forEach(valor => {

            const celda = document.createElement("td");

            celda.textContent = valor;

            fila.appendChild(celda);
        });

        tabla.appendChild(fila);
    });
}

// Filtrar por curso
filtroCurso.addEventListener("change", () => {

    const cursoSeleccionado = filtroCurso.value;

    const resultados = cursoSeleccionado
        ? estudiantes.filter(
            estudiante => estudiante.curso === cursoSeleccionado
        )
        : estudiantes;

    mostrarEstudiantes(resultados);
});

// Iniciar aplicación
cargarEstudiantes();
