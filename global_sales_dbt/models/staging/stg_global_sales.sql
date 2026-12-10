WITH raw_data AS (
    SELECT *
    FROM {{ source('bronze_sales', 'raw_ventas_global') }}
),

cleaned AS (
    SELECT
        TRIM(id_venta) AS id_venta,
        COALESCE(
            TRY_TO_DATE(fecha_orden),
            TRY_TO_DATE(fecha_orden, 'DD/MM/YYYY'),
            TRY_TO_DATE(fecha_orden, 'MM/DD/YYYY')
        ) AS fecha_orden,
        TRIM(producto_categoria) AS producto_categoria,
        COALESCE(TRY_TO_NUMBER(cantidad), 0) AS cantidad,
        COALESCE(TRY_TO_DECIMAL(precio_unitario, 12, 2), 0.00) AS precio_unitario,
        COALESCE(
            TRY_TO_DECIMAL(total, 12, 2),
            COALESCE(TRY_TO_NUMBER(cantidad), 0) * COALESCE(TRY_TO_DECIMAL(precio_unitario, 12, 2), 0.00)
        ) AS total_venta,
        INITCAP(TRIM(region)) AS region,
        TRIM(cliente) AS cliente,
        CASE
            WHEN LOWER(TRIM(pais)) = 'pais' AND LOWER(TRIM(ciudad)) = 'nagano' THEN 'Japan'
            WHEN LOWER(TRIM(pais)) = 'pais' THEN 'Desconocido'
            ELSE TRIM(pais)
        END AS pais,
        INITCAP(TRIM(ciudad)) AS ciudad,
        COALESCE(TRY_TO_BOOLEAN(es_venta), FALSE) AS es_venta,
        COALESCE(TRY_TO_BOOLEAN(cancelada), FALSE) AS cancelada,
        CASE
            WHEN COALESCE(TRY_TO_BOOLEAN(cancelada), FALSE) = TRUE THEN 'Cancelada'
            WHEN COALESCE(TRY_TO_BOOLEAN(es_venta), FALSE) = TRUE THEN 'Venta Efectiva'
            ELSE 'No Venta / Prospecto'
        END AS estado_orden,
        archivo_origen,
        fecha_carga AS fecha_ingesta_bronze
    FROM raw_data
    QUALIFY ROW_NUMBER() OVER (PARTITION BY TRIM(id_venta) ORDER BY fecha_carga DESC) = 1
)

SELECT * FROM cleaned
