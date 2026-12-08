# coco-de-guide

Project plugin for the CoCo data engineering guide (dbt on Snowflake, TPCH_SF1 → `DEMO_DB.TPCH_TRANSFORMED`).

It includes:

- **Skills** (`./skills`): `new-dbt-model` — creates a new dbt model using `source()` references, adds primary key tests to `_schema.yml`, and runs `dbt build`.
- **Agents** (`./agents`): `dbt-review` — builds changed models against origin/main and reports PASS/FAIL per convention.
- **Hooks** (`./hooks/hooks.json`): a PreToolUse hook that blocks dbt commands using `--target prod`.
