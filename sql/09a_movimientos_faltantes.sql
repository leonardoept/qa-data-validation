-- =============================================================
-- Ejercicio 9a: Movimientos faltantes en el core
-- Objetivo:  listar los movimientos que vinieron en el archivo
--            batch pero NO se cargaron en el core.
-- Riesgo:    un movimiento que no se procesa deja el saldo del
--            cliente desactualizado (ej.: un débito que nunca se aplicó).
-- Resultado: OK si no devuelve filas. Cada fila es un faltante.
-- =============================================================
SELECT b.id_mov, b.id_cuenta, b.monto
FROM archivo_batch b
LEFT JOIN movimientos_core m ON b.id_mov = m.id_mov
WHERE m.id_mov IS NULL;
