<?php 
$panel="Empresa";
include("../../src/views/header.php"); 
include("../../config/conexion.php");
?>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-secondary px-4">
        <a class="navbar-brand text-white" href="#">Empresa</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link text-white" href="#">Vacantes</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="#">Candidatos</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="#">Reportes</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>Vacantes Publicadas</h2>
        <ul class="list-group mb-4">
            <li class="list-group-item">Dev Java - Activa</li>
            <!-- Más -->
        </ul>
        <h2>Candidatos Sugeridos</h2>
        <ul class="list-group mb-4">
            <li class="list-group-item">María López - 90%</li>
            <!-- Más -->
        </ul>
        <h2>Reportes de Postulaciones</h2>
        <div class="row">
            <div class="col-md-6"><div class="card p-3 mb-3">Número de aplicaciones: 20</div></div>
            <!-- Más -->
        </div>
    </div>
</body>
<?php 
include("../../src/views/footer.php");
?>