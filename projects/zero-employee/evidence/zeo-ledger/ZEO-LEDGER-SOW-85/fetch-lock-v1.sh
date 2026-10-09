#!/bin/bash
# fetch-lock-v1.sh - one lock for every ZEO-LEDGER tool that fetches into, or adds worktrees to, the shared org repository
# (elders' note r17, org 734 6073629179: "one after the other is a habit; a lock file is a mechanism. Two tools that fetch
# into the same repo take one lock, and the second waits or refuses with a named error"). Paid failure: on 2026-10-09
# run-gate-v7's fetch and RT's helper's fetch ran at once in /Users/rodbot/code/zeroemployeeorg/org and the gate refused.
# The lock is a directory (mkdir is atomic on one host) inside that repository's common git dir, holding the owner's pid,
# command and start time. A holder whose pid no longer runs is a stale lock: it is reported by name and taken over.
# Usage: fetch-lock-v1.sh <wait-seconds> <command> [args...]
# Exits: the command's own status; 75 FETCH-LOCK-BUSY when the wait runs out; 64 usage.
set -uo pipefail
LOCK=${FETCH_LOCK_DIR:-/Users/rodbot/code/zeroemployeeorg/org/.git/zeo-ledger-fetch.lock}
WAIT=${1:-}; shift || true
[[ "$WAIT" =~ ^[0-9]+$ ]] && [ $# -gt 0 ] || { echo "usage: fetch-lock-v1.sh <wait-seconds> <command> [args...]" >&2; exit 64; }
deadline=$(( $(date +%s) + WAIT ))
while ! mkdir "$LOCK" 2>/dev/null; do
  owner=$(cat "$LOCK/pid" 2>/dev/null || echo "")
  if [ -n "$owner" ] && ! kill -0 "$owner" 2>/dev/null; then
    echo "FETCH-LOCK-STALE: holder pid $owner ($(cat "$LOCK/cmd" 2>/dev/null)) is not running; taking the lock over" >&2
    rm -f "$LOCK/pid" "$LOCK/cmd" "$LOCK/since"; rmdir "$LOCK" 2>/dev/null; continue
  fi
  if [ "$(date +%s)" -ge "$deadline" ]; then
    echo "FETCH-LOCK-BUSY: $LOCK held by pid ${owner:-?} ($(cat "$LOCK/cmd" 2>/dev/null)) since $(cat "$LOCK/since" 2>/dev/null); waited ${WAIT}s" >&2
    exit 75
  fi
  sleep 1
done
echo $$ > "$LOCK/pid"; printf '%s\n' "$*" > "$LOCK/cmd"; date -u +%Y-%m-%dT%H:%M:%SZ > "$LOCK/since"
trap 'rm -f "$LOCK/pid" "$LOCK/cmd" "$LOCK/since"; rmdir "$LOCK" 2>/dev/null' EXIT
"$@"
