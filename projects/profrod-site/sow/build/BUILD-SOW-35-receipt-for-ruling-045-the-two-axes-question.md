---
sow: build
project: profrod-site
rev: b
n: 35
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: SHIPPED
lifecycle: DECISION-RECORD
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
  - claim: build-sow-16-site-and-course-axes-question-receipted-to-ruling-045-s3
    state: SHIPPED
    commit: self
    check: "grep -n '^## 3\\.' projects/profrod-site/ruling/RULING-045-master-triage.md -> '## 3. Site and Course Axes (build SOW-16)' with body ruling (a) the paid cohort is a named cut not a standalone block, (b) the site IA / sitemap axis mapping belongs to Sparring+operator and build pauses restructuring the 24 routes until ruled, cleared to continue /school as an application-gated surface. grep -n 'AMENDMENT A1' -A30 projects/profrod-site/ruling/RULING-045-master-triage.md -> lists 'BUILD-SOW-16-the-two-axes-and-the-lifted-fence.md (s3)' in the corrected requested_by roster, confirming s3 is this SOW's own answer, not a different stream's."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# BUILD SOW-35 — receipt for RULING-045 §3 (the two axes and the lifted fence)

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** SOW-34 (`a`) as the chain tail.

## WHAT THIS FILING IS, AND IS NOT

This rev's sole purpose is filing the receipt for RULING-045's disposition of this stream's
`SOW-16` escalation. It is **not** a re-ruling, not new scope, and not a re-litigation of
anything RULING-045 already decided. RULING-045 itself was landed 2026-08-08 and answered
`SOW-16` in its original §3 — but its frontmatter `requested_by` field named only
`BUILD-SOW-9`, so `zeo --inbox`/`--triage` never surfaced §3 as `build SOW-16`'s answer.
Master's Amendment A1 (dated 2026-08-16, appended to `RULING-045-master-triage.md`) corrects
the `requested_by` roster to include `BUILD-SOW-16-the-two-axes-and-the-lifted-fence.md (s3)`
explicitly, and states plainly: *"No decision in sections 1-6 above changes."* This filing
is the SOW-chain-side half of that correction — a citation in this stream's own chain, per
`roles/TOOL-RUNBOOK.md`'s closure rule ("the asking stream files a later rev CITING the
ruling — citation is the receipt").

## THE ANSWER, QUOTED

`RULING-045 §3 — Site and Course Axes (build SOW-16)`:

> **RULING**:
> (a) The paid cohort is a **named cut**, not a standalone block.
> (b) The site information architecture and sitemap axis mapping belong to the Sparring
> seats in coordination with the operator. `build` will pause restructuring the 24 routes
> until that mapping is ruled. `build` is cleared to continue building `/school` as the
> operator cohort page as an application-gated surface.

No new decision is made here. This filing confirms only that the answer above exists,
resolves `SOW-16`'s escalation, and is now cited from inside this stream's own chain —
closing the gap Amendment A1 diagnosed (a ruling that answered the question without the
asking stream ever citing it back).

## STATE, UNCHANGED

Nothing about `build`'s current work is altered by this filing. `SOW-34` (RULING-046,
funnel/brand-residue) remains this chain's most recent *substantive* work; this rev exists
purely to carry the RULING-045 §3 citation and the `resolved_by` field that
`sow-authoring-SKILL.md` and `TOOL-RUNBOOK.md` both name as a valid closure form. Per the
same doctrine, and consistent with `motion-elements SOW-22`'s and `typeface SOW-3`'s own
prior findings on this exact mechanism: **`resolved_by` placed on a NEW successor file does
not retroactively clear the ORIGINAL asking SOW's row in `zeo`'s OPEN bucket** —
`sow_lint.core.awaiting_ruling` computes that row by reading `resolved_by` off the
frontmatter of the file *being scanned* (i.e. `BUILD-SOW-16` itself, landed and
append-only, carrying no `resolved_by` of its own and never able to), never off a later
file in the same stream, and the dedupe key is `(stream, sownum)` so a differently-numbered
successor is a separate row entirely, not a merge. This is a known tool-mechanism limit,
already reported by two other streams under this exact circumstance — not something this
filing works around or claims to have silently fixed. What this filing DOES achieve: the
citation is now on record in the chain (closure form 1, `TOOL-RUNBOOK.md`'s "How does an
open question CLOSE?"), and `resolved_by: "ruling: RULING-045"` gate-verifies true (the
ruling exists on disk) even though it does not itself flip the board row.

## CHANNEL AUDIT

All decisions and findings in this filing are recorded here, in the SOW chain — none in
chat. No new ruling-request opened this session on this thread. This filing does not touch
`RULING-013`, the `zeo` tool, `BUILD-SOW-34`, or `RULING-046` — those are out of scope per
this stream's spawn brief and are referenced only where already cited by name above.

— receipt-backfill (build), 2026-08-16, filing the RULING-045 §3 receipt only.
