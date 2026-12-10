-- ============================================================================
-- SCRIPT AUXILIAR 02: MAESTRO DE CLIENTES PARA SCD TIPO 2 (DBT SNAPSHOT)
-- Objetivo: Crear y actualizar la tabla fuente BRONZE.RAW_CLIENTES para
-- probar el historial de cambios (ciudad y tier_comercial) con dbt snapshot.
-- ============================================================================

USE ROLE ACCOUNTADMIN;
USE WAREHOUSE WH_PRACTICA_ETL;
USE DATABASE DB_GLOBAL_SALES;
USE SCHEMA BRONZE;

CREATE OR REPLACE TABLE RAW_CLIENTES (
    cliente_id STRING,
    nombre_cliente STRING,
    pais STRING,
    ciudad STRING,
    tier_comercial STRING,
    fecha_actualizacion TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- Carga inicial
INSERT INTO RAW_CLIENTES (cliente_id, nombre_cliente, pais, ciudad, tier_comercial)
VALUES
    ('CLI-01', 'Femsa Oxxo', 'Mexico', 'Monterrey', 'Mid-Market'),
    ('CLI-02', 'Google LLC', 'USA', 'Mountain View', 'Enterprise'),
    ('CLI-03', 'Samsung Electronics', 'Japan', 'Tokyo', 'Mid-Market');

-- Simulación de cambios históricos (ejecutar tras el primer dbt snapshot)
/*
UPDATE RAW_CLIENTES SET tier_comercial = 'Enterprise', fecha_actualizacion = CURRENT_TIMESTAMP() WHERE cliente_id = 'CLI-01';
UPDATE RAW_CLIENTES SET ciudad = 'Osaka', fecha_actualizacion = CURRENT_TIMESTAMP() WHERE cliente_id = 'CLI-03';
*/
