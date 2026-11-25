-- =============================================================
-- 00_setup.sql
-- Base de datos ficticia de un banco para practicar validación
-- de datos con SQL. Incluye defectos INTENCIONALES que los
-- ejercicios deben detectar. Motor: SQL Server.
-- Tablas:
--   clientes          clientes del banco
--   cuentas           cuentas de cada cliente (puede tener varias o ninguna)
--   transferencias    transferencias entre cuentas (APROBADA / RECHAZADA)
--   archivo_batch     ORIGEN: movimientos del archivo batch nocturno
--   movimientos_core  DESTINO: lo cargado en el sistema central (core)
-- =============================================================

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre     VARCHAR(50),
    dni        VARCHAR(10),
    fecha_alta DATE
);
CREATE TABLE cuentas (
    id_cuenta  INT PRIMARY KEY,
    id_cliente INT,
    tipo       VARCHAR(20),
    moneda     CHAR(3),
    saldo      DECIMAL(12,2),
    estado     VARCHAR(10)
);
CREATE TABLE transferencias (
    id_transferencia INT PRIMARY KEY,
    cuenta_origen    INT,
    cuenta_destino   INT,
    monto            DECIMAL(12,2),
    fecha            DATE,
    estado           VARCHAR(12)
);
CREATE TABLE archivo_batch (
    id_mov    INT,
    id_cuenta INT,
    fecha     DATE,
    monto     DECIMAL(12,2)
);
CREATE TABLE movimientos_core (
    id_mov    INT,
    id_cuenta INT,
    fecha     DATE,
    monto     DECIMAL(12,2)
);
INSERT INTO clientes VALUES
(1, 'Ana Gómez',   '30111222', '2020-03-15'),
(2, 'Bruno Díaz',  '28333444', '2019-07-01'),
(3, 'Carla Ruiz',  '35555666', '2022-11-20'),
(4, 'Diego Sosa',  '40777888', '2023-05-10'),
(5, 'Elena Paz',   '31999000', '2021-01-05');
INSERT INTO cuentas VALUES
(101, 1, 'Caja de ahorro',   'ARS', 150000.00, 'ACTIVA'),
(102, 1, 'Caja de ahorro',   'USD',   1200.00, 'ACTIVA'),
(103, 2, 'Caja de ahorro',   'ARS',  80000.00, 'ACTIVA'),
(104, 3, 'Caja de ahorro',   'ARS',  -2500.00, 'ACTIVA'),
(105, 5, 'Cuenta corriente', 'ARS', 300000.00, 'ACTIVA'),
(106, 5, 'Caja de ahorro',   'ARS',      0.00, 'CERRADA');
INSERT INTO transferencias VALUES
(1, 101, 103,  20000.00, '2026-11-10', 'APROBADA'),
(2, 103, 105,  15000.00, '2026-11-10', 'APROBADA'),
(3, 105, 101,  50000.00, '2026-11-11', 'APROBADA'),
(4, 101, 999,  10000.00, '2026-11-11', 'APROBADA'),
(5, 103, 104,  -3000.00, '2026-11-12', 'APROBADA'),
(6, 105, 106,   7000.00, '2026-11-12', 'APROBADA'),
(7, 101, 105,  25000.00, '2026-11-13', 'RECHAZADA'),
(8, 105, 103,  12000.00, '2026-11-13', 'APROBADA'),
(9, 101, 101,   5000.00, '2026-11-14', 'APROBADA');
INSERT INTO archivo_batch VALUES
(1001, 101, '2026-11-18', -20000.00),
(1002, 103, '2026-11-18',  20000.00),
(1003, 105, '2026-11-18', -15000.00),
(1004, 103, '2026-11-18',  15000.00),
(1005, 101, '2026-11-18',  -8000.00);
INSERT INTO movimientos_core VALUES
(1001, 101, '2026-11-18', -20000.00),
(1002, 103, '2026-11-18',  20000.00),
(1003, 105, '2026-11-18', -15000.00),
(1003, 105, '2026-11-18', -15000.00),
(1004, 103, '2026-11-18',   1500.00);
