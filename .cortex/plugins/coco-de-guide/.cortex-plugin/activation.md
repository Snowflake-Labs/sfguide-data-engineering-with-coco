# coco-de-guide

Project plugin for the Data Engineering with CoCo guide. It bundles:

- **Skill `new-dbt-model`** (`skills/`): creates new dbt models following this project's conventions — `dbt build` over `dbt run`, `not_null` and `unique` tests on every primary key, and raw tables referenced only through `_sources.yml`.
- **Agent `dbt-review`** (`agents/`): builds each dbt model changed against `origin/main` and reports PASS/FAIL per convention, with remediation steps.
- **Hook `validate-bash.sh`** (`hooks/hooks.json`): a `PreToolUse` hook on the `bash` tool that blocks any dbt command using `--target prod`; production deploys go through CI/CD.

The project builds into `DEMO_DB.TPCH_TRANSFORMED` on the `DEMO_WH` warehouse, from `SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`.
