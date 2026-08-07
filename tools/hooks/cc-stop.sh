#!/usr/bin/env bash
# Stop (RULING-206). A subagent's context DIES when it returns; the SOW chain is the only
# thing that survives. Under the paste relay a transcript survived an unfiled session - it
# does not now. ADVISORY: a blocked stop strands work rather than saving it.
# Also logs REAL cost. RULING-202 A1: the estimate is superseded where ground truth exists.
set -uo pipefail
LOG=tools/stream-instruments/session-costs.jsonl
INPUT=$(cat 2>/dev/null || true)
mkdir -p "$(dirname "$LOG")"
printf '%s\n' "$INPUT" | python3 -c '
import json,sys,datetime,pathlib
raw = sys.stdin.read()
try: d = json.loads(raw)
except Exception: d = {}
u = d.get("usage") or {}
rec = {"ts": datetime.datetime.now().isoformat(timespec="seconds"),
       "session_id": d.get("session_id"),
       "cost_usd": d.get("total_cost_usd"),
       "cache_creation": u.get("cache_creation_input_tokens"),
       "cache_read": u.get("cache_read_input_tokens"),
       "output": u.get("output_tokens")}
if rec["session_id"] or rec["cost_usd"] is not None:
    with open("tools/stream-instruments/session-costs.jsonl","a") as f:
        f.write(json.dumps(rec)+"\n")
' 2>/dev/null || true
UNCOMMITTED=$(git status --short 2>/dev/null | grep -cE '(^|/)(sow|ruling)/.*\.md$' || true)
if [ "${UNCOMMITTED:-0}" -gt 0 ]; then
  echo "ZEO: ${UNCOMMITTED} SOW/ruling file(s) UNCOMMITTED. Your context dies here; the chain is what survives." >&2
  git status --short | grep -E '(^|/)(sow|ruling)/.*\.md$' | head -5 >&2
fi
exit 0
