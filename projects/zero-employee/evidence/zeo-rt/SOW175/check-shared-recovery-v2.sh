#!/bin/bash
set -euo pipefail
base=/Users/rodbot/.local/share/zeo/messenger/bin
check_hash() {
  local path=$1 expected=$2
  [ -f "$path" ] && [ "$(/usr/bin/shasum -a256 "$path" | /usr/bin/awk '{print $1}')" = "$expected" ] || { echo "DRIFT: $path" >&2; exit 1; }
  printf 'PASS: %s\n' "$path"
}
check_hash "$base/zmsg" 081dc2b7d2f08179b70abfea1e2156035bc7dadd9d511ce2e94d1ce6e3eca8a1
check_hash "$base/zmsg-remote" a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68
check_hash "$base/zmail-notify-recovery-20261011" 1f1c7d010a4792a902f474c9fb1a4f7f4fa0e4703d139540cc62a75221a64e2b
check_hash "$base/zeo" 6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081
[ "$(/usr/bin/readlink /Users/rodbot/.local/bin/zmail)" = "$base/zmail-notify-recovery-20261011" ] || { echo 'DRIFT: zmail alias' >&2; exit 1; }
printf 'PASS: zmail alias\n'
expected=$(cat <<'EOF'
[ "$(/usr/bin/shasum -a 256 /Users/rodbot/.local/share/zeo/messenger/bin/zmsg-remote | /usr/bin/cut -d ' ' -f1)" = "a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68" ] || { echo "zmsg: recovery notification client hash mismatch" >&2; exit 2; }; exec /Users/rodbot/.local/share/zeo/messenger/bin/zmsg-remote notify --hook UserPromptSubmit
EOF
)
jq -e --arg command "$expected" '.hooks.UserPromptSubmit | length == 1 and (.[0].hooks | length == 1 and .[0].command == $command and .[0].timeout == 20)' /Users/rodbot/.claude/settings.json >/dev/null || { echo 'DRIFT: notification hook' >&2; exit 1; }
printf 'PASS: notification hook\n'
check_hash /Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json d3d7c5131af6a270fa27ab91ac6c6d49ad49c20ebe408da7572d04ddb0437d37
check_hash /Users/rodbot/.local/share/zeo/messenger/deploy/codex-seats.json 6583194b66c29e975caff688605f56868b3a80e094734298c729b74b5c75f460
printf '8/8 configuration and pin checks PASS; delivery, automatic wake and release adoption unproved.\n'
