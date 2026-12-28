#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool.
# Blocks any dbt command that targets production (--target prod, --target=prod, -t prod).

INPUT=$(cat)

# Pull the command string out of tool_input without requiring jq.
COMMAND=$(printf '%s' "$INPUT" | grep -o '"command"[[:space:]]*:[[:space:]]*"\([^"\\]\|\\.\)*"' | head -n 1)

if printf '%s' "$COMMAND" | grep -Eq '(^|[^[:alnum:]_])dbt([^[:alnum:]_]|$)' &&
   printf '%s' "$COMMAND" | grep -Eq '(--target|-t)([[:space:]]+|=)prod([^[:alnum:]_]|$)'; then
  echo "Blocked: direct production dbt runs are not allowed. Do not use --target prod from the agent; deploy to production through the CI/CD pipeline instead." >&2
  exit 2
fi

exit 0
