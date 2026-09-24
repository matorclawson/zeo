#!/bin/bash
set -euo pipefail
umask 077
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson
wt=/Users/rodbot/code/zeroemployeeorg/zero-employee-architect-reliability-20260916

/usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db

echo "=== [1] gh identity ==="
/opt/homebrew/bin/gh api user --jq '{login:.login,id:.id}' |
  /opt/homebrew/bin/jq -e '.login=="matorclawson" and .id==261499607'

echo "=== [2] ssh identity ==="
ssh_out=$(ssh -n -T git@github.com 2>&1 || true)
grep -q 'Hi matorclawson!' <<<"$ssh_out" && echo "ssh OK" || { echo "$ssh_out"; exit 1; }

echo "=== [3] worktree remote + fetch ==="
git -C "$wt" remote get-url origin | grep -q '^git@github.com:' && echo "remote is ssh"
git -C "$wt" fetch --prune --quiet && git -C "$wt" log --oneline -1 origin/main

echo "=== [4] issue 717 reachable ==="
/opt/homebrew/bin/gh issue view 717 --repo rodriveracom/org-zeroemployeeorg --json title --jq .title

codex=/Users/rodbot/.local/bin/codex
session_dir=$(mktemp -d /tmp/codex-717.XXXXXX)
socket="$session_dir/server.sock"

"$codex" app-server \
  --listen "unix://$socket" \
  --disable shell_snapshot \
  -c 'shell_environment_policy.set.GH_CONFIG_DIR="/Users/rodbot/.config/gh-matorclawson"' \
  >"$session_dir/server.log" 2>&1 &
server_pid=$!
trap 'kill "$server_pid" 2>/dev/null || true' EXIT

for i in {1..100}; do
  test ! -S "$socket" || break
  kill -0 "$server_pid" 2>/dev/null || { cat "$session_dir/server.log"; exit 1; }
  sleep 0.1
done
test -S "$socket"

exec "$codex" --model gpt-6-astra --remote "unix://$socket" \
  --sandbox danger-full-access --ask-for-approval never \
  -C "$wt" \
  'You are the runtime Codex continuing org issue 717 (ci-orchestration SOW-01, now rev 8). Operator has terminal access only and relays nothing you can read yourself.
FIRST, from your own process, verify and print: gh api user (expect matorclawson 261499607); ssh -n -T git@github.com (expect matorclawson); git fetch in this worktree (origin/main expected b696be62); gh issue view 717 title. If any fails, print the exact error and the single operator command that fixes it, then stop. Do not retry auth.
THEN read, in this order: the last 15 comments of issue 717; /Users/rodbot/.local/share/zeo-independent/issue-717/RESTART-HANDOFF.md (treat as pre-PR-134 and stale where it conflicts with the issue); /Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/ (attempt.hGXQCA, clock-trace-v1, clock-journals.txt).
Ground you must confirm, not assume: PR 134 merged at b696be62 via the R-8 bootstrap path; worktree remote switched to SSH today; origin now has principal/worker-v2-review-20260919 (report its head and whether a PR exists — it was local-only at 40bdc225 in your last report); PR 133 fresh gate FAILED at cd8227aa; zeoci guest clock steps backward ~200ms every 10s from lima-guestagent SyncTime with +500ppm drift (trace and journal retained).
Priorities: (1) propose the zeoci clock remedy as an operator act with the exact Lima/Colima configuration change, its rollback, and the falsification test; no change performed by you; (2) after the clock is trusted, the PR 133 sequence per rev 8 as corrected: merge main into the branch, fresh full isolated gate, receipt, bootstrap policy bound to its worktree, fast-forward publish, App check readback, mark ready; (3) worker-v2 status and the four-head ruling still open.
Rules unchanged: never push, install, activate, revoke or write a ruleset yourself; print operator commands; cite file:line or UNKNOWN; every report ends with git rev-parse HEAD and git status --short.'
