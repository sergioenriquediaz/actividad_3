-- ======================================================================
-- Taller práctico – Sentencias SQL DDL, DML y DQL
-- Base de datos: TiendaTecnologiaBD  ·  Motor: MySQL 8 (MySQL Workbench)
-- Script de solución final: DDL + DML + DQL (ejercicios 1 a 20)
-- Ejecutar UNA sola vez sobre una base de datos limpia.
-- Si necesita repetirlo, ejecute antes: DROP DATABASE IF EXISTS TiendaTecnologiaBD;
-- ======================================================================

-- ======================================================================
-- Nivel 1. DDL – Modelo de estructura básica
-- ======================================================================

-- Ejercicio 1. Crear la base de datos TiendaTecnologiaBD (sin error si ya existe)
CREATE DATABASE IF NOT EXISTS TiendaTecnologiaBD
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

-- Ejercicio 2. Seleccionar la base de datos para trabajar sobre ella
USE TiendaTecnologiaBD;

-- Ejercicio 3. Crear la tabla Categoria
CREATE TABLE IF NOT EXISTS Categoria (
    CategoriaID     INT          NOT NULL AUTO_INCREMENT,
    NombreCategoria VARCHAR(60)  NOT NULL,
    Descripcion     VARCHAR(150),
    CONSTRAINT PK_Categoria PRIMARY KEY (CategoriaID)
);

-- Ejercicio 4. Crear la tabla Producto con clave foránea hacia Categoria
CREATE TABLE IF NOT EXISTS Producto (
    ProductoID     INT            NOT NULL AUTO_INCREMENT,
    NombreProducto VARCHAR(100)   NOT NULL,
    Marca          VARCHAR(50),
    Precio         DECIMAL(10,2)  NOT NULL,
    Stock          INT            NOT NULL DEFAULT 0,
    CategoriaID    INT            NOT NULL,
    CONSTRAINT PK_Producto PRIMARY KEY (ProductoID),
    CONSTRAINT FK_Producto_Categoria FOREIGN KEY (CategoriaID)
        REFERENCES Categoria (CategoriaID)
);

-- ======================================================================
-- Nivel 2. DML – Datos básicos
-- ======================================================================

-- Ejercicio 5. Insertar cinco categorías
INSERT INTO Categoria (NombreCategoria, Descripcion) VALUES
    ('Computadores',   'Equipos portátiles y de escritorio para hogar y oficina'),
    ('Periféricos',    'Dispositivos de entrada y salida como mouse, teclados y audífonos'),
    ('Almacenamiento', 'Memorias USB, discos duros y unidades de estado sólido'),
    ('Telefonía',      'Teléfonos celulares y accesorios de comunicación'),
    ('Redes',          'Routers, switches y equipos de conectividad');

-- Ejercicio 6. Insertar ocho productos asociados a categorías existentes
INSERT INTO Producto (NombreProducto, Marca, Precio, Stock, CategoriaID) VALUES
    ('Computador portátil IdeaPad 3',        'Lenovo',    2450000.00,  8, 1),
    ('Computador de escritorio OptiPlex 3000', 'Dell',    3100000.00,  5, 1),
    ('Mouse inalámbrico M170',               'Logitech',    55000.00, 40, 2),
    ('Teclado alámbrico K120',               'Logitech',    65000.00, 25, 2),
    ('Memoria USB 64GB',                     'Kingston',    35000.00, 60, 3),
    ('Disco duro externo 1TB',               'Seagate',    280000.00, 12, 3),
    ('Celular Galaxy A15',                   'Samsung',    750000.00, 15, 4),
    ('Router Archer C6',                     'TP-Link',    189000.00,  6, 5);

-- MySQL Workbench trae activo el "safe update mode", que bloquea UPDATE/DELETE
-- filtrados por una columna que no es clave (Error 1175). Se desactiva solo
-- para los ejercicios 7 a 9 y se vuelve a activar al final.
SET SQL_SAFE_UPDATES = 0;

-- Ejercicio 7. Modificar el precio de 'Mouse inalámbrico M170' a $70.000
UPDATE Producto
SET Precio = 70000.00
WHERE NombreProducto = 'Mouse inalámbrico M170';

-- Ejercicio 8. Actualizar el stock de 'Router Archer C6' a 10 unidades
UPDATE Producto
SET Stock = 10
WHERE NombreProducto = 'Router Archer C6';

-- Ejercicio 9. Eliminar el producto 'Memoria USB 64GB'
DELETE FROM Producto
WHERE NombreProducto = 'Memoria USB 64GB';

SET SQL_SAFE_UPDATES = 1;

-- ======================================================================
-- Nivel 3. DQL – Consultas básicas
-- ======================================================================

-- Ejercicio 10. Consultar todos los registros de la tabla Categoria
SELECT * FROM Categoria;

-- Ejercicio 11. Consultar todos los productos registrados
SELECT * FROM Producto;

-- Ejercicio 12. Mostrar solo el nombre, la marca y el precio de los productos
SELECT NombreProducto, Marca, Precio
FROM Producto;

-- Ejercicio 13. Productos con precio superior a $200.000
SELECT * FROM Producto
WHERE Precio > 200000;

-- Ejercicio 14. Productos con stock menor o igual a 10 unidades
SELECT * FROM Producto
WHERE Stock <= 10;

-- Ejercicio 15. Productos de la marca 'Logitech'
SELECT * FROM Producto
WHERE Marca = 'Logitech';

-- Ejercicio 16. Productos con precio entre $100.000 y $1.000.000
SELECT * FROM Producto
WHERE Precio BETWEEN 100000 AND 1000000;

-- Ejercicio 17. Productos cuyo nombre comienza por la letra 'C'
SELECT * FROM Producto
WHERE NombreProducto LIKE 'C%';

-- Ejercicio 18. Productos ordenados por precio de menor a mayor
SELECT * FROM Producto
ORDER BY Precio ASC;

-- Ejercicio 19. Productos ordenados por stock de mayor a menor
SELECT * FROM Producto
ORDER BY Stock DESC;

-- Ejercicio 20. Productos de las categorías con CategoriaID 1 o 2
SELECT * FROM Producto
WHERE CategoriaID IN (1, 2);
