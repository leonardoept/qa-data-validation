-- =============================================================
-- Validación 3: Movimientos duplicados en el core
-- Objetivo:  detectar movimientos cargados más de una vez en el core.
-- Riesgo:    un duplicado aplica dos veces el mismo débito o crédito:
--            el cliente pierde (o gana) plata que no corresponde.
-- Resultado: OK si no devuelve filas. Cada fila es un id_mov
--            duplicado y la cantidad de veces que aparece.
-- =============================================================
SELECT id_mov, COUNT(*) AS veces
FROM movimientos_core
GROUP BY id_mov
HAVING COUNT(*) > 1;
