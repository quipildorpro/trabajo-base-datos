-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-09-2025 a las 20:47:59
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `toy story jugueteria`
--
CREATE DATABASE IF NOT EXISTS `toy story jugueteria` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `toy story jugueteria`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id` varchar(50) NOT NULL,
  `nombre` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id`, `nombre`) VALUES
('1', 'didactico'),
('2', 'niños'),
('3', 'niñas'),
('4', 'bebés'),
('5', 'mentales');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `edades`
--

CREATE TABLE `edades` (
  `id` varchar(50) NOT NULL,
  `nombre` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `edades`
--

INSERT INTO `edades` (`id`, `nombre`) VALUES
('1', 'de 0 a 3 meses'),
('2', '4 a 6 meses'),
('3', 'de 6 a 12 meses'),
('4', 'de 1 a 2 años'),
('5', 'De 3 a 5 años');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id` varchar(50) NOT NULL,
  `nombre` text NOT NULL,
  `rol` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id`, `nombre`, `rol`) VALUES
('1', 'Mujer Maravilla', 'Repositora'),
('2', 'Goku', 'Repositor'),
('3', 'Alma Mora', 'atención al cliente'),
('4', 'Messi', 'atención al cliente'),
('5', 'Tony Stark', 'caja');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcas`
--

CREATE TABLE `marcas` (
  `id` varchar(50) NOT NULL,
  `nombre` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marcas`
--

INSERT INTO `marcas` (`id`, `nombre`) VALUES
('1', 'El patrón del plástico'),
('2', 'mattelin'),
('3', 'barbara'),
('4', 'peluchin'),
('5', 'papasin');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` varchar(50) NOT NULL,
  `nombre` text NOT NULL,
  `descripcion` text NOT NULL,
  `precio` varchar(50) NOT NULL,
  `destacado` text NOT NULL,
  `stock` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `destacado`, `stock`) VALUES
('1', 'autos plásticos', 'autos plásticos básicos y común', '5.000', 'si', '2.000'),
('2', 'camión arena plástico', 'camión para colocar arena plástico', '20.000', 'no', '2.0000'),
('3', 'camión bombero', 'camión bombero plástico', '20.000', 'si', '2.000'),
('4', 'muñecas barbies', 'muñecas cualquier tipo barbie', '8.000', 'si', '50.000'),
('5', 'labubu', 'cualquier labubu', '30.000', 'si', '50.000'),
('6', 'peluches chicos', 'peluches cualquier tipo chico', '15.000', 'no', '20.000'),
('7', 'peluche mediano', 'peluche cualquier tipo mediano', '25.000', 'no', '20.000'),
('8', 'peluche grande', 'peluche cualquier tipo grande', '45.000', 'no', '30.000'),
('9', 'rompecabezas', 'rompecabezas cualquiera', '13.000', 'no', '20.000'),
('10', 'maquillaje', 'maquillaje hipoalergénico', '10.000', 'si', ''),
('12', 'dog patrol', 'dog patrol todos marca papasin', '5.000', 'si', '50.000'),
('13', 'muñecos héroes marca matellin', 'cualquier super héroe marca matellin', '5.000', 'si', '50.000'),
('14', 'disfraces item 1', 'disfraces de 1 a 5 años varón o nena', '45.000', 'si', '50.000'),
('15', 'disfraces de 5 a 10 años', 'disfraces varón o nena', '55.000', 'no', '30.000'),
('16', 'auto motor', 'auto motor nene o nena', '300.000', 'si', '20.000'),
('17', 'bicicletas ruedas plásticos', 'bicicletas con ruedas plásticas', '50.000', 'si', '10.000'),
('18', 'bicicleta ', 'bicicletas ruedas no plásticas', '50.000', 'si', '20.000'),
('19', 'pelotas plásticas', 'pelotas simples plásticas sin marca', '10.000', 'si', '20.000'),
('20', 'pelotas reforzadas', 'pelotas reforzadas marca papisin', '25.000', 'si', '15.000'),
('11', 'cartas pokemon', 'cartas pokemon marca matellini', '5.000', 'si', '20.000');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` varchar(60) NOT NULL,
  `nombre` tinytext NOT NULL,
  `nickname` tinytext NOT NULL,
  `password` tinytext NOT NULL,
  `correo` tinytext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `nickname`, `password`, `correo`) VALUES
('1', 'Riquelme', 'riqui', 'elriqui', 'riquelme@hotmail.com'),
('2', 'Tormenta', 'tormentosa', 'tormentosita', 'tormenta@hotmail.com'),
('3', 'Bart Simpson', 'elbarto', 'elbartsimpson', 'elbarto@hotmail.com'),
('4', 'mojojojo', 'mojojojo', 'jojojo', 'elmojojojo@hotmail.com'),
('5', 'karina', 'milei', '3%', '3%@hotmail.com');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
