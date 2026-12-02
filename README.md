# 🏦 QA Data Validation – Conciliación bancaria con SQL

Consultas SQL para validar la integridad de datos en un escenario bancario: comparar lo que llega en un **archivo batch nocturno** contra lo que quedó cargado en el **sistema central (core)** y encontrar cada diferencia.

Es el tipo de validación que hice en proyectos reales de QA de datos (procesos batch multipaís con SQL Server). Este repo la reproduce con **datos ficticios** y defectos intencionales.

## 🎯 El escenario

El archivo batch trae 5 movimientos y el core también tiene 5. La cantidad coincide, pero los totales no:

| Tabla | Registros | Total |
| --- | --- | --- |
| archivo_batch | 5 | -8.000,00 |
| movimientos_core | 5 | -28.500,00 |

Contar registros no alcanza para conciliar: hay que bajar al detalle.

## ✅ Validaciones

| Archivo | Qué valida | Defecto encontrado |
| --- | --- | --- |
| `01_conciliacion_totales.sql` | Cantidad y suma de montos entre batch y core | Misma cantidad, distinto total (diferencia de 20.500) |
| `02_movimientos_faltantes.sql` | Movimientos del batch que no llegaron al core | 1005: débito de -8.000 sin aplicar |
| `03_movimientos_duplicados.sql` | Movimientos cargados más de una vez en el core | 1003: débito de -15.000 aplicado 2 veces |
| `04_montos_distintos.sql` | Movimientos con monto diferente entre batch y core | 1004: 15.000 en el batch, 1.500 en el core |

Los tres defectos explican toda la diferencia: +8.000 − 15.000 − 13.500 = **−20.500**.

Cada consulta tiene un encabezado con su **objetivo**, el **riesgo de negocio** que cubre y el **resultado esperado**.

## 🛠️ Tecnologías

- SQL Server (T-SQL)
- `UNION ALL`, `LEFT JOIN ... IS NULL`, `INNER JOIN`, `GROUP BY` + `HAVING`

## ▶️ Cómo ejecutarlo

1. Abrí un editor de SQL Server (por ejemplo, OneCompiler en modo SQL Server, o SQL Server Management Studio).
2. Ejecutá `sql/00_setup.sql` para crear las tablas y los datos.
3. Ejecutá cada consulta de la carpeta `sql/`.

El CI de GitHub Actions ejecuta todos los scripts en un SQL Server 2022 real y falla si alguno tiene errores.

## 📁 Estructura

```
sql/
├── 00_setup.sql                    # tablas y datos ficticios
├── 01_conciliacion_totales.sql
├── 02_movimientos_faltantes.sql
├── 03_movimientos_duplicados.sql
└── 04_montos_distintos.sql
.github/workflows/sql.yml       # CI: ejecuta los scripts sobre SQL Server 2022 en cada push
```

## 🔜 Próximos pasos

- Más validaciones: cuentas con saldo negativo, transferencias a cuentas inexistentes o cerradas.
- Base en Docker y tests automatizados con Python + Pytest que corran estas validaciones.

## 👤 Autor

**Leonardo Pérez** – QA Engineer · [LinkedIn](https://www.linkedin.com/in/leonardopereztesterqa) · [GitHub](https://github.com/leonardoept)
