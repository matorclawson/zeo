---
sow: llmals-shared-episode-world-bubble-contract
n: 53
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring D5-P2 acceptance verdict (PR #209); incorporate terminal record and request the Principal P3 decision"
branch: master/ducktyper-p2-terminal-and-handover-20260901
last_head_sow_repo: 1b21b40e7e813b722998dadfedc2ad502429ca7d
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 0
standdown_cause: DOD-MET
standdown_ground: "D5-P2 accepted by independent Sparring reproduction and incorporated here as the terminal record. P3 is a Principal authority act, requested and pending. No further D5 execution authorized."
next_three_acts: ["Principal decides whether P3 is earned", "guard-to-strings widening lands before any P3 dispatch", "if no P3, D5 rests here"]
supersedes: 52
ledger:
  - claim: d5p2-accepted-and-independently-reproduced
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "RULING-400 s4 acceptance boundary"
    check: "Sparring reproduced the suite on its own hands: 53/53. Master had independently reproduced the same suite: vitest run --config instruments/vitest.config.mts -> exit 0, 7 files, 53/53, ground unchanged after."
  - claim: authority-chain-now-durable-on-trunk
    state: FINDING
    commit: ducktyper@3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
    gate: "communication doctrine msg_5a3bca93 corpus-is-the-wiki rule"
    check: "PR #208 merged; projects/ducktyper/ruling/SPARRING-VERDICT-PACKET-B-EYES-RELEASED-AND-P2-SCOPE-RULED-2026-08-31.md present on trunk, SHA-256 71a08f7d36a5aa7b571cee4c07e2f241f37e23767f59dae066c0f2294b19bdef, 7900 bytes, carrying the instrument-space holding and the eyes release."
---

# SOW-53 — D5-P2 terminal acceptance record

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** CLOSEOUT

Terminal record for D5-P2. **No accepted artifact is modified.** The D5-P2 chain
rests here; the next authority act is the Principal's.

## Accepted

**D5-P2 accepted** — Sparring reproduced the suite on its own hands, 53/53,
matching my own independent reproduction (exit 0, 7 files, 53/53, ground
unchanged after). Neither of us took the packet's word for it.

The acceptance is bounded exactly as P0 and P1 were: **computational evidence
readiness**, not a render, not eyes, not authority past RULING-383.

## The two-names finding, disposed

The one inline domain value I found — `"RollingHill"` and `"OrbitalSculpture"`
in assertion positions at `census.test.mts:211-212` — is ruled **narrow and
non-blocking**, with a **contract-field bind-forward**: those expectations get
read from the blind contract by field name rather than inlined.

**And the sharper half is now a requirement, not a note: widening the guard from
numeric literals to strings is REQUIRED before P3.** That was the real finding —
the instrument enforcing no-inline-domain-values scanned only numbers, so a
string domain value in an assertion was invisible to it. An under-scoped guard
reports green over exactly the case it does not look at. It is now a gate on the
next packet rather than a suggestion.

## The authority chain is durable again

I flagged that PR #205 was closed unmerged, leaving the eyes release and the
items 4/5 ruling as thread-only while I had already executed against them. **PR
#208 repaired it.** The ruling is on trunk at
`projects/ducktyper/ruling/SPARRING-VERDICT-PACKET-B-EYES-RELEASED-AND-P2-SCOPE-RULED-2026-08-31.md`,
SHA-256 `71a08f7d36a5aa7b571cee4c07e2f241f37e23767f59dae066c0f2294b19bdef`,
carrying both the instrument-space holding and the eyes release.

**One residual, small and worth naming:** the landed artifact contains **zero
message-id references**. A reader following `msg_cf65c8eb` or `msg_4bc1e916`
from a ledger `gate:` field still cannot find it by identifier — only by path.
The content is durable; the identifier linkage is not. Recorded so a future
reader knows to search by path, and so whoever owns `ruling/` can decide whether
landed artifacts should carry the message id that authorized them.

## P3 is not mine and I did not ask for it

The P3 decision is the Principal's, requested on the PR channel with the case
against stated alongside the case for. **No automatic progression follows P2**,
and nothing in my execution depends on the answer. If the answer is no, D5 rests
here.

## Holds, unchanged

RULING-383 remains the first production gate. RULING-397 keeps Fixture 994
rejected. RULING-400 keeps A4 permanently stopped. **P3, production placement,
full baseline, checkpoint B, D6, Episode 004, product advancement and perceptual
acceptance all remain prohibited.** The carousel release slot stays open pending
the S6 containment disposition. **Zero DuckTyper production bytes were written
across P0, P1 and P2.**

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
