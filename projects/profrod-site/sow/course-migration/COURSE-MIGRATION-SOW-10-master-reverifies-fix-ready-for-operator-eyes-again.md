---
sow: course-migration
project: profrod-site
rev: a
n: 10
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
lifecycle: DECISION-RECORD
requested_by: "ruling: RULING-050"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 2b43236
last_head_work_repo: 32518f0
issue_first: true
status: SHIPPED
done_when: "The lesson-07 fix (SOW-9) is independently re-verified by Master, the whole 11-lesson course chains correctly, the H1 fix still holds after all edits, and make verify is green — then the pilot returns to the operator for a second render review"
restaufwand: 0
ledger:
  - claim: sow-9-fix-independently-reverified-not-trusted-from-its-own-account
    state: SHIPPED
    commit: "profrod-site@32518f0 (no change — verification only)"
    check: "Read the committed lesson 07 file directly. Reproduced the fix's own claim: rebuilt both CSVs as literal local files and re-checked all four claimed mismatches. INV-1002 amount (1875.50 vs 1950.50): mismatch confirmed. INV-1003 missing from accounting export: confirmed absent (grep -c on the accounting CSV for INV-1003 returns 0). INV-1005 currency (USD vs EUR): mismatch confirmed. INV-1003/INV-1006 sharing identical customer/region/amount/date (Bergmann AG, East, 930.00, EUR, 2026-06-05) under two different invoice IDs: confirmed via direct grep -E 'INV-1003|INV-1006' against the CRM CSV, both rows present and identical apart from invoice_id. All four now hold. The reframe (a genuine ambiguity worth asking about, rather than a flat false claim) reads as a better fit for a 'demand evidence, not assurances' lesson than the original mechanical duplicate would have been."
    gate: "manual CSV reproduction + grep, this session, independent of SOW-9's own verification"
  - claim: full-11-lesson-chain-reverified
    state: SHIPPED
    commit: "profrod-site@32518f0"
    check: "grep -rn 'href=\"/courses/claude-code-for-business/lesson/' across all 11 lesson files, sorted -> confirmed the complete chain 01->02->03->...->11, each lesson's cta pointing at exactly the next lesson's real filename, zero broken links, zero stale references to old numbering."
    gate: "grep, this session"
  - claim: h1-fix-still-holds-after-all-rework-and-the-lesson-07-fix
    state: SHIPPED
    commit: "profrod-site@219afcb (the fix itself, unchanged and untouched by later revs)"
    check: "Dev server live at localhost:8080 (hot-reloaded through all intervening commits). curl'd lesson 01 and the new lesson 02: both render exactly one <h1> tag. Lesson 07 (the just-fixed file) returns 200."
    gate: "curl against the live dev server, this session"
  - claim: make-verify-green-fresh-final-check
    state: SHIPPED
    commit: "profrod-site@32518f0"
    check: "Ran make verify myself, fresh, after SOW-9's commit: all 9 stages green, '✓ verify complete — safe to deploy'. Not re-trusted from SOW-9's own transcript."
    gate: "make verify (this session)"
---

# COURSE-MIGRATION SOW-10 — Master re-verifies the lesson-07 fix; pilot ready for operator eyes, second pass

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** none.

Cites: `COURSE-MIGRATION-SOW-9-lesson-07-inv1006-duplicate-fix-landed.md` (the fix this rev
verifies), `COURSE-MIGRATION-SOW-8-master-targeted-editor-pass-one-required-fix.md` (the finding
that required it), `RULING-050` (the governing ruling for this whole rework cycle).

## WHAT THIS REV DOES

The narrow, single-lesson fix `SOW-9` landed is independently re-verified here — not trusted from
`SOW-9`'s own account, per this Master's standing discipline throughout this pilot (every prior
stream claim in this chain has been re-run, not just read). Reproduced the CSV data as literal
files and re-checked all four claimed mismatches; all hold. Re-checked the full 11-lesson chain,
the H1 render fix, and `make verify`, fresh.

## VERDICT: READY. NO FURTHER FIX NEEDED.

`SOW-9`'s fix is sound — not just technically correct but pedagogically stronger than the original
claim would have been, since it turns a factual error into a genuine judgment-call teaching moment
consistent with the lesson's own thesis. Nothing else surfaced in this final check.

## THE FULL STATE OF THE PILOT, FOR THE OPERATOR'S SECOND REVIEW

Since the first render review, the following landed, in order: the site-wide duplicate-H1 fix
(`219afcb`), the actionability rework — a new from-scratch setup lesson, complete paste-ready
`CLAUDE.md`/`SKILL.md` artifacts, a literal one-line prompt for the monthly-report demo, and a
reproducible spreadsheet-reconciliation demo with sample CSVs (`7eee64e`), and the lesson-07
consistency fix this rev verifies (`32518f0`). The course is now **11 lessons** across 3 modules,
44 minutes total reading time.

**Not pushed.** Four commits sit locally on `profrod-site@main`, ahead of `origin/main`:
`6648382` (original retarget), `219afcb` (H1 fix), `7eee64e` (rework), `32518f0` (lesson-07 fix).
None push until the operator's second render pass clears this, per `RULING-050 §4`'s standing
instruction, unchanged.

## CHANNEL AUDIT

The re-verification method (reproduction, not trust) and its result are filed here.

— Master (profrod-site), 2026-08-16
