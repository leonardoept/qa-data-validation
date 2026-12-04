# 🏦 QA Data Validation – Validación de datos bancarios con SQL

[![SQL](https://github.com/leonardoept/qa-data-validation/actions/workflows/sql.yml/badge.svg)](https://github.com/leonardoept/qa-data-validation/actions/workflows/sql.yml)

Consultas SQL para validar la integridad de datos en un escenario bancario. Hay dos bloques:

1. **Conciliación batch vs. core:** comparar lo que llega en un **archivo batch nocturno** contra lo que quedó cargado en el **sistema central (core)** y encontrar cada diferencia.
2. **Validaciones de integridad:** detectar datos huérfanos, montos inválidos, transferencias incoherentes y duplicados en clientes, cuentas y transferencias.

Es el tipo de validación que hice en proyectos reales de QA de datos (procesos batch multipaís con SQL Server). Este repo la reproduce con **datos ficticios** y defectos intencionales.

Cada consulta tiene un encabezado con su **objetivo**, el **riesgo de negocio** que cubre y el **resultado esperado**.

## 🎯 Bloque 1: Conciliación batch vs. core

El archivo batch trae 5 movimientos y el core también tiene 5. La cantidad coincide, pero los totales no:

| Tabla | Registros | Total |
| --- | --- | --- |
| archivo_batch | 5 | -8.000,00 |
| movimientos_core | 5 | -28.500,00 |

Contar registros no alcanza para conciliar: hay que bajar al detalle.

| Archivo | Qué valida | Defecto encontrado |
| --- | --- | --- |
| `01_conciliacion_totales.sql` | Cantidad y suma de montos entre batch y core | Misma cantidad, distinto total (diferencia de 20.500) |
| `02_movimientos_faltantes.sql` | Movimientos del batch que no llegaron al core | 1005: débito de -8.000 sin aplicar |
| `03_movimientos_duplicados.sql` | Movimientos cargados más de una vez en el core | 1003: débito de -15.000 aplicado 2 veces |
| `04_montos_distintos.sql` | Movimientos con monto diferente entre batch y core | 1004: 15.000 en el batch, 1.500 en el core |
| `16_duplicados_row_number.sql` | Qué fila exacta sobra en el core | La segunda copia del 1003 (la que habría que eliminar) |

Los tres defectos explican toda la diferencia: +8.000 − 15.000 − 13.500 = **−20.500**.

## 🔍 Bloque 2: Validaciones de integridad

| Archivo | Qué valida | Resultado |
| --- | --- | --- |
| `05_transferencias_por_estado.sql` | Cantidad de transferencias por estado | APROBADA 8, RECHAZADA 1 |
| `06_clientes_sin_cuentas.sql` | Clientes dados de alta sin ninguna cuenta | Cliente 4 (alta incompleta) |
| `07_transferencias_cuenta_inexistente.sql` | Transferencias a una cuenta que no existe | Transferencia 4 → cuenta 999 (10.000) |
| `08_montos_invalidos.sql` | Transferencias con monto cero o negativo | Transferencia 5 (-3.000) |
| `09_transferencias_misma_cuenta.sql` | Transferencias con origen igual a destino | Transferencia 9 (101 → 101) |
| `10_transferencias_cuenta_cerrada.sql` | Transferencias a cuentas con estado CERRADA | Transferencia 6 → cuenta 106 |
| `11_clientes_varias_cuentas.sql` | Clientes con más de una cuenta (chequeo exploratorio) | Clientes 1 y 5 |
| `12_total_enviado_por_cuenta.sql` | Total enviado por cuenta, de mayor a menor | 105 = 69.000 · 101 = 35.000 · 103 = 12.000 |
| `13_clasificar_montos_case.sql` | Categoría de cada monto (INVALIDO / BAJO / MEDIO / ALTO) | 1 ALTO, 5 MEDIO, 2 BAJO, 1 INVALIDO |
| `14_transferencias_por_fecha.sql` | Transferencias en un rango de fechas | 4 transferencias entre el 11 y el 12/11 |
| `15_montos_sobre_promedio.sql` | Montos por encima del promedio | 3 transferencias (promedio 15.666,67) |

## 💡 Criterios de QA aplicados

- **Defecto vs. dato a revisar:** un cliente con 2 cuentas no es un error; una transferencia a una cuenta inexistente, sí.
- **Valores límite:** con la regla `< 10000`, un monto de 10.000 cae en MEDIO. Para probar esa regla: 9.999, 10.000 y 10.001.
- **Calidad antes de reportar:** el total de la cuenta 103 y el promedio general incluyen el monto inválido de -3.000. Un reporte confiable filtra primero los datos inválidos.
- **Depurar por partes:** cada subconsulta se ejecuta sola primero para verificar el valor intermedio.

## 🛠️ Tecnologías y técnicas

- SQL Server 2022 (T-SQL)
- `JOIN`, `LEFT JOIN ... IS NULL`, `UNION ALL`
- `GROUP BY` + `HAVING`, `COUNT`, `SUM`, `AVG`
- `CASE`, `BETWEEN`, `ORDER BY`
- Subconsultas y `ROW_NUMBER() OVER (PARTITION BY ...)`
- Docker y Docker Compose (healthcheck, volúmenes, servicios dependientes)
- GitHub Actions (CI)

## ▶️ Cómo ejecutarlo

### Opción 1: con Docker (recomendada)

Requisito: tener [Docker Desktop](https://www.docker.com/products/docker-desktop/) instalado y abierto.

```bash
docker compose up --abort-on-container-exit --exit-code-from validaciones
docker compose down
```

El primer comando levanta un **SQL Server 2022** en un contenedor, espera a que esté listo (healthcheck), ejecuta los 16 scripts en orden y muestra los resultados. Si algún script falla, el comando devuelve error. El segundo comando borra los contenedores, así la próxima ejecución arranca de cero.

### Opción 2: en un editor online

1. Abrí un editor de SQL Server (por ejemplo, OneCompiler en modo SQL Server, o SQL Server Management Studio).
2. Ejecutá `sql/00_setup.sql` para crear las tablas y los datos.
3. Ejecutá cada consulta de la carpeta `sql/`.

### En CI

El CI de GitHub Actions ejecuta todos los scripts en un SQL Server 2022 real en cada push, y falla si alguno tiene errores.

## 📁 Estructura

```
sql/
├── 00_setup.sql                              # tablas y datos ficticios
├── 01_conciliacion_totales.sql               # bloque 1: conciliación
├── 02_movimientos_faltantes.sql
├── 03_movimientos_duplicados.sql
├── 04_montos_distintos.sql
├── 05_transferencias_por_estado.sql          # bloque 2: integridad
├── 06_clientes_sin_cuentas.sql
├── 07_transferencias_cuenta_inexistente.sql
├── 08_montos_invalidos.sql
├── 09_transferencias_misma_cuenta.sql
├── 10_transferencias_cuenta_cerrada.sql
├── 11_clientes_varias_cuentas.sql
├── 12_total_enviado_por_cuenta.sql
├── 13_clasificar_montos_case.sql
├── 14_transferencias_por_fecha.sql
├── 15_montos_sobre_promedio.sql
└── 16_duplicados_row_number.sql
.github/workflows/sql.yml                     # CI: ejecuta los scripts sobre SQL Server 2022
docker-compose.yml                            # entorno local: SQL Server + validaciones en un comando
```

## 🔜 Próximos pasos

- Tests automatizados con Python + Pytest que ejecuten estas validaciones y verifiquen los resultados esperados.

## 👤 Autor

**Leonardo Pérez** – QA Engineer · [LinkedIn](https://www.linkedin.com/in/leonardopereztesterqa) · [GitHub](https://github.com/leonardoept)
