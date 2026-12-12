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

## 🚀 How to Run Locally / Cómo Ejecutarlo Localmente

### 1. Virtual Environment & Dependencies / Entorno Virtual y Dependencias
Navigate to the repository root folder (`dbt-snowflake-global-sales/`, where `requirements.txt` is located), create and activate a Python 3.12 virtual environment, and install dependencies:
Posiciónate en la carpeta raíz del repositorio (`dbt-snowflake-global-sales/`, donde se encuentra `requirements.txt`), crea y activa un entorno virtual de Python 3.12 e instala las dependencias:

```bash
cd dbt-snowflake-global-sales

python -m venv venv

# Windows (Git Bash / PowerShell)
source venv/Scripts/activate       # Git Bash
# .\venv\Scripts\Activate.ps1      # PowerShell

# Linux / macOS
source venv/bin/activate

pip install -r requirements.txt
```

### 2. Snowflake Connection & Packages / Conexión a Snowflake y Paquetes
Configure your Snowflake credentials in `~/.dbt/profiles.yml` pointing to `DB_GLOBAL_SALES` (`DBT_DEV` schema), navigate to the dbt project folder (`global_sales_dbt/`), install packages, and validate the connection:
Configura tus credenciales de Snowflake en `~/.dbt/profiles.yml` apuntando a `DB_GLOBAL_SALES` (esquema `DBT_DEV`), entra a la subcarpeta del proyecto dbt (`global_sales_dbt/`), instala paquetes y valida la conexión:

```bash
cd global_sales_dbt
dbt deps
dbt debug
```

### 3. Run Models & Automated Quality Tests / Ejecutar Modelos y Pruebas de Calidad
Execute the full pipeline (models, snapshots, and tests) in dependency order:
Ejecuta el pipeline completo (modelos, snapshots y pruebas) en orden de dependencia:

```bash
# Recommended: Runs models, snapshots, and tests together / Ejecuta todo en orden
dbt build

# Or run separately / O ejecuta por separado:
dbt run       # Builds Staging & Marts models in Snowflake / Construye los modelos
dbt snapshot  # Executes SCD Type 2 historical snapshots / Ejecuta snapshots históricos
dbt test      # Executes schema & data quality tests / Ejecuta pruebas de calidad
```

### 4. Generate & Explore Documentation / Generar y Explorar Documentación
Build the interactive lineage graph (DAG) and open it in your browser:
Genera el grafo de linaje interactivo (DAG) y ábrelo en tu navegador:

```bash
dbt docs generate
dbt docs serve
```

---

## 🇲🇽 Español

Proyecto de Ingeniería Analítica (*Analytics Engineering*) implementado con **dbt Core**, **Snowflake** y **GitHub Actions (CI/CD)** para transformar datos crudos de ventas globales (`DB_GLOBAL_SALES.BRONZE`) en modelos dimensionales incrementales, probados y documentados en ambientes aislados (`DBT_DEV` y `DBT_PROD`).

### 🛠️ Stack Tecnológico y Mejores Prácticas Aplicadas

* **Framework de Transformación:** dbt Core (`v1.13`) + adaptador `dbt-snowflake`
* **Cloud Data Warehouse:** Snowflake (Warehouse FinOps `XSMALL`)
* **Automatización CI/CD:** Flujo de trabajo con **GitHub Actions** ejecutado automáticamente en cada `push` o `PR` hacia `main`, autenticándose dinámicamente mediante GitHub Secrets encriptados para desplegar y probar modelos en `DB_GLOBAL_SALES.DBT_PROD`
* **Modelado Modular:** Separación entre `staging` (vistas ligeras de limpieza) y `marts` (tablas físicas listas para negocio)
* **Procesamiento Incremental:** Configurado con `materialized='incremental'`, `unique_key='id_venta'` e `incremental_strategy='merge'` para procesar únicamente los registros recién ingestados
* **Calidad de Datos Automatizada (`data_tests`):** Pruebas de esquema integradas (`unique`, `not_null`, `accepted_values`) que validan la remediación de países (`'pais'` -> `'Japan'`) y los estados del ciclo de vida de las órdenes
* **Documentación y Linaje:** Catálogo de datos autogenerado y grafo interactivo (DAG) mediante `dbt docs generate`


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


## 🚀 Cómo Ejecutarlo Localmente

### 1. Entorno Virtual y Dependencias
Posiciónate en la carpeta raíz del repositorio (`dbt-snowflake-global-sales/`, donde se encuentra `requirements.txt`), crea y activa un entorno virtual de Python 3.12 e instala las dependencias:

```bash
cd dbt-snowflake-global-sales

python -m venv venv

# Windows (Git Bash / PowerShell)
source venv/Scripts/activate       # Git Bash
# .\venv\Scripts\Activate.ps1      # PowerShell

# Linux / macOS
source venv/bin/activate

pip install -r requirements.txt
```

### 2. Conexión a Snowflake y Paquetes
Configura tus credenciales de Snowflake en `~/.dbt/profiles.yml` apuntando a `DB_GLOBAL_SALES` (esquema `DBT_DEV`), entra a la subcarpeta del proyecto dbt (`global_sales_dbt/`), instala los paquetes y valida la conexión:

```bash
cd global_sales_dbt
dbt deps
dbt debug
```

### 3. Ejecutar Modelos y Pruebas de Calidad
Ejecuta el pipeline completo (modelos, snapshots y pruebas) en orden de dependencia:

```bash
# Recomendado: Ejecuta modelos, snapshots y tests juntos en orden
dbt build

# O ejecuta cada paso por separado:
dbt run       # Construye los modelos Staging y Marts en Snowflake
dbt snapshot  # Ejecuta snapshots históricos (SCD Tipo 2)
dbt test      # Ejecuta pruebas de esquema y calidad de datos
```

### 4. Generar y Explorar la Documentación
Genera el grafo de linaje interactivo (DAG) y ábrelo en tu navegador:

```bash
dbt docs generate
dbt docs serve
```

   ```
