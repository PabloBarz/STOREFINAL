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

INSERT INTO productos (
    categoria, marca, modelo, descripcion,
    garantia, stock, fotografia, metodopago,
    precio, disponible
) VALUES
(
    'Informática', 'DELL', 'All In One',
    'Computadora personal todo en uno para oficina y estudios.',
    '24 meses', 5, 'images/dell-aio.jpg',
    'visa', 4500.00, TRUE
),
(
    'Informática', 'LOGITECH', 'M90',
    'Mouse básico USB para computadoras.',
    '12 meses', 10, 'images/logitech-m90.jpg',
    'efectivo', 65.00, TRUE
),
(
    'Informática', 'HIGH TICKET', 'PC Gamer',
    'Computadora de alto rendimiento para videojuegos.',
    '24 meses', 3, 'images/high-ticket.jpg',
    'visa', 6500.00, TRUE
);

INSERT INTO especificaciones (
    idproducto, especificacion, valor
) VALUES
(1, 'Procesador', 'Intel Core i5'),
(1, 'Memoria RAM', '16 GB'),
(1, 'Almacenamiento', '512 GB SSD'),
(1, 'Pantalla', '23.8 pulgadas'),
(1, 'Sistema operativo', 'Windows 11'),
(1, 'Tipo de equipo', 'Computadora All In One'),

(2, 'Tipo', 'Mouse óptico'),
(2, 'Conexión', 'USB con cable'),
(2, 'Resolución', '1000 DPI'),
(2, 'Cantidad de botones', '3'),
(2, 'Compatibilidad', 'Windows, macOS y Linux'),

(3, 'RAM', '32 GB'),
(3, 'CPU', 'Intel Core i7 14G'),
(3, 'SSD', '1000 GB'),
(3, 'Gráfica', '3060 TI'),
(3, 'Pantalla', '24 pulgadas');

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
