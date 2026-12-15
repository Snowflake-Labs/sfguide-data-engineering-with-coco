#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool.
# Blocks dbt commands that target prod (--target prod, --target=prod, -t prod).
INPUT=$(cat)

if echo "$INPUT" | grep -qE '(^|[^[:alnum:]_])dbt[[:space:]]' &&
   echo "$INPUT" | grep -qE '(--target([[:space:]]+|=)|-t[[:space:]]+)prod([^[:alnum:]_]|$)'; then
  # JSON decision rather than exit 2: the exit code can be lost when the hook runs through PowerShell.
  echo '{"decision":"block","reason":"Blocked: direct production dbt runs are not allowed. Use the CI/CD pipeline to deploy to prod."}'
  exit 0
fi

exit 0
