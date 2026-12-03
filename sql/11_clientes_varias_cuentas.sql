-- =============================================================
-- Ejercicio 7: Clientes con más de una cuenta
-- Objetivo:  listar los clientes que tienen más de una cuenta.
-- Riesgo:    no es un defecto en sí; es un chequeo exploratorio para
--            validar reglas de negocio (ej.: límite de cuentas por
--            cliente) y detectar altas duplicadas.
-- Nota:      WHERE filtra filas (antes del GROUP BY); HAVING filtra
--            grupos (después). En HAVING va COUNT(*), no el alias.
-- Resultado: cliente 1 (2 cuentas) y cliente 5 (2 cuentas).
-- =============================================================
SELECT id_cliente, COUNT(*) AS cantidad_cuentas
FROM cuentas
GROUP BY id_cliente
HAVING COUNT(*) > 1;
