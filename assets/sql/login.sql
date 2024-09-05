-- Crear base de datos si no existe
CREATE DATABASE IF NOT EXISTS login;

-- Seleccionar la base de datos
USE login;

-- Crear tabla usuario
CREATE TABLE IF NOT EXISTS usuario (
    id INT(11) AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    clave VARCHAR(255) NOT NULL
);

-- Insertar algunos datos de prueba
INSERT INTO usuario (nombre, clave) VALUES ('admin', '123456');
INSERT INTO usuario (nombre, clave) VALUES ('usuario1', 'password1');
