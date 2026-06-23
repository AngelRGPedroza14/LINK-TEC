<?php 
$panel="Vinculacion";
include("../../src/views/header.php"); 
include("../../config/conexion.php");
?>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-success px-4">
        <a class="navbar-brand" href="#">Vinculación</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="#">Empresas</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Representantes RH</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Usuarios</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Reportes</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>CRUD de Empresas</h2>
        <button class="btn btn-primary mb-3">Nueva Empresa</button>
        <table class="table mb-4">
            <thead><tr><th>Nombre</th><th>Giro</th><th>Ubicación</th><th>Convenio</th><th>Acciones</th></tr></thead>
            <tbody>
                <tr><td>Empresa A</td><td>Tecnología</td><td>Irapuato</td><td>Activo</td>
                    <td>
                        <button class="btn btn-sm btn-info">Editar</button>
                        <button class="btn btn-sm btn-danger">Eliminar</button>
                    </td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Gestión de RH</h2>
        <button class="btn btn-primary mb-3">Invitar RH</button>
        <table class="table mb-4">
            <thead><tr><th>Nombre</th><th>Empresa</th><th>Email</th><th>Acciones</th></tr></thead>
            <tbody>
                <tr><td>Carlos López</td><td>Empresa A</td><td>carlos@empresa.com</td>
                    <td>
                        <button class="btn btn-sm btn-info">Editar</button>
                        <button class="btn btn-sm btn-danger">Eliminar</button>
                    </td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Control de Usuarios</h2>
        <table class="table mb-4">
            <thead><tr><th>Usuario</th><th>Rol</th><th>Estado</th><th>Acciones</th></tr></thead>
            <tbody>
                <tr><td>Marta@uni.edu.mx</td><td>Docente</td><td>Activo</td>
                    <td><button class="btn btn-sm btn-warning">Suspender</button></td></tr>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Reportes</h2>
        <ul class="list-group">
            <li class="list-group-item">Empresas registradas: 15</li>
            <li class="list-group-item">Convenios activos: 10</li>
            <li class="list-group-item">Vacantes totales: 25</li>
        </ul>
    </div>
</body>
<?php 
include("../../src/views/footer.php");
?>