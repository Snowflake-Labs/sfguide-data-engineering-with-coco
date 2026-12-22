---
name: warehouse-audit
description: Use when auditing Snowflake warehouses against the team's standards for auto-suspend, auto-resume, size, and idle spend. Triggers: audit warehouses, check warehouse settings, warehouse best practices, idle warehouses.
---

# Standards

1. `AUTO_SUSPEND` must be between 1 and 60 seconds (0 or NULL means never suspends — always a FAIL)
2. `AUTO_RESUME` must be `true`
3. Size above `LARGE` is flagged for review
4. Every warehouse should have a resource monitor
5. `ADAPTIVE` warehouses (`type = ADAPTIVE`) have no size or auto_suspend — Snowflake manages them. Mark standards 1 and 3 as N/A for them, not FAIL

# Workflow

1. Run `SHOW WAREHOUSES;` and read `name`, `type`, `size`, `auto_suspend`, `auto_resume`, `resource_monitor`, `state`.
2. Get 30-day credit use per warehouse (`ACCOUNT_USAGE` can lag up to a few hours; if access is denied, skip this step and say so):
   ```sql
   SELECT warehouse_name, ROUND(SUM(credits_used), 2) AS credits_30d
   FROM SNOWFLAKE.ACCOUNT_USAGE.WAREHOUSE_METERING_HISTORY
   WHERE start_time >= DATEADD(day, -30, CURRENT_TIMESTAMP())
   GROUP BY 1 ORDER BY 2 DESC;
   ```
3. Check each warehouse against every standard.
4. Do not change anything. Only report.

# Output

- A table: warehouse, size, auto_suspend, auto_resume, resource monitor, credits (30d), PASS/FAIL per standard.
- For every FAIL, the exact fix SQL, e.g. `ALTER WAREHOUSE <name> SET AUTO_SUSPEND = 60;`
