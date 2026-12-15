# coco-de-guide

Project plugin for the dbt data engineering workflow in this repo (DEMO_DB.TPCH_TRANSFORMED on DEMO_WH, sourced from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1).

It includes:

- **Skills** (`./skills`) — workflow instructions such as creating new dbt models that follow project conventions.
- **Agents** (`./agents`) — subagents the main agent can delegate dbt work to.
- **Hooks** (`./hooks/hooks.json`) — shell commands that run automatically around tool calls.
