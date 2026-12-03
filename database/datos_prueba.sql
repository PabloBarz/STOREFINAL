-- Catalogo ficticio de prueba: 15 productos.
-- Ejecutar una sola vez sobre tablas vacias o despues de limpiar los datos.
-- Los IDs se especifican manualmente para relacionar las especificaciones facilmente.

USE STOREFINAL;
SET NAMES utf8mb4;

START TRANSACTION;

-- =====================================================
-- 1. INSERT GLOBAL DE PRODUCTOS
-- =====================================================

INSERT INTO productos
(id, categoria, marca, modelo, descripcion, garantia, stock, metodopago, precio, disponible, fotografia)
VALUES
(1, 'Laptops', 'Aurea', 'Aula 14', 'Laptop ligera para clases y videollamadas.', '12 meses', 12, 'visa', 1499.00, TRUE, '/img/productos/1_laptop_asus_aula14.webp'),
(2, 'Laptops', 'Nexo', 'Oficina Pro', 'Laptop para programacion y multitarea.', '24 meses', 4, 'efectivo', 3299.00, TRUE, '/img/productos/2_laptop_nexo_oficinapro.webp'),
(3, 'Laptops', 'Orbita', 'Vector 16', 'Laptop gamer con graficos dedicados.', '24 meses', 3, 'visa', 4899.00, TRUE, '/img/productos/3_laptop_orbita_vector16.webp'),
(4, 'Monitores', 'Aurea', 'Vista 24', 'Monitor para clases y oficina.', '24 meses', 12, 'visa', 449.00, TRUE, '/img/productos/4_monitor_aurea_vista24.jpeg'),
(5, 'Monitores', 'Orbita', 'Curvo 32', 'Monitor gamer curvo de alta frecuencia.', '24 meses', 3, 'visa', 1299.00, TRUE, '/img/productos/5_monitor_orbita_curvo32.webp'),
(6, 'Audifonos', 'Sonora', 'Aire Mini', 'Audifonos inalambricos con estuche de carga.', '12 meses', 18, 'visa', 99.90, TRUE, '/img/productos/6_audifono_sonora_airemini.jpeg'),
(7, 'Audifonos', 'Orbita', 'Voz USB', 'Audifonos gamer con microfono para juegos en linea.', '12 meses', 11, 'visa', 159.00, TRUE, '/img/productos/7_audifono_orbita_vozusb.jpeg'),
(8, 'Teclados', 'Nexo', 'Escribe 100', 'Teclado de oficina con bloque numerico.', '12 meses', 15, 'visa', 59.90, TRUE, '/img/productos/8_teclado_nexo_escribe100.jpeg'),
(9, 'Teclados', 'Orbita', 'Pulso 75', 'Teclado mecanico compacto para juegos.', '12 meses', 8, 'efectivo', 199.00, TRUE, '/img/productos/9_teclado_orbita_pulso75.webp'),
(10, 'Mouse', 'Nexo', 'Punto USB', 'Mouse optico con cable para uso diario.', '12 meses', 24, 'efectivo', 29.90, TRUE, '/img/productos/10_mouse_nexo_puntousb.jpeg'),
(11, 'Mouse', 'Nexo', 'Punto Air', 'Mouse inalambrico silencioso.', '12 meses', 13, 'visa', 69.90, TRUE, '/img/productos/11_mouse_nexo_puntoair.jpeg'),
(12, 'Almacenamiento', 'Bitera', 'Bolsillo 500', 'Unidad SSD externa para copias de seguridad.', '24 meses', 9, 'visa', 229.00, TRUE, '/img/productos/12_almacenamiento_bitera_bolsillo500.webp'),
(13, 'Tablets', 'Aurea', 'Lienzo 10', 'Tablet para lectura y clases virtuales.', '12 meses', 6, 'efectivo', 749.00, TRUE, '/img/productos/13_tablet_aurea_lienzo10.webp'),
(14, 'Parlantes', 'Sonora', 'Ruta S', 'Parlante portatil resistente a salpicaduras.', '12 meses', 10, 'efectivo', 119.00, TRUE, '/img/productos/14_parlante_sonora_rutas.jpeg'),
(15, 'Camaras web', 'Nexo', 'Foco Pro', 'Camara web con enfoque automatico para presentaciones.', '12 meses', 6, 'visa', 179.00, TRUE, '/img/productos/15_camara_web_nexo_focopro.webp');

-- =====================================================
-- 2. INSERT GLOBAL DE ESPECIFICACIONES
--    Cada fila indica directamente el idproducto.
-- =====================================================

INSERT INTO especificaciones (idproducto, especificacion, valor)
VALUES
(1, 'Procesador', 'Intel Core i3'),
(1, 'Memoria RAM', '8 GB'),
(1, 'Almacenamiento', '256 GB SSD'),

(2, 'Procesador', 'Intel Core i7'),
(2, 'Memoria RAM', '32 GB'),
(2, 'Almacenamiento', '1 TB SSD'),

(3, 'Tarjeta grafica', 'GeForce RTX 4060'),
(3, 'Memoria RAM', '16 GB'),
(3, 'Frecuencia de pantalla', '165 Hz'),

(4, 'Pantalla', '23.8 pulgadas'),
(4, 'Resolucion', '1920 x 1080'),
(4, 'Panel', 'IPS'),

(5, 'Pantalla', '31.5 pulgadas'),
(5, 'Frecuencia', '165 Hz'),
(5, 'Curvatura', '1500R'),

(6, 'Formato', 'Intraaural'),
(6, 'Conexion', 'Bluetooth 5.3'),
(6, 'Autonomia por carga', '6 horas'),

(7, 'Conexion', 'USB-A'),
(7, 'Microfono', 'Abatible'),
(7, 'Longitud del cable', '2 m'),

(8, 'Distribucion', 'Espanol latinoamericano'),
(8, 'Mecanismo', 'Membrana'),
(8, 'Conexion', 'USB-A'),

(9, 'Formato', '75 %'),
(9, 'Interruptores', 'Lineales'),
(9, 'Conexion', 'USB-C'),

(10, 'Resolucion', '1200 DPI'),
(10, 'Botones', '3'),
(10, 'Conexion', 'USB-A'),

(11, 'Resolucion', '1600 DPI'),
(11, 'Botones', '5'),
(11, 'Conexion', 'Receptor USB de 2.4 GHz'),

(12, 'Capacidad', '500 GB'),
(12, 'Interfaz', 'USB 3.2 Gen 2'),
(12, 'Lectura maxima', '1000 MB/s'),

(13, 'Pantalla', '10.1 pulgadas'),
(13, 'Memoria RAM', '4 GB'),
(13, 'Almacenamiento', '64 GB'),

(14, 'Potencia', '10 W'),
(14, 'Proteccion', 'IPX5'),
(14, 'Autonomia', '12 horas'),

(15, 'Resolucion', '1920 x 1080'),
(15, 'Velocidad', '60 fps'),
(15, 'Enfoque', 'Automatico');

COMMIT;

-- =====================================================
-- 3. CONSULTAS DE VERIFICACION
-- =====================================================

SELECT id, categoria, marca, modelo, precio, stock, metodopago, disponible
FROM productos
WHERE id BETWEEN 1 AND 15
ORDER BY id;

SELECT idproducto, especificacion, valor
FROM especificaciones
WHERE idproducto BETWEEN 1 AND 15
ORDER BY idproducto, id;

-- Resultado esperado: 15 productos y 45 especificaciones.
