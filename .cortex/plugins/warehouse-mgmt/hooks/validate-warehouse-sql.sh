#!/bin/bash
# validate-warehouse-sql.sh — PreToolUse hook for the sql_execute tool
# Blocks DROP WAREHOUSE, AUTO_SUSPEND = 0, and warehouse sizes of XLARGE or larger.
INPUT=$(cat)

# Pull tool_input.sql out of the JSON without requiring jq, then uppercase it.
SQL=$(printf '%s' "$INPUT" | sed -n 's/.*"sql"[[:space:]]*:[[:space:]]*"\(\([^"\\]\|\\.\)*\)".*/\1/p' | tr '[:lower:]' '[:upper:]')

if printf '%s' "$SQL" | grep -Eq 'DROP[[:space:]]+WAREHOUSE'; then
  echo "Blocked: DROP WAREHOUSE is not allowed from CoCo. Ask a Snowflake admin to drop warehouses." >&2
  exit 2
fi

if printf '%s' "$SQL" | grep -Eq 'AUTO_SUSPEND[[:space:]]*=[[:space:]]*0([^0-9]|$)'; then
  echo "Blocked: AUTO_SUSPEND = 0 keeps the warehouse running forever. Use AUTO_SUSPEND = 60 (team standard)." >&2
  exit 2
fi

if printf '%s' "$SQL" | grep -Eq "WAREHOUSE_SIZE[[:space:]]*=[[:space:]]*'?(X-?LARGE|[2-6]X-?LARGE|X{2,}-?LARGE)'?"; then
  echo "Blocked: warehouse sizes of XLARGE or larger need approval. Use the warehouse-resize skill and get sign-off first." >&2
  exit 2
fi

exit 0
