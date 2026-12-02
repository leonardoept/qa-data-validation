-- =============================================================
-- Validación 1: Conciliación de totales (batch vs core)
-- Objetivo:  comparar cantidad de registros y suma de montos entre
--            el archivo batch recibido y lo cargado en el core.
-- Riesgo:    si el core no refleja el batch, los saldos de los
--            clientes quedan mal (plata de más o de menos).
-- Resultado: OK si ambas filas tienen igual cantidad Y igual total.
--            Si la cantidad coincide pero el total no, hay registros
--            faltantes, duplicados o con monto distinto: contar
--            registros NO alcanza para conciliar.
-- =============================================================
SELECT 'archivo_batch'    AS tabla, COUNT(*) AS registros, SUM(monto) AS total FROM archivo_batch
UNION ALL
SELECT 'movimientos_core' AS tabla, COUNT(*) AS registros, SUM(monto) AS total FROM movimientos_core;
