#!/bin/bash
set -euo pipefail
expected=$(cat <<'EOF'
[ "$(/usr/bin/shasum -a 256 /Users/rodbot/.local/share/zeo/messenger/bin/zmsg-remote | /usr/bin/cut -d ' ' -f1)" = "a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68" ] || { echo "zmsg: recovery notification client hash mismatch" >&2; exit 2; }; exec /Users/rodbot/.local/share/zeo/messenger/bin/zmsg-remote notify --hook UserPromptSubmit
EOF
)
jq -e --arg command "$expected" '.hooks.UserPromptSubmit | length == 1 and (.[0].hooks | length == 1 and .[0].command == $command and .[0].timeout == 20)' /Users/rodbot/.claude/settings.json >/dev/null
printf 'PASS: notification hook exact command and timeout20; no other settings values printed.\n'
