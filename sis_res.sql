-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-05-2025 a las 07:48:48
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.1.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistema_residencias`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `convenios`
--

CREATE TABLE `convenios` (
  `id_convenio` int(11) NOT NULL,
  `id_institucion` int(11) DEFAULT NULL,
  `id_empresa` int(11) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `coordinador`
--

CREATE TABLE `coordinador` (
  `id_coordinador` int(11) NOT NULL,
  `clave_coordinador` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido_pat` varchar(100) DEFAULT NULL,
  `apellido_mat` varchar(100) DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `carrera` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `docente`
--

CREATE TABLE `docente` (
  `id_docente` int(11) NOT NULL,
  `clave_docente` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido_pat` varchar(100) DEFAULT NULL,
  `apellido_mat` varchar(100) DEFAULT NULL,
  `carrera` varchar(100) DEFAULT NULL,
  `nivel_academico_id` int(11) DEFAULT NULL,
  `id_coordinador` int(11) DEFAULT NULL,
  `id_encargado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id_empresa` int(11) NOT NULL,
  `nombre_empresa` varchar(150) NOT NULL,
  `sector_id` int(11) DEFAULT NULL,
  `ubicacion_id` int(11) DEFAULT NULL,
  `contacto_nombre` varchar(100) DEFAULT NULL,
  `contacto_correo` varchar(100) DEFAULT NULL,
  `contacto_telefono` varchar(20) DEFAULT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `encargado_de_vinculacion`
--

CREATE TABLE `encargado_de_vinculacion` (
  `id_encargado` int(11) NOT NULL,
  `clave_encargado` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido_pat` varchar(100) DEFAULT NULL,
  `apellido_mat` varchar(100) DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `id_coordinador` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante`
--

CREATE TABLE `estudiante` (
  `id_estudiante` int(11) NOT NULL,
  `nombre_completo` varchar(150) NOT NULL,
  `edad` int(11) DEFAULT NULL,
  `genero` enum('masculino','femenino','otro') DEFAULT NULL,
  `ubicacion_id` int(11) DEFAULT NULL,
  `carrera` varchar(100) DEFAULT NULL,
  `nivel_academico_id` int(11) DEFAULT NULL,
  `modalidad_preferencia_id` int(11) DEFAULT NULL,
  `disponibilidad` enum('residencia') DEFAULT 'residencia',
  `id_docente` int(11) DEFAULT NULL,
  `correo` varchar(150) NOT NULL,
  `contraseña` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante_habilidad`
--

CREATE TABLE `estudiante_habilidad` (
  `id_estudiante` int(11) NOT NULL,
  `id_habilidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante_idioma`
--

CREATE TABLE `estudiante_idioma` (
  `id_estudiante` int(11) NOT NULL,
  `id_idioma` int(11) NOT NULL,
  `id_nivel` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `experiencia`
--

CREATE TABLE `experiencia` (
  `id_experiencia` int(11) NOT NULL,
  `id_estudiante` int(11) DEFAULT NULL,
  `empresa` varchar(150) DEFAULT NULL,
  `puesto` varchar(100) DEFAULT NULL,
  `años_experiencia` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `habilidades`
--

CREATE TABLE `habilidades` (
  `id_habilidad` int(11) NOT NULL,
  `nombre_habilidad` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `habilidades`
--

INSERT INTO `habilidades` (`id_habilidad`, `nombre_habilidad`) VALUES
(1, 'Trabajo en equipo'),
(2, 'Resolución de problemas'),
(3, 'Comunicacion efectiva'),
(4, 'Liderazgo'),
(5, 'Pensamiento critico');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `idiomas`
--

CREATE TABLE `idiomas` (
  `id_idioma` int(11) NOT NULL,
  `nombre_idioma` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `idiomas`
--

INSERT INTO `idiomas` (`id_idioma`, `nombre_idioma`) VALUES
(1, 'Ingles'),
(2, 'Frances'),
(3, 'Aleman'),
(4, 'Japones'),
(5, 'Portugues');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `institucion`
--

CREATE TABLE `institucion` (
  `id_institucion` int(11) NOT NULL,
  `nombre_institucion` varchar(150) NOT NULL,
  `ubicacion_id` int(11) DEFAULT NULL,
  `contacto_correo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajes`
--

CREATE TABLE `mensajes` (
  `id_mensaje` int(11) NOT NULL,
  `remitente_id` int(11) DEFAULT NULL,
  `destinatario_id` int(11) DEFAULT NULL,
  `mensaje` text DEFAULT NULL,
  `fecha_envio` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modalidades`
--

CREATE TABLE `modalidades` (
  `id_modalidad` int(11) NOT NULL,
  `nombre_modalidad` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `modalidades`
--

INSERT INTO `modalidades` (`id_modalidad`, `nombre_modalidad`) VALUES
(1, 'Presencial'),
(2, 'Virtual'),
(3, 'Mixta'),
(4, 'Dual'),
(5, 'Semipresencial');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `niveles_academicos`
--

CREATE TABLE `niveles_academicos` (
  `id_nivel` int(11) NOT NULL,
  `nombre_nivel` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `niveles_academicos`
--

INSERT INTO `niveles_academicos` (`id_nivel`, `nombre_nivel`) VALUES
(1, 'Licenciatura'),
(2, 'Maestría'),
(3, 'Doctorado'),
(4, 'Técnico Superior'),
(5, 'Bachillerato');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `niveles_idioma`
--

CREATE TABLE `niveles_idioma` (
  `id_nivel` int(11) NOT NULL,
  `nombre_nivel` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `postulaciones`
--

CREATE TABLE `postulaciones` (
  `id_postulacion` int(11) NOT NULL,
  `estudiante_id` int(11) DEFAULT NULL,
  `residencia_id` int(11) DEFAULT NULL,
  `fecha_postulacion` date DEFAULT NULL,
  `estatus` enum('pendiente','aceptado','rechazado') DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `representante_rh`
--

CREATE TABLE `representante_rh` (
  `id_empresa` int(11) NOT NULL,
  `id_rh` int(11) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellido_pat` varchar(50) DEFAULT NULL,
  `apellido_mat` varchar(50) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `celular` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `residencias_profesionales`
--

CREATE TABLE `residencias_profesionales` (
  `id_residencia` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `sector_id` int(11) DEFAULT NULL,
  `modalidad_id` int(11) DEFAULT NULL,
  `nivel_academico_id` int(11) DEFAULT NULL,
  `fecha_publicacion` date DEFAULT NULL,
  `cupo_total` int(11) NOT NULL DEFAULT 1,
  `cupo_ocupado` int(11) NOT NULL DEFAULT 0,
  `estatus` enum('activa','cerrada') DEFAULT 'activa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `residencia_habilidad`
--

CREATE TABLE `residencia_habilidad` (
  `id_residencia` int(11) NOT NULL,
  `id_habilidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `residencia_idioma`
--

CREATE TABLE `residencia_idioma` (
  `id_residencia` int(11) NOT NULL,
  `id_idioma` int(11) NOT NULL,
  `id_nivel` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sectores`
--

CREATE TABLE `sectores` (
  `id_sector` int(11) NOT NULL,
  `nombre_sector` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sectores`
--

INSERT INTO `sectores` (`id_sector`, `nombre_sector`) VALUES
(1, 'Tecnología'),
(2, 'Agroindustria'),
(3, 'Salud'),
(4, 'Educación'),
(5, 'Finanzas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ubicaciones`
--

CREATE TABLE `ubicaciones` (
  `id_ubicacion` int(11) NOT NULL,
  `estado` varchar(100) DEFAULT NULL,
  `ciudad` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ubicaciones`
--

INSERT INTO `ubicaciones` (`id_ubicacion`, `estado`, `ciudad`) VALUES
(1, 'León', 'Guanajuato'),
(2, 'Celaya', 'Guanajuato'),
(3, 'Irapuato', 'Guanajuato'),
(4, 'Salamanca', 'Guanajuato'),
(5, 'Silao', 'Guanajuato');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `contraseña` varchar(255) NOT NULL,
  `tipo` enum('estudiante','docente','encargado','rh_representante','empresa','institucion','admin','coordinador') NOT NULL,
  `estatus` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `correo`, `contraseña`, `tipo`, `estatus`) VALUES
(1, 'user1@correo.com', '$2y$10$wHPZFVFZZNlMtaHqDMRY7OvMKJ8TQdpbbBC3gDiA1F5k5NvZKm1Zm', 'estudiante', 'activo'),
(2, 'user2@correo.com', '$2y$10$wHPZFVFZZNlMtaHqDMRY7OvMKJ8TQdpbbBC3gDiA1F5k5NvZKm1Zm', 'docente', 'activo'),
(3, 'user3@correo.com', '$2y$10$wHPZFVFZZNlMtaHqDMRY7OvMKJ8TQdpbbBC3gDiA1F5k5NvZKm1Zm', 'coordinador', 'activo'),
(4, 'user4@correo.com', '$2y$10$wHPZFVFZZNlMtaHqDMRY7OvMKJ8TQdpbbBC3gDiA1F5k5NvZKm1Zm', 'empresa', 'activo'),
(5, 'user5@correo.com', '$2y$10$wHPZFVFZZNlMtaHqDMRY7OvMKJ8TQdpbbBC3gDiA1F5k5NvZKm1Zm', 'encargado', 'activo');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `convenios`
--
ALTER TABLE `convenios`
  ADD PRIMARY KEY (`id_convenio`),
  ADD KEY `id_institucion` (`id_institucion`),
  ADD KEY `id_empresa` (`id_empresa`);

--
-- Indices de la tabla `coordinador`
--
ALTER TABLE `coordinador`
  ADD PRIMARY KEY (`id_coordinador`),
  ADD UNIQUE KEY `clave_coordinador` (`clave_coordinador`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `docente`
--
ALTER TABLE `docente`
  ADD PRIMARY KEY (`id_docente`),
  ADD UNIQUE KEY `clave_docente` (`clave_docente`),
  ADD KEY `nivel_academico_id` (`nivel_academico_id`),
  ADD KEY `id_coordinador` (`id_coordinador`),
  ADD KEY `id_encargado` (`id_encargado`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id_empresa`),
  ADD KEY `sector_id` (`sector_id`),
  ADD KEY `ubicacion_id` (`ubicacion_id`);

--
-- Indices de la tabla `encargado_de_vinculacion`
--
ALTER TABLE `encargado_de_vinculacion`
  ADD PRIMARY KEY (`id_encargado`),
  ADD UNIQUE KEY `clave_encargado` (`clave_encargado`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `id_coordinador` (`id_coordinador`);

--
-- Indices de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD PRIMARY KEY (`id_estudiante`),
  ADD KEY `ubicacion_id` (`ubicacion_id`),
  ADD KEY `nivel_academico_id` (`nivel_academico_id`),
  ADD KEY `modalidad_preferencia_id` (`modalidad_preferencia_id`),
  ADD KEY `id_docente` (`id_docente`);

--
-- Indices de la tabla `estudiante_habilidad`
--
ALTER TABLE `estudiante_habilidad`
  ADD PRIMARY KEY (`id_estudiante`,`id_habilidad`),
  ADD KEY `id_habilidad` (`id_habilidad`);

--
-- Indices de la tabla `estudiante_idioma`
--
ALTER TABLE `estudiante_idioma`
  ADD PRIMARY KEY (`id_estudiante`,`id_idioma`),
  ADD KEY `id_idioma` (`id_idioma`),
  ADD KEY `id_nivel` (`id_nivel`);

--
-- Indices de la tabla `experiencia`
--
ALTER TABLE `experiencia`
  ADD PRIMARY KEY (`id_experiencia`),
  ADD KEY `id_estudiante` (`id_estudiante`);

--
-- Indices de la tabla `habilidades`
--
ALTER TABLE `habilidades`
  ADD PRIMARY KEY (`id_habilidad`);

--
-- Indices de la tabla `idiomas`
--
ALTER TABLE `idiomas`
  ADD PRIMARY KEY (`id_idioma`);

--
-- Indices de la tabla `institucion`
--
ALTER TABLE `institucion`
  ADD PRIMARY KEY (`id_institucion`),
  ADD KEY `ubicacion_id` (`ubicacion_id`);

--
-- Indices de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD PRIMARY KEY (`id_mensaje`),
  ADD KEY `remitente_id` (`remitente_id`),
  ADD KEY `destinatario_id` (`destinatario_id`);

--
-- Indices de la tabla `modalidades`
--
ALTER TABLE `modalidades`
  ADD PRIMARY KEY (`id_modalidad`);

--
-- Indices de la tabla `niveles_academicos`
--
ALTER TABLE `niveles_academicos`
  ADD PRIMARY KEY (`id_nivel`);

--
-- Indices de la tabla `niveles_idioma`
--
ALTER TABLE `niveles_idioma`
  ADD PRIMARY KEY (`id_nivel`);

--
-- Indices de la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  ADD PRIMARY KEY (`id_postulacion`),
  ADD KEY `estudiante_id` (`estudiante_id`),
  ADD KEY `residencia_id` (`residencia_id`);

--
-- Indices de la tabla `representante_rh`
--
ALTER TABLE `representante_rh`
  ADD PRIMARY KEY (`id_empresa`,`id_rh`),
  ADD KEY `id_rh` (`id_rh`);

--
-- Indices de la tabla `residencias_profesionales`
--
ALTER TABLE `residencias_profesionales`
  ADD PRIMARY KEY (`id_residencia`),
  ADD KEY `empresa_id` (`empresa_id`),
  ADD KEY `sector_id` (`sector_id`),
  ADD KEY `modalidad_id` (`modalidad_id`),
  ADD KEY `nivel_academico_id` (`nivel_academico_id`);

--
-- Indices de la tabla `residencia_habilidad`
--
ALTER TABLE `residencia_habilidad`
  ADD PRIMARY KEY (`id_residencia`,`id_habilidad`),
  ADD KEY `id_habilidad` (`id_habilidad`);

--
-- Indices de la tabla `residencia_idioma`
--
ALTER TABLE `residencia_idioma`
  ADD PRIMARY KEY (`id_residencia`,`id_idioma`),
  ADD KEY `id_idioma` (`id_idioma`),
  ADD KEY `id_nivel` (`id_nivel`);

--
-- Indices de la tabla `sectores`
--
ALTER TABLE `sectores`
  ADD PRIMARY KEY (`id_sector`);

--
-- Indices de la tabla `ubicaciones`
--
ALTER TABLE `ubicaciones`
  ADD PRIMARY KEY (`id_ubicacion`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `convenios`
--
ALTER TABLE `convenios`
  MODIFY `id_convenio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `experiencia`
--
ALTER TABLE `experiencia`
  MODIFY `id_experiencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `habilidades`
--
ALTER TABLE `habilidades`
  MODIFY `id_habilidad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `idiomas`
--
ALTER TABLE `idiomas`
  MODIFY `id_idioma` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `mensajes`
--
ALTER TABLE `mensajes`
  MODIFY `id_mensaje` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `modalidades`
--
ALTER TABLE `modalidades`
  MODIFY `id_modalidad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `niveles_academicos`
--
ALTER TABLE `niveles_academicos`
  MODIFY `id_nivel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `niveles_idioma`
--
ALTER TABLE `niveles_idioma`
  MODIFY `id_nivel` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  MODIFY `id_postulacion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `residencias_profesionales`
--
ALTER TABLE `residencias_profesionales`
  MODIFY `id_residencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sectores`
--
ALTER TABLE `sectores`
  MODIFY `id_sector` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `ubicaciones`
--
ALTER TABLE `ubicaciones`
  MODIFY `id_ubicacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `convenios`
--
ALTER TABLE `convenios`
  ADD CONSTRAINT `convenios_ibfk_1` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`),
  ADD CONSTRAINT `convenios_ibfk_2` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`);

--
-- Filtros para la tabla `coordinador`
--
ALTER TABLE `coordinador`
  ADD CONSTRAINT `coordinador_ibfk_1` FOREIGN KEY (`id_coordinador`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `docente`
--
ALTER TABLE `docente`
  ADD CONSTRAINT `docente_ibfk_1` FOREIGN KEY (`id_docente`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `docente_ibfk_2` FOREIGN KEY (`nivel_academico_id`) REFERENCES `niveles_academicos` (`id_nivel`),
  ADD CONSTRAINT `docente_ibfk_3` FOREIGN KEY (`id_coordinador`) REFERENCES `coordinador` (`id_coordinador`),
  ADD CONSTRAINT `docente_ibfk_4` FOREIGN KEY (`id_encargado`) REFERENCES `encargado_de_vinculacion` (`id_encargado`);

--
-- Filtros para la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD CONSTRAINT `empresa_ibfk_1` FOREIGN KEY (`id_empresa`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `empresa_ibfk_2` FOREIGN KEY (`sector_id`) REFERENCES `sectores` (`id_sector`),
  ADD CONSTRAINT `empresa_ibfk_3` FOREIGN KEY (`ubicacion_id`) REFERENCES `ubicaciones` (`id_ubicacion`);

--
-- Filtros para la tabla `encargado_de_vinculacion`
--
ALTER TABLE `encargado_de_vinculacion`
  ADD CONSTRAINT `encargado_de_vinculacion_ibfk_1` FOREIGN KEY (`id_encargado`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `encargado_de_vinculacion_ibfk_2` FOREIGN KEY (`id_coordinador`) REFERENCES `coordinador` (`id_coordinador`);

--
-- Filtros para la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD CONSTRAINT `estudiante_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `estudiante_ibfk_2` FOREIGN KEY (`ubicacion_id`) REFERENCES `ubicaciones` (`id_ubicacion`),
  ADD CONSTRAINT `estudiante_ibfk_3` FOREIGN KEY (`nivel_academico_id`) REFERENCES `niveles_academicos` (`id_nivel`),
  ADD CONSTRAINT `estudiante_ibfk_4` FOREIGN KEY (`modalidad_preferencia_id`) REFERENCES `modalidades` (`id_modalidad`),
  ADD CONSTRAINT `estudiante_ibfk_5` FOREIGN KEY (`id_docente`) REFERENCES `docente` (`id_docente`);

--
-- Filtros para la tabla `estudiante_habilidad`
--
ALTER TABLE `estudiante_habilidad`
  ADD CONSTRAINT `estudiante_habilidad_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`),
  ADD CONSTRAINT `estudiante_habilidad_ibfk_2` FOREIGN KEY (`id_habilidad`) REFERENCES `habilidades` (`id_habilidad`);

--
-- Filtros para la tabla `estudiante_idioma`
--
ALTER TABLE `estudiante_idioma`
  ADD CONSTRAINT `estudiante_idioma_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`),
  ADD CONSTRAINT `estudiante_idioma_ibfk_2` FOREIGN KEY (`id_idioma`) REFERENCES `idiomas` (`id_idioma`),
  ADD CONSTRAINT `estudiante_idioma_ibfk_3` FOREIGN KEY (`id_nivel`) REFERENCES `niveles_idioma` (`id_nivel`);

--
-- Filtros para la tabla `experiencia`
--
ALTER TABLE `experiencia`
  ADD CONSTRAINT `experiencia_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`);

--
-- Filtros para la tabla `institucion`
--
ALTER TABLE `institucion`
  ADD CONSTRAINT `institucion_ibfk_1` FOREIGN KEY (`id_institucion`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `institucion_ibfk_2` FOREIGN KEY (`ubicacion_id`) REFERENCES `ubicaciones` (`id_ubicacion`);

--
-- Filtros para la tabla `mensajes`
--
ALTER TABLE `mensajes`
  ADD CONSTRAINT `mensajes_ibfk_1` FOREIGN KEY (`remitente_id`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `mensajes_ibfk_2` FOREIGN KEY (`destinatario_id`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  ADD CONSTRAINT `postulaciones_ibfk_1` FOREIGN KEY (`estudiante_id`) REFERENCES `estudiante` (`id_estudiante`),
  ADD CONSTRAINT `postulaciones_ibfk_2` FOREIGN KEY (`residencia_id`) REFERENCES `residencias_profesionales` (`id_residencia`);

--
-- Filtros para la tabla `representante_rh`
--
ALTER TABLE `representante_rh`
  ADD CONSTRAINT `representante_rh_ibfk_1` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  ADD CONSTRAINT `representante_rh_ibfk_2` FOREIGN KEY (`id_rh`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `residencias_profesionales`
--
ALTER TABLE `residencias_profesionales`
  ADD CONSTRAINT `residencias_profesionales_ibfk_1` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id_empresa`),
  ADD CONSTRAINT `residencias_profesionales_ibfk_2` FOREIGN KEY (`sector_id`) REFERENCES `sectores` (`id_sector`),
  ADD CONSTRAINT `residencias_profesionales_ibfk_3` FOREIGN KEY (`modalidad_id`) REFERENCES `modalidades` (`id_modalidad`),
  ADD CONSTRAINT `residencias_profesionales_ibfk_4` FOREIGN KEY (`nivel_academico_id`) REFERENCES `niveles_academicos` (`id_nivel`);

--
-- Filtros para la tabla `residencia_habilidad`
--
ALTER TABLE `residencia_habilidad`
  ADD CONSTRAINT `residencia_habilidad_ibfk_1` FOREIGN KEY (`id_residencia`) REFERENCES `residencias_profesionales` (`id_residencia`),
  ADD CONSTRAINT `residencia_habilidad_ibfk_2` FOREIGN KEY (`id_habilidad`) REFERENCES `habilidades` (`id_habilidad`);

--
-- Filtros para la tabla `residencia_idioma`
--
ALTER TABLE `residencia_idioma`
  ADD CONSTRAINT `residencia_idioma_ibfk_1` FOREIGN KEY (`id_residencia`) REFERENCES `residencias_profesionales` (`id_residencia`),
  ADD CONSTRAINT `residencia_idioma_ibfk_2` FOREIGN KEY (`id_idioma`) REFERENCES `idiomas` (`id_idioma`),
  ADD CONSTRAINT `residencia_idioma_ibfk_3` FOREIGN KEY (`id_nivel`) REFERENCES `niveles_idioma` (`id_nivel`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
