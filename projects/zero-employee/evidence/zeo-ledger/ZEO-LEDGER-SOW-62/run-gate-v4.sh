#!/bin/bash
# run-gate-v4.sh - (v4: fetches only the tested commit into an empty repository instead of cloning, because a clone copies every ref and failed on an unrelated broken ref on 2026-10-02; v3: the admission check moved from before the clone to right before the gate, and is skipped when GATE_LOCK is set because the lock then admits; v2: the org profile clones from the local org-ledger checkout after a fetch, not over the network: v1 hung on a dropped GitHub clone on 2026-10-02 and never ran the gate. Nothing else changes.) ZEO-LEDGER's one gate runner (the elders, org #734 comment 5942397930, item 6: "a common gate runner
# that preserves the command's actual exit status and records the tested commit automatically"). It replaces the
# hand-written gate lines whose trailing echo masked an exit 2 and whose commit hashes were typed from memory.
#   - clones the exact commit into a fresh directory and proves HEAD equals it before running anything;
#   - runs the gate with its own exit status captured directly (no pipeline, no trailing command);
#   - writes report.txt from git and the run itself: head, profile, command, exit, duration, host, load at start and
#     end, ok and FAIL line counts, the log's sha256, and the last lines;
#   - exits with the gate's own status.
# Mutual exclusion: when GATE_LOCK is set (the shared atomic host lock, once ZEO-RT's cross-seat proof lands), the
# gate runs inside it as: $GATE_LOCK -- <gate command>; until then the caller waits for no make/gmake and a
# five-minute load under 8 (ZEO-LEDGER-SOW-56, item 4). Admission is checked here too and refuses rather than waits.
# Profiles: zero-employee (gmake verify in a clone of the D1 work clone), org (run-org-verify-v2.sh's environment),
# selftest-pass / selftest-fail (prove the exit is preserved without a real gate).
# Usage: run-gate-v4.sh <profile> <40-hex commit> <out-dir>
set -uo pipefail
PROFILE=${1:-}; SHA=${2:-}; OUT=${3:-}
[ -n "$PROFILE" ] && [[ "$SHA" =~ ^[0-9a-f]{40}$ ]] && [ -n "$OUT" ] || { echo "usage: run-gate-v4.sh <profile> <40-hex commit> <out-dir>"; exit 64; }
[ -e "$OUT" ] && { echo "REFUSE: $OUT exists; every run gets a fresh directory"; exit 65; }
Z=/Volumes/ZeoWork/tmp/zeo-ledger
case "$PROFILE" in
  zero-employee) SRC=$Z/d1/zero-employee; CMD=(/opt/homebrew/bin/gmake verify);;
  org) git -C /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger fetch -q origin || { echo "REFUSE: fetch failed"; exit 66; }; SRC=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger; CMD=(/opt/homebrew/bin/gmake verify)
       export ZEO=/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
       export ZEO_EXPECTED_SHA256=54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
       export ZEO_RUNTIME_SOURCE=$Z/runtime-src-6f26535b;;
  selftest-pass) SRC=""; CMD=(/bin/sh -c 'echo "ok  fixture"; exit 0');;
  selftest-fail) SRC=""; CMD=(/bin/sh -c 'echo "--- FAIL: fixture"; echo FAIL; exit 3');;
  *) echo "REFUSE: unknown profile $PROFILE"; exit 64;;
esac
load5() { sysctl -n vm.loadavg | awk '{print $3}'; }
mkdir -p "$OUT" && WT="$OUT/checkout" && LOG="$OUT/gate.log"
if [ -n "$SRC" ]; then
  # v4: fetch only the one commit into an empty repository; a clone copies every ref and failed on an unrelated broken one.
  git init -q "$WT" && git -C "$WT" fetch -q --no-tags "$SRC" "$SHA" || { echo "REFUSE: $SHA could not be fetched from $SRC"; exit 66; }
  git -C "$WT" checkout -q --detach "$SHA" || { echo "REFUSE: $SHA did not check out"; exit 66; }
  HEAD=$(git -C "$WT" rev-parse HEAD)
  [ "$HEAD" = "$SHA" ] || { echo "REFUSE: checkout HEAD $HEAD is not $SHA"; exit 66; }
  [ -z "$(git -C "$WT" status --porcelain)" ] || { echo "REFUSE: checkout is not clean"; exit 66; }
else
  mkdir -p "$WT"; HEAD=$SHA
fi
# v3: admission is checked here, after the clone and right before the gate, so the recorded start load is the admitted one.
if [ "${PROFILE#selftest}" = "$PROFILE" ] && [ -z "${GATE_LOCK:-}" ]; then
  if pgrep -x make >/dev/null || pgrep -x gmake >/dev/null; then echo "REFUSE: another make or gmake is running; wait and retry"; exit 75; fi
  awk -v l="$(load5)" 'BEGIN { exit !(l < 8) }' || { echo "REFUSE: five-minute load $(load5) is not under 8; wait and retry"; exit 75; }
fi
LOAD_START=$(sysctl -n vm.loadavg); START=$(date +%s); STARTED=$(date -u +%Y-%m-%dT%H:%M:%SZ)
if [ -n "${GATE_LOCK:-}" ]; then
  ( cd "$WT" && $GATE_LOCK -- "${CMD[@]}" ) > "$LOG" 2>&1
else
  ( cd "$WT" && "${CMD[@]}" ) > "$LOG" 2>&1
fi
RC=$?
END=$(date +%s)
{
  echo "head: $HEAD"
  echo "profile: $PROFILE"
  echo "command: ${CMD[*]} (clean clone at the exact head; $(go version 2>/dev/null | awk '{print $3}'); runner run-gate-v4.sh${GATE_LOCK:+; lock: $GATE_LOCK})"
  echo "exit: $RC"
  echo "started: $STARTED"
  echo "duration: $((END - START)) s"
  echo "host: $(hostname -s), native"
  echo "load at start: $LOAD_START; at end: $(sysctl -n vm.loadavg)"
  echo "ok lines: $(grep -c '^ok ' "$LOG"); FAIL lines: $(grep -cE '^(FAIL|--- FAIL)' "$LOG")"
  echo "log sha256: $(shasum -a 256 < "$LOG" | cut -c1-64)"
  echo "last lines:"
  tail -3 "$LOG" | sed -e 's/\x1b\[[0-9;]*m//g' -e 's/\x1b(B//g' -e "s#$WT/##g"
} > "$OUT/report.txt"
cat "$OUT/report.txt"
exit $RC
