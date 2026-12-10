{% snapshot snap_dim_clientes %}

{{
    config(
      target_schema='DBT_SNAPSHOTS',
      unique_key='cliente_id',
      strategy='check',
      check_cols=['ciudad', 'tier_comercial'],
      invalidate_hard_deletes=True
    )
}}

SELECT
    TRIM(cliente_id) AS cliente_id,
    TRIM(nombre_cliente) AS nombre_cliente,
    TRIM(pais) AS pais,
    INITCAP(TRIM(ciudad)) AS ciudad,
    TRIM(tier_comercial) AS tier_comercial
FROM {{ source('bronze_sales', 'raw_clientes') }}

{% endsnapshot %}
