---
sow: ds-6
n: 13
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 12
issue_first: true
requested_by: projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md
done_when: "cc-stop.sh, run against a real Stop payload naming a real transcript_path, writes a session-costs.jsonl row with non-null token counts summed from that transcript's per-message usage, deduped by message.id so a message repeated across streaming/tool-chunk lines is not double-counted; cost is present only as cost_usd_derived, computed from tokens x a dated rate table, never written under a name that reads as measured"
restaufwand: "0 for this SOW's own scope; the rate table is dated 2026-08-07 and the sonnet-5 row is explicitly intro pricing expiring 2026-08-31 - re-verifying and updating that row after the expiry date is standing restaufwand for whoever owns this hook, not scheduled anywhere"
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 64a5278
last_head_work_repo: 64a5278
ledger:
  - claim: cc-stop-reads-transcript-path-not-the-always-null-payload-fields
    state: SHIPPED
    commit: self
    check: "MEASURED before the fix: grep -c '\"cost_usd\": null' tools/stream-instruments/session-costs.jsonl -> 17 of 17 rows, corpus-wide, zero exceptions - the payload's own total_cost_usd and usage.* fields are never populated. Reproduced live after the fix: echoing a real Stop payload naming a real transcript_path (this session's own sibling transcript, 423399f3-6640-47a4-b209-c664cf2a896d.jsonl) into the rewritten script produced tokens: {input:164, output:113385, cache_write_5m:0, cache_write_1h:213612, cache_read:12824461} - all populated, all non-null, matching an independent hand-computed dedup of the same transcript to the token"
  - claim: message-id-dedup-prevents-a-2-7x-overcount
    state: SHIPPED
    commit: self
    check: "MEASURED before designing the fix: the same real transcript carries 243 usage-bearing lines but only 90 unique message.id values - a naive sum-every-line implementation (the obvious first draft) would have overcounted every token field by roughly 2.7x, trading the null bug for a silent overcount bug that looks MORE plausible because it is non-null. Verified the shipped code takes the LAST occurrence per message.id: n_messages in the logged row reads 90, not 243, on the same real transcript"
  - claim: cost-is-derived-never-measured-and-is-named-as-such
    state: SHIPPED
    commit: self
    check: "grep -n 'cost_usd_derived' tools/hooks/cc-stop.sh -> present, and grep -n '\"cost_usd\":' (the OLD unqualified key) -> absent from the new script (only survives in old, unmodified log rows). The rate table (RATES dict, RATE_TABLE_DATE = 2026-08-07) is a literal, readable constant in the script, sourced from the claude-api skill's cached pricing table read the same day, with the claude-sonnet-5 introductory-price expiry (2026-08-31) recorded inline as a comment rather than silently baked in forever. cost_usd_derived is null (not a wrong number) when the model_id is not in RATES, rather than guessing a rate"
  - claim: failure-paths-degrade-honestly-never-crash-never-fabricate
    state: SHIPPED
    commit: self
    check: "reproduced three failure shapes directly: (1) Stop payload with no transcript_path -> transcript_error: 'transcript_path missing or unreadable', tokens all zero, cost_usd_derived: null, exit 0; (2) transcript_path naming a file that does not exist -> identical honest-null shape, exit 0; (3) empty stdin and non-JSON stdin -> exit 0, no crash, no row written (session_id absent and n_messages 0, so the write-guard correctly declines to log a content-free row). bash -n tools/hooks/cc-stop.sh and an ast.parse() of the embedded python block both pass"
---

# ds-6-SOW-13 — the Stop hook logs real tokens, and a dated derived cost

## 0 — THE BUG, AND THE FIX ALREADY PROVEN BEFORE I STARTED

The operator's own charter for this item already carried the proof: `cc-stop.sh` read
`total_cost_usd` and `usage.*` off the Stop hook's top-level payload, and every one of 17
rows in `session-costs.jsonl` showed `cost_usd: null`. The remedy — read `transcript_path`
instead, sum `message.usage` from the session's own transcript jsonl — was handed to me
already measured on one real transcript. My job was to build it correctly and prove it
against a SECOND real transcript, independently.

## 1 — THE BUG I FOUND THAT WASN'T IN THE BRIEF

Before writing the fix, I inspected the transcript's actual shape rather than trusting the
charter's summary of it. **A naive "sum every usage-bearing line" implementation — the
obvious first draft, and what I nearly shipped — silently overcounts.** A single assistant
message appears multiple times in the transcript (once per streaming chunk / tool-call
sub-event), each carrying an IDENTICAL usage snapshot under the SAME `message.id`. Measured
on a real transcript: 243 lines carry a `message.usage` object, but only 90 distinct
`message.id` values exist among them — a blind sum would have overcounted every token field
by roughly 2.7x. This is the more dangerous bug of the two, because a wrong non-null number
looks MORE trustworthy than an honest null, not less. The shipped code dedupes by
`message.id`, keeping the last-seen usage snapshot per unique message.

## 2 — WHAT IS GROUND TRUTH AND WHAT IS DERIVED, KEPT VISIBLY SEPARATE

Per the operator's own instruction: **there is no cost key anywhere in the transcript.**
`tokens` (input, output, cache_write_5m, cache_write_1h, cache_read) is the measured
ground truth, summed straight from `message.usage`. `cost_usd_derived` is a SEPARATE field,
computed as tokens × a literal, dated `RATES` table in the script (sourced from the
claude-api skill's cached pricing page, read 2026-08-07) plus the standard cache-tier
multipliers (1.25× for a 5-minute write, 2.0× for a 1-hour write, 0.1× for a read). The
field name says `_derived`, not `_usd`, on purpose — a reader must not be able to mistake a
computed number for a measured one. The `claude-sonnet-5` row is explicitly the
INTRODUCTORY price ($2/$10 per MTok), with the 2026-08-31 expiry recorded as a comment next
to it, so the table's own staleness is visible rather than silently wrong after that date.

## 3 — WHAT THIS SOW DOES NOT DO

- **No backfill of the 17 null historic rows.** They stay null; the log is append-only and
  this fix only changes what NEW rows look like.
- **No scheduled rate-table refresh.** The `claude-sonnet-5` intro-price expiry is named in
  a comment, not enforced by any mechanism — recorded as restaufwand.
- **RULING-202 A1's own 0.28-cold / 0.02-warm estimate is not touched.** This SOW gives that
  argument fresh ground truth to compare itself against going forward; it does not re-derive
  or validate the estimate itself, which is a separate analysis this SOW does not attempt.

---
TOOLSMITH, 2026-08-07. Execution model: **AGENT** (RULING-206).
