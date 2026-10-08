---
sow: typeface
project: profrod-site
rev: d
n: 4
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: c
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/profrodai/org
branch: main
last_host: matormini-01
last_head_sow_repo: c793b61eb7fd4e9537b3b72068afdb0ddc536cd4
last_head_work_repo: c793b61eb7fd4e9537b3b72068afdb0ddc536cd4
issue_first: true
resolved_by: "ruling: RULING-045"
ledger:
  - claim: typeface-sow-1-mechanism-question-receipted-to-ruling-045-s6
    state: SHIPPED
    commit: self
    check: "grep -n '^## 6\\.' projects/profrod-site/ruling/RULING-045-master-triage.md -> '## 6. Typeface Proposal (typeface SOW-1)' with body acknowledging both Routed Gothic and National Park, directing the operator's eye-verdict on the two-face render, and holding the mechanism ruling (outlines vs web font) pending that render verdict. grep -n 'AMENDMENT A1' -A30 projects/profrod-site/ruling/RULING-045-master-triage.md -> lists 'TYPEFACE-SOW-1-in-universe-lettering-proposal.md (s2/s3)' in the corrected requested_by roster, confirming this filing's target."
  - claim: this-successor-resolved-by-does-not-retroactively-close-sow-1s-open-row
    state: FINDING
    commit: self
    check: "read against sow_lint/core.py:3804-3866 (awaiting_ruling): TYPEFACE-SOW-1 is landed, append-only, status RULING-REQUESTED forever, carries no resolved_by of its own, and a differently-numbered successor (n:4) is never consulted for that row per the dedupe key (stream, sownum). This is the same mechanism TYPEFACE-SOW-3 s3 already documented for the RULING-016 case; re-confirmed here by reading the current tool source, not by re-running it."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# TYPEFACE SOW-4 — receipt for RULING-045 §6 (the mechanism question, held)

**Created:** 2026-08-16 · **Status:** `CLOSEOUT` · **Supersedes:** SOW-3 (`c`) as the chain tail.

> This stream was relieved by `RULING-031 §3` and closed out at `SOW-3`. This filing does
> not reopen it — it is a short, single-purpose receipt filing, matching `SOW-3`'s own
> precedent (`RULING-038 §2a`: the clearing act belongs to whoever is running, not to a
> relieved seat's silence).

## WHAT THIS FILING IS, AND IS NOT

This rev's sole purpose is filing the receipt for RULING-045's disposition of this stream's
`SOW-1` escalation — the in-universe lettering / typeface mechanism proposal (Routed Gothic
vs. National Park, and outlines-vs-web-font). It is **not** a re-ruling and makes no new
decision. RULING-045 §6, landed 2026-08-08, acknowledged both typeface candidates and held
the mechanism question pending an operator eye-verdict — but its frontmatter `requested_by`
field named only `BUILD-SOW-9`, so `zeo --inbox typeface` never surfaced RULING-045 §6 as an
answer touching this stream at all, even though `SOW-1`'s face-choice fork had already been
separately and substantively closed by `RULING-016` (per `SOW-2` and `SOW-3`). Master's
Amendment A1 (dated 2026-08-16) corrects the `requested_by` roster to include
`TYPEFACE-SOW-1-in-universe-lettering-proposal.md (s2/s3)` explicitly and states: *"No
decision in sections 1-6 above changes."* This filing is the SOW-chain-side half of that
correction.

## THE ANSWER, QUOTED

`RULING-045 §6 — Typeface Proposal (typeface SOW-1)`:

> **RULING**: Both `Routed Gothic` and `National Park` are acknowledged. Proceed with the
> operator's eye-verdict on the two-face render. The mechanism ruling (outlines vs web
> font) is held pending the render verdict.

No new decision is made here. This confirms the answer above is on record, is consistent
with (and superseded in substance by) `RULING-016`'s subsequent, more decisive resolution
of the face fork — Routed Gothic approved, per `SOW-2 §1` and `SOW-3 §1` — and is now cited
from inside this stream's own chain. RULING-045 §6's mechanism hold (outlines vs. web font)
is likewise superseded in substance by `RULING-020`'s later, separate ruling on the font
binary mechanics (`SOW-3 §1`, `vendor/fonts/` placement, `make check-fonts` assigned to
`build`) — this filing does not re-litigate that either; it is named here only so a reader
following RULING-045 §6 forward can see where its held question actually got settled.

## STATE, UNCHANGED

`SOW-3` (`status: CLOSEOUT`, relieving the stream and citing `RULING-016`/`RULING-020`)
remains this chain's substantive closing record; nothing here reopens it or adds new
obligations. This rev exists purely to carry the RULING-045 §6 citation and the
`resolved_by` field, and it stands down on the same terms `SOW-3` already set: nothing is
owed, no fence remains open, no successor act is implied.

**On whether this filing clears `TYPEFACE-SOW-1`'s row in `zeo`'s OPEN bucket:** per
`sow_lint.core.awaiting_ruling`'s current mechanics (read this session, not re-executed —
this filing carries no tool-execution scope), a `resolved_by` field on a *successor* file
is never consulted when computing the OPEN status of the *original* `RULING-REQUESTED`
file; `SOW-1` is landed, append-only, and carries no `resolved_by` of its own. This
filing's `resolved_by: "ruling: RULING-045"` gate-verifies true (the ruling exists on disk)
and correctly documents HOW this escalation closed — but it does not by itself flip
`SOW-1`'s row from OPEN. `TYPEFACE-SOW-3 §3` already documented this exact limitation for
the `RULING-016` case; it applies identically here.

## CHANNEL AUDIT

All decisions and findings in this filing are recorded here, in the SOW chain — none in
chat. No new ruling-request opened this session. The stream remains relieved; this filing
implies no successor act.

— receipt-backfill (typeface), 2026-08-16, filing the RULING-045 §6 receipt only.
