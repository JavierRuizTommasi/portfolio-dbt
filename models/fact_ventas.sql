SELECT
    id AS venta_id,
    fecha,
    producto,
    cantidad,
    precio_unitario,
    importe
FROM {{ ref('stg_ventas') }}