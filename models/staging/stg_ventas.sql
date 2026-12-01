SELECT
    id,
    fecha,
    NULLIF(TRIM(producto), '') AS producto,
    cantidad,
    precio_unitario,
    cantidad * precio_unitario AS importe
FROM {{ source('ventas_raw', 'ventas') }}