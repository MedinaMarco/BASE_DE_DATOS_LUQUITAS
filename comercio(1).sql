-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-08-2025 a las 17:40:47
-- Versión del servidor: 10.4.24-MariaDB
-- Versión de PHP: 7.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `comercio`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `id_localidad` int(11) NOT NULL,
  `domicilio` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturadet`
--

CREATE TABLE `facturadet` (
  `id_facturaDET` int(11) NOT NULL,
  `id_facturaENC` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturaenc`
--

CREATE TABLE `facturaenc` (
  `id_facturaENC` int(11) NOT NULL,
  `numero` varchar(200) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `condicion_IVA` varchar(200) DEFAULT NULL,
  `id_sucursal` int(11) DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `facturaenc`
--

INSERT INTO `facturaenc` (`id_facturaENC`, `numero`, `fecha`, `condicion_IVA`, `id_sucursal`, `id_cliente`) VALUES
(1, 'FAC-001', '2025-08-01', 'Responsable Inscripto', 1, 1),
(2, 'FAC-002', '2025-08-02', 'Exento', 2, 2),
(3, 'FAC-003', '2025-08-03', 'Monotributista', 3, 3),
(4, 'FAC-004', '2025-08-04', 'Responsable Inscripto', 4, 4),
(5, 'FAC-005', '2025-08-05', 'Responsable Inscripto', 5, 5),
(6, 'FAC-006', '2025-08-06', 'Exento', 6, 6),
(7, 'FAC-007', '2025-08-07', 'Monotributista', 7, 7),
(8, 'FAC-008', '2025-08-08', 'Responsable Inscripto', 8, 8),
(9, 'FAC-009', '2025-08-09', 'Exento', 9, 9),
(10, 'FAC-010', '2025-08-10', 'Monotributista', 10, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `localidades`
--

CREATE TABLE `localidades` (
  `id_localidad` int(11) NOT NULL,
  `nombre_localidad` varchar(200) DEFAULT NULL,
  `id_provincia` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `localidades`
--

INSERT INTO `localidades` (`id_localidad`, `nombre_localidad`, `id_provincia`) VALUES
(1, 'Lanús', 1),
(2, 'Avellaneda', 1),
(3, 'La Plata', 1),
(4, 'Rosario', 6),
(5, 'Córdoba', 6),
(6, 'Mendoza', 7),
(7, 'Tucumán', 8),
(8, 'Salta', 9),
(9, 'Mar del Plata', 1),
(10, 'San Miguel de Tucumán', 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `precio` float NOT NULL,
  `id_proveedor` int(11) NOT NULL,
  `id_rubro` int(11) NOT NULL,
  `stock` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `provincias`
--

CREATE TABLE `provincias` (
  `id_provincia` int(11) NOT NULL,
  `nombre_provincia` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `provincias`
--

INSERT INTO `provincias` (`id_provincia`, `nombre_provincia`) VALUES
(1, 'Buenos Aires'),
(2, 'Ciudad Autónoma de Buenos Aires'),
(3, 'Catamarca'),
(4, 'Chaco'),
(5, 'Chubut'),
(6, 'Córdoba'),
(7, 'Corrientes'),
(8, 'Entre Ríos'),
(9, 'Formosa'),
(10, 'Jujuy');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rubros`
--

CREATE TABLE `rubros` (
  `id_rubro` int(11) NOT NULL,
  `nombre_rubro` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sucursales`
--

CREATE TABLE `sucursales` (
  `id_sucursal` int(11) NOT NULL,
  `nombre_sucursal` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `sucursales`
--

INSERT INTO `sucursales` (`id_sucursal`, `nombre_sucursal`) VALUES
(0, 'Sucursal Lanús Este - Monte chingolo'),
(1, 'Sucursal Lanús Este - Av. Hipólito Yrigoyen'),
(2, 'Sucursal Lanús Oeste - 9 de Julio'),
(3, 'Sucursal Lanús Centro - Plaza Belgrano'),
(4, 'Sucursal Lanús Este - Lanús Oeste'),
(5, 'Sucursal Lanús Oeste - Villa Diamante'),
(6, 'Sucursal Lanús Este - Monte Chingolo'),
(7, 'Sucursal Lanús Oeste - Lomas del Mirador'),
(8, 'Sucursal Lanús Este - Villa Jardín'),
(9, 'Sucursal Lanús Oeste - Remedios de Escalada'),
(10, 'Sucursal Lanús Este - Lanús Centro');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `id_facturaNEC` int(11) DEFAULT NULL,
  `monto` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `facturadet`
--
ALTER TABLE `facturadet`
  ADD PRIMARY KEY (`id_facturaDET`),
  ADD KEY `id_facturaENC` (`id_facturaENC`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `facturaenc`
--
ALTER TABLE `facturaenc`
  ADD PRIMARY KEY (`id_facturaENC`);

--
-- Indices de la tabla `localidades`
--
ALTER TABLE `localidades`
  ADD PRIMARY KEY (`id_localidad`),
  ADD KEY `id_provincia` (`id_provincia`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `provincias`
--
ALTER TABLE `provincias`
  ADD PRIMARY KEY (`id_provincia`);

--
-- Indices de la tabla `rubros`
--
ALTER TABLE `rubros`
  ADD PRIMARY KEY (`id_rubro`);

--
-- Indices de la tabla `sucursales`
--
ALTER TABLE `sucursales`
  ADD PRIMARY KEY (`id_sucursal`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `id_facturaNEC` (`id_facturaNEC`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `facturadet`
--
ALTER TABLE `facturadet`
  ADD CONSTRAINT `facturadet_ibfk_1` FOREIGN KEY (`id_facturaENC`) REFERENCES `facturaenc` (`id_facturaENC`),
  ADD CONSTRAINT `facturadet_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `localidades`
--
ALTER TABLE `localidades`
  ADD CONSTRAINT `localidades_ibfk_1` FOREIGN KEY (`id_provincia`) REFERENCES `provincias` (`id_provincia`);

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_facturaNEC`) REFERENCES `facturaenc` (`id_facturaENC`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
