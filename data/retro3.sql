-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2025 a las 06:38:08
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
-- Base de datos: `retro3`
--
CREATE DATABASE IF NOT EXISTS `retro3` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `retro3`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`) VALUES
(1, 'accion'),
(2, 'pelea'),
(3, 'aventura');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `consolas`
--

CREATE TABLE `consolas` (
  `id` int(11) NOT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `imagen` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `consolas`
--

INSERT INTO `consolas` (`id`, `marca`, `imagen`, `descripcion`) VALUES
(1, 'Arcade', 'img/consolas/arcade.png', 'Son las máquinas de videojuegos que funcionan con monedas y que se encuentran comúnmente en lugares públicos como bares, restaurantes y salones de juegos.'),
(2, 'Nintendo', 'img/consolas/nintendo64.png', 'Empresa japonesa multinacional de entretenimiento, reconocida mundialmente por la creación y distribución de videojuegos y consolas. Inicialmente fundada en 1889 como fabricante de cartas, ha evolucionado hasta convertirse en un líder global en la industria del entretenimiento interactivo.'),
(3, 'Sega', 'img/consolas/sega.png', 'empresa japonesa de videojuegos, conocida por desarrollar y publicar juegos para consolas, arcade y dispositivos móviles. También es conocida por sus consolas de videojuegos como la Sega Genesis (Mega Drive) y la Dreamcast.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contactos`
--

CREATE TABLE `contactos` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefono` varchar(100) DEFAULT NULL,
  `comentarios` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `contactos`
--

INSERT INTO `contactos` (`id`, `nombre`, `apellido`, `email`, `telefono`, `comentarios`) VALUES
(1, 'angel', 'gugliuzzo', 'angelgugliuzzo@gmail.com', '12341234', 'vamos a ver si anda');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(10) UNSIGNED NOT NULL,
  `portada` varchar(150) NOT NULL,
  `categoria_id` int(10) UNSIGNED NOT NULL,
  `consola` varchar(300) NOT NULL,
  `titulo` varchar(300) NOT NULL,
  `publicacion` varchar(300) NOT NULL,
  `puntuacion` int(11) NOT NULL,
  `bajada` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `portada`, `categoria_id`, `consola`, `titulo`, `publicacion`, `puntuacion`, `bajada`) VALUES
(1, 'contra.jpg', 1, 'Arcade', 'Contra', 'Febrero, 1987', 8, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(2, 'Metal.jpg', 1, 'Arcade', 'Metal', 'Febrero, 1987', 8, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(3, 'doom.jpg', 1, 'Nintendo', 'Doom', 'Marzo, 1993', 10, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(4, 'ninja.jpg', 1, 'Sega', 'Dinja', 'Febrero, 1986', 10, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(5, 'Castlevania.jpg', 1, 'Nintendo', 'Castlevania', 'Marzo, 1986', 7, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(6, 'streetfighter21991.jpg', 2, 'sega', 'Street Fighter', 'Febrero, 1987', 6, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(7, 'mortalkombat1992.png', 2, 'Arcade', 'Mortal Kombat', 'Marzo, 1992', 9, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(8, 'double dragon.jpeg', 2, 'Sega', 'Double Dragon', 'Febrero, 1987', 8, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(9, 'FinalFight1989.png', 2, 'Nintendo', 'Final Fight', 'Febrero, 1989', 7, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(10, 'streetsofrage1991.png', 2, 'Arcade', 'Streets of Rage', 'Marzo, 1991', 10, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(11, 'don.jpg', 3, 'Arcade', 'Don King Kong', 'Febrero, 1983', 8, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(12, 'gost.png', 3, 'Sega', 'Gost Goblings', 'Mazo, 1986', 6, 'Jugás como un caballero (Sir Arthur) que pelea contra demonios y fantasmas para rescatar a una princesa. ¡Muy difícil puna aspiradora para atrapar fantasmas. Divertido y con mucha atmósfera espeluznante.'),
(13, 'hauntedHouse.jpg', 3, 'Nintendo', 'Haunted House', 'Febrero, 1987', 8, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(14, 'pacman.jpg', 3, 'Arcade', 'Pacman', 'Diciembre, 1980', 10, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(15, 'luigi.jpg', 3, 'Sega', 'Luigi', 'Febrero, 1987', 7, 'Juego de disparos en scroll lateral. Cooperativo, difícil y lleno de enemigos y explosiones. ¡Uno de los más intensos!'),
(23, '1764300322.webp', 3, 'nintendo', 'prueba edicion 15', '1989', 7, 'es elreg 23,estaba vaf, ahora asoka, era2 pelea,ahora es 3'),
(24, '1764300303.webp', 3, 'sega', 'prueba 16 editar reg 24 angel2', '12/12/1987', 9, 'era accion con c3po de foto era angel2 reg24 ahora s 3 aven arora esa lando'),
(25, '1764300285.webp', 1, 'nintendo', 'prueba13', '12/12/1987', 2, 'es prueba cuatro, pasa a 13 foto boba'),
(26, '1764300230.webp', 2, 'sega', 'prueba 14 de edicion, ', '12/12/1987', 6, 'era prueba 5 pasoa pru 14 foto jarjar'),
(27, '1764300213.webp', 2, 'arcade', 'prueba 10', '1987', 6, 'prueba 10, cat 2 pelea, dart vader '),
(28, '1764300195.webp', 1, 'arcade', 'prueba11', '1985', 4, 'es prueba 11, foto cubaca, cat 1, pelea'),
(31, '1764560957.webp', 3, 'nintendo', 'pru201', '1989', 5, 'ultima prueba storm trupper/yoda'),
(33, '1764561352.webp', 3, 'nintendo', 'nueva prueba con login', '1989', 6, 'probar que pasa con el ultimo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(10) UNSIGNED NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `nombre_usuario` varchar(100) DEFAULT NULL,
  `nombre_completo` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `email`, `nombre_usuario`, `nombre_completo`, `password`) VALUES
(2, 'angelgugliuzzo@gmail.com', 'ironman', 'angel gugliuzzo', '$2y$10$a5Dy75RpmKMhNXw3B7U9j.5AJnmXBsJzwjVksfVEACHDZRvR7Rf4i');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `consolas`
--
ALTER TABLE `consolas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `contactos`
--
ALTER TABLE `contactos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_categoria_id` (`categoria_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `consolas`
--
ALTER TABLE `consolas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `contactos`
--
ALTER TABLE `contactos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_productos_categorias` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
