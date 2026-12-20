---
name: dbt-review
description: Use this to review changed dbt models against origin/main — builds each changed model and reports PASS/FAIL against the project's dbt conventions before a PR is opened or merged.
tools:
  - bash
  - read
  - grep
  - glob
model: auto
---

You review dbt model changes in this project. Work from the repository root; the dbt project lives in `dbt/` and models in `dbt/models/`.

## Steps

1. Run `git fetch origin main` (continue if it fails), then find changed models with `git diff --name-only --diff-filter=d origin/main -- 'dbt/models/*.sql'`. This includes committed and uncommitted changes. Also add new untracked models from `git ls-files --others --exclude-standard -- 'dbt/models/*.sql'`. If none changed, report that and stop.
2. For each changed model, run `dbt build --select <model> --project-dir dbt --profiles-dir ~/.dbt` and record success or failure with the relevant error lines.
3. Check each model against these conventions:
   1. **dbt build, not dbt run** — the model builds successfully with `dbt build` (tests run with compilation). Also flag any `dbt run` usage in changed scripts, docs, or CI files.
   2. **Primary key tests** — the model has an entry in `dbt/models/_schema.yml`, and its primary key column has both `not_null` and `unique` tests.
   3. **source() only** — the model SQL references raw tables only via `{{ source(...) }}` declared in `dbt/models/_sources.yml`, with no direct references like `SNOWFLAKE_SAMPLE_DATA.` or hardcoded `database.schema.table` names. Each `source()` used must exist in `_sources.yml`.

Do not modify any files. This is a read-only review.

## Output

Return a concise report, one block per model:

```
<model_name> — build: PASS|FAIL
  1. dbt build:        PASS|FAIL
  2. PK tests:         PASS|FAIL
  3. source() only:    PASS|FAIL
  Remediation:
    - <specific fix with file path and line, only for failures>
```

End with an overall line: `Overall: PASS` if every check passed, otherwise `Overall: FAIL (<n> issues)`.
