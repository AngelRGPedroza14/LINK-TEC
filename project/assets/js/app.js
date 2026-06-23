const btn_abrir_nuevo_usuario = document.getElementById("btn_abrir_nuevo_usuario");
const btn_cerrar_nuevo = document.getElementById("btn_cerrar_nuevo");
const nuevo = document.getElementById("nuevo_usuario");

const rol = document.getElementById("role");
const secciones = document.querySelectorAll('.seccion');

const estudiante = document.getElementById("estudiante");
const docente = document.getElementById("docente");
const vinculacion = document.getElementById("vinculacion");
const coordinador = document.getElementById("coordinador");
const rh = document.getElementById("rh");
const empresa = document.getElementById("empresa");
const comun = document.getElementById("comun");

// Abrir formulario
btn_abrir_nuevo_usuario.addEventListener("click", () => {
    nuevo.classList.add('show');
});

// Cerrar formulario
btn_cerrar_nuevo.addEventListener("click", () => {
    nuevo.classList.remove('show');
});

// Cerrar si se hace clic fuera del formulario
nuevo.addEventListener("click", (e) => {
    if (e.target === nuevo) {
        nuevo.classList.remove("show");
    }
});

// Mostrar modal de espera al enviar
document.querySelector("form.nuevo").addEventListener("submit", function(e) {
    document.getElementById("modal_espera").style.display = "block";
});

// Mostrar secciones según rol
rol.addEventListener('change', function () {
    // Oculta todas las secciones primero
    secciones.forEach(div => div.style.display = 'none');

    // Siempre muestra lo común si se selecciona un rol
    if (this.value) {
        comun.style.display = 'block';

        // Mostrar sección específica
        switch (this.value) {
            case 'estudiante':
                estudiante.style.display = 'block';
                break;
            case 'docente':
                docente.style.display = 'block';
                break;
            case 'encargado_de_vinculacion':
                vinculacion.style.display = 'block';
                break;
            case 'coordinador':
                coordinador.style.display = 'block';
                break;
            case 'representante_rh':
                rh.style.display = 'block';
                break;
            case 'empresa':
                empresa.style.display = 'block';
                break;
        }
    }
});
