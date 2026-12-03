# Data Engineering with CoCo

![DE with CoCo](/images/coco_de_logo.png)

This repository contains the code for [the Data Engineering with CoCo Snowflake Guide](https://www.snowflake.com/en/developers/guides/data-engineering-with-coco/). Please start with that Guide.


## Automated PR review with the CoCo `dbt-review` agent

Pull requests that change `dbt/models/**` are reviewed by Cortex Code (CoCo) running headless in GitHub Actions (`.github/workflows/pr-review.yml`). The agent comes from the `coco-de-guide` plugin in `.cortex/plugins/`, which CoCo discovers automatically — no install step.

### Components

| Component | Location | Role |
|---|---|---|
| GitHub Actions workflow | `.github/workflows/pr-review.yml` | Triggers on PRs touching `dbt/models/**` (or manual dispatch), sets up CoCo, posts the result |
| Snowflake connection | `~/.snowflake/connections.toml` (written at runtime) | `[default]` profile from the `SNOWFLAKE_ACCOUNT`, `SNOWFLAKE_USER`, `SNOWFLAKE_PASSWORD` secrets |
| CoCo CLI | `cortex --print` | Runs the agent non-interactively and writes the report to `review.md` |
| `coco-de-guide` plugin | `.cortex/plugins/coco-de-guide/` | Bundles the agent, skill, and hooks below |
| `dbt-review` agent | `agents/dbt-review.md` | Finds changed models vs `origin/main`, runs `dbt build`, checks conventions, reports only |
| `validate-bash.sh` hook | `hooks/hooks.json` (PreToolUse on `bash`) | Guardrail that checks every shell command for production dbt runs |
| `AGENTS.md` | repo root | Project-wide conventions CoCo loads as context |
| Snowflake | dev target | Where `dbt build` materializes and tests the changed models |

### Flow

![Automated dbt PR review with Cortex Code](images/pr_review_flow.svg)

### Conventions the agent checks

1. **dbt build** — each changed model builds and its tests pass (`dbt build`, never `dbt run`, never `--target prod`).
2. **Primary key tests** — the model's primary key has `not_null` and `unique` tests in `dbt/models/_schema.yml`.
3. **source() references** — raw tables are referenced only via `{{ source(...) }}` from `dbt/models/_sources.yml`.

## License
Copyright (c) Snowflake Inc. All rights reserved.
Licensed under the [Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0) license.
