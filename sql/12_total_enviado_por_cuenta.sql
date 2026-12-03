-- =============================================================
-- Ejercicio 8: Total enviado por cuenta
-- Objetivo:  sumar cuánto envió cada cuenta en transferencias
--            aprobadas, de mayor a menor.
-- Riesgo:    permite detectar cuentas con movimientos fuera de lo
--            normal (posible fraude o error de carga).
-- Nota:      el total de la 103 incluye el monto inválido de -3000
--            (ejercicio 4): validar la calidad de los datos antes
--            de armar reportes.
-- Resultado: 105 = 69000, 101 = 35000, 103 = 12000.
-- =============================================================
SELECT cuenta_origen, SUM(monto) AS total_enviado
FROM transferencias
WHERE estado = 'APROBADA'
GROUP BY cuenta_origen
ORDER BY total_enviado DESC;
