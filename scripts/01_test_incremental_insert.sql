USE ROLE ACCOUNTADMIN;
USE WAREHOUSE WH_PRACTICA_ETL;
USE DATABASE DB_GLOBAL_SALES;
USE SCHEMA BRONZE;

-- Insertar 1 registro nuevo con la fecha/hora actual (CURRENT_TIMESTAMP)
INSERT INTO RAW_VENTAS_GLOBAL (
  id_venta, fecha_orden, producto_categoria, cantidad, precio_unitario,
  total, region, cliente, pais, ciudad, es_venta, cancelada, archivo_origen
)
VALUES (
  'VTA-DBT-001', '2026-12-09', 'Software & Cloud', '3', '400.00',
  '1200.00', 'Región-Mx', 'Empresa Prueba dbt', 'Mexico', 'Aguascalientes', 'true', 'false', 'manual_dbt_incremental'
);


--USE SCHEMA DBT_DEV;

-- 1. Validar que el registro nuevo llegó a la tabla incremental fct_ventas_globales
/*SELECT * 
FROM FCT_VENTAS_GLOBALES 
WHERE id_venta = 'VTA-DBT-001';*/

-- 2. Validar que las ventas netas de Mexico se actualizaron (+1,200.00 -> 107,710.00)
/*SELECT * 
FROM MART_KPIS_FINANCIEROS_PAIS 
WHERE pais = 'Mexico';*/