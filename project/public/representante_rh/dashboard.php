<?php 
$panel="Recursos Humanos";
include("../../src/views/header.php"); 
include("../../config/conexion.php");
?>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-info px-4">
        <a class="navbar-brand" href="#">Representante RH</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="#">Vacantes</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Candidatos</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Mensajería</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Reportes</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>CRUD de Vacantes</h2>
        <button class="btn btn-primary mb-3">Crear Vacante</button>
        <table class="table mb-4">
            <thead><tr><th>Título</th><th>Modalidad</th><th>Duración</th><th>Cupos</th><th>Acciones</th></tr></thead>
            <tbody>
                <tr><td>Dev PHP</td><td>Presencial</td><td>6 meses</td><td>3</td>
                    <td><button class="btn btn-sm btn-info">Editar</button> <button class="btn btn-sm btn-danger">Eliminar</button></td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Candidatos Sugeridos</h2>
        <ul class="list-group mb-4">
            <li class="list-group-item d-flex justify-content-between align-items-center">
                Juan Pérez - 78%
                <button class="btn btn-sm btn-success">Contactar</button>
            </li>
            <!-- Más -->
        </ul>
        <h2>Checklist de Requisitos</h2>
        <div class="mb-4">
            <div class="form-check"><input class="form-check-input" type="checkbox" checked> Inglés B2</div>
            <!-- Más -->
        </div>
        <h2>Mensajería Interna</h2>
        <div class="list-group mb-4"><a href="#" class="list-group-item">Juan Pérez</a></div>
        <h2>Reportes</h2>
        <ul class="list-group">
            <li class="list-group-item">Postulaciones recibidas: 10</li>
            <li class="list-group-item">Tasa de match: 80%</li>
        </ul>
    </div>
</body>
<?php 
include("../../src/views/footer.php");
?>