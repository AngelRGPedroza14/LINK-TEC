<?php 
$panel="Institucion";
include("../../src/views/header.php"); 
include("../../config/conexion.php");
?>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-info px-4">
        <a class="navbar-brand" href="#">Institución Académica</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="#">Validar Empresas</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Residencias</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Reportes</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>Validación de Empresas/RH</h2>
        <table class="table mb-4">
            <thead><tr><th>Nombre</th><th>Tipo</th><th>Acción</th></tr></thead>
            <tbody>
                <tr><td>Empresa A</td><td>RH</td><td><button class="btn btn-sm btn-success">Aprobar</button> <button class="btn btn-sm btn-danger">Rechazar</button></td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Monitoreo de Residencias</h2>
        <ul class="list-group mb-4">
            <li class="list-group-item">Residencia A - Activa</li>
            <!-- Más -->
        </ul>
        <h2>Reportes Académicos</h2>
        <ul class="list-group">
            <li class="list-group-item">Egresados en residencias: 30%</li>
            <li class="list-group-item">Tiempo promedio de aceptación: 5 días</li>
        </ul>
    </div>
</body>
<?php 
include("../../src/views/footer.php");
?>