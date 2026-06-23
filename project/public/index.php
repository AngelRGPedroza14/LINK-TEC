<?php
$panel = "Login/Registro";
include("../src/views/header.php"); 
include("../config/conexion.php"); ?>


<body class="bg-light">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4">
                    <h3 class="card-title text-center mb-4">Iniciar Sesión / Registro</h3>
                    <form method="POST" action="../config/login_inicio.php">
                        <!-- Campos email, password, role -->
                        <div class="mb-3">
                            <label for="email" class="form-label">Correo electrónico</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Contraseña</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        <div class="mb-3">
                            <label for="role" class="form-label">Seleccionar rol</label>
                            <select class="form-select" id="role" name="role" required>
                                <option value="estudiante">Estudiante</option>
                                <option value="docente">Docente</option>
                                <option value="encargado_de_vinculacion">Encargado de Vinculación</option>
                                <option value="coordinador">Coordinador</option>
                                <option value="representante_rh">RH</option>
                                <option value="empresa">Empresa</option>
                                <option value="institucion"> Institución</option>
                                <option value="admin">Admin</option>
                            </select>
                        </div>

                        <!-- Botones de acción -->
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <!-- <a href="#">Recuperar contraseña</a> -->
                            <button type="submit" name="login" class="btn btn-primary">Ingresar</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
<?php
include("../src/views/footer.php");
?>