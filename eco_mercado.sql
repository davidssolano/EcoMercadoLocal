-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-11-2025 a las 17:43:27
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
-- Base de datos: `eco_mercado`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `categoria` varchar(30) NOT NULL,
  `proveedor` varchar(100) NOT NULL,
  `precio_referencial` decimal(10,2) NOT NULL,
  `etiqueta_verde` varchar(30) NOT NULL,
  `descripcion` text NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `enlace_contacto` varchar(200) DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `usuario_id`, `nombre`, `categoria`, `proveedor`, `precio_referencial`, `etiqueta_verde`, `descripcion`, `imagen`, `imagen_url`, `enlace_contacto`, `fecha_creacion`) VALUES
(1, NULL, 'Botella reutilizable de acero inoxidable', 'hogar', 'EcoAndes', 45000.00, 'reutilizable', 'Botella de acero inoxidable para uso diario. Reduce el consumo de plástico de un solo uso.', 'img/BotellaAcero.jpg', 'https://www.shutterstock.com/es/search/botella-reutilizable-acero-inoxidable?image_type=illustration', 'https://wa.me/573164469217', '2025-11-07 08:07:14'),
(2, NULL, 'Jabón orgánico de café', 'cuidado', 'VerdeTierra', 18000.00, 'organico', 'Jabón artesanal elaborado con café reciclado y aceites vegetales. Ideal para piel sensible.', 'img/JabonCafe.jpg', 'https://www.losjabonesdemontse.com/wp-content/uploads/jabon-de-cafe-7-680x680.jpg', 'https://wa.me/573164469217', '2025-11-07 08:07:14'),
(3, NULL, 'Lámpara LED A++', 'energia', 'LuzEco', 32000.00, 'bajo_carbono', 'Lámpara de escritorio con bajo consumo energético y larga duración.', 'img/LamparaLed.jpg', 'https://media.falabella.com/sodimacCO/508057/public', 'https://wa.me/573164469217', '2025-11-07 08:07:14'),
(4, NULL, 'Bolsa de tela ecológica', 'hogar', 'AlmaTextil', 6000.00, 'reutilizable', 'Bolsa reutilizable de algodón para compras diarias. Resistente y lavable.', 'img/BolsaTela.jpg', 'https://therbal.mx/cdn/shop/products/Bolsa2023-1.jpg?v=1682001552', 'https://wa.me/573164469217', '2025-11-07 08:07:14'),
(5, NULL, 'Compostera doméstica', 'hogar', 'BioCasa', 120000.00, 'bajo_carbono', 'Compostera para residuos orgánicos del hogar. Ideal para apartamentos y casas pequeñas.', 'img/Compostera.jpg', 'https://www.tmkhb.com/wp-content/uploads/2022/10/TMK-2-05.jpg', 'https://wa.me/573164469217', '2025-11-07 08:07:14'),
(6, NULL, 'Cepillo dental de bambú', 'cuidado', 'BambuCo', 7500.00, 'organico', 'Cepillo hecho en bambú con cerdas suaves. Alternativa al cepillo plástico tradicional.', 'img/CepilloBambu.jpg', 'https://bnaturalstore.com/wp-content/uploads/2023/07/cepillo-de-dientes-de-bambu-bnaturalEco.jpg', 'https://wa.me/573164469217', '2025-11-07 08:07:14'),
(7, NULL, 'Servicio de reparación de bicicletas', 'movilidad', 'BiciLab', 0.00, 'bajo_carbono', 'Taller móvil de reparación de bicicletas para promover la movilidad sostenible en la ciudad.', 'img/ServicioBicicleta.jpg', 'https://static.vecteezy.com/system/resources/previews/010/570/454/non_2x/bike-with-wrench-repair-concept-silhouette-icon-bicycle-service-glyph-pictogram-mechanic-workshop-for-cycle-transport-logo-isolated-illustration-vector.jpg', 'https://wa.me/573164469217', '2025-11-07 08:07:14'),
(8, NULL, 'Detergente a granel', 'hogar', 'Refill Bucara', 10000.00, 'reutilizable', 'Detergente líquido biodegradable recargable. Lleva tu propio envase y reduce residuos.', 'img/DetergenteGranel.jpg', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGUPtEbwgwVc49SR7jvR8gXGaPchNXINjuSw&s', 'https://wa.me/573164469217', '2025-11-07 08:07:14');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre_usuario` varchar(50) NOT NULL,
  `nombre_completo` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'usuario',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre_usuario`, `nombre_completo`, `email`, `password_hash`, `rol`, `fecha_registro`) VALUES
(1, 'andres1', 'andres felipe prada', 'asandoval3200@gmail.com', '$2y$10$qjZVtLHTcIoB1jpzF7FpauRgSKxhlsOWISF0zVcetmjTiblHz/BrO', 'usuario', '2025-11-07 08:44:45'),
(2, 'andres2', 'andres felipe prada', 'davidssolano@uts.edu.co', '$2y$10$d1WALevRMV/27kNtVYjoHe9v7CH/p0AUjbfKd9.gJwhBFpbELLr0u', 'usuario', '2025-11-07 11:15:43');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_usuario_producto` (`usuario_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_usuario_producto` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
