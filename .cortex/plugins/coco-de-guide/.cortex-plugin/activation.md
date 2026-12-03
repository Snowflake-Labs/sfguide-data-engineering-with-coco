# coco-de-guide

Project plugin for the CoCo data engineering guide (dbt on Snowflake, TPCH_SF1 → `DEMO_DB.TPCH_TRANSFORMED`).

It includes:

- **Skills** (`./skills`): `new-dbt-model` — creates a new dbt model using `source()` references, adds primary key tests to `_schema.yml`, and runs `dbt build`.
- **Agents** (`./agents`): subagents for delegating project-specific data engineering tasks.
- **Hooks** (`./hooks/hooks.json`): automated checks that run around agent tool calls.
