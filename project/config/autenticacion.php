<?php
session_start();
include("conexion.php");

// Validación básica de sesión
if (!isset($_SESSION['email']) || !isset($_SESSION['rol']) || !isset($_SESSION['usuario_id'])) {
    header("Location: ../public/login.php");
    exit();
}

$correo = $_SESSION['email'];
$rol = $_SESSION['rol'];
$rol_limpio = strtolower(str_replace(' ', '_', $rol));

// 1. Buscar en la tabla general `usuarios`
$stmt = $conn->prepare("SELECT contraseña FROM usuarios WHERE correo = ? AND tipo = ?");
$stmt->bind_param("ss", $correo, $rol);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows !== 1) {
    $_SESSION['error'] = "Credenciales inválidas.";
    header("Location: ../public/login.php");
    exit();
}

$usuario = $result->fetch_assoc();
$hash = $usuario['contraseña'];

// 2. Si es admin, no buscamos en tabla específica
if ($rol_limpio === "admin") {
    // Redirigir directamente
    header("Location: ../public/admin/dashboard.php");
    exit();
}

// 3. Buscar en tabla específica del rol
$stmt2 = $conn->prepare("SELECT * FROM $rol_limpio WHERE correo = ?");
$stmt2->bind_param("s", $correo);
$stmt2->execute();
$result2 = $stmt2->get_result();

if ($result2->num_rows !== 1) {
    $_SESSION['error'] = "No se encontró al usuario en la tabla '$rol_limpio'.";
    header("Location: ../public/index.php");
    exit();
}

$datos_usuario = $result2->fetch_assoc();

// 4. Guardar más datos en sesión si los tienes
$_SESSION['nombre'] = $datos_usuario['nombre'] ?? '';
$_SESSION['id_especifico'] = $datos_usuario['id'] ?? null; // o usa id_docente, id_estudiante, etc.

// 5. Redirigir al dashboard del rol
header("Location: ../public/$rol_limpio/dashboard.php");
exit();