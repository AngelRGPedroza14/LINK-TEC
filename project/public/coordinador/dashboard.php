<?php 
$panel="Coordinador";
include("../../src/views/header.php"); 
include("../../config/conexion.php"); 
?>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
        <a class="navbar-brand" href="#">Coordinador</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="#">Roles</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Monitoreo</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Reportes</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>Gestión de Roles</h2>
        <button class="btn btn-primary mb-3">Nuevo Rol</button>
        <table class="table mb-4">
            <thead><tr><th>Usuario</th><th>Rol</th><th>Acciones</th></tr></thead>
            <tbody>
                <tr><td>ana@uni.edu.mx</td><td>Docente</td>
                    <td><button class="btn btn-sm btn-info">Editar</button>
                        <button class="btn btn-sm btn-danger">Eliminar</button></td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Monitoreo General</h2>
        <div class="card mb-4 p-3">Actividad reciente de usuarios...</div>
        <h2>Reportes de Jerarquía</h2>
        <div class="row">
            <div class="col-md-4"><div class="card p-3">Inscripciones: 120</div></div>
            <!-- Más -->
        </div>
    </div>
</body>
<?php 
include("../../src/views/footer.php");
?>