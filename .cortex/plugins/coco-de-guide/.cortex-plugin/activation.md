# coco-de-guide

Project plugin for the dbt data engineering guide (DEMO_DB.TPCH_TRANSFORMED, built from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1).

It includes:

- **Skills** (`skills/`): workflows such as creating new dbt models that follow the project's conventions.
- **Agents** (`agents/`): subagents the main agent can delegate dbt work to.
- **Hooks** (`hooks/hooks.json`): shell commands that run automatically on tool events.
