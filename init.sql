-- Crea la base de datos
CREATE DATABASE IF NOT EXISTS conecta_voluntad;
USE conecta_voluntad;

-- Tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(255) NOT NULL,
  correo VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  rol ENUM('voluntario', 'admin') DEFAULT 'voluntario'
);

-- Tabla de actividades
CREATE TABLE IF NOT EXISTS actividades (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(255) NOT NULL,
  descripcion TEXT NOT NULL,
  fecha DATETIME NOT NULL,
  horas INT NOT NULL,
  cupos INT NOT NULL,
  ubicacion VARCHAR(255) NOT NULL
);

-- Tabla de inscripciones (relaciona usuarios y actividades)
CREATE TABLE IF NOT EXISTS inscripciones (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT,
  actividad_id INT,
  estado ENUM('inscrito', 'completado', 'cancelado') DEFAULT 'inscrito',
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (actividad_id) REFERENCES actividades(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Tabla de horas sociales (relaciona usuarios y actividades)
CREATE TABLE IF NOT EXISTS horas_sociales (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT,
  actividad_id INT,
  horas INT NOT NULL,
  fecha DATETIME NOT NULL,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (actividad_id) REFERENCES actividades(id) ON DELETE CASCADE ON UPDATE CASCADE
);
