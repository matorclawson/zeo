#!/bin/bash
# helper-run-v1.sh - runs ZEO-RT's org governance helper on an integration tip, preflight then range, inside fetch-lock-v1.sh
# (elders' note r17, org 734 6073629179: two tools that fetch into the same repo take one lock). The fetch, the worktree add,
# both helper runs and the worktree removal all hold the lock, so run-gate-v8's fetch waits for them, and they wait for it.
# Usage: helper-run-v1.sh <integration-branch> <40-hex tip> <40-hex base> <out-prefix>
# Writes <out-prefix>-preflight.txt and <out-prefix>-range.txt; exits non-zero if either helper run does.
set -uo pipefail
B=$1; T=$2; BASE=$3; O=$4
[[ "$T" =~ ^[0-9a-f]{40}$ ]] && [[ "$BASE" =~ ^[0-9a-f]{40}$ ]] || { echo "usage: helper-run-v1.sh <branch> <tip> <base> <out-prefix>"; exit 64; }
G=/Users/rodbot/.local/share/zeo/org-governance-hook-v1/bin/zeo-org-governance
R=/Users/rodbot/code/zeroemployeeorg/org
P=$(mktemp -d /Volumes/ZeoWork/tmp/zeo-ledger/pf.XXXXXX); rmdir "$P"
inner() {
  git -C "$R" fetch -q origin "$B" || { echo "REFUSE: fetch of $B failed"; return 66; }
  git -C "$R" worktree add -q --detach "$P" "$T" || { echo "REFUSE: worktree add failed"; return 66; }
  "$G" --preflight-only --root "$P" --head "$T" > "$O-preflight.txt" 2>&1; pre=$?
  "$G" --root "$P" --base "$BASE" --head "$T" > "$O-range.txt" 2>&1; rng=$?
  git -C "$R" worktree remove "$P"
  echo "helper $(shasum -a 256 "$G" | cut -c1-8): preflight rc=$pre range rc=$rng"
  [ $pre = 0 ] && [ $rng = 0 ]
}
if [ "${HELPER_RUN_INNER:-}" = 1 ]; then inner; exit $?; fi
HELPER_RUN_INNER=1 exec bash /Volumes/ZeoWork/tmp/zeo-ledger/fetch-lock-v1.sh "${FETCH_LOCK_WAIT:-900}" bash "$0" "$@"
