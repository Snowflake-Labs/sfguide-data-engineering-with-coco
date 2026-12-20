# coco-de-guide

Project plugin for the TPC-H dbt data engineering guide (`DEMO_DB.TPCH_TRANSFORMED`, warehouse `DEMO_WH`).

It includes:

- **Skills** (`./skills`): workflows such as creating new dbt models that follow the project conventions.
- **Agents** (`./agents`): subagents for dbt-related tasks.
- **Hooks** (`./hooks/hooks.json`): commands that run automatically on agent events.
