-- =============================================================
-- Ejercicio 9: Clasificar transferencias por monto (CASE)
-- Objetivo:  asignar una categoría a cada transferencia según su
--            monto: INVALIDO, BAJO, MEDIO o ALTO.
-- Riesgo:    las reglas por monto (doble aprobación, alertas de
--            fraude) se prueban sabiendo qué categoría corresponde.
-- Nota:      CASE evalúa en orden y se queda con la primera condición
--            que se cumple. Ojo con los bordes: 10000 cae en MEDIO
--            (no es < 10000). Son los casos de prueba clave.
-- Resultado: 1 ALTO (id 3), 5 MEDIO, 2 BAJO, 1 INVALIDO (id 5).
-- =============================================================
SELECT id_transferencia, monto,
    CASE
        WHEN monto <= 0     THEN 'INVALIDO'
        WHEN monto < 10000  THEN 'BAJO'
        WHEN monto < 30000  THEN 'MEDIO'
        ELSE 'ALTO'
    END AS categoria
FROM transferencias;
