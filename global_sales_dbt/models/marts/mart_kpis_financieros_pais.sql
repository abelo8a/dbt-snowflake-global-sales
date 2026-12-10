SELECT
    region,
    pais,
    COUNT(DISTINCT id_venta) AS total_registros,
    SUM(CASE WHEN es_venta = TRUE THEN total_venta ELSE 0 END) AS ventas_brutas,
    SUM(CASE WHEN es_venta = TRUE AND cancelada = FALSE THEN total_venta ELSE 0 END) AS ventas_netas,
    SUM(CASE WHEN es_venta = TRUE AND cancelada = TRUE THEN total_venta ELSE 0 END) AS monto_cancelado,
    ROUND(
        (COUNT(CASE WHEN cancelada = TRUE THEN 1 END) * 100.0) / NULLIF(COUNT(*), 0),
        2
    ) AS tasa_cancelacion_pct
FROM {{ ref('fct_ventas_globales') }}
GROUP BY region, pais
