SELECT
    producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(importe) AS total_vendido
FROM {{ ref('stg_ventas') }}
GROUP BY producto