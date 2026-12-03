-- =============================================================
-- Ejercicio 1: Transferencias por estado
-- Objetivo:  contar cuántas transferencias hay de cada estado.
-- Riesgo:    es el primer chequeo de una carga: si los totales por
--            estado no coinciden con lo esperado, falta o sobra info.
-- Resultado: APROBADA 8, RECHAZADA 1.
-- =============================================================
SELECT estado, COUNT(*) AS cantidad
FROM transferencias
GROUP BY estado;
