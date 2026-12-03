-- =============================================================
-- Ejercicio 2: Clientes sin cuentas
-- Objetivo:  encontrar clientes que no tienen ninguna cuenta.
-- Riesgo:    un cliente sin cuenta puede indicar un alta incompleta
--            o una migración que no cargó sus cuentas.
-- Resultado: 1 cliente sin cuentas (Diego Sosa, id 4).
-- =============================================================
SELECT c.id_cliente, c.nombre
FROM clientes c
LEFT JOIN cuentas cu ON c.id_cliente = cu.id_cliente
WHERE cu.id_cuenta IS NULL;
