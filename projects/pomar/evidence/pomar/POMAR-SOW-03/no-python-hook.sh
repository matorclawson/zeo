#!/bin/sh
# PreToolUse guard for the POMAR stream (elders' ruling on #728, 2026-09-23).
# Refuses any Bash command that runs python, python3, pip or perl as a command
# word. R-32e: Swift only in the host process that links Containerization;
# everything else is Go; no Python. Exit 2 blocks the call and shows stderr.
cmd=$(jq -r '.tool_input.command // empty')
[ -z "$cmd" ] && exit 0
if printf '%s\n' "$cmd" | grep -Eq '(^|[;&|(`]|\$\()[[:space:]]*((env|command|exec|nohup|time)[[:space:]]+([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*)*([^[:space:];&|()]*/)?(python[0-9.]*|pip[0-9.]*|perl)([[:space:];&|)]|$)'; then
  printf '%s refused: %s\n' "$(date -u +%FT%TZ)" "$(printf '%s' "$cmd" | head -c 200 | tr '\n' ' ')" >> "$HOME/zeo/tmp/pomar/no-python-hook.log"
  echo "BLOCKED by R-32e: no Python (and no perl) in the POMAR stream. Everything outside the Swift helper is Go. Use the Edit/Write tools for file edits." >&2
  exit 2
fi
exit 0
