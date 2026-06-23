<?php 
$panel="Estudiante";
include("../../src/views/header.php"); 
include("../../config/conexion.php");

?>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light px-4">
        <a class="navbar-brand" href="#">Sistema Residencias</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="#">Perfil</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Vacantes</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Mis Postulaciones</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Mensajería</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>Perfil Académico</h2>
        <div class="card mb-4 p-3">
            <div class="row mb-2">
                <div class="col-md-6"><strong>Nombre:</strong> Juan Pérez</div>
                <div class="col-md-6"><strong>Carrera:</strong> Ingeniería en Sistemas</div>
            </div>
            <div class="row mb-2">
                <div class="col-md-6"><strong>Semestre:</strong> 6°</div>
                <div class="col-md-6"><strong>Disponibilidad:</strong> Tiempo parcial</div>
            </div>
            <div class="mb-2">
                <strong>Habilidades:</strong>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="checkbox" id="skill1" checked>
                    <label class="form-check-label" for="skill1">Java</label>
                </div>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="checkbox" id="skill2">
                    <label class="form-check-label" for="skill2">Python</label>
                </div>
                <!-- Agregar más -->
            </div>
        </div>
        <h2>Vacantes Sugeridas</h2>
        <ul class="list-group mb-4">
            <li class="list-group-item d-flex justify-content-between align-items-center">
                Desarrollador Python - Score: 85
                <button class="btn btn-sm btn-success">Postular</button>
            </li>
            <!-- Más vacantes -->
        </ul>
        <h2>Mis Postulaciones</h2>
        <table class="table mb-4">
            <thead>
                <tr><th>Vacante</th><th>Fecha</th><th>Estado</th></tr>
            </thead>
            <tbody>
                <tr><td>Dev Web</td><td>01/05/2025</td><td><span class="badge bg-warning">Pendiente</span></td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Mensajería Interna</h2>
        <div class="list-group">
            <a href="#" class="list-group-item list-group-item-action">RH - Empresa XYZ</a>
            <!-- Más conversaciones -->
        </div>
    </div>
</body>
<?php 
include("../../src/views/footer.php");
?>