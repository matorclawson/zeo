---
sow: doctrine-recon
project: ducktyper
rev: c
n: 4
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: b
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 1f787a0
last_head_work_repo: 1f787a0
issue_first: true
ledger:
  - claim: doctrine-recon-charter-DoD-complete-and-now-formally-CLOSED
    state: FINDING
    commit: self
    check: "SOW-03 rev-b states the DoD complete with every SOW-01 X row RULED; each row's verdict resolves against ruling/RULING-002-directive-2-adjudication.md, which carries landing_commit 03e93e0 (non-empty = in force). Chain SOW-01 rev-a -> SOW-02 -> SOW-03 rev-b -> this file is walkable by ls -t sow/doctrine-recon/. Gate: uv run sow-lint sow/doctrine-recon/ before filing."
    gate: "uv run sow-lint"
  - claim: filed-by-master-for-a-despawned-stream-authorship-stated-not-implied
    state: FINDING
    commit: self
    check: "Authorship is Master's, declared here rather than inferred: the doctrine-recon stream concluded 2026-07-14 and is not running. Per RULING-004 the Master files SOWs too; per section 5 this is a NEW incremented file, never an edit of SOW-03's bytes."
---

# DOCTRINE-RECON SOW-04 — the closeout the stream never filed (Master files it)

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** CLOSEOUT

> Filed by Master Claude (CTO), not by the stream — doctrine-recon concluded on 2026-07-14 and was
> despawned without a closeout. Its work is not in question; its STATE was.

## Why this file exists (the gap, named plainly)
SOW-03 rev-b ended with "The charter's DoD is COMPLETE… No open triggers remain for this stream" —
and then carried `status: FINDING, lifecycle: DECISION-RECORD` into silence. **A stream that
finished its work and never filed its closeout is indistinguishable, to the next Claude, from a
stream that is quietly alive.** That is the exact ambiguity section 13 exists to kill, and it was
found not by a gate but by the operator asking "did doctrine-recon fully conclude? is it fully shut
down?" — the answer being *yes* and *no* respectively. FINDING is an honest state for a verified
observation; it is not a terminal state. The chain needed a last file that says so.

## What the stream delivered (unchanged, not re-litigated)
- **SOW-01 rev-a** — prior art documented; the corpus citations stand as the ground for the
  prior-art side and need no re-derivation.
- **SOW-02** — disposition recorded (HELD, since resolved).
- **SOW-03 rev-b** — the adjudication recorded against VERIFIED directive bytes: every X row RULED
  (X1 dissolves to E1; X2 render-loop = pre-freeze L4 with invariant #11 binding; X3 Script Writer
  re-phases D6 with three reconciliations; A4 name-collision disambiguated by decree; X4 asset
  manifest IS the AG registry; X5 both moats named), C1-C4/E1/N1 ratified, finding 0 CURED, H2/H3
  routed to Master's queue (both since cured), H4 partially cured with its residue routed as named
  Louie-charter inputs.

## Terminal state
**CLOSED.** No open triggers. A future reader adjudicating any Louie / Narration Engine / staging /
manifest charter starts from RULING-002 + this chain.

## The ONE carry-forward, re-routed so it does not die with the stream
`project:` backfill for `sow/doctrine-recon/` — waits on DOCS-SORT's migration-design (SOW-02's
flag stands). It is a paperwork item on a CLOSED chain, and it belongs to DOCS-SORT's migration
work, NOT to a revived doctrine-recon. Closing this stream does not close that item; the item now
has an owner and a home that is not this chain's silence.

## Finding banked from the closing (for the diary)
**A concluded stream without a closeout is a fossil that reads as a heartbeat.** The org's SOW
states include CLOSEOUT and HANDOVER precisely so that "done" is legible from the outside, and
doctrine-recon proved that a stream can do everything right — recon, adjudication, byte-grounded
verdicts — and still leave the fleet unable to tell whether it is alive. The failure is cheap to
fix and cheaper to prevent: **a charter's DoD is not met until the closeout is filed.** Candidate
mechanism (routed to DOCS-SORT with the v2 lint, not decreed here): the linter can flag a chain
whose head is `FINDING`/`PROGRESS` and whose `updated:` is older than N days as SUSPECT-DORMANT —
staleness applied to the STREAM, not just the document. That is the section 13 discipline one layer
up, and it is the mechanism this finding earns rather than a re-statement.
