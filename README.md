# Portfolio de Ingeniería de Datos: Ventas

Proyecto de práctica que transforma datos de ventas en PostgreSQL con dbt y los presenta en Power BI.

## Arquitectura

PostgreSQL (raw.ventas)
        ↓
dbt: stg_ventas
        ├── dim_productos
        ├── fact_ventas
        ├── ventas_por_producto
        └── ventas_por_dia
        ↓
Power BI

## Herramientas

- PostgreSQL 16
- dbt Core 1.12.6
- dbt-postgres 1.11.0
- Python 3.14
- Power BI Desktop
- Git

## Modelos dbt

| Modelo                | Descripción                                                     |
|-----------------------|-----------------------------------------------------------------|
| `stg_ventas`          | Limpia los datos originales y calcula el importe de cada línea. |
| `dim_productos`       | Catálogo con una fila por producto.                             |
| `dim_fecha`           | Calendario con una fila por cada fecha de venta.                |
| `fact_ventas`         | Detalle de las ventas, con una fila por línea de venta.         |
| `ventas_por_producto` | Resumen de unidades e importe vendido por producto.             |
| `ventas_por_dia`      | Resumen de unidades e importe vendido por fecha.                |

Los modelos se construyen en el esquema `dbt_dev`. Las pruebas de dbt verifican valores nulos, claves únicas y la relación entre productos y ventas.

## Requisitos

- PostgreSQL disponible en `localhost:5432`
- Base de datos `portfolio` con la tabla `raw.ventas`
- Entorno virtual de Python y dbt instalados

## Configuración local

Configurá la conexión de dbt en `%USERPROFILE%\.dbt\profiles.yml`. El nombre del perfil debe coincidir con el indicado en `dbt_project.yml`.

Mantené las credenciales en ese archivo local; no las agregues al repositorio.

## Ejecutar el proyecto

Desde la carpeta `ventas_analytics`:

```powershell
..\.venv\Scripts\dbt.exe debug
..\.venv\Scripts\dbt.exe build
```

`dbt build` construye los modelos y ejecuta sus pruebas.

## Ver documentación y linaje

```powershell
..\.venv\Scripts\dbt.exe docs generate
..\.venv\Scripts\dbt.exe docs serve
```

## Power BI

Conectarse a PostgreSQL en `localhost:5432`, base de datos `portfolio`, y usar los modelos del esquema `dbt_dev`. La relación del modelo dimensional es:

dim_productos[producto]  1 ─── *  fact_ventas[producto]
