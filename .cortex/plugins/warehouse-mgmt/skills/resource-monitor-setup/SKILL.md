---
name: resource-monitor-setup
description: Use when creating a Snowflake resource monitor to cap warehouse credit spend, with notify and suspend thresholds. Triggers: resource monitor, credit quota, cap warehouse spend, budget alert for warehouse.
---

# Conventions

1. Name monitors `RM_<WAREHOUSE_NAME>`
2. Default thresholds: notify at 75%, suspend at 100%, suspend immediately at 110%
3. Default frequency: `MONTHLY`
4. Creating resource monitors requires the `ACCOUNTADMIN` role — use it only for this step, then switch back

# Workflow

1. Confirm the warehouse and monthly credit quota — ask if not specified.
2. Show the SQL below with values filled in and wait for confirmation:
   ```sql
   USE ROLE ACCOUNTADMIN;
   CREATE RESOURCE MONITOR IF NOT EXISTS RM_<WAREHOUSE_NAME>
     WITH CREDIT_QUOTA = <quota>
     FREQUENCY = MONTHLY
     START_TIMESTAMP = IMMEDIATELY
     TRIGGERS
       ON 75 PERCENT DO NOTIFY
       ON 100 PERCENT DO SUSPEND
       ON 110 PERCENT DO SUSPEND_IMMEDIATE;
   ALTER WAREHOUSE <WAREHOUSE_NAME> SET RESOURCE_MONITOR = RM_<WAREHOUSE_NAME>;
   ```
3. Verify with `SHOW RESOURCE MONITORS LIKE 'RM_<WAREHOUSE_NAME>';` and `SHOW WAREHOUSES LIKE '<WAREHOUSE_NAME>';` (check the `resource_monitor` column).
4. Report the monitor name, quota, thresholds, and attached warehouse.
