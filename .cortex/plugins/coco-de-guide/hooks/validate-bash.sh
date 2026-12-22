#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool
# Blocks dbt commands that target production.
INPUT=$(cat)

# Pull tool_input.command out of the JSON without requiring jq.
COMMAND=$(printf '%s' "$INPUT" | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(\([^"\\]\|\\.\)*\)".*/\1/p')

if printf '%s' "$COMMAND" | grep -Eq '(^|[^[:alnum:]_-])dbt([^[:alnum:]_-]|$)' &&
   printf '%s' "$COMMAND" | grep -Eq '(--target|-t)([[:space:]]+|=)["'"'"']?prod["'"'"']?([^[:alnum:]_-]|$)'; then
  echo "Blocked: direct production dbt runs are not allowed (--target prod). Use the CI/CD pipeline to deploy to production instead." >&2
  exit 2
fi

exit 0
