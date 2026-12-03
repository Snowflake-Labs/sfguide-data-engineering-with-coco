#!/bin/bash
# validate-bash.sh — PreToolUse hook: block dbt commands that target production
INPUT=$(cat)
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if echo "$CMD" | grep -qE '(^|[^[:alnum:]_-])dbt([[:space:]]|$)' &&
   echo "$CMD" | grep -qE '(--target|-t)([[:space:]]+|=)["'\'']?prod["'\'']?([[:space:]]|;|&|\||$)'; then
  echo "Blocked: direct production dbt runs (--target prod) are not allowed. Deploy to production through the CI/CD pipeline instead." >&2
  exit 2
fi

exit 0
