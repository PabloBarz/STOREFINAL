-- Catálogo ficticio de prueba. Ejecutar una vez, después de crear las tablas.
-- Cada grupo vincula las especificaciones al ID generado para su producto.
USE STOREFINAL;
SET NAMES utf8mb4;

START TRANSACTION;

-- Aurea Aula 14
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Laptops', 'Aurea', 'Aula 14', 'Laptop ligera para clases y videollamadas.', '12 meses', 12, 'visa', 1499.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Procesador', 'Intel Core i3'),
    (LAST_INSERT_ID(), 'Memoria RAM', '8 GB'),
    (LAST_INSERT_ID(), 'Almacenamiento', '256 GB SSD');

-- Aurea Aula 15
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Laptops', 'Aurea', 'Aula 15', 'Laptop de estudio con pantalla amplia y teclado numérico.', '12 meses', 8, 'efectivo', 1799.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Procesador', 'Intel Core i5'),
    (LAST_INSERT_ID(), 'Memoria RAM', '8 GB'),
    (LAST_INSERT_ID(), 'Pantalla', '15.6 pulgadas');

-- Nexo Oficina 14
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Laptops', 'Nexo', 'Oficina 14', 'Laptop para documentos y trabajo remoto.', '24 meses', 7, 'visa', 2399.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Procesador', 'AMD Ryzen 5'),
    (LAST_INSERT_ID(), 'Memoria RAM', '16 GB'),
    (LAST_INSERT_ID(), 'Almacenamiento', '512 GB SSD');

-- Nexo Oficina Pro
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Laptops', 'Nexo', 'Oficina Pro', 'Laptop para programación y multitarea.', '24 meses', 4, 'efectivo', 3299.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Procesador', 'Intel Core i7'),
    (LAST_INSERT_ID(), 'Memoria RAM', '32 GB'),
    (LAST_INSERT_ID(), 'Almacenamiento', '1 TB SSD');

-- Orbita Vector 16
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Laptops', 'Orbita', 'Vector 16', 'Laptop gamer con gráficos dedicados.', '24 meses', 3, 'visa', 4899.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Tarjeta gráfica', 'GeForce RTX 4060'),
    (LAST_INSERT_ID(), 'Memoria RAM', '16 GB'),
    (LAST_INSERT_ID(), 'Frecuencia de pantalla', '165 Hz');

-- Orbita Mini 13
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Laptops', 'Orbita', 'Mini 13', 'Laptop compacta para viajes.', '12 meses', 0, 'efectivo', 1899.00, FALSE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Pantalla', '13.3 pulgadas'),
    (LAST_INSERT_ID(), 'Peso', '1.2 kg'),
    (LAST_INSERT_ID(), 'Almacenamiento', '256 GB SSD');

-- Aurea Vista 24
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Monitores', 'Aurea', 'Vista 24', 'Monitor para clases y oficina.', '24 meses', 12, 'visa', 449.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Pantalla', '23.8 pulgadas'),
    (LAST_INSERT_ID(), 'Resolución', '1920 x 1080'),
    (LAST_INSERT_ID(), 'Panel', 'IPS');

-- Aurea Vista 27
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Monitores', 'Aurea', 'Vista 27', 'Monitor de alta resolución para diseño.', '24 meses', 6, 'efectivo', 899.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Pantalla', '27 pulgadas'),
    (LAST_INSERT_ID(), 'Resolución', '2560 x 1440'),
    (LAST_INSERT_ID(), 'Panel', 'IPS');

-- Orbita Curvo 32
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Monitores', 'Orbita', 'Curvo 32', 'Monitor gamer curvo de alta frecuencia.', '24 meses', 3, 'visa', 1299.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Pantalla', '31.5 pulgadas'),
    (LAST_INSERT_ID(), 'Frecuencia', '165 Hz'),
    (LAST_INSERT_ID(), 'Curvatura', '1500R');

-- Nexo Portátil 15
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Monitores', 'Nexo', 'Portátil 15', 'Monitor portátil alimentado por USB-C.', '12 meses', 5, 'efectivo', 649.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Pantalla', '15.6 pulgadas'),
    (LAST_INSERT_ID(), 'Resolución', '1920 x 1080'),
    (LAST_INSERT_ID(), 'Conexión', 'USB-C');

-- Sonora Aire Mini
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Audífonos', 'Sonora', 'Aire Mini', 'Audífonos inalámbricos con estuche de carga.', '12 meses', 18, 'visa', 99.90, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Formato', 'Intraaural'),
    (LAST_INSERT_ID(), 'Conexión', 'Bluetooth 5.3'),
    (LAST_INSERT_ID(), 'Autonomía por carga', '6 horas');

-- Sonora Aire Pro
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Audífonos', 'Sonora', 'Aire Pro', 'Audífonos inalámbricos con cancelación de ruido.', '12 meses', 9, 'efectivo', 249.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Formato', 'Diadema'),
    (LAST_INSERT_ID(), 'Cancelación de ruido', 'Activa'),
    (LAST_INSERT_ID(), 'Autonomía', '30 horas');

-- Orbita Voz USB
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Audífonos', 'Orbita', 'Voz USB', 'Audífonos gamer con micrófono para juegos en línea.', '12 meses', 11, 'visa', 159.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Conexión', 'USB-A'),
    (LAST_INSERT_ID(), 'Micrófono', 'Abatible'),
    (LAST_INSERT_ID(), 'Longitud del cable', '2 m');

-- Nexo Cable 35
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Audífonos', 'Nexo', 'Cable 35', 'Audífonos con cable para llamadas.', '6 meses', 22, 'efectivo', 39.90, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Conexión', 'Jack de 3.5 mm'),
    (LAST_INSERT_ID(), 'Micrófono', 'En el cable'),
    (LAST_INSERT_ID(), 'Longitud del cable', '1.2 m');

-- Nexo Escribe 100
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Teclados', 'Nexo', 'Escribe 100', 'Teclado de oficina con bloque numérico.', '12 meses', 15, 'visa', 59.90, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Distribución', 'Español latinoamericano'),
    (LAST_INSERT_ID(), 'Mecanismo', 'Membrana'),
    (LAST_INSERT_ID(), 'Conexión', 'USB-A');

-- Orbita Pulso 75
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Teclados', 'Orbita', 'Pulso 75', 'Teclado mecánico compacto para juegos.', '12 meses', 8, 'efectivo', 199.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Formato', '75 %'),
    (LAST_INSERT_ID(), 'Interruptores', 'Lineales'),
    (LAST_INSERT_ID(), 'Conexión', 'USB-C');

-- Aurea Viaje 60
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Teclados', 'Aurea', 'Viaje 60', 'Teclado inalámbrico compacto para viajes.', '12 meses', 0, 'visa', 119.00, FALSE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Formato', '60 %'),
    (LAST_INSERT_ID(), 'Conexión', 'Bluetooth'),
    (LAST_INSERT_ID(), 'Alimentación', '2 pilas AAA');

-- Nexo Punto USB
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Mouse', 'Nexo', 'Punto USB', 'Mouse óptico con cable para uso diario.', '12 meses', 24, 'efectivo', 29.90, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Resolución', '1200 DPI'),
    (LAST_INSERT_ID(), 'Botones', '3'),
    (LAST_INSERT_ID(), 'Conexión', 'USB-A');

-- Nexo Punto Air
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Mouse', 'Nexo', 'Punto Air', 'Mouse inalámbrico silencioso.', '12 meses', 13, 'visa', 69.90, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Resolución', '1600 DPI'),
    (LAST_INSERT_ID(), 'Botones', '5'),
    (LAST_INSERT_ID(), 'Conexión', 'Receptor USB de 2.4 GHz');

-- Orbita Vector M8
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Mouse', 'Orbita', 'Vector M8', 'Mouse gamer con sensibilidad ajustable.', '24 meses', 7, 'efectivo', 139.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Resolución máxima', '16000 DPI'),
    (LAST_INSERT_ID(), 'Botones', '8'),
    (LAST_INSERT_ID(), 'Peso', '72 g');

-- Bitera Bolsillo 500
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Almacenamiento', 'Bitera', 'Bolsillo 500', 'Unidad SSD externa para copias de seguridad.', '24 meses', 9, 'visa', 229.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Capacidad', '500 GB'),
    (LAST_INSERT_ID(), 'Interfaz', 'USB 3.2 Gen 2'),
    (LAST_INSERT_ID(), 'Lectura máxima', '1000 MB/s');

-- Bitera Bolsillo 1000
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Almacenamiento', 'Bitera', 'Bolsillo 1000', 'Unidad SSD externa para fotos y videos.', '24 meses', 6, 'efectivo', 359.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Capacidad', '1 TB'),
    (LAST_INSERT_ID(), 'Interfaz', 'USB 3.2 Gen 2'),
    (LAST_INSERT_ID(), 'Lectura máxima', '1050 MB/s');

-- Bitera Flash 64
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Almacenamiento', 'Bitera', 'Flash 64', 'Memoria USB compacta para documentos.', '12 meses', 30, 'visa', 34.90, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Capacidad', '64 GB'),
    (LAST_INSERT_ID(), 'Conector', 'USB-A'),
    (LAST_INSERT_ID(), 'Interfaz', 'USB 3.2 Gen 1');

-- Aurea Lienzo 10
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Tablets', 'Aurea', 'Lienzo 10', 'Tablet para lectura y clases virtuales.', '12 meses', 6, 'efectivo', 749.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Pantalla', '10.1 pulgadas'),
    (LAST_INSERT_ID(), 'Memoria RAM', '4 GB'),
    (LAST_INSERT_ID(), 'Almacenamiento', '64 GB');

-- Aurea Lienzo 12
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Tablets', 'Aurea', 'Lienzo 12', 'Tablet para dibujo con lápiz incluido.', '24 meses', 4, 'visa', 1499.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Pantalla', '12 pulgadas'),
    (LAST_INSERT_ID(), 'Memoria RAM', '8 GB'),
    (LAST_INSERT_ID(), 'Almacenamiento', '256 GB');

-- Sonora Ruta S
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Parlantes', 'Sonora', 'Ruta S', 'Parlante portátil resistente a salpicaduras.', '12 meses', 10, 'efectivo', 119.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Potencia', '10 W'),
    (LAST_INSERT_ID(), 'Protección', 'IPX5'),
    (LAST_INSERT_ID(), 'Autonomía', '12 horas');

-- Sonora Estudio Duo
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Parlantes', 'Sonora', 'Estudio Duo', 'Par de parlantes de escritorio para audio estéreo.', '12 meses', 5, 'visa', 289.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Potencia total', '40 W'),
    (LAST_INSERT_ID(), 'Canales', '2.0'),
    (LAST_INSERT_ID(), 'Entrada', 'RCA y 3.5 mm');

-- Nexo Foco HD
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Cámaras web', 'Nexo', 'Foco HD', 'Cámara web para reuniones y clases.', '12 meses', 14, 'efectivo', 89.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Resolución', '1280 x 720'),
    (LAST_INSERT_ID(), 'Velocidad', '30 fps'),
    (LAST_INSERT_ID(), 'Micrófono', 'Integrado');

-- Nexo Foco Pro
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Cámaras web', 'Nexo', 'Foco Pro', 'Cámara web con enfoque automático para presentaciones.', '12 meses', 6, 'visa', 179.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Resolución', '1920 x 1080'),
    (LAST_INSERT_ID(), 'Velocidad', '60 fps'),
    (LAST_INSERT_ID(), 'Enfoque', 'Automático');

-- Enlace Casa AX
INSERT INTO productos (categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible)
VALUES ('Redes', 'Enlace', 'Casa AX', 'Router de doble banda para redes domésticas.', '24 meses', 7, 'efectivo', 269.00, TRUE);

INSERT INTO especificaciones (idproducto, especificacion, valor) VALUES
    (LAST_INSERT_ID(), 'Estándar', 'Wi-Fi 6'),
    (LAST_INSERT_ID(), 'Bandas', '2.4 y 5 GHz'),
    (LAST_INSERT_ID(), 'Puertos LAN', '4 Gigabit Ethernet');

COMMIT;
