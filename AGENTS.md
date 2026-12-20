# AGENTS.md

Guidance for AI agents working in this repository.

## Snowflake Environment

- **Database:** `DEMO_DB`
- **Schema:** `TPCH_TRANSFORMED`
- **Warehouse:** `DEMO_WH`

## dbt Commands

- Build the full project:
  ```bash
  dbt build --project-dir dbt/ --profiles-dir ~/.dbt
  ```
- Build a single model:
  ```bash
  dbt build --select <model_name> --project-dir dbt/ --profiles-dir ~/.dbt
  ```

## Conventions

- Model files use **snake_case** naming (e.g. `orders_summary.sql`).
- Source data is `TPCH_SF1` in `SNOWFLAKE_SAMPLE_DATA`. All raw tables must be
  referenced through `dbt/models/_sources.yml` using `{{ source(...) }}` —
  never hardcode raw table names in models.

## Git Workflow

- Feature branches follow the pattern: `feature/<description>`.
- Pull requests are required before merging to `main`.

## Tooling

- This project uses CoCo Desktop — do **not** use the `cortex` CLI command.
