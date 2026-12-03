-- =============================================================
-- Ejercicio 11: Transferencias por encima del promedio (subconsulta)
-- Objetivo:  listar las transferencias cuyo monto supera el promedio
--            de todas las transferencias.
-- Riesgo:    detectar montos atípicos que merecen revisión.
-- Nota:      la subconsulta entre paréntesis se ejecuta primero.
--            Tip: correrla sola (SELECT AVG(monto) FROM transferencias)
--            para verificar el número intermedio: 15666.67.
--            El promedio incluye la RECHAZADA y el -3000 inválido:
--            en un caso real conviene filtrar antes de promediar.
-- Resultado: 3 transferencias (ids 1, 3 y 7).
-- =============================================================
SELECT id_transferencia, monto
FROM transferencias
WHERE monto > (SELECT AVG(monto) FROM transferencias);
