# coco-de-guide

Project plugin for the CoCo data engineering guide dbt project, which builds models in `DEMO_DB.TPCH_TRANSFORMED` from `SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`.

It includes:

- **Skills** (`skills/`): `new-dbt-model` creates a new dbt model following the project conventions: `source()` references, primary key tests in `_schema.yml`, and `dbt build`.
- **Agents** (`agents/`): subagents for project-specific tasks.
- **Hooks** (`hooks/hooks.json`): commands that run automatically on agent events.

Conventions for the whole project are in `AGENTS.md` at the repo root.
