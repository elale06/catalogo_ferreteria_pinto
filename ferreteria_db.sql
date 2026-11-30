-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 30-11-2026 a las 22:15:47
-- Versión del servidor: 8.0.17
-- Versión de PHP: 7.3.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ferreteria_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add Volumen', 7, 'add_volumen'),
(26, 'Can change Volumen', 7, 'change_volumen'),
(27, 'Can delete Volumen', 7, 'delete_volumen'),
(28, 'Can view Volumen', 7, 'view_volumen'),
(29, 'Can add Precio', 8, 'add_precios'),
(30, 'Can change Precio', 8, 'change_precios'),
(31, 'Can delete Precio', 8, 'delete_precios'),
(32, 'Can view Precio', 8, 'view_precios'),
(33, 'Can add Consulta de cliente', 9, 'add_consulta'),
(34, 'Can change Consulta de cliente', 9, 'change_consulta'),
(35, 'Can delete Consulta de cliente', 9, 'delete_consulta'),
(36, 'Can view Consulta de cliente', 9, 'view_consulta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$idFM3ulEqG0YsGVG8fbOUr$GUUUJ1hiY2ZYvwEVSheCxRf+bRYH0ehJGqMaSeMxgZc=', '2026-11-30 21:40:02.690865', 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2026-11-30 15:09:44.368115'),
(2, 'pbkdf2_sha256$1000000$yUdYiYgS7wZKTRziY3tAY2$bWp8gFHRC95uP531eaSgDZAI7a/Y7f03ste/5WNNN+A=', '2026-11-30 21:40:12.598265', 0, 'diego', 'Diego', 'Prado', 'diego.prado@gmail.com', 1, 1, '2026-11-30 15:10:34.884839');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoriasapp_precios`
--

CREATE TABLE `categoriasapp_precios` (
  `id` int(11) NOT NULL,
  `precio` decimal(10,0) NOT NULL,
  `moneda` varchar(10) NOT NULL,
  `observacion` varchar(100) NOT NULL,
  `volumen_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `categoriasapp_precios`
--

INSERT INTO `categoriasapp_precios` (`id`, `precio`, `moneda`, `observacion`, `volumen_id`) VALUES
(2, '2990', 'CLP', '', 1),
(3, '5090', 'CLP', '', 3),
(4, '26990', 'CLP', '', 4),
(5, '44000', 'CLP', '', 18),
(6, '19900', 'CLP', '', 5),
(7, '1490', 'CLP', '', 2),
(8, '1890', 'CLP', '', 6),
(9, '1190', 'CLP', '', 11),
(10, '50000', 'CLP', '', 9),
(11, '35990', 'CLP', '', 7),
(12, '47990', 'CLP', '', 21),
(13, '4490', 'CLP', '', 8),
(14, '13990', 'CLP', '', 10),
(15, '3700', 'CLP', '', 12),
(16, '7990', 'CLP', '', 13),
(17, '13990', 'CLP', '', 15),
(18, '4790', 'CLP', '', 16),
(19, '4590', 'CLP', '', 17),
(20, '5990', 'CLP', '', 19),
(21, '2990', 'CLP', '', 20),
(22, '8190', 'CLP', '', 22),
(23, '69990', 'CLP', '', 23);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoriasapp_volumen`
--

CREATE TABLE `categoriasapp_volumen` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `categoria` varchar(50) NOT NULL,
  `stock` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `categoriasapp_volumen`
--

INSERT INTO `categoriasapp_volumen` (`id`, `nombre`, `categoria`, `stock`) VALUES
(1, 'Martillo maso de goma 8 onzas mango fibra total', 'Herramientas', 30),
(2, 'Destornillador Phillips 1x100mm', 'Herramientas', 120),
(3, 'Cemento gris 25kg', 'Materiales de construcción', 200),
(4, 'Arena fina 1 m³', 'Materiales de construcción', 30),
(5, 'Pintura blanca mate 4L', 'Pinturas', 0),
(6, 'Brocha plana 3 pulgadas', 'Herramientas', 85),
(7, 'Tubo PVC 3 pulgadas', 'Plomería', 150),
(8, 'Tornillo 3 pulgadas (caja 1kg)', 'Tornillería', 200),
(9, 'Bisagra de hierro', 'Ferretería', 95),
(10, 'Cerrojo de seguridad', 'Ferretería', 0),
(11, 'Cinta de embalaje 48mm', 'Embalaje', 300),
(12, 'Clavo galvanizado 2 pulgadas (kg)', 'Tornillería', 180),
(13, 'Llave inglesa 12 pulgadas', 'Herramientas', 35),
(15, 'Nivel de burbuja 100cm', 'Herramientas', 70),
(16, 'Espuma expansiva 750ml', 'Químicos', 110),
(17, 'Silicona Acética Blanca con Fungicida Rex Cartucho', 'Químicos', 250),
(18, 'Vidrio templado 6mm m²', 'Vidrio', 0),
(19, 'Bisagra de aluminio 145 mm satínado', 'Ferretería', 80),
(20, 'Huincha de Medir 5 MTS Total TMT126351', 'Herramientas', 125),
(21, 'Taladro Percutor Eléctrico 13 mm 900 W 220 V', 'Herramientas', 0),
(22, 'TOTAL Pistola Calafatera Aluminio 9 Pate', 'Herramientas', 10),
(23, 'Einhell Hidrolavadora TC-HP 90', 'Electrodomésticos', 40);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(8, 'CategoriasApp', 'precios'),
(7, 'CategoriasApp', 'volumen'),
(5, 'contenttypes', 'contenttype'),
(9, 'NegocioApp', 'consulta'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'CategoriasApp', '0001_initial', '2026-11-02 15:27:43.415189'),
(2, 'CategoriasApp', '0002_alter_precios_options_alter_volumen_options_and_more', '2026-11-02 15:27:43.612854'),
(3, 'contenttypes', '0001_initial', '2026-11-02 15:27:43.740347'),
(4, 'auth', '0001_initial', '2026-11-02 15:27:45.702962'),
(5, 'admin', '0001_initial', '2026-11-02 15:27:46.239219'),
(6, 'admin', '0002_logentry_remove_auto_add', '2026-11-02 15:27:46.280692'),
(7, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-02 15:27:46.296214'),
(8, 'contenttypes', '0002_remove_content_type_name', '2026-11-02 15:27:46.547924'),
(9, 'auth', '0002_alter_permission_name_max_length', '2026-11-02 15:27:46.713803'),
(10, 'auth', '0003_alter_user_email_max_length', '2026-11-02 15:27:46.745666'),
(11, 'auth', '0004_alter_user_username_opts', '2026-11-02 15:27:46.756375'),
(12, 'auth', '0005_alter_user_last_login_null', '2026-11-02 15:27:46.862681'),
(13, 'auth', '0006_require_contenttypes_0002', '2026-11-02 15:27:46.868460'),
(14, 'auth', '0007_alter_validators_add_error_messages', '2026-11-02 15:27:46.879127'),
(15, 'auth', '0008_alter_user_username_max_length', '2026-11-02 15:27:47.028999'),
(16, 'auth', '0009_alter_user_last_name_max_length', '2026-11-02 15:27:47.288973'),
(17, 'auth', '0010_alter_group_name_max_length', '2026-11-02 15:27:47.324392'),
(18, 'auth', '0011_update_proxy_permissions', '2026-11-02 15:27:47.336521'),
(19, 'auth', '0012_alter_user_first_name_max_length', '2026-11-02 15:27:47.473081'),
(20, 'sessions', '0001_initial', '2026-11-02 15:27:47.569965'),
(21, 'NegocioApp', '0001_initial', '2026-11-30 14:59:59.521153');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('8e8vcwvf78mi9w8rir0dygl01g1scbt8', '.eJxVjMsKwjAQAP9lzxI2D5Juj979hrDJpqYqKTTtSfx3KfSg15lh3hB532rce1njLDCCgcsvS5yfpR1CHtzui8pL29Y5qSNRp-3qtkh5Xc_2b1C5VxgB2Voho401gkR-ykNmpKKDmzRnYdLI3ohj8ezQ2IRErnjr3eAoBPh8AdB1Nwo:1xY3UM:LSAbaeg8vjly0sKNpRU79Yj-cD9PjdtYBTInJ0SqlhE', '2026-12-14 15:40:22.707804'),
('z5doz7tvuxvz3ijt0ji9uotvgk54lpde', '.eJxVjEEOwiAQRe_C2hAYJlBcuvcMZGCoVA0kpV013t026UK3_733NxFoXUpYe57DxOIqQFx-t0jplesB-En10WRqdZmnKA9FnrTLe-P8vp3u30GhXvZakTHsQYMBVt7bMQ2JlM_a4agpMXmtyAIjsSVUYOJuYbbG4oDeOfH5AtB1Nwo:1xY96a:8_olB7yulNqlszNuKPtKOrAHajctf4CASgTqcub67Xg', '2026-12-14 21:40:12.657126');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `negocioapp_consulta`
--

CREATE TABLE `negocioapp_consulta` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `telefono` varchar(30) NOT NULL,
  `asunto` varchar(120) NOT NULL,
  `mensaje` longtext NOT NULL,
  `creada_en` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `negocioapp_consulta`
--

INSERT INTO `negocioapp_consulta` (`id`, `nombre`, `email`, `telefono`, `asunto`, `mensaje`, `creada_en`) VALUES
(1, 'Alexander', 'alexander@gmail.com', '+56939697290', 'Stock de Taladro', 'Hola, ¿Cuándo llegarán nuevas unidades de taladros? Espero su respuesta y muchas gracias de antemano.', '2026-11-30 15:21:02.519195'),
(2, 'Diego', 'diego.prado@gmail.com', '+56939699072', 'Restock Vidrio Templado', 'Buenas tardes, ¿Cuándo habrán unidades disponibles de Vidrio Templado? Espero su respuesta.', '2026-11-30 15:28:07.083360'),
(3, 'h', 'h@gmail.com', '+56939691556', 'hola', 'chao', '2026-11-30 15:29:31.233457'),
(4, 'h', 'h@gmail.com', '+56989763496', 'hola chao', 'chao hola', '2026-11-30 15:30:59.910873'),
(5, 'Chiufol', 'chiufol@gmail.com', '+56939697290', 'Pollo', 'Quiero pollo frito', '2026-11-30 21:32:27.545962');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `categoriasapp_precios`
--
ALTER TABLE `categoriasapp_precios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `volumen_id` (`volumen_id`);

--
-- Indices de la tabla `categoriasapp_volumen`
--
ALTER TABLE `categoriasapp_volumen`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `negocioapp_consulta`
--
ALTER TABLE `negocioapp_consulta`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `categoriasapp_precios`
--
ALTER TABLE `categoriasapp_precios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `negocioapp_consulta`
--
ALTER TABLE `negocioapp_consulta`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `categoriasapp_precios`
--
ALTER TABLE `categoriasapp_precios`
  ADD CONSTRAINT `CategoriasApp_precio_volumen_id_feea5f3d_fk_Categoria` FOREIGN KEY (`volumen_id`) REFERENCES `categoriasapp_volumen` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
