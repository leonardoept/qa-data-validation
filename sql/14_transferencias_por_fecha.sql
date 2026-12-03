-- =============================================================
-- Ejercicio 10: Transferencias en un rango de fechas (BETWEEN)
-- Objetivo:  listar las transferencias hechas entre el 11/11/2026
--            y el 12/11/2026, ambos días incluidos.
-- Riesgo:    las validaciones bancarias son por período (cierre del
--            día, batch nocturno, reporte mensual); un rango mal
--            armado deja afuera o mete de más registros.
-- Nota:      BETWEEN incluye los dos extremos. Fechas en formato
--            'AAAA-MM-DD' y con comillas simples.
-- Resultado: 4 transferencias (ids 3, 4, 5 y 6).
-- =============================================================
SELECT id_transferencia, fecha, monto
FROM transferencias
WHERE fecha BETWEEN '2026-11-11' AND '2026-11-12';
