# warehouse-mgmt

Plugin for managing Snowflake virtual warehouses. It bundles:

- **Skill `warehouse-audit`** (`skills/`): checks every warehouse against the team's standards (auto-suspend, auto-resume, size, idle credits) and reports findings with fix SQL.
- **Skill `warehouse-resize`**: decides whether a warehouse should be resized by looking at queuing and spilling before recommending a size.
- **Skill `resource-monitor-setup`**: creates a resource monitor with notify/suspend thresholds and attaches it to a warehouse.
- **Agent `warehouse-cost-review`** (`agents/`): read-only report of credit usage per warehouse over the last 30 days with savings recommendations.
- **Hook `validate-warehouse-sql.sh`** (`hooks/hooks.json`): a `PreToolUse` hook on `sql_execute` that blocks `DROP WAREHOUSE`, `AUTO_SUSPEND = 0`, and sizes of `XLARGE` or larger.

# Team standards

- Default size: `XSMALL`. Anything above `LARGE` needs approval.
- `AUTO_SUSPEND = 60` seconds, `AUTO_RESUME = TRUE`.
- Every warehouse should have a resource monitor.
- The project warehouse is `DEMO_WH`.
