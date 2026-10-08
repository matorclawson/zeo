---
sow: copy
project: profrod-site
rev: b
n: 11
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
  - claim: copy-sow-5-rasa-credential-question-receipted-to-ruling-045-s4
    state: SHIPPED
    commit: self
    check: "grep -n '^## 4\\.' projects/profrod-site/ruling/RULING-045-master-triage.md -> '## 4. Copy Lane: Rasa Credential (copy SOW-5)' with body ruling the Rasa credential STAYS, superseding the MASTER-CHARTER-PROFROD-COPY s3 zero-Rasa fence per RULING-025. grep -n 'AMENDMENT A1' -A30 projects/profrod-site/ruling/RULING-045-master-triage.md -> lists 'COPY-SOW-5-the-chrome-copy-drafted-and-a-fence-that-may-be-retired.md (s4)' in the corrected requested_by roster, confirming s4 is this SOW's own answer."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# COPY SOW-11 — receipt for RULING-045 §4 (the Rasa credential fence)

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** SOW-10 (chain tail, `a`).

## WHAT THIS FILING IS, AND IS NOT

This rev's sole purpose is filing the receipt for RULING-045's disposition of this stream's
`SOW-5` escalation (whether the Rasa/Maestro employment-history credential could stay in the
chrome copy against the `MASTER-CHARTER-PROFROD-COPY §3` "ZERO Rasa/Maestro content" fence).
It is **not** a re-ruling and makes no new decision. RULING-045 was landed 2026-08-08 and
answered `SOW-5` in its original §4 — but its frontmatter `requested_by` field named only
`BUILD-SOW-9`, so `zeo --inbox copy` never surfaced §4 as this stream's answer, and this
chain's own subsequent filings (`SOW-6` through `SOW-10`) never cited RULING-045 either.
Master's Amendment A1 (dated 2026-08-16) corrects the `requested_by` roster to include
`COPY-SOW-5-the-chrome-copy-drafted-and-a-fence-that-may-be-retired.md (s4)` explicitly and
states: *"No decision in sections 1-6 above changes."* This filing is the SOW-chain-side
half of that correction — a citation from inside this stream's own chain, per
`roles/TOOL-RUNBOOK.md`'s closure rule ("the asking stream files a later rev CITING the
ruling — citation is the receipt").

## THE ANSWER, QUOTED

`RULING-045 §4 — Copy Lane: Rasa Credential (copy SOW-5)`:

> **RULING**: The Rasa credential STAYS. The `MASTER-CHARTER-PROFROD-COPY s3` fence
> regarding "ZERO Rasa/Maestro content" is superseded by `RULING-025`.
> *Grounds*: These are factual employment history items in a biography list, not product
> content. `RULING-025` retired the constraint everywhere.

No new decision is made here. This filing confirms only that the answer above exists,
resolves `SOW-5`'s fence question, and is now cited from inside this stream's own chain.

## STATE, UNCHANGED

`SOW-10` (the LSE workshop-proposals packaging work, `status: SHIPPED`) remains this
chain's most recent substantive filing; this rev exists purely to carry the RULING-045 §4
citation and the `resolved_by` field. Consistent with `motion-elements SOW-22`'s and
`typeface SOW-3`'s own prior findings against this exact mechanism: **`resolved_by` placed
on this new successor file does not retroactively clear `COPY-SOW-5`'s own row in `zeo`'s
OPEN bucket** — `sow_lint.core.awaiting_ruling` reads `resolved_by` off the frontmatter of
the file *being scanned* (`COPY-SOW-5` itself, landed and append-only, carrying no
`resolved_by` of its own), never off a later file in the stream, and the dedupe key is
`(stream, sownum)` so this differently-numbered successor is a separate row, not a merge.
This is a known, previously-reported tool-mechanism limit, not something this filing claims
to silently fix. What this filing DOES achieve: the citation is now on record in the chain
(closure form 1 of `TOOL-RUNBOOK.md`'s three), and `resolved_by: "ruling: RULING-045"`
gate-verifies true (the ruling exists on disk) even though it cannot itself flip the board
row for `SOW-5`.

The two other carry-forward items this chain already tracks (`SOW-9 §8`: the
`Navigation.tsx`/wordmark recon, and the meta-description fork) are untouched and unfenced
by this filing — nothing here reopens or resolves them.

## CHANNEL AUDIT

All decisions and findings in this filing are recorded here, in the SOW chain — none in
chat. No new ruling-request opened this session on this thread.

— receipt-backfill (copy), 2026-08-16, filing the RULING-045 §4 receipt only.
