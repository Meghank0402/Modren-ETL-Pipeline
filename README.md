# Modern ELT Pipeline

![alt text](./etl_pipeline.jpeg)

This project demonstrates building a production-ready **ELT pipeline** from scratch using **DBT**, **Snowflake**, and **Airflow**. Raw data is extracted from Snowflake's TPCH dataset, transformed using DBT models, and the entire workflow is orchestrated with Airflow. The core focus is **data modeling**, **incremental transformations**, and applying **business logic** to generate reliable fact tables.

## Overview

### ELT vs. ETL
Traditional ETL (Extract, Transform, Load) transforms data before loading it into a data warehouse. ELT loads raw data first, then transforms it inside the warehouse. This approach leverages the elastic compute power of cloud warehouses like Snowflake, making transformations cheaper and more scalable.

### Tools Used
- **DBT** — Data transformation and modeling
- **Snowflake** — Cloud data warehouse
- **Airflow** — Workflow orchestration and scheduling

---

## Project Steps

### 1. Environment Setup
- Create a **Snowflake account** and configure the warehouse, database, and role:
    ```sql
    CREATE WAREHOUSE IF NOT EXISTS ELT_WAREHOUSE;
    CREATE DATABASE IF NOT EXISTS ELT_DATABASE;
    CREATE ROLE IF NOT EXISTS ELT_ROLE;
    ```
- Grant appropriate privileges to users and roles.

### 2. DBT Setup
- Install DBT Core:
    ```bash
    pip install dbt-core dbt-snowflake
    ```
- Initialize the DBT project:
    ```bash
    dbt init modern_elt_pipeline
    ```
- Configure the Snowflake connection profile in `~/.dbt/profiles.yml`.

### 3. Data Modeling
- **Staging Layer**: Create lightweight views on top of raw Snowflake TPCH tables (`orders`, `lineitem`) with clean column names and basic type casting.
- **Intermediate Layer**: Join staging models and apply business logic (e.g., compute net discount amounts per line item).
- **Mart Layer**: Aggregate into fact tables for downstream analytics consumption.

### 4. Macros
- Defined reusable DBT macros for shared business logic, such as computing the net discount value applied to each line item's extended price.

### 5. Testing
- Generic tests: unique and not-null checks on primary keys.
- Singular tests: custom SQL assertions for valid date ranges and discount validation.

### 6. Orchestration with Airflow
- Installed **Airflow** with **Astronomer Cosmos** to run DBT models as native Airflow tasks.
- Configured a daily-scheduled DAG with a Snowflake connection.

---

## Project Structure

```
modern_elt_pipeline/
├── models/
│   ├── staging/       # Raw source views
│   └── marts/         # Fact and intermediate tables
├── macros/            # Reusable SQL macros
├── tests/             # Singular data quality tests
├── dags/
│   └── modern_elt_pipeline_dag.py
└── Dockerfile
```

---

## How to Run

1. **Run DBT Models:**
    ```bash
    dbt deps
    dbt run
    dbt test
    ```

2. **Start Airflow (local):**
    ```bash
    airflow webserver
    airflow scheduler
    ```
    Then trigger the `elt_pipeline_dag` from the Airflow UI.

---

## Future Improvements
- Add incremental DBT models to reduce full-refresh compute costs.
- Integrate additional raw data sources beyond TPCH.
- Deploy on cloud infrastructure (AWS MWAA or GCP Composer) for production scalability.
- Add dbt docs and lineage graph for better observability.

---

## Conclusion

This project showcases a clean, modular ELT pipeline using industry-standard tools. It covers the full lifecycle from environment setup, data modeling, business logic macros, data quality testing, and automated orchestration with Airflow — ready as a foundation for production deployment.

---

## Author
**Meghank Jubur**
- GitHub: [Meghank0402](https://github.com/Meghank0402)
- Email: meghank0402@gmail.com

## License
This project is open-source and available under the [MIT License](https://opensource.org/license/MIT).
