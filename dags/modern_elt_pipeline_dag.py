"""
Modern ELT Pipeline DAG
Author: Meghank Jubur
GitHub: https://github.com/Meghank0402
Email:  meghank0402@gmail.com

Orchestrates DBT transformations on Snowflake using Astronomer Cosmos.
Runs daily and executes the full model graph: staging → intermediate → marts.
"""

import os
from datetime import datetime, timedelta

from cosmos import DbtDag, ProjectConfig, ProfileConfig, ExecutionConfig
from cosmos.profiles import SnowflakeUserPasswordProfileMapping


profile_config = ProfileConfig(
    profile_name="default",
    target_name="dev",
    profile_mapping=SnowflakeUserPasswordProfileMapping(
        conn_id="snowflake_conn",
        profile_args={
            "database": "elt_db",
            "schema": "elt_schema",
        },
    ),
)

default_args = {
    "owner": "meghank_jubur",
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}

elt_pipeline_dag = DbtDag(
    project_config=ProjectConfig(
        "/usr/local/airflow/dags/dbt/modern_elt_pipeline",
    ),
    operator_args={"install_deps": True},
    profile_config=profile_config,
    execution_config=ExecutionConfig(
        dbt_executable_path=f"{os.environ['AIRFLOW_HOME']}/dbt_venv/bin/dbt",
    ),
    default_args=default_args,
    schedule_interval="@daily",
    start_date=datetime(2024, 1, 1),
    catchup=False,
    dag_id="elt_pipeline_dag",
    tags=["elt", "snowflake", "dbt"],
)
