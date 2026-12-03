-- =============================================================
-- Ejercicio 12: Duplicados con ROW_NUMBER()
-- Objetivo:  identificar exactamente qué filas sobran en
--            movimientos_core (no solo qué id está repetido).
-- Riesgo:    un movimiento duplicado en el core duplica el impacto
--            en el saldo; hay que saber qué fila eliminar.
-- Nota:      ROW_NUMBER() numera dentro de cada grupo (PARTITION BY).
--            nro = 1 es la fila original; nro > 1, la que sobra.
--            nro es un alias: no se puede usar en el WHERE de la
--            misma consulta, por eso se envuelve en una subconsulta
--            con nombre (AS numerados), que SQL Server exige.
--            Diferencia con 03_movimientos_duplicados.sql: GROUP BY +
--            HAVING dice QUÉ id se repite; ROW_NUMBER dice QUÉ FILA sobra.
-- Resultado: 1 fila (id_mov 1003, cuenta 105, -15000.00, nro 2).
-- =============================================================
SELECT id_mov, id_cuenta, monto, nro
FROM (
    SELECT id_mov, id_cuenta, monto,
        ROW_NUMBER() OVER (PARTITION BY id_mov ORDER BY id_mov) AS nro
    FROM movimientos_core
) AS numerados
WHERE nro > 1;
