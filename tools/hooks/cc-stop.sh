#!/usr/bin/env bash
# Stop (RULING-206). A subagent's context DIES when it returns; the SOW chain is the only
# thing that survives. Under the paste relay a transcript survived an unfiled session - it
# does not now. ADVISORY: a blocked stop strands work rather than saving it.
#
# Also logs REAL cost (RULING-202 A1: the estimate is superseded where ground truth exists).
# DS6-CHARTER-03 item 5: the Stop payload's own `total_cost_usd` and `usage.*` are ALWAYS
# null - MEASURED corpus-wide, every one of 17 pre-fix rows in session-costs.jsonl. The
# payload carries `transcript_path` instead: the session's own transcript jsonl, which
# carries REAL per-message `message.usage`. TOKENS from that transcript are logged as
# ground truth; cost is DERIVED from tokens x a named, dated rate table below - never
# written as if it were measured.
set -uo pipefail
LOG=tools/stream-instruments/session-costs.jsonl
INPUT=$(cat 2>/dev/null || true)
mkdir -p "$(dirname "$LOG")"
printf '%s\n' "$INPUT" | python3 -c '
import json, sys, datetime, os

raw = sys.stdin.read()
try:
    d = json.loads(raw)
except Exception:
    d = {}

transcript_path = d.get("transcript_path")

# RATE TABLE - USD per MILLION tokens. Source: platform.claude.com/docs/en/pricing via
# the claude-api skill cache, read 2026-08-07. RE-VERIFY before trusting a stale table -
# claude-sonnet-5 carries an INTRODUCTORY price ($2/$10) that expires 2026-08-31; after
# that date this row is wrong until updated to the standard $3/$15.
RATE_TABLE_DATE = "2026-08-07"
RATES = {
    "claude-opus-5":     {"input": 5.00, "output": 25.00},
    "claude-opus-4-8":   {"input": 5.00, "output": 25.00},
    "claude-opus-4-7":   {"input": 5.00, "output": 25.00},
    "claude-opus-4-6":   {"input": 5.00, "output": 25.00},
    "claude-sonnet-5":   {"input": 2.00, "output": 10.00},  # intro; $3.00/$15.00 after 2026-08-31
    "claude-sonnet-4-6": {"input": 3.00, "output": 15.00},
    "claude-haiku-4-5":  {"input": 1.00, "output": 5.00},
}
# Cache tiers are multiples of the SAME models input rate (same source, same date).
CACHE_WRITE_5M_MULT = 1.25
CACHE_WRITE_1H_MULT = 2.00
CACHE_READ_MULT = 0.10


def _num(v):
    return v if isinstance(v, (int, float)) else 0


tokens = {"input": 0, "output": 0, "cache_write_5m": 0, "cache_write_1h": 0, "cache_read": 0}
by_model = {}
n_messages = 0
transcript_error = None

if transcript_path and os.path.isfile(transcript_path):
    try:
        # LAST occurrence wins, keyed by message.id: the transcript repeats a
        # message usage snapshot once per streaming/tool-chunk event under the
        # SAME id, so naively summing every line OVERCOUNTS - MEASURED on a real
        # transcript: 243 usage-bearing lines, only 90 unique message.id (a
        # roughly 2.7x overcount if summed blind). This is the subtler bug a
        # naive first draft of this fix would have shipped in place of nulls.
        seen = {}
        with open(transcript_path, encoding="utf-8", errors="replace") as f:
            for line in f:
                line = line.strip()
                if not line:
                    continue
                try:
                    row = json.loads(line)
                except Exception:
                    continue
                m = row.get("message")
                if not isinstance(m, dict):
                    continue
                u = m.get("usage")
                if not isinstance(u, dict):
                    continue
                mid = m.get("id")
                if mid is None:
                    continue
                seen[mid] = (m.get("model") or "unknown", u)
        n_messages = len(seen)
        for model_id, u in seen.values():
            row = by_model.setdefault(model_id, dict(tokens))
            cc = u.get("cache_creation")
            if isinstance(cc, dict):
                c5 = _num(cc.get("ephemeral_5m_input_tokens"))
                c1h = _num(cc.get("ephemeral_1h_input_tokens"))
            else:
                # older transcript shape with no TTL breakdown - assume 5m (the default)
                c5 = _num(u.get("cache_creation_input_tokens"))
                c1h = 0
            deltas = {
                "input": _num(u.get("input_tokens")),
                "output": _num(u.get("output_tokens")),
                "cache_write_5m": c5,
                "cache_write_1h": c1h,
                "cache_read": _num(u.get("cache_read_input_tokens")),
            }
            for k, v in deltas.items():
                tokens[k] += v
                row[k] += v
    except Exception as e:
        transcript_error = f"{type(e).__name__}: {e}"
else:
    transcript_error = "transcript_path missing or unreadable"


def _cost(model_id, t):
    r = RATES.get(model_id)
    if r is None:
        return None  # unknown model - do not guess a rate
    return (t["input"] * r["input"]
            + t["output"] * r["output"]
            + t["cache_write_5m"] * r["input"] * CACHE_WRITE_5M_MULT
            + t["cache_write_1h"] * r["input"] * CACHE_WRITE_1H_MULT
            + t["cache_read"] * r["input"] * CACHE_READ_MULT) / 1_000_000


cost_by_model = {mid: _cost(mid, t) for mid, t in by_model.items()}
known_costs = [c for c in cost_by_model.values() if c is not None]
cost_total = sum(known_costs) if known_costs else None

rec = {
    "ts": datetime.datetime.now().isoformat(timespec="seconds"),
    "session_id": d.get("session_id"),
    "transcript_path": transcript_path,
    "n_messages": n_messages,
    "transcript_error": transcript_error,
    "tokens": tokens,                        # GROUND TRUTH - summed from the transcript
    "tokens_by_model": by_model,
    "cost_usd_derived": cost_total,          # DERIVED: tokens x RATES above, never measured
    "cost_usd_derived_by_model": cost_by_model,
    "rate_table_date": RATE_TABLE_DATE,
}
if rec["session_id"] or n_messages:
    with open("tools/stream-instruments/session-costs.jsonl", "a") as f:
        f.write(json.dumps(rec) + "\n")
' 2>/dev/null || true
UNCOMMITTED=$(git status --short 2>/dev/null | grep -cE '(^|/)(sow|ruling)/.*\.md$' || true)
if [ "${UNCOMMITTED:-0}" -gt 0 ]; then
  echo "ZEO: ${UNCOMMITTED} SOW/ruling file(s) UNCOMMITTED. Your context dies here; the chain is what survives." >&2
  git status --short | grep -E '(^|/)(sow|ruling)/.*\.md$' | head -5 >&2
fi
exit 0
