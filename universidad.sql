-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-11-2025 a las 16:55:44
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
-- Base de datos: `universidad`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `course`
--

CREATE TABLE `course` (
  `course_id` int(11) NOT NULL,
  `course_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `professor_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `course`
--

INSERT INTO `course` (`course_id`, `course_name`, `description`, `professor_id`) VALUES
(1, 'Programación en Python', 'Curso introductorio al lenguaje Python.', 1),
(2, 'Cálculo I', 'Fundamentos del cálculo diferencial.', 2),
(3, 'Sociología General', 'Estudio básico de la sociedad y sus dinámicas.', 3),
(4, 'Estructuras de Datos', 'Análisis de estructuras de datos clásicas.', 1),
(5, 'Inglés Intermedio', 'Desarrollo de habilidades comunicativas.', 5),
(6, 'Microeconomía', 'Principios de la microeconomía moderna.', 6),
(7, 'Dibujo Artístico', 'Fundamentos del dibujo y expresión visual.', 7),
(8, 'Biología Celular', 'Estudio de estructuras celulares y funciones.', 8),
(9, 'Didáctica Educativa', 'Métodos para la enseñanza efectiva.', 9),
(10, 'Redes de Computadores', 'Principios de redes y protocolos.', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `enrollment`
--

CREATE TABLE `enrollment` (
  `enrollment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `enrollment_date` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `enrollment`
--

INSERT INTO `enrollment` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) VALUES
(1, 1, 1, '2025-01-15'),
(2, 1, 4, '2025-01-16'),
(3, 2, 2, '2025-01-12'),
(4, 2, 5, '2025-01-18'),
(5, 3, 1, '2025-01-14'),
(6, 3, 10, '2025-01-20'),
(7, 4, 3, '2025-01-11'),
(8, 4, 6, '2025-01-19'),
(9, 5, 2, '2025-01-17'),
(10, 5, 8, '2025-01-21'),
(11, 6, 7, '2025-01-10'),
(12, 6, 4, '2025-01-22'),
(13, 7, 6, '2025-01-09'),
(14, 7, 1, '2025-01-23'),
(15, 8, 9, '2025-01-08'),
(16, 8, 3, '2025-01-24'),
(17, 9, 10, '2025-01-07'),
(18, 9, 5, '2025-01-25'),
(19, 10, 8, '2025-01-13'),
(20, 10, 7, '2025-01-26');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `professor`
--

CREATE TABLE `professor` (
  `professor_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `department` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `professor`
--

INSERT INTO `professor` (`professor_id`, `first_name`, `last_name`, `email`, `department`) VALUES
(1, 'Laura', 'Mejía', 'laura.mejia@example.com', 'Ingeniería'),
(2, 'Jorge', 'Salazar', 'jorge.salazar@example.com', 'Matemáticas'),
(3, 'Diana', 'Cárdenas', 'diana.cardenas@example.com', 'Ciencias Sociales'),
(4, 'Ricardo', 'Torres', 'ricardo.torres@example.com', 'Ingeniería'),
(5, 'Paula', 'Santos', 'paula.santos@example.com', 'Idiomas'),
(6, 'Héctor', 'Vargas', 'hector.vargas@example.com', 'Economía'),
(7, 'Carolina', 'Bautista', 'carolina.bautista@example.com', 'Artes'),
(8, 'Manuel', 'Pardo', 'manuel.pardo@example.com', 'Ciencias'),
(9, 'Elena', 'Correa', 'elena.correa@example.com', 'Educación'),
(10, 'Tomás', 'Mendoza', 'tomas.mendoza@example.com', 'Ingeniería');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `student`
--

CREATE TABLE `student` (
  `student_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `date_of_birth` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `student`
--

INSERT INTO `student` (`student_id`, `first_name`, `last_name`, `email`, `date_of_birth`) VALUES
(1, 'Carlos', 'Ramírez', 'carlos.ramirez@example.com', '2000-05-14'),
(2, 'María', 'Gómez', 'maria.gomez@example.com', '1999-11-22'),
(3, 'Andrés', 'López', 'andres.lopez@example.com', '2001-03-10'),
(4, 'Luisa', 'Fernández', 'luisa.fernandez@example.com', '2000-07-19'),
(5, 'Juan', 'Martínez', 'juan.martinez@example.com', '1998-09-03'),
(6, 'Daniela', 'Pérez', 'daniela.perez@example.com', '2002-01-25'),
(7, 'Felipe', 'Castro', 'felipe.castro@example.com', '2001-12-12'),
(8, 'Sofía', 'Hernández', 'sofia.hernandez@example.com', '2000-04-08'),
(9, 'Camilo', 'Ortiz', 'camilo.ortiz@example.com', '1999-06-27'),
(10, 'Valentina', 'Ríos', 'valentina.rios@example.com', '2001-02-17');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `fk_course_professor` (`professor_id`);

--
-- Indices de la tabla `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `uq_student_course` (`student_id`,`course_id`),
  ADD KEY `fk_enrollment_course` (`course_id`);

--
-- Indices de la tabla `professor`
--
ALTER TABLE `professor`
  ADD PRIMARY KEY (`professor_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_student_email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `course`
--
ALTER TABLE `course`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `professor`
--
ALTER TABLE `professor`
  MODIFY `professor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `student`
--
ALTER TABLE `student`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `course`
--
ALTER TABLE `course`
  ADD CONSTRAINT `fk_course_professor` FOREIGN KEY (`professor_id`) REFERENCES `professor` (`professor_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `enrollment`
--
ALTER TABLE `enrollment`
  ADD CONSTRAINT `fk_enrollment_course` FOREIGN KEY (`course_id`) REFERENCES `course` (`course_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_enrollment_student` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
