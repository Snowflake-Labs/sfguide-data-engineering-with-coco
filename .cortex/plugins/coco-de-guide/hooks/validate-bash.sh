#!/usr/bin/env bash
# PreToolUse hook: block dbt commands that target production.
# Reads hook JSON on stdin; exits 2 to block, 0 to allow.

input="$(cat)"

command="$(printf '%s' "$input" | python3 -c 'import json,sys
try:
    print(json.load(sys.stdin).get("tool_input", {}).get("command", ""))
except Exception:
    pass' 2>/dev/null)"

if printf '%s' "$command" | grep -Eq '(^|[^[:alnum:]_])dbt[[:space:]]' &&
   printf '%s' "$command" | grep -Eq '(--target|-t)([[:space:]]+|=)["'\'']?prod["'\'']?([[:space:]]|$|;|&|\|)'; then
  reason="Blocked: direct production dbt runs (--target prod) are not allowed. Use the CI/CD pipeline to deploy to production."
  printf '{"decision": "block", "reason": "%s"}\n' "$reason"
  echo "$reason" >&2
  exit 2
fi

exit 0
