<?php
session_start();
include("conexion.php");

if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['login'])) {
    $email = trim($_POST['email']);
    $password = $_POST['password'];
    $role = $_POST['role'];

    // Preparar y ejecutar la consulta
    $stmt = $conn->prepare("SELECT id_usuario, contraseña FROM usuarios WHERE correo = ? AND tipo = ?");
    $stmt->bind_param("ss", $email, $role);
    $stmt->execute();
    $res = $stmt->get_result();

    if ($res->num_rows === 1) {
        $usuario = $res->fetch_assoc();

        // ✅ Verificar con hash
        if (password_verify($password, $usuario['contraseña']) || $password === $usuario['contraseña']) {
            $_SESSION['usuario_id'] = $usuario['id_usuario'];
            $_SESSION['email'] = $email;
            $_SESSION['rol'] = $role;

            // Redirigir al panel correspondiente
            $rol_limpio = strtolower(str_replace(' ', '_', $role));
            header("Location: autenticacion.php");
            exit();
        } else {
            header("Location: ../indexcontr.php"); // contraseña incorrecta
            exit();
        }
    } else {
        header("Location: ../public/login_inicio.php"); // usuario no encontrado
        exit();
    }
}
?>
