<?php 
$panel="Docente";
include("../../src/views/header.php"); 
include("../../config/conexion.php");
?>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary px-4">
        <a class="navbar-brand" href="#">Docente</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="#">Estudiantes</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Seguimiento</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Reportes</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>Listado de Estudiantes</h2>
        <div class="mb-3">
            <input type="text" class="form-control" placeholder="Buscar...">
        </div>
        <table class="table mb-4">
            <thead>
                <tr><th>Matrícula</th><th>Correo</th><th>Carrera</th><th>Semestre</th><th>Acciones</th></tr>
            </thead>
            <tbody>
                <tr>
                    <td>123456</td><td>juan@uni.edu.mx</td><td>Sistemas</td><td>6°</td>
                    <td>
                        <button class="btn btn-sm btn-info">Editar</button>
                        <button class="btn btn-sm btn-danger">Eliminar</button>
                    </td>
                </tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Seguimiento de Residencias</h2>
        <table class="table mb-4">
            <thead><tr><th>Estudiante</th><th>Vacante</th><th>Estado</th></tr></thead>
            <tbody>
                <tr><td>Juan Pérez</td><td>Dev Java</td><td>En curso</td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Reportes Básicos</h2>
        <div class="row">
            <div class="col-md-4"><div class="card p-3">Total inscritos: 45</div></div>
            <!-- Más -->
        </div>
    </div>
</body>
<?php 
include("../../src/views/footer.php");
?>