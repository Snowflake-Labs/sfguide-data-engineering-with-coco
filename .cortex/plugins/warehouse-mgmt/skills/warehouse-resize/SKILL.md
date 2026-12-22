---
name: warehouse-resize
description: Use when deciding whether to resize a Snowflake warehouse, based on queuing and spilling evidence rather than guesswork. Triggers: resize warehouse, warehouse too slow, should I upsize, downsize warehouse, queued queries.
---

# Conventions

1. Never resize without evidence from query history
2. Upsize one step at a time (XSMALL → SMALL → MEDIUM …)
3. Sizes of `XLARGE` and above are blocked by the plugin hook and need approval
4. Queuing (many concurrent queries) is a multi-cluster problem, not a size problem — say so instead of upsizing

# Workflow

1. Confirm the warehouse name — ask if not specified. Run `SHOW WAREHOUSES LIKE '<name>';` for its current size. If `type` is `ADAPTIVE`, stop: it has no fixed size to change (Snowflake scales it); report that and show the evidence from step 2 only.
2. Pull 7 days of evidence:
   ```sql
   SELECT
     COUNT(*) AS queries,
     ROUND(AVG(total_elapsed_time) / 1000, 1) AS avg_elapsed_s,
     ROUND(AVG(queued_overload_time) / 1000, 1) AS avg_queued_s,
     SUM(IFF(bytes_spilled_to_local_storage > 0, 1, 0)) AS local_spills,
     SUM(IFF(bytes_spilled_to_remote_storage > 0, 1, 0)) AS remote_spills
   FROM SNOWFLAKE.ACCOUNT_USAGE.QUERY_HISTORY
   WHERE warehouse_name = '<NAME>'
     AND start_time >= DATEADD(day, -7, CURRENT_TIMESTAMP());
   ```
3. Decide:
   - Remote spills, or frequent local spills → upsize one step
   - High `avg_queued_s` with no spills → recommend multi-cluster / lower concurrency, not a bigger size
   - Few queries, no spills, no queuing, size above XSMALL → downsize one step
   - Otherwise → keep the current size
4. Show the evidence and the proposed `ALTER WAREHOUSE <name> SET WAREHOUSE_SIZE = '<SIZE>';` and only run it after the user confirms.
