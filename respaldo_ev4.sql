-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 29-11-2026 a las 18:42:18
-- Versión del servidor: 9.1.0
-- Versión de PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ev2_django`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `auth_group`
--

INSERT INTO `auth_group` (`id`, `name`) VALUES
(1, 'Administrador'),
(2, 'Supervisor'),
(3, 'Administrativo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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
(25, 'Can add categoria', 7, 'add_categoria'),
(26, 'Can change categoria', 7, 'change_categoria'),
(27, 'Can delete categoria', 7, 'delete_categoria'),
(28, 'Can view categoria', 7, 'view_categoria'),
(29, 'Can add gimnasio', 8, 'add_gimnasio'),
(30, 'Can change gimnasio', 8, 'change_gimnasio'),
(31, 'Can delete gimnasio', 8, 'delete_gimnasio'),
(32, 'Can view gimnasio', 8, 'view_gimnasio'),
(33, 'Can add peleador', 9, 'add_peleador'),
(34, 'Can change peleador', 9, 'change_peleador'),
(35, 'Can delete peleador', 9, 'delete_peleador'),
(36, 'Can view peleador', 9, 'view_peleador'),
(37, 'Can add categoria', 10, 'add_categoria'),
(38, 'Can change categoria', 10, 'change_categoria'),
(39, 'Can delete categoria', 10, 'delete_categoria'),
(40, 'Can view categoria', 10, 'view_categoria'),
(41, 'Can add escuderia', 11, 'add_escuderia'),
(42, 'Can change escuderia', 11, 'change_escuderia'),
(43, 'Can delete escuderia', 11, 'delete_escuderia'),
(44, 'Can view escuderia', 11, 'view_escuderia'),
(45, 'Can add piloto', 12, 'add_piloto'),
(46, 'Can change piloto', 12, 'change_piloto'),
(47, 'Can delete piloto', 12, 'delete_piloto'),
(48, 'Can view piloto', 12, 'view_piloto'),
(49, 'Can add combate', 13, 'add_combate'),
(50, 'Can change combate', 13, 'change_combate'),
(51, 'Can delete combate', 13, 'delete_combate'),
(52, 'Can view combate', 13, 'view_combate');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$v67IhmbBpy5L6406BlrMyR$eMz+DUi7l3l/W+NYOME2mD1QAnUJmsAs7dnE+DelUfs=', '2026-11-29 17:55:03.651800', 1, 'said', '', '', '', 1, 1, '2026-09-28 00:03:49.707333'),
(2, 'pbkdf2_sha256$1000000$3lzNzlxvVIFSbPGC7evPAc$aZZa3DODwWHnGAdyqMCDjcMjem/Uzbl//ZDXNxV+0p0=', '2026-11-29 17:53:10.089794', 0, 'Movsar', 'Movsar', 'Evloev', 'saidslaibe27@gmail.com', 0, 1, '2026-10-27 21:29:31.801800'),
(3, 'pbkdf2_sha256$1000000$TwEoEhuGFP7oy4QlyAfAO6$FbWJs5qZzpqVgripoikh/OQzH/QndpR/NyHfJOefErs=', '2026-10-28 19:18:18.199123', 0, 'Pecco', 'Francesco', 'Bagnaia', 'saidslaibe1425@gmail.com', 0, 1, '2026-10-27 21:53:52.664509'),
(4, 'pbkdf2_sha256$1000000$do4RImA55N7EDxeHcHpAZR$jTDOt3zSdI2tNLl+/x1Qby0oiwKnsICYnDuJxxaU5MI=', '2026-11-29 18:19:42.535956', 0, 'Marc', 'Marc', 'Marquez', 'noreply.proyectosweb@gmail.com', 0, 1, '2026-11-29 18:19:24.196311');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `auth_user_groups`
--

INSERT INTO `auth_user_groups` (`id`, `user_id`, `group_id`) VALUES
(1, 2, 2),
(3, 3, 3),
(4, 4, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-09-28 00:05:06.493125', '1', 'MotoGP', 1, '[{\"added\": {}}]', 10, 1),
(2, '2026-09-28 00:05:25.435331', '1', 'Red Bull KTM Factory Racing', 1, '[{\"added\": {}}]', 11, 1),
(3, '2026-09-28 00:06:01.202560', '1', '#37 - Pedro Acosta', 1, '[{\"added\": {}}]', 12, 1),
(4, '2026-09-28 00:07:11.717876', '1', 'Peso Ligero', 1, '[{\"added\": {}}]', 7, 1),
(5, '2026-09-28 00:07:24.897871', '1', 'Escuela Nuemagomedov', 1, '[{\"added\": {}}]', 8, 1),
(6, '2026-09-28 00:08:03.792046', '1', 'Khabib Nurmagomedov (29-0)', 1, '[{\"added\": {}}]', 9, 1),
(7, '2026-10-23 19:36:24.384423', '2', 'Peso Welter', 1, '[{\"added\": {}}]', 7, 1),
(8, '2026-10-23 19:40:47.728994', '2', 'Monster Energy Yamaha MotoGP', 1, '[{\"added\": {}}]', 11, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'permission'),
(3, 'auth', 'group'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'ufcApp', 'categoria'),
(8, 'ufcApp', 'gimnasio'),
(9, 'ufcApp', 'peleador'),
(10, 'motogpApp', 'categoria'),
(11, 'motogpApp', 'escuderia'),
(12, 'motogpApp', 'piloto'),
(13, 'ufcApp', 'combate');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-09-27 23:59:26.957514'),
(2, 'auth', '0001_initial', '2026-09-27 23:59:27.214265'),
(3, 'admin', '0001_initial', '2026-09-27 23:59:27.490799'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-09-27 23:59:27.494636'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-09-27 23:59:27.498220'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-09-27 23:59:27.531571'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-09-27 23:59:27.550130'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-09-27 23:59:27.570189'),
(9, 'auth', '0004_alter_user_username_opts', '2026-09-27 23:59:27.574128'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-09-27 23:59:27.590358'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-09-27 23:59:27.591147'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-09-27 23:59:27.595216'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-09-27 23:59:27.612456'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-09-27 23:59:27.630600'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-09-27 23:59:27.647199'),
(16, 'auth', '0011_update_proxy_permissions', '2026-09-27 23:59:27.652793'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-09-27 23:59:27.670420'),
(18, 'motogpApp', '0001_initial', '2026-09-27 23:59:27.737708'),
(19, 'motogpApp', '0002_alter_categoria_id_alter_escuderia_id_and_more', '2026-09-27 23:59:27.845220'),
(20, 'sessions', '0001_initial', '2026-09-27 23:59:27.863341'),
(21, 'ufcApp', '0001_initial', '2026-09-27 23:59:27.928812'),
(22, 'ufcApp', '0002_alter_categoria_id_alter_gimnasio_id_and_more', '2026-09-27 23:59:28.030076'),
(23, 'ufcApp', '0003_combate', '2026-10-23 19:09:36.332617'),
(24, 'motogpApp', '0003_piloto_correo_privado_piloto_salario_anual_and_more', '2026-11-29 18:01:44.402707'),
(25, 'ufcApp', '0004_combate_bolsa_total_peleador_correo_privado_and_more', '2026-11-29 18:01:44.488679');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('v4kxl51kn1ekwlvlmbm7cnwwx7ubywpx', '.eJxVjEEOwiAQRe_C2hBKGWBcuvcMZAaoVA0kpV0Z765NutDtf-_9lwi0rSVsPS9hTuIsBnH63ZjiI9cdpDvVW5Ox1XWZWe6KPGiX15by83K4fweFevnWowGaImsERRjBePQQHRnUCR2PYCc9GrQqJw3I7CIQWxi8VV57A068P8wJNtA:1xAyra:xb2-enPdJbqM2YGMjIiUGjpF34MkEInfn-vax3kiIGs', '2026-10-12 00:04:58.109652'),
('e3shgmycehkuhydnxh5upgo056fv9xw6', '.eJxVjEEOwiAQRe_C2hBKGWBcuvcMZAaoVA0kpV0Z765NutDtf-_9lwi0rSVsPS9hTuIsBnH63ZjiI9cdpDvVW5Ox1XWZWe6KPGiX15by83K4fweFevnWowGaImsERRjBePQQHRnUCR2PYCc9GrQqJw3I7CIQWxi8VV57A068P8wJNtA:1xKQgJ:zkR9q--L5kR0BPZR0NMd_ocMkb9EYazW1IF161-KRTI', '2026-11-07 01:36:23.139392'),
('jchp9wsffe0lgnag5pvsqm107313fb7a', '.eJxVjDsOwjAQBe_iGlnG3zUlPWewvLsGB5AtxUmFuDtESgHtm5n3EimvS03rKHOaWJyEFoffDTM9StsA33O7dUm9LfOEclPkToe8dC7P8-7-HdQ86rcGyKwCOgDrWWny5F206F1AQDp6ezVkY1EBokYwUbOFwATkWYOxRrw_yic3Cg:1xLplp:bSr8vUGIz_2RaqMfaQhsox64BLQkkix6JjkGSwuR484', '2026-11-10 22:35:53.616994'),
('8qwt0cjoc38hk2t9xt99cbivwm0sc5jn', '.eJxVjEEOwiAQRe_C2hBKGWBcuvcMZAaoVA0kpV0Z765NutDtf-_9lwi0rSVsPS9hTuIsBnH63ZjiI9cdpDvVW5Ox1XWZWe6KPGiX15by83K4fweFevnWowGaImsERRjBePQQHRnUCR2PYCc9GrQqJw3I7CIQWxi8VV57A068P8wJNtA:1xNdmf:iDcjWXzWi0VQlj5n3z9UgcCS5EoxiBMEPkpds2uAWTI', '2026-11-15 22:12:13.176949'),
('mc0yk2m6dckfaprbcey268a99kn9bexy', '.eJxVjLsOgkAUBf9la0OAfWJl7P2GzX0JqwgJC5Xx310SGto5c-arFsmyRvlAGtVVZUicR0gorb_1O6xo_qjLodHMUixjTesKjLCtQ9yyLDFx4frMEOgt0z7wC6Z-LqlpXRJWu1Ida64eJTreD_cUGCAP5f30DpwH8si1NIFENHrUhqwh7qwVB7UPXRdIB2ZfbEJtsTHkgFtn1e8Pv51MLw:1xM9AA:gRF7Ie4qaUMAHuq11zFVJPyqMNe0FMZ_RCVd3lIdmEM', '2026-11-11 19:18:18.200480'),
('i3zk911513bmkyslsffcjc3k6ka7jx0q', '.eJxVjEEOwiAQRe_C2hBARopL956hGWYGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uz8urwuyWkh9QN8B3rrWlqdZmnpDdF77Tra2N5Xnb376BgL9_aipHoWTgCWue9cWhFMIvlHOyQIjgXAxlKQJIjYsgDI1A6McARSb0_Als5HQ:1xXjV0:vOvsMcsRzS5eioRlJztMIH1EyiJ1yPUzb_n9QLvzkwU', '2026-12-13 18:19:42.538209');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `motogpapp_categoria`
--

DROP TABLE IF EXISTS `motogpapp_categoria`;
CREATE TABLE IF NOT EXISTS `motogpapp_categoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `motogpapp_categoria`
--

INSERT INTO `motogpapp_categoria` (`id`, `nombre`) VALUES
(1, 'MotoGP');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `motogpapp_escuderia`
--

DROP TABLE IF EXISTS `motogpapp_escuderia`;
CREATE TABLE IF NOT EXISTS `motogpapp_escuderia` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `motogpapp_escuderia`
--

INSERT INTO `motogpapp_escuderia` (`id`, `nombre`) VALUES
(1, 'Red Bull KTM Factory Racing'),
(2, 'Monster Energy Yamaha MotoGP');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `motogpapp_piloto`
--

DROP TABLE IF EXISTS `motogpapp_piloto`;
CREATE TABLE IF NOT EXISTS `motogpapp_piloto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `numero` int NOT NULL,
  `edad` int NOT NULL,
  `titulos` int NOT NULL,
  `imagen_url` varchar(500) DEFAULT NULL,
  `categoria_id` bigint NOT NULL,
  `escuderia_id` bigint DEFAULT NULL,
  `correo_privado` varchar(254) DEFAULT NULL,
  `salario_anual` decimal(12,2) DEFAULT NULL,
  `telefono_personal` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `motogpApp_piloto_categoria_id_f4231228` (`categoria_id`),
  KEY `motogpApp_piloto_escuderia_id_306064dd` (`escuderia_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `motogpapp_piloto`
--

INSERT INTO `motogpapp_piloto` (`id`, `nombre`, `numero`, `edad`, `titulos`, `imagen_url`, `categoria_id`, `escuderia_id`, `correo_privado`, `salario_anual`, `telefono_personal`) VALUES
(2, 'Pedro Acosta', 37, 22, 0, 'https://resources.motogp.pulselive.com/photo-resources/2026/07/03/7ddd1dca-4db1-430a-949b-a5b8c87aae8d/YaWdUVdE.png?height=1400&width=1800', 1, 1, NULL, NULL, NULL),
(3, 'Fabio Quartararo', 20, 27, 1, 'https://resources.motogp.pulselive.com/photo-resources/2026/02/05/73805511-aba7-4e37-9361-4e4b35da50fe/L72keLEc.png?height=1400&width=1800', 1, 2, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ufcapp_categoria`
--

DROP TABLE IF EXISTS `ufcapp_categoria`;
CREATE TABLE IF NOT EXISTS `ufcapp_categoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `ufcapp_categoria`
--

INSERT INTO `ufcapp_categoria` (`id`, `nombre`) VALUES
(1, 'Peso Ligero'),
(2, 'Peso Welter');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ufcapp_combate`
--

DROP TABLE IF EXISTS `ufcapp_combate`;
CREATE TABLE IF NOT EXISTS `ufcapp_combate` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `evento` varchar(100) NOT NULL,
  `fecha` date NOT NULL,
  `por_titulo` tinyint(1) NOT NULL,
  `categoria_id` bigint NOT NULL,
  `esquina_azul_id` bigint NOT NULL,
  `esquina_roja_id` bigint NOT NULL,
  `bolsa_total` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ufcApp_combate_categoria_id_d6f22765` (`categoria_id`),
  KEY `ufcApp_combate_esquina_azul_id_e0d44b08` (`esquina_azul_id`),
  KEY `ufcApp_combate_esquina_roja_id_e42c496a` (`esquina_roja_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `ufcapp_combate`
--

INSERT INTO `ufcapp_combate` (`id`, `evento`, `fecha`, `por_titulo`, `categoria_id`, `esquina_azul_id`, `esquina_roja_id`, `bolsa_total`) VALUES
(1, 'UFC 400', '2026-10-24', 1, 2, 2, 1, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ufcapp_gimnasio`
--

DROP TABLE IF EXISTS `ufcapp_gimnasio`;
CREATE TABLE IF NOT EXISTS `ufcapp_gimnasio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `pais` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `ufcapp_gimnasio`
--

INSERT INTO `ufcapp_gimnasio` (`id`, `nombre`, `pais`) VALUES
(1, 'Escuela Nuemagomedov', 'Dagestan-Russia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ufcapp_peleador`
--

DROP TABLE IF EXISTS `ufcapp_peleador`;
CREATE TABLE IF NOT EXISTS `ufcapp_peleador` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apodo` varchar(100) DEFAULT NULL,
  `record` varchar(20) NOT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `categoria_id` bigint NOT NULL,
  `gimnasio_id` bigint DEFAULT NULL,
  `correo_privado` varchar(254) DEFAULT NULL,
  `salario_contrato` decimal(12,2) DEFAULT NULL,
  `telefono_personal` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ufcApp_peleador_categoria_id_3aa9d76b` (`categoria_id`),
  KEY `ufcApp_peleador_gimnasio_id_3495c70d` (`gimnasio_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `ufcapp_peleador`
--

INSERT INTO `ufcapp_peleador` (`id`, `nombre`, `apodo`, `record`, `imagen_url`, `categoria_id`, `gimnasio_id`, `correo_privado`, `salario_contrato`, `telefono_personal`) VALUES
(1, 'Khabib Nurmagomedov', 'The Eagle', '29-0-0', 'https://ufc.com/images/styles/athlete_bio_full_body/s3/image/fighter_images/Khabib_Nurmagomedov/1NURMAGOMEDOV_KHABIB_L.png?itok=CcyXygi6', 2, 1, NULL, NULL, NULL),
(2, 'Islam Makhachev', '-', '29-1-0', 'https://ufc.com/images/styles/athlete_bio_full_body/s3/2025-01/7/MAKHACHEV_ISLAM_L_BELT_01-18.png?itok=crqbSRmt', 2, 1, NULL, NULL, NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
