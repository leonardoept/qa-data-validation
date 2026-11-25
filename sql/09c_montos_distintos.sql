-- =============================================================
-- Ejercicio 9c: Movimientos con monto distinto
-- Objetivo:  detectar movimientos que están en batch y core pero
--            con monto diferente.
-- Riesgo:    el cliente ve un importe que no corresponde (error de
--            carga, de conversión o de redondeo en el proceso).
-- Resultado: OK si no devuelve filas. Cada fila muestra el id_mov
--            y los dos montos para comparar.
-- =============================================================
SELECT b.id_mov, b.monto AS monto_batch, m.monto AS monto_core
FROM archivo_batch b
JOIN movimientos_core m ON b.id_mov = m.id_mov
WHERE b.monto <> m.monto;
