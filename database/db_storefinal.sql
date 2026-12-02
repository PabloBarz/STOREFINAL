CREATE DATABASE STOREFINAL;

USE STOREFINAL;

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(100) NOT NULL,
    marca VARCHAR(100) NOT NULL,
    modelo VARCHAR(150) NOT NULL,
    descripcion TEXT,
    garantia VARCHAR(100),
    stock INT NOT NULL DEFAULT 0,
    fotografia VARCHAR(255),
    metodopago ENUM('efectivo', 'visa') NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE especificaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    idproducto INT NOT NULL,
    especificacion VARCHAR(150) NOT NULL,
    valor VARCHAR(255) NOT NULL,
    FOREIGN KEY (idproducto) REFERENCES productos(id)
);

CREATE TABLE consultados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    idproducto INT NOT NULL,
    fechahora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (idproducto) REFERENCES productos(id)
);

SELECT * FROM productos;

SELECT * FROM especificaciones;

SELECT * FROM consultados;

SELECT
    p.id,
    p.marca,
    p.modelo,
    e.especificacion,
    e.valor
FROM productos p
INNER JOIN especificaciones e
    ON p.id = e.idproducto
ORDER BY p.id, e.id;
