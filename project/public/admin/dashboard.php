<?php
$panel = "Administrador";
include("../../src/views/header.php");
include("../../config/conexion.php");

//Usuarios
$Usuarios = "SELECT id_usuario,correo,tipo FROM usuarios";
$resUsu = $conn->query($Usuarios);
//Catalogo
$Catalogo = "SELECT nombre_habilidad FROM habilidades";
$resCat = $conn->query($Catalogo);

$Ubicacion = "SELECT * FROM ubicaciones";
$resUbi = $conn->query($Ubicacion);

$Nivel_Aca="SELECT * FROM niveles_academicos";
$resAca=$conn->query($Nivel_Aca);

$Modalidad="SELECT * FROM modalidades";
$resMod=$conn->query($Modalidad);

$Docente_Asi="SELECT * FROM docente";
$resDoc_As=$conn->query($Docente_Asi);
?>

<head>
    <link rel="stylesheet" href="../../assets/css/style.css">
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-danger px-4">
        <a class="navbar-brand" href="#">Administrador</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="#">Usuarios</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Catálogos</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Matching</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Seguridad</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Reportes</a></li>
            </ul>
        </div>
    </nav>
    <div class="container py-4">
        <h2>CRUD Global</h2>

        <button class="btn btn-primary mb-3" id="btn_abrir_nuevo_usuario">Nuevo usuario</button>

        <!-- Agregar Alumno -->
        <div id="nuevo_usuario" class="nuevo_usuario">
            <form action="../../config/agregar/agregar_usuario.php" method="POST" class="nuevo">


                <label for="role" class="form-label">Seleccionar rol</label>
                <select class="form-select" id="role" name="role" required>
                    <option value="estudiante">Estudiante</option>
                    <option value="docente">Docente</option>
                    <option value="encargado_de_vinculacion">Encargado de Vinculación</option>
                    <option value="coordinador">Coordinador</option>
                    <option value="representante_rh">RH</option>
                    <option value="empresa">Empresa</option>
                </select>

                <div id="estudiante" class="seccion">
                    <label>Nombre Completo</label><input type="text" name="nombre" required><br>
                    <label>Edad</label><input type="number" name="edad" required min="1" max="90"><br>
                    <label>Genero</label>
                    <select name="genero">
                        <option value="masculino">Masculino</option>
                        <option value="femenino">femenino</option>
                        <option value="otro">otro</option>
                    </select>
                    <br>
                    <label>Ubicacion</label>
                    <select name="ubicacion" id="ubicacion">

                        <?php
                        if($resUbi->num_rows>0){
                            while($row=$resUbi->fetch_assoc()){
                                ?>
                                <option value="<?php echo $row['id_ubicacion'];?>"><?php echo $row['ciudad'],",",$row['estado'];?></option>
                        <?php
                            }
                        }
                        ?>
                    </select>
                    <br>
                    <label>Carrera</label>
                    <select name="carrera" id="carrera">
                        <option value="Ing.Biologia">Ing.Biologia</option>
                        <option value="Ing.Bioquimica">Ing.Bioquimica</option>
                        <option value="Ing.Electromecanica">Ing.Electromecanica</option>
                        <option value="Ing.Electronica">Ing.Electronica</option>
                        <option value="Ing.Forestal">Ing.Forestal</option>
                        <option value="Ing.Gestion Empresarias">Ing.Empresaria</option>
                        <option value="Ing.Industrial">Ing.Industrial</option>
                        <option value="Ing.Informatica">Ing.Informatica</option>
                        <option value="Ing.Sistemas Computacionales">Ing.Sistemas Computacionales</option>
                    </select>
                    <br>
                    <label>Nivel Academico</label>
                    <select name="nivel" class="nivel">

                        <?php
                        if($resAca->num_rows>0){
                            while($row=$resAca->fetch_assoc()){
                                ?>
                                <option value="<?php echo $row['id_nivel'];?>"><?php echo $row['nombre_nivel'];?></option>
                        <?php
                            }
                        }
                        ?>
                    </select>
                    <br>
                    <label>Modalidad</label>
                    <select name="modalidad" id="modalidad">

                        <?php
                        if($resMod->num_rows>0){
                            while($row=$resMod->fetch_assoc()){
                                ?>
                                <option value="<?php echo $row['id_modalidad'];?>"><?php echo $row['nombre_modalidad'];?></option>
                        <?php
                            }
                        }
                        ?>
                    </select>
                    <br>
                    <label>Disponibilidad</label><input type="text" name="disponibilidad" required><br>
                    <label>Docente asignado</label>
                    <select name="docente_asig" id="docente_asig">

                        <?php
                        if($resDoc_As->num_rows>0){
                            while($row=$resDoc_As->fetch_assoc()){
                                ?>
                                <option value="<?php echo $row['id_docente'];?>"><?php echo $row['nombre']," ",$row['apellido_pat']," ",$row['apellido_mat'];?></option>
                        <?php
                            }
                        }
                        ?>
                    </select>
                    <br>
                </div>

                <div id="docente" class="seccion">
                    <label for="">docente</label>
                </div>

                <div id="vinculacion" class="seccion">
                    <label for="">encargado de vinculacio</label>
                </div>

                <div id="coordinador" class="seccion">
                    <label for="">coordinador</label>
                </div>

                <div id="rh" class="seccion">
                    <label for="">representante de rh</label>
                </div>


                <div id="empresa" class="seccion">
                    <label for="">empresa</label>
                </div>

                <div id="comun" class="seccion">
                    <label>Correo</label>
                    <input type="text" name="email" required><br>

                    <label>Contraseña</label>
                    <input type="password" name="password" required><br>
                </div><br>



                <button type="submit" class="btn btn-primary">Guardar</button>
                <span class="btn btn-primary" id="btn_cerrar_nuevo">Cancelar</span>
            </form>
        </div>

        <table class="table mb-4">
            <thead>
                <tr>
                    <th>Usuario</th>
                    <th>Rol</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <?php
                    if ($resUsu->num_rows > 0) {
                        while ($row = $resUsu->fetch_assoc()) {
                            ?>
                            <td><?php echo $row['correo']; ?></td>
                            <td><?php echo $row['tipo']; ?></td>
                            <td><button class="btn btn-sm btn-info">Editar</button> <button
                                    class="btn btn-sm btn-danger">Eliminar</button></td>
                        </tr>
                        <?php
                        }
                    }
                    ?>
                <!-- Más -->
            </tbody>
        </table>
        <h2>Catálogos</h2>
        <ul class="list-group mb-4">
            <li class="list-group-item">Habilidades</li>
            <?php
            if ($resCat->num_rows > 0) {
                while ($row = $resCat->fetch_assoc()) {
                    ?>
                    <li class="list-group-item">- <?php echo $row['nombre_habilidad'] ?></li>
                    <?php
                }
            }
            ?>
        </ul>
        <h2>Configuración de Matching</h2>
        <div class="card p-3 mb-4">Ajuste de pesos y criterios...</div>
        <h2>Seguridad y Políticas</h2>
        <div class="card p-3 mb-4">ReCAPTCHA y contraseñas...</div>
        <h2>Reportes 360°</h2>
        <button class="btn btn-secondary">Exportar a Excel</button>
    </div>

    <div id="modal_espera" class="modal-espera">
        <div class="modal-contenido">
            <span class="loader"></span>
            <p>Procesando, por favor espere...</p>
        </div>
    </div>
</body>
<script src="../../assets/js/app.js"></script>
<?php
include("../../src/views/footer.php");
?>