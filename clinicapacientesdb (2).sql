-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 30-10-2025 a las 02:27:42
-- Versión del servidor: 10.6.5-MariaDB
-- Versión de PHP: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `clinicapacientesdb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `atencion`
--

DROP TABLE IF EXISTS `atencion`;
CREATE TABLE IF NOT EXISTS `atencion` (
  `id_atencion` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha_atencion` datetime(6) NOT NULL,
  `grupo_poblacional_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `municipio_residencia_id` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ocupacion_id` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_paciente` bigint(20) NOT NULL,
  PRIMARY KEY (`id_atencion`),
  KEY `FKoc7f2euobm0dsm7nhyr1x3vxv` (`grupo_poblacional_id`),
  KEY `FK4hd4l9pwvq6mhxqpx4a9ds5h7` (`municipio_residencia_id`),
  KEY `FKi3fjfs5c9jk4uxftxumhnh78p` (`ocupacion_id`),
  KEY `FK9715msnjtp44k3qnawnh1x6aj` (`id_paciente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `departamento`
--

DROP TABLE IF EXISTS `departamento`;
CREATE TABLE IF NOT EXISTS `departamento` (
  `codigo_dane_depto` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_departamento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`codigo_dane_depto`),
  UNIQUE KEY `UKoo0048at0g9382sfgurv5p8b9` (`nombre_departamento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `genero`
--

DROP TABLE IF EXISTS `genero`;
CREATE TABLE IF NOT EXISTS `genero` (
  `codigo_genero` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_genero` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`codigo_genero`),
  UNIQUE KEY `UKdqrh2g2sdm6t6h6udim4yitwt` (`nombre_genero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `genero`
--

INSERT INTO `genero` (`codigo_genero`, `nombre_genero`) VALUES
('02', 'Femenino'),
('01', 'Masculino'),
('03', 'No binario');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupo_poblacional`
--

DROP TABLE IF EXISTS `grupo_poblacional`;
CREATE TABLE IF NOT EXISTS `grupo_poblacional` (
  `codigo_interno` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_grupo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `municipio`
--

DROP TABLE IF EXISTS `municipio`;
CREATE TABLE IF NOT EXISTS `municipio` (
  `codigo_dane_muni` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_municipio` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_dane_depto` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`codigo_dane_muni`),
  UNIQUE KEY `UKo751annhhtuna20uh3car4hx0` (`nombre_municipio`,`codigo_dane_depto`),
  KEY `FKbtde1y51hm3fbbprf4qshwe05` (`codigo_dane_depto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `nacionalidad`
--

DROP TABLE IF EXISTS `nacionalidad`;
CREATE TABLE IF NOT EXISTS `nacionalidad` (
  `codigo_iso` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_pais` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`codigo_iso`),
  UNIQUE KEY `UKspeekg2mafstjikw6a4gjpqq0` (`nombre_pais`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `nacionalidad`
--

INSERT INTO `nacionalidad` (`codigo_iso`, `nombre_pais`) VALUES
('AF', 'Afganistán'),
('DE', 'Alemania'),
('AR', 'Argentina'),
('AU', 'Australia'),
('BR', 'Brasil'),
('CA', 'Canadá'),
('CL', 'Chile'),
('CN', 'China'),
('CO', 'Colombia'),
('KR', 'Corea del Sur'),
('EG', 'Egipto'),
('ES', 'España'),
('US', 'Estados Unidos'),
('FR', 'Francia'),
('IN', 'India'),
('IT', 'Italia'),
('JP', 'Japón'),
('MX', 'México'),
('PE', 'Perú'),
('GB', 'Reino Unido'),
('RU', 'Rusia'),
('ZA', 'Sudáfrica');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ocupacion`
--

DROP TABLE IF EXISTS `ocupacion`;
CREATE TABLE IF NOT EXISTS `ocupacion` (
  `codigo_ciuo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_ocupacion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ocupacion`
--

INSERT INTO `ocupacion` (`codigo_ciuo`, `nombre_ocupacion`) VALUES
('OCU001', 'Médico General'),
('OCU002', 'Cirujano General'),
('OCU003', 'Pediatra'),
('OCU004', 'Cardiólogo'),
('OCU005', 'Dermatólogo'),
('OCU006', 'Ginecólogo'),
('OCU007', 'Obstetra'),
('OCU008', 'Oftalmólogo'),
('OCU009', 'Otorrinolaringólogo'),
('OCU010', 'Neurólogo'),
('OCU011', 'Psiquiatra'),
('OCU012', 'Anestesiólogo'),
('OCU013', 'Radiólogo'),
('OCU014', 'Oncólogo'),
('OCU015', 'Traumatólogo'),
('OCU016', 'Urólogo'),
('OCU017', 'Neumólogo'),
('OCU018', 'Enfermero(a) Jefe'),
('OCU019', 'Auxiliar de Enfermería'),
('OCU020', 'Fisioterapeuta'),
('OCU001', 'Médico General'),
('OCU002', 'Cirujano General'),
('OCU003', 'Pediatra'),
('OCU004', 'Cardiólogo'),
('OCU005', 'Dermatólogo'),
('OCU006', 'Ginecólogo'),
('OCU007', 'Obstetra'),
('OCU008', 'Oftalmólogo'),
('OCU009', 'Otorrinolaringólogo'),
('OCU010', 'Neurólogo'),
('OCU011', 'Psiquiatra'),
('OCU012', 'Anestesiólogo'),
('OCU013', 'Radiólogo'),
('OCU014', 'Oncólogo'),
('OCU015', 'Traumatólogo'),
('OCU016', 'Urólogo'),
('OCU017', 'Neumólogo'),
('OCU018', 'Enfermero(a) Jefe'),
('OCU019', 'Auxiliar de Enfermería'),
('OCU020', 'Fisioterapeuta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paciente`
--

DROP TABLE IF EXISTS `paciente`;
CREATE TABLE IF NOT EXISTS `paciente` (
  `id_paciente` bigint(20) NOT NULL AUTO_INCREMENT,
  `fecha_doc_oposicion` date DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `fecha_suscripcion_va` date DEFAULT NULL,
  `numero_documento` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `oposicion_donacion` bit(1) NOT NULL,
  `primer_apellido` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `primer_nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `segundo_apellido` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `segundo_nombre` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tiene_voluntad_anticipada` bit(1) NOT NULL,
  `genero_id` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prestador_va_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sexo_biologico_id` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_documento_id` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_paciente`),
  UNIQUE KEY `UK2xbyqse3m9ukg6wgfpq9qrhgi` (`tipo_documento_id`,`numero_documento`),
  KEY `FKgwidph653np187kmkanswxqnb` (`genero_id`),
  KEY `FKjkxkb2yagqyuw1jjc36dmoepq` (`prestador_va_id`),
  KEY `FKl0s9a355t0aumnlkng3qqvbeg` (`sexo_biologico_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `paciente`
--

INSERT INTO `paciente` (`id_paciente`, `fecha_doc_oposicion`, `fecha_nacimiento`, `fecha_suscripcion_va`, `numero_documento`, `oposicion_donacion`, `primer_apellido`, `primer_nombre`, `segundo_apellido`, `segundo_nombre`, `tiene_voluntad_anticipada`, `genero_id`, `prestador_va_id`, `sexo_biologico_id`, `tipo_documento_id`) VALUES
(1, NULL, '2002-06-26', NULL, '10120381', b'0', 'Tabares', 'Josue', 'Milton', 'Martin', b'0', '01', NULL, '01', 'CC');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paciente_nacionalidad`
--

DROP TABLE IF EXISTS `paciente_nacionalidad`;
CREATE TABLE IF NOT EXISTS `paciente_nacionalidad` (
  `es_nacimiento` bit(1) NOT NULL,
  `codigo_iso` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_paciente` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestador`
--

DROP TABLE IF EXISTS `prestador`;
CREATE TABLE IF NOT EXISTS `prestador` (
  `codigo_prestador` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_prestador` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `prestador`
--

INSERT INTO `prestador` (`codigo_prestador`, `nombre_prestador`) VALUES
('PR002', 'EPS Sanitas'),
('PR001', 'EPS Sura'),
('PR002', 'EPS Sanitas'),
('PR001', 'EPS Sura');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sexo_biologico`
--

DROP TABLE IF EXISTS `sexo_biologico`;
CREATE TABLE IF NOT EXISTS `sexo_biologico` (
  `codigo_sexo` varchar(2) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_sexo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`codigo_sexo`),
  UNIQUE KEY `UKspdasksvcuckeg4secdmfmaft` (`nombre_sexo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sexo_biologico`
--

INSERT INTO `sexo_biologico` (`codigo_sexo`, `nombre_sexo`) VALUES
('02', 'Femenino'),
('01', 'Masculino');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_documento`
--

DROP TABLE IF EXISTS `tipo_documento`;
CREATE TABLE IF NOT EXISTS `tipo_documento` (
  `abreviatura` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_documento` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`abreviatura`),
  UNIQUE KEY `UKhn1qu5bpe6i1d65p4rb7qhijt` (`nombre_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `tipo_documento`
--

INSERT INTO `tipo_documento` (`abreviatura`, `nombre_documento`) VALUES
('CC', 'Cédula de Ciudadanía'),
('CE', 'Cédula de Extranjería'),
('PA', 'Pasaporte'),
('RC', 'Registro Civil'),
('TI', 'Tarjeta de Identidad');

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `municipio`
--
ALTER TABLE `municipio`
  ADD CONSTRAINT `FKbtde1y51hm3fbbprf4qshwe05` FOREIGN KEY (`codigo_dane_depto`) REFERENCES `departamento` (`codigo_dane_depto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
