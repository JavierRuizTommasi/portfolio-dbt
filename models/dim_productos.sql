SELECT DISTINCT
    producto
FROM {{ ref('stg_ventas') }}
WHERE producto IS NOT NULL