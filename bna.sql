CREATE SCHEMA bna;
USE bna;

CREATE TABLE Clientes ( 
id_cliente INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL,
apellido VARCHAR(50) NOT NULL,
dni CHAR(8) NOT NULL UNIQUE,
email VARCHAR(100) NOT NULL,
celular VARCHAR(20) NOT NULL
);

CREATE TABLE Actividad (
id_actividad INT AUTO_INCREMENT PRIMARY KEY,
descripcion VARCHAR(50) NOT NULL
);

INSERT INTO Actividad (descripcion) VALUES 
('Relacion de dependencia'),
('Monotributista'),
('Responsable inscripto');

CREATE TABLE Bcra ( -- BCRA
id_bcra INT AUTO_INCREMENT PRIMARY KEY,
situacion VARCHAR(20) NOT NULL
);

INSERT INTO Bcra (situacion) VALUES
('Situacion 1'),
('Situacion 2'),
('Situacion 3'),
('Situacion 4'),
('Situacion 5');

CREATE TABLE Productos ( 
id_producto INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL
);

INSERT INTO Productos (nombre) VALUES
('Prestamo'),
('Tarjeta de credito'),
('Plazo Fijo');

CREATE TABLE Clientes_Productos ( 
id_cliente INT,
id_producto INT,
fecha_alta DATE,
PRIMARY KEY (id_cliente, id_producto),
FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

ALTER TABLE Clientes   
ADD COLUMN id_actividad INT,
ADD FOREIGN KEY (id_actividad) REFERENCES Actividad (id_actividad);

ALTER TABLE Clientes 
ADD COLUMN id_bcra INT,
ADD FOREIGN KEY (id_bcra) REFERENCES Bcra (id_bcra); 

-- ===================================================================================
-- BASE DE CLIENTES 
-- ===================================================================================
INSERT INTO Clientes (nombre, apellido, dni, email, celular, id_actividad, id_bcra)
VALUES 
('Juan', 'Pérez', '12345678', 'juanperez@mail.com', '1122334455', 1, 1),
('María', 'López', '23456789', 'marialopez@mail.com', '1199887766', 2, 2),
('Carlos', 'García', '34567890', 'carlosg@mail.com', '1177554433', 3, 1),
('Lucía', 'Fernández', '45678901', 'luciaf@mail.com', '1166443322', 1, 3),
('Martín', 'Sánchez', '56789012', 'martins@mail.com', '1155332211', 2, 1),
('Sofía', 'Martínez', '67890123', 'sofia.martinez@mail.com', '1144556677', 1, 2),
('Diego', 'Ruiz', '78901234', 'diego.ruiz@mail.com', '1133445566', 2, 1),
('Valentina', 'Gómez', '89012345', 'valentina.gomez@mail.com', '1177665544', 3, 4),
('Mateo', 'Torres', '90123456', 'mateo.torres@mail.com', '1188997766', 1, 1),
('Camila', 'Romero', '11223344', 'camila.romero@mail.com', '1122113344', 2, 3),
('Agustín', 'Silva', '22334455', 'agustin.silva@mail.com', '1199223344', 1, 2),
('Florencia', 'Acosta', '33445566', 'florencia.acosta@mail.com', '1166778899', 3, 5),
('Tomás', 'Herrera', '44556677', 'tomas.herrera@mail.com', '1133557799', 2, 1),
('Julieta', 'Mendoza', '55667788', 'julieta.mendoza@mail.com', '1144665588', 1, 3),
('Lautaro', 'Vega', '66778899', 'lautaro.vega@mail.com', '1122994455', 3, 2),
('Martina', 'Castro', '77889900', 'martina.castro@mail.com', '1155993377', 2, 1),
('Nicolás', 'Ortiz', '88990011', 'nicolas.ortiz@mail.com', '1177445566', 1, 4),
('Carolina', 'Flores', '99001122', 'carolina.flores@mail.com', '1188332211', 3, 1),
('Gabriel', 'Morales', '10111213', 'gabriel.morales@mail.com', '1199112233', 2, 5),
('Antonella', 'Paz', '12131415', 'antonella.paz@mail.com', '1144332211', 1, 2);

INSERT INTO clientes_productos (id_cliente, id_producto, fecha_alta)
VALUES 
(1, 1, '2025-09-04'),
(1, 2, '2025-09-04'),
(2, 3, '2025-09-04'),
(3, 2, '2025-09-04'),
(3, 3, '2025-09-04');
-- ===================================================================================
-- VIEWS =>
-- ===================================================================================
-- Views para informes crediticios:

CREATE VIEW v_cliente_actividad_bcra AS 
SELECT
	c.id_cliente AS IDcliente,
    c.nombre AS Nombre,
    c.apellido AS Apellido,
    a.descripcion AS ActividadCliente
FROM clientes c
JOIN actividad a
	ON a.id_actividad = c.id_actividad
JOIN bcra b
	ON b.id_bcra = c.id_bcra;
    
-- Views datos de cliente:

CREATE VIEW v_datosDelCliente AS
SELECT
	c.id_cliente,
    dni,
    CONCAT(c.nombre,' ', c.apellido) AS cliente,
    c.email,
    c.celular
FROM clientes c;

-- Views productos/consumos del cliente:

CREATE VIEW v_productosDelCliente AS
SELECT
	c.id_cliente,
    CONCAT(c.nombre,' ',c.apellido) AS cliente,
    p.nombre AS producto,
    cp.fecha_alta
FROM clientes_productos cp
INNER JOIN clientes c
	ON cp.id_cliente = c.id_cliente
INNER JOIN productos p
	ON cp.id_producto = p.id_producto;
    
-- Clientes con más de un producto:

CREATE VIEW v_clientes_varios_productos AS
SELECT
	c.id_cliente,
    CONCAT(c.nombre,' ',c.apellido) AS cliente,
	COUNT(cp.id_producto) AS cantidad_productos
FROM clientes c
INNER JOIN clientes_productos cp ON c.id_cliente = cp.id_cliente
GROUP BY c.id_cliente
HAVING COUNT(cp.id_producto) > 1;

SHOW TABLES;