#!/usr/bin/env bash
# start-architect-v1.sh - starts the Stage A Architect on matormini (ZEO-LEDGER-SOW-89 section 4), on the operator's
# instruction of 2026-10-09 ("go and create the architect, write the startup script") and his permission rule for this
# exact command. One Architect only: refuses if tmux session "architect" exists. Host and user guard first. The checkout
# is a detached worktree of org main, added under fetch-lock-v1. Claude Code starts with its normal permission prompts;
# nothing here skips them. The boot prompt is typed into the session once it's up.
# The operator talks to it with: tmux attach -t architect
# zeo stream up was not used: no host launcher exists on matormini, and it would create and push records/architect for a
# seat whose charter forbids writing records (ZEO-LEDGER-SOW-89 successor records this).
# Usage: bash start-architect-v1.sh
set -euo pipefail
K=/Volumes/ZeoWork/zeo-evidence/architect/stage-a-kit-v1
A=/Volumes/ZeoWork/zeo-evidence/architect
ORG=/Users/rodbot/code/zeroemployeeorg/org
WT=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
LOCK=/Volumes/ZeoWork/tmp/zeo-ledger/fetch-lock-v1.sh
[ "$(scutil --get LocalHostName)" = Mac-mini ] && [ "$(id -un)" = rodbot ] || { echo "REFUSE: not matormini/rodbot"; exit 64; }
tmux has-session -t architect 2>/dev/null && { echo "REFUSE: tmux session architect already exists; attach with: tmux attach -t architect"; exit 65; }
CHARTER=$(jq -r .charter.commit "$K/architect.seat-manifest.json")
[[ "$CHARTER" =~ ^[0-9a-f]{40}$ ]] || { echo "REFUSE: no charter commit in the manifest"; exit 66; }
bash "$LOCK" 900 git -C "$ORG" fetch -q origin main records/zeo-ledger
git -C "$ORG" cat-file -e "$CHARTER:projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-42-architect-charter-rev-c-one-seat.md" || { echo "REFUSE: charter rev c not at $CHARTER"; exit 66; }
if [ ! -e "$WT" ]; then
  bash "$LOCK" 900 git -C "$ORG" worktree add --detach "$WT" origin/main
fi
git -C "$WT" cat-file -e "$CHARTER^{commit}" || { echo "REFUSE: $WT cannot read $CHARTER"; exit 66; }
mkdir -p "$A/threads"
sed "s/CHARTER_COMMIT/$CHARTER/" "$K/boot-prompt-v1.md" > "$A/boot-prompt-started.md"
tmux new-session -d -s architect -c "$WT" claude
sleep 12
tmux send-keys -t architect -l "$(cat "$A/boot-prompt-started.md")"
sleep 1
tmux send-keys -t architect Enter
date -u +%Y-%m-%dT%H:%M:%SZ > "$A/started-at.txt"
echo "STARTED: tmux session architect in $WT; charter $CHARTER; attach with: tmux attach -t architect"
