<?php
include("../conexion.php"); // Ajusta si estás en otra ruta

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $rol = $_POST['role'];
    $email = trim($_POST['email']);
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT);

    // 1. Verificar si el correo ya existe
    $verificar = $conn->prepare("SELECT id_usuario FROM usuarios WHERE correo = ?");
    $verificar->bind_param("s", $email);
    $verificar->execute();
    $res = $verificar->get_result();

    if ($res->num_rows > 0) {
        // El correo ya existe, redirige o muestra error
        echo "El correo ya está registrado. Intenta con otro.";
        exit;
    }

    // 2. Insertar en tabla usuarios
    $stmt = $conn->prepare("INSERT INTO usuarios (correo, contraseña, tipo) VALUES (?, ?, ?)");
    $stmt->bind_param("sss", $email, $password, $rol);
    $stmt->execute();

    if ($stmt->affected_rows !== 1) {
        echo "Error al insertar en tabla usuarios.";
        exit;
    }
    //Checar llaves foraneas jaja
     $usuario = $conn->prepare("SELECT id_usuario FROM usuarios WHERE correo = ?");
    $verificar->bind_param("s", $email);
    $verificar->execute();
    $res = $verificar->get_result();

    // 3. Insertar en la tabla específica según el rol
    if ($rol === 'estudiante') {
        $id_estudiante=$usuario;
        $nombre = $_POST['nombre'];
        $edad = $_POST['edad'];
        $genero = $_POST['genero'];
        $ubicacion = $_POST['ubicacion'];
        $carrera = $_POST['carrera'];
        $nivel = $_POST['nivel'];
        $modalidad = $_POST['modalidad'];
        $disponibilidad = $_POST['disponibilidad'];
        $docente_asig = $_POST['docente_asig'];

        $stmt2 = $conn->prepare("INSERT INTO estudiante (id_estudiante,nombre_completo, edad, genero, correo, ubicacion_id, carrera, nivel_academico_id, modalidad_preferencia_id, disponibilidad, id_docente) VALUES (?,?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt2->bind_param("sisssssisi", $nombre, $edad, $genero, $email, $ubicacion, $carrera, $nivel, $modalidad, $disponibilidad, $docente_asig);
        $stmt2->execute();

        if ($stmt2->affected_rows !== 1) {
            echo "Error al insertar en tabla estudiantes.";
            exit;
        }
    }

    // ✅ Redirigir si todo sale bien
    header("Location: ../../public/admin/dashboard.php");
    exit;
}
?>