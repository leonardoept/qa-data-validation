-- =============================================================
-- Ejercicio 4: Transferencias con monto inválido
-- Objetivo:  encontrar transferencias con monto cero o negativo.
-- Riesgo:    si el sistema aceptó un monto <= 0, falta una
--            validación en el ingreso de datos.
-- Resultado: 1 transferencia (id 5, monto -3000.00).
-- =============================================================
SELECT t.id_transferencia, t.monto
FROM transferencias t
WHERE t.monto <= 0;
