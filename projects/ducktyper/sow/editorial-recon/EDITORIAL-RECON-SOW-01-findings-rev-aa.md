---
sow: editorial-recon
rev: aa
n: 1
schema_rev: 17
project: ducktyper
created: 2026-08-16
updated: 2026-08-16
supersedes: z
status: HELD                   # RESTING. Closes the one genuine gap rev-z's archaeology left open.
lifecycle: CLOSEOUT-RECORD     # the receipt closing the RULING-067 citation loop rev-z found standing.
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
issue_first: true
resolved_by: "ruling: RULING-067"
done_when: "n/a — this is the closure itself, not a fenced direction"
restaufwand: 0
ledger:
  - claim: ruling-067-citation-loop-closed
    state: SHIPPED
    commit: self
    check: "none — this filing IS the citation; grep RULING-067 this file -> present, resolved_by field present"
    gate: "none — a frontmatter/prose closure act, not a code change"
---

# EDITORIAL-RECON-SOW-01 — Rev AA: closing the RULING-067 citation loop (Master act)

## WHAT THIS IS

Master, filing directly on this chain (RULING-020 s7's sanctioned frontmatter-only-write class:
"Master on stale-requested_by closures"). This is not new recon — `rev-z`
(`EDITORIAL-RECON-SOW-01-findings-rev-z.md:202-221`) already did the archaeology and found the one
genuine gap standing: **RULING-067 landed 2026-07-23 and was never formally cited back by this
chain**, only mentioned twice in `rev-y`, and both mentions were about an unrelated `--locate`
tool-discrepancy investigation, not about RULING-067's own disposition. `rev-z` names this
precisely: "ANSWERED-UNACKNOWLEDGED IN SUBSTANCE, standing."

## THE CLOSURE

RULING-067 (`ruling/RULING-067-rev-p-sfx-disposal.md`) disposed the SFX-vault escalation this
chain raised at `rev-p` (F1/F2/F3):
- **F1** (sfx vault scope) → routed to the `sfx-vault` stream, which by the time the ruling landed
  was already chartered.
- **F2** (index-first vs bulk ingest) → left to `sfx-vault`'s own chain to decide.
- **F3** (picker vs closed-enum architecture) → resolved as a manifest-backed, fail-closed
  registry, a consequence of Directive 4 rather than a fresh design call.

**This chain owes no further work on F1/F2/F3.** All three were routed OUT of editorial-recon's
surface at ruling time — the loop that was open was a citation/bookkeeping gap (this chain never
said "received"), not a substantive gap (the work itself). Separately verified (not by this
filing, per Chesterton's fence — recorded here for the reader, not re-derived): `sfx-vault`'s own
chain (`SFX-VAULT-SOW-10` through `SOW-17`) actively cites RULING-067 and adjacent rulings,
confirming the routed work has a live home and is progressing there.

**`resolved_by: "ruling: RULING-067"` above is the receipt.** Per the tool runbook, this is one of
the three mechanical ways an open question closes (a citing rev, a CLOSEOUT, or a `resolved_by`
field) — this filing supplies both a citing rev AND the field, so no tool ambiguity survives it.

## WHAT THIS DOES NOT TOUCH

- The `--locate`/`--board` tail-selection defect `rev-z` §0 documents (misreporting `rev-k` as
  latest) is UNCHANGED by this filing and remains routed to `MASTER-SOW-07`/`doctrine-recon`. This
  filing does not attempt to fix it — noted here only so a reader of `rev-aa` doesn't assume it
  did. **Durability-audit note for whoever next touches that tooling ticket:** as of this session
  the defect reproduced a fourth time (this session's own `zeo --locate editorial-recon` call
  returned `rev-k`); still standing, still not this stream's to fix.
- The gate-CLI census (`RULING-110`, still Master's to charter) and the deferred bubble-density
  candidate (`rev-t`, no closing note) are untouched — `rev-z` §6 already carries them forward
  correctly and this filing does not re-state or re-decide them.
- No new recon. Every fact above is `rev-z`'s, cited, not re-derived.

## TERMINAL STATE

`status: HELD` (RESTING, per Rev 16/RULING-202) — the correct chain-tail state for a stream with
no further owed work of its own after this closure. The gate-CLI census and the tooling defect
remain owed, but they are Master's/`doctrine-recon`'s to charter, not a fence on this chain.
