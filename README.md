# 🧱 Modern Data Stack: dbt Core + Snowflake Global Sales Pipeline

🌐 **Language / Idioma:** [English](#-english) | [Español](#-español)

---

## 🇺🇸 English

An Analytics Engineering project implementing **dbt Core** connected to **Snowflake** to transform raw global sales data (`DB_GLOBAL_SALES.BRONZE`) into tested, documented, and incremental dimensional models (`DBT_DEV`).

### 🏗️ Data Lineage (DAG)

```mermaid
flowchart LR
    SRC[("Bronze Source:\nRAW_VENTAS_GLOBAL")] --> STG["Staging (View):\nstg_global_sales"]
    STG --> FCT["Marts (Incremental Table):\nfct_ventas_globales"]
    FCT --> MART["Marts (Table):\nmart_kpis_financieros_pais"]
```

### 🛠️ Tech Stack & Best Practices Applied

* **Transformation Framework:** dbt Core (`v1.13`) + `dbt-snowflake` adapter
* **Cloud Data Warehouse:** Snowflake (`XSMALL` FinOps Warehouse)
* **Modular Modeling:** Separation between `staging` (lightweight cleaning views) and `marts` (business-ready physical tables)
* **Incremental Processing:** Configured `materialized='incremental'` with `unique_key='id_venta'` and `incremental_strategy='merge'` to process only newly ingested records
* **Automated Data Quality (`data_tests`):** Built-in schema tests (`unique`, `not_null`, `accepted_values`) validating country remediation (`'pais'` -> `'Japan'`) and order lifecycle states
* **Documentation & Lineage:** Auto-generated data catalog and interactive DAG via `dbt docs generate`

### 📂 Repository Structure

```text
dbt-snowflake-global-sales/
├── README.md
├── .gitignore
├── scripts/
│   └── 01_test_incremental_insert.sql       # SQL helper to simulate new raw records in Snowflake
└── global_sales_dbt/
    ├── dbt_project.yml                      # Project & materialization configurations
    └── models/
        ├── staging/
        │   ├── src_global_sales.yml         # Bronze source definition
        │   └── stg_global_sales.sql         # Data cleaning, deduplication & quality rules
        └── marts/
            ├── fct_ventas_globales.sql      # Incremental fact table (MERGE strategy)
            ├── mart_kpis_financieros_pais.sql # Executive financial KPIs (Gross, Net, Canceled)
            └── schema.yml                   # Automated data quality tests & documentation
```

### 🚀 How to Run Locally

1. Create and activate a Python 3.12 virtual environment and install dependencies:
   ```bash
   python -m venv venv
   source venv/Scripts/activate  # On Linux/macOS: source venv/bin/activate
   pip install dbt-snowflake
   ```
2. Configure your Snowflake credentials in `~/.dbt/profiles.yml` pointing to `DB_GLOBAL_SALES` and validate with:
   ```bash
   cd global_sales_dbt
   dbt debug
   ```
3. Run models and automated quality tests:
   ```bash
   dbt build
   ```
4. Generate and explore the interactive lineage graph:
   ```bash
   dbt docs generate
   dbt docs serve
   ```

---

## 🇲🇽 Español

Proyecto de Ingeniería Analítica (*Analytics Engineering*) implementado con **dbt Core** conectado a **Snowflake** para transformar datos crudos de ventas globales (`DB_GLOBAL_SALES.BRONZE`) en modelos dimensionales incrementales, probados y documentados (`DBT_DEV`).

### 🏗️ Linaje de Datos (DAG)

*(Ver diagrama interactivo arriba en la sección [Data Lineage](#%EF%B8%8F-data-lineage-dag))*

### 🛠️ Stack Tecnológico y Buenas Prácticas Aplicadas

* **Framework de Transformación:** dbt Core (`v1.13`) + adaptador `dbt-snowflake`
* **Cloud Data Warehouse:** Snowflake (Warehouse `XSMALL` optimizado para FinOps)
* **Modelado Modular:** Separación entre `staging` (vistas ligeras de limpieza) y `marts` (tablas físicas listas para BI)
* **Procesamiento Incremental:** Configuración de `materialized='incremental'` con `unique_key='id_venta'` e `incremental_strategy='merge'` para procesar únicamente registros nuevos
* **Calidad de Datos Automatizada (`data_tests`):** Pruebas declarativas (`unique`, `not_null`, `accepted_values`) validando la corrección de países (`'pais'` -> `'Japan'`) y estados de orden
* **Documentación y Linaje:** Catálogo autogenerado y grafo de dependencias interactivo mediante `dbt docs generate`

### 🚀 Cómo Ejecutarlo Localmente

1. Crea y activa un entorno virtual en Python 3.12 e instala el adaptador:
   ```bash
   python -m venv venv
   source venv/Scripts/activate  # En Linux/macOS: source venv/bin/activate
   pip install dbt-snowflake
   ```
2. Configura tus credenciales de Snowflake en `~/.dbt/profiles.yml` apuntando a `DB_GLOBAL_SALES` y valida la conexión:
   ```bash
   cd global_sales_dbt
   dbt debug
   ```
3. Ejecuta los modelos y las pruebas de calidad automatizadas:
   ```bash
   dbt build
   ```
4. Genera y explora el grafo de linaje interactivo en tu navegador:
   ```bash
   dbt docs generate
   dbt docs serve
   ```
