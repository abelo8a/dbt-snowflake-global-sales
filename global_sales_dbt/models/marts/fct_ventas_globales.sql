{{
    config(
        materialized='incremental',
        unique_key='id_venta',
        incremental_strategy='merge'
    )
}}

SELECT
    id_venta,
    fecha_orden,
    producto_categoria,
    region,
    pais,
    ciudad,
    cliente,
    cantidad,
    precio_unitario,
    total_venta,
    es_venta,
    cancelada,
    estado_orden,
    fecha_ingesta_bronze
FROM {{ ref('stg_global_sales') }}

{% if is_incremental() %}
    -- Solo procesa registros ingresados después de la última carga en esta tabla
    WHERE fecha_ingesta_bronze > (SELECT MAX(fecha_ingesta_bronze) FROM {{ this }})
{% endif %}
