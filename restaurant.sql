-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-09-2025 a las 19:45:45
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
-- Base de datos: `restaurant`
--
CREATE DATABASE IF NOT EXISTS `restaurant` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `restaurant`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `producto` varchar(50) NOT NULL,
  `precio` tinyint(4) NOT NULL,
  `stock` int(11) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `foto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `menu`
--

INSERT INTO `menu` (`id`, `producto`, `precio`, `stock`, `tipo`, `foto`) VALUES
(1, 'MILANESA', 10, 100, 'POLLO', 1),
(2, 'MILANESA', 15, 50, 'BONDIOLA', 3),
(3, 'MILANESA', 14, 100, 'CARNE', 2),
(4, 'MILANESA', 10, 100, 'VEGETARIANA', 3),
(5, 'PIZZA', 10, 100, 'MUZZARRELLA', 6),
(6, 'PIZZA', 12, 50, 'VERDURA', 5),
(7, 'PIZZA', 14, 100, 'NAPOLITANA', 5),
(8, 'PIZZA', 14, 100, 'ESPECIAL', 1),
(9, 'PIZZA', 15, 100, 'ANCHOAS', 1),
(10, 'PIZZA', 16, 100, 'CEBOLLA', 1),
(11, 'GUISO', 20, 50, 'CARNE', 1),
(12, 'ÑOQUI', 10, 50, 'CARNE', 1),
(13, 'FIDEO CON TUCO', 10, 67, 'CARNE', 1),
(14, 'PESCADO', 20, 23, 'PESCADO', 1),
(15, 'BUEY', 20, 23, 'CARNE', 1),
(16, 'SALMON', 50, 21, 'PESCADO', 1),
(17, 'CERDO', 15, 15, 'CARNE', 1),
(18, 'HAMBURGUESA', 10, 100, 'CARNE', 1),
(19, 'HAMBURGUESA', 10, 100, 'POLLO', 1),
(20, 'HAMBURGUESA', 13, 48, 'VERDURA', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mesas`
--

CREATE TABLE `mesas` (
  `ID` int(11) NOT NULL,
  `NUMERO` decimal(10,0) NOT NULL,
  `RESERVADO` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mesas`
--

INSERT INTO `mesas` (`ID`, `NUMERO`, `RESERVADO`) VALUES
(1, 10, '2025-09-09 17:27:36'),
(2, 11, '2025-09-09 17:27:36'),
(3, 12, '2025-09-09 17:27:36'),
(4, 13, '2025-09-09 17:27:36'),
(5, 14, '2025-09-09 17:27:36');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promociones`
--

CREATE TABLE `promociones` (
  `ID` int(11) NOT NULL,
  `DESCUENTO` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `promociones`
--

INSERT INTO `promociones` (`ID`, `DESCUENTO`) VALUES
(1, '15%'),
(2, '35%'),
(3, '3x2'),
(4, 'bebida gratis'),
(5, '20%');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `ID` int(11) NOT NULL,
  `NOMBRE` varchar(50) NOT NULL,
  `NICKNAME` varchar(50) NOT NULL,
  `PASSWORD` varchar(50) NOT NULL,
  `CORREO` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`ID`, `NOMBRE`, `NICKNAME`, `PASSWORD`, `CORREO`) VALUES
(1, 'Pablo', 'Pablo', 'elpela', 'pelado@hotmail.com'),
(2, 'Pamela', 'Pame', 'piola', 'pamelapiola@hotmail.com'),
(3, 'Geremias', 'Mago', 'mago', 'geremiasmago@hotmail.com'),
(4, 'Richard', 'Laroca', 'roca', 'laroca@hotmail.com'),
(5, 'Damian', 'Dami', 'damii', 'damian@hotmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `ID` int(11) NOT NULL,
  `FECHA` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `TOTAL` varchar(50) NOT NULL,
  `HORARIO` time NOT NULL,
  `CANTIDAD` varchar(50) NOT NULL,
  `COMENSALES` varchar(50) NOT NULL,
  `ESTADO` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`ID`, `FECHA`, `TOTAL`, `HORARIO`, `CANTIDAD`, `COMENSALES`, `ESTADO`) VALUES
(1, '2025-09-01 03:00:00', '5.000', '17:15:00', '2', '2', 'efectivo'),
(2, '2025-09-07 03:00:00', '2.000', '14:34:00', '1', '1', 'transferencia'),
(3, '2025-09-06 03:00:00', '35.000', '12:00:00', '10', '5', 'tarjeta'),
(4, '2025-09-03 03:00:00', '1.5000', '13:00:00', '1', '1', 'transferencia'),
(5, '2025-09-02 03:00:00', '2.000', '13:30:00', '2', '1', 'efectivo');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
