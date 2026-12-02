WITH rango AS (
    SELECT
        MIN(fecha)::date AS fecha_inicio,
        MAX(fecha)::date AS fecha_fin
    FROM {{ ref('stg_ventas') }}
),

calendario AS (
    SELECT serie.fecha::date AS fecha
    FROM rango
    CROSS JOIN LATERAL generate_series(
        rango.fecha_inicio::timestamp,
        rango.fecha_fin::timestamp,
        INTERVAL '1 day'
    ) AS serie(fecha)
)

SELECT
    fecha,
    EXTRACT(YEAR FROM fecha)::int AS anio,
    EXTRACT(QUARTER FROM fecha)::int AS trimestre,
    EXTRACT(MONTH FROM fecha)::int AS mes_numero,
    TO_CHAR(fecha, 'YYYY-MM') AS anio_mes,
    EXTRACT(DAY FROM fecha)::int AS dia_del_mes,
    EXTRACT(ISODOW FROM fecha)::int AS dia_semana_numero
FROM calendario