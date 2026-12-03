-- =============================================================
-- Ejercicio 3: Transferencias a cuentas inexistentes
-- Objetivo:  encontrar transferencias cuya cuenta destino no existe
--            en la tabla cuentas.
-- Riesgo:    plata enviada a un destino inexistente: defecto grave
--            de integridad referencial.
-- Resultado: 1 transferencia (id 4, destino 999, monto 10000.00).
-- =============================================================
SELECT t.id_transferencia, t.cuenta_destino, t.monto
FROM transferencias t
LEFT JOIN cuentas cu ON t.cuenta_destino = cu.id_cuenta
WHERE cu.id_cuenta IS NULL;
