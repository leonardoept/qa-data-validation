-- =============================================================
-- Ejercicio 6: Transferencias a cuentas cerradas
-- Objetivo:  encontrar transferencias cuyo destino es una cuenta
--            con estado CERRADA.
-- Riesgo:    una cuenta cerrada no debería recibir dinero; el sistema
--            no valida el estado de la cuenta destino.
-- Resultado: 1 transferencia (id 6, destino 106, 7000.00, CERRADA).
-- =============================================================
SELECT t.id_transferencia, t.cuenta_destino, t.monto, cu.estado
FROM transferencias t
JOIN cuentas cu ON t.cuenta_destino = cu.id_cuenta
WHERE cu.estado = 'CERRADA';
