-- =============================================================
-- Ejercicio 5: Transferencias a la misma cuenta
-- Objetivo:  encontrar transferencias cuyo origen y destino son
--            la misma cuenta.
-- Riesgo:    no tienen sentido de negocio; pueden inflar movimientos
--            o saltear controles. Falta una validación.
-- Resultado: 1 transferencia (id 9, cuenta 101 -> 101, 5000.00).
-- =============================================================
SELECT id_transferencia, cuenta_origen, cuenta_destino, monto
FROM transferencias
WHERE cuenta_origen = cuenta_destino;
