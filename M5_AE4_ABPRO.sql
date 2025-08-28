-- Active: 1755744267921@@127.0.0.1@3306@libreria_db

-- EJERCICIO M5_AE4_ABPRO
--iNTEGRANTES:
-- Linwi Vargas
-- Natalia Rodríguez
-- Álvaro Ortega



-- CREA LA BASE DE DATOS
CREATE DATABASE libreria_db;
USE libreria_db;

-- CREA LAS TABLAS
CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_cliente VARCHAR(100) NOT NULL,
    correo_cliente VARCHAR(100) NOT NULL,
    telefono_cliente VARCHAR(15) NOT NULL,
    direccion_cliente VARCHAR(255) NOT NULL
);

CREATE TABLE Libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo_libro VARCHAR(250) NOT NULL,
    autor_libro VARCHAR(100) NOT NULL,
    precio_libro DECIMAL(10, 2) NOT NULL,
    cantidad_disponible INT NOT NULL,
    categoria_libro VARCHAR(50) NOT NULL
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha_pedido DATE NOT NULL,
    total_pedido DECIMAL(10, 2) NOT NULL,
    estado_pedido VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

CREATE TABLE Detalles_Pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_libro INT,
    cantidad_libro INT NOT NULL,
    precio_libro DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_libro) REFERENCES Libros(id_libro)
);

CREATE TABLE Pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    fecha_pago DATE NOT NULL,
    monto_pago DECIMAL(10, 2) NOT NULL,
    metodo_pago VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
);


-- PERMITE VALORES NUMÉRICOS DE 10 DÍGITOS
ALTER TABLE Clientes MODIFY telefono_cliente INT;

-- GARANTIZA QUE EL CORREO ELECTRÓNICO SEA ÚNICO
ALTER TABLE Clientes ADD CONSTRAINT UNIQUE (correo_cliente);

-- ASEGURA QUE LA CANTIDAD DISPONIBLE NO SEA NEGATIVA
ALTER TABLE Libros ADD CHECK (cantidad_disponible >= 0);

-- PERMITE VALORES NUMÉRICOS DE 20 DÍGITOS
ALTER TABLE Clientes MODIFY telefono_cliente VARCHAR(20);

-- PERMITE PRECIO CON TRES DECIMALES
ALTER TABLE Libros MODIFY precio_libro DECIMAL(10, 3);

-- AGREGA UNA COLUMNA PARA FECHA DE CONFIRMACIÓN DE PAGO
ALTER TABLE Pagos ADD COLUMN fecha_confirmacion DATE;

-- ELIMINA LOS DETALLES DE PEDIDOS ASOCIADOS A PEDIDOS ENTREGADOS Y LUEGO ELIMINA LA TABLA DETALLES_PEDIDO
DELETE FROM Detalles_Pedido
WHERE id_pedido IN (
    SELECT id_pedido
    FROM Pedidos
    WHERE estado_pedido = 'Entregado'
);
DROP TABLE Detalles_Pedido;

-- ELIMINA LA TABLA PAGOS
DROP TABLE Pagos;

-- TRUNCAR LA TABLA PEDIDOS
TRUNCATE TABLE Pedidos;
