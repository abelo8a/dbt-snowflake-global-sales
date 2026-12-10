# 🧱 Modern Data Stack: dbt Core + Snowflake Global Sales Pipeline

[![dbt CI/CD Pipeline (Snowflake)](https://github.com)](https://github.com)

🌐 **Language / Idioma:** [English](#-english) | [Español](#-español)

---

## 🇺🇸 English

An end-to-end Analytics Engineering project implementing **dbt Core**, **Snowflake**, and **GitHub Actions (CI/CD)** to transform raw global sales data (`DB_GLOBAL_SALES.BRONZE`) into tested, documented, and incremental dimensional models across isolated environments (`DBT_DEV` and `DBT_PROD`).

### 🏗️ Data Lineage & CI/CD Architecture

```mermaid
flowchart LR
    subgraph Git["🐙 GitHub & CI/CD"]
        PUSH["git push / PR"] --> GHA["GitHub Actions\n(dbt debug + dbt build)"]
    end

    subgraph Snowflake["❄️ Snowflake (DB_GLOBAL_SALES)"]
        SRC[("Bronze Source:\nRAW_VENTAS_GLOBAL")] --> STG["Staging (View):\nstg_global_sales"]
        STG --> FCT["Marts (Incremental Table):\nfct_ventas_globales"]
        FCT --> MART["Marts (Table):\nmart_kpis_financieros_pais"]
    end

    GHA -.->|Automated Deploy to DBT_PROD| Snowflake
```

### 🛠️ Tech Stack & Best Practices Applied

* **Transformation Framework:** dbt Core (`v1.13`) + `dbt-snowflake` adapter
* **Cloud Data Warehouse:** Snowflake (`XSMALL` FinOps Warehouse)
* **CI/CD Automation:** **GitHub Actions** workflow triggered on every push/PR to `main`, dynamically authenticating via encrypted GitHub Secrets to deploy and test models in `DB_GLOBAL_SALES.DBT_PROD`
* **Modular Modeling:** Separation between `staging` (lightweight cleaning views) and `marts` (business-ready physical tables)
* **Incremental Processing:** Configured `materialized='incremental'` with `unique_key='id_venta'` and `incremental_strategy='merge'` to process only newly ingested records
* **Automated Data Quality (`data_tests`):** Built-in schema tests (`unique`, `not_null`, `accepted_values`) validating country remediation (`'pais'` -> `'Japan'`) and order lifecycle states
* **Documentation & Lineage:** Auto-generated data catalog and interactive DAG via `dbt docs generate`

### 📂 Repository Structure

```text
dbt-snowflake-global-sales/
├── .github/
│   └── workflows/
│       └── dbt_ci_cd.yml                    # Automated CI/CD pipeline (dbt debug + dbt build)
├── README.md
├── .gitignore
├── requirements.txt                         # Python dependencies for CI/CD runner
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
   pip install -r requirements.txt
   ```
2. Configure your Snowflake credentials in `~/.dbt/profiles.yml` pointing to `DB_GLOBAL_SALES` (`DBT_DEV` schema) and validate with:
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

Proyecto de Ingeniería Analítica (*Analytics Engineering*) implementado con **dbt Core**, **Snowflake** y **GitHub Actions (CI/CD)** para transformar datos crudos de ventas globales (`DB_GLOBAL_SALES.BRONZE`) en modelos dimensionales incrementales, probados y documentados en ambientes aislados (`DBT_DEV` y `DBT_PROD`).

### 🏗️ Linaje de Datos y Arquitectura CI/CD

*(Ver diagrama interactivo arriba en la sección [Data Lineage & CI/CD Architecture](#%EF%B8%8F-data-lineage--cicd-architecture))*

### 🛠️ Stack Tecnológico y Buenas Prácticas Aplicadas

* **Framework de Transformación:** dbt Core (`v1.13`) + adaptador `dbt-snowflake`
* **Cloud Data Warehouse:** Snowflake (Warehouse `XSMALL` optimizado para FinOps)
* **Automatización CI/CD:** Workflow de **GitHub Actions** disparado en cada `push` o *Pull Request* hacia `main`, autenticándose de forma segura mediante GitHub Secrets para desplegar y probar modelos en `DB_GLOBAL_SALES.DBT_PROD`
* **Modelado Modular:** Separación entre `staging` (vistas ligeras de limpieza) y `marts` (tablas físicas listas para BI)
* **Procesamiento Incremental:** Configuración de `materialized='incremental'` con `unique_key='id_venta'` e `incremental_strategy='merge'` para procesar únicamente registros nuevos
* **Calidad de Datos Automatizada (`data_tests`):** Pruebas declarativas (`unique`, `not_null`, `accepted_values`) validando la corrección de países (`'pais'` -> `'Japan'`) y estados de orden
* **Documentación y Linaje:** Catálogo autogenerado y grafo de dependencias interactivo mediante `dbt docs generate`

### 🚀 Cómo Ejecutarlo Localmente

1. Crea y activa un entorno virtual en Python 3.12 e instala las dependencias:
   ```bash
   python -m venv venv
   source venv/Scripts/activate  # En Linux/macOS: source venv/bin/activate
   pip install -r requirements.txt
   ```
2. Configura tus credenciales de Snowflake en `~/.dbt/profiles.yml` apuntando a `DB_GLOBAL_SALES` (esquema `DBT_DEV`) y valida la conexión:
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
