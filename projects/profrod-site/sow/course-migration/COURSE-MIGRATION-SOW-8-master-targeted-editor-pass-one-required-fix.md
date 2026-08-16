---
sow: course-migration
project: profrod-site
rev: a
n: 8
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
last_head_sow_repo: 52a0143
last_head_work_repo: 7eee64eb233631b6c70da7d4fd28c7bb80d13a42
issue_first: true
status: FINDING
done_when: "Lesson 07's INV-1006 'duplicate' claim is corrected to match its own sample CSV data (either the prose or the data changes, not both left inconsistent), re-linted, gate re-run green, before the rework returns to operator eyes"
restaufwand: 1
ledger:
  - claim: gate-result-independently-reproduced
    state: SHIPPED
    commit: "profrod-site@7eee64e (no change — verification only)"
    check: "Ran make verify myself, fresh, before reading any content: '✓ verify complete — safe to deploy'. Matches SOW-7's own claim."
    gate: "make verify (this session)"
  - claim: new-and-changed-lessons-read-in-full-targeted-per-ruling-050-s5
    state: SHIPPED
    commit: "n/a — editorial review"
    check: "Per RULING-050 s5's explicit instruction ('targeted at the new material, not a full re-read of unchanged prose'), read lesson 02 (new), lesson 07 (CSV demo added), lesson 08 (artifacts expanded), lesson 09 (prompt block added), and lesson 05 (Plan Mode keystroke added) in full. Did not re-read lessons 01/04/06/10/11, confirmed unchanged via SOW-7's own git diff claim and spot-verified via git show 7eee64e --stat showing only the expected files touched."
    gate: "none — editorial judgment, targeted per the ruling's own scope"
  - claim: lesson-07-csv-sample-data-independently-verified-against-its-own-prose-claims
    state: FINDING
    commit: "n/a — verification, the defect is the finding"
    check: "Reproduced the two CSVs exactly as committed into local files and checked each of the four claimed mismatches against the actual rows. THREE hold: INV-1002 amount mismatch (1875.50 vs 1950.50, confirmed), INV-1003 missing from accounting export (confirmed absent), INV-1005 currency mismatch (USD vs EUR, confirmed). ONE does not: the lesson claims 'INV-1006 is a duplicate of the same invoice appearing twice in the CRM file' — grep -c 'INV-1006' on the CRM CSV returns 1, not 2. INV-1006 appears exactly once in each file, is NOT missing from either side, and is NOT a duplicate invoice_id anywhere. What IS true of the data: INV-1003 and INV-1006 are two DIFFERENT invoice_ids that happen to share identical customer/region/amount/date (Bergmann AG, East, 930.00, EUR, 2026-06-05) — a near-duplicate-content pattern, not a duplicate invoice number. A reader who actually builds these two files and runs the given prompt would not see Claude Code report 'INV-1006 is a duplicate,' because there is nothing duplicated about it as the data is currently written."
    gate: "manual reproduction of both CSVs + grep, this session, reproducible by anyone who saves the same two blocks"
  - claim: why-this-matters-more-than-an-ordinary-copy-edit
    state: FINDING
    commit: "n/a — editorial reasoning"
    check: "This is not a stylistic nitpick. RULING-050's entire required-rework instruction exists because the operator wants readers to copy-paste and reproduce results — a course whose flagship reproducibility feature contains a claim that doesn't survive being reproduced is a worse outcome than not having the feature at all, because it teaches exactly the wrong lesson (trusting an unverified assertion) inside a lesson whose thesis is 'demand evidence, not assurances.' The irony is unlikely to be lost on a careful reader."
    gate: "none — editorial reasoning, not a mechanical check"
  - claim: everything-else-in-the-targeted-set-verified-clean
    state: SHIPPED
    commit: "n/a — editorial verification"
    check: "Lesson 02 (setup): terminal explanation accurate and beginner-appropriate; the curl/irm install commands verified as the real, current Claude Code install commands (matched against content/articles/the-content-kit.md and clean-a-messy-customer-list-with-claude-code.md's own prior :::run usage — not an invented syntax). Lesson 05: Shift+Tab keystroke and brief example check out, and its 'region breakdown' cross-reference is now genuinely consistent with lesson 07's CSV data (which does carry a region column, confirmed). Lesson 08: both CLAUDE.md and SKILL.md examples read as complete, real, paste-ready files, not sketches — no missing sections, no placeholder text. Lesson 09: the :::run + literal prompt block correctly matches lesson 08's own skill definition (same file paths, same one-line invocation). Charter s6 fences (external links, funnel material, D19/ZEO, Rasa) re-verified via grep across the full changed set: zero matches, consistent with SOW-7's own claim."
    gate: "direct read (all 5 targeted files) + grep (this session), reproducible"
---

# COURSE-MIGRATION SOW-8 — Master's targeted editor pass on the rework: one required fix

**Created:** 2026-08-16 · **Status:** `FINDING` · **Supersedes:** none.

Cites: `RULING-050-operator-eyes-found-a-render-bug-and-an-actionability-gap.md` (§5's sequencing —
rework → Master's targeted editor pass → operator eyes again, which this rev is), `COURSE-MIGRATION-SOW-7-actionability-rework-landed.md`
(the rework this pass reviews), `COURSE-MIGRATION-SOW-6-master-editor-force-pass-clean.md` (the
original full pass, whose clean verdict on unchanged prose stands and is not re-litigated here).

## WHAT THIS REV DOES

Per `RULING-050 §5`'s explicit instruction — a TARGETED pass on the new material, not a full
re-read of unchanged prose (already cleared in `SOW-6`). Independently reproduced `make verify`
before reading anything. Read all 5 touched/added files in full, adversarially: lesson 02 (new,
setup), lesson 05 (Plan Mode keystroke added), lesson 07 (CSV demo added), lesson 08 (artifacts
expanded), lesson 09 (prompt block added).

## THE FINDING: LESSON 07'S "DUPLICATE" CLAIM DOES NOT MATCH ITS OWN SAMPLE DATA

`07-practice-03-demand-evidence-not-assurances.md` names four seeded mismatches in its CSV demo.
Reproducing the two CSVs exactly as committed and checking each claim against the actual rows:
three hold exactly as stated (the `INV-1002` amount mismatch, `INV-1003` missing from the
accounting export, `INV-1005`'s currency mismatch). **The fourth does not**: the lesson states
`INV-1006` is "a duplicate of the same invoice appearing twice in the CRM file." It appears
exactly **once** in each file. What actually exists in the data is different and, honestly, more
interesting — `INV-1003` and `INV-1006` are two *distinct* invoice IDs sharing identical customer,
region, amount, and date (`Bergmann AG, East, 930.00, EUR, 2026-06-05`), which reads as a
plausible real-world anomaly (duplicate billing under two invoice numbers, or a copy-paste error
upstream) but is not what "a duplicate row… appearing twice" describes.

**This is reported as a required fix, not a style note, because of what this specific lesson is
about.** `RULING-050`'s entire rework instruction exists so a reader can copy-paste and verify
results themselves. A reproducibility demo whose own headline claim doesn't survive being
reproduced actively undermines the course's thesis — practice 03 is *"demand evidence, not
assurances,"* and shipping an assurance that doesn't check out, inside that exact lesson, is the
kind of miss that damages trust disproportionately to its size.

**Two ways to fix it, either legitimate, not prescribed here** (per this Master's own
findings-not-rewrites discipline, charter §5): (a) change the prose to describe what the data
actually shows — two invoice IDs with identical line-item details, which is itself a realistic and
teachable anomaly, possibly framed as "is this the same invoice billed twice under different
numbers, or two genuinely separate charges that happen to match?" — a good complication for an
evidence-focused lesson, or (b) change the CRM CSV so `INV-1006`'s row is a literal repeat of an
existing invoice_id (i.e., two rows both reading `INV-1003`), matching the prose as currently
written. Whoever does the fix should pick based on which reads better pedagogically, not just
patch the smallest diff.

## EVERYTHING ELSE IN THE TARGETED SET: CLEAN

No other issues found across lessons 02, 05, 08, 09. Terminal/install instructions in lesson 02
are accurate and match the site's own existing `:::run` convention (not invented syntax). The
`CLAUDE.md`/`SKILL.md` artifacts in lesson 08 are genuinely complete, not sketches. Lesson 05's
region-breakdown cross-reference into lesson 07 is now consistent (both correctly reference a
`region` column that exists in the sample data) — `SOW-7`'s own claim of having caught and fixed
this consistency risk holds up on independent check. Charter §6 fences re-verified, zero
violations.

## WHAT HAPPENS NEXT

This is a small, one-lesson fix — not a reason to redo the rework or re-open the broader design
questions. Spawn `course-migration` for a narrow fix-and-relint on lesson 07 alone, then this
Master re-checks that one file (not a full re-pass), then operator eyes. The rest of the rework
(`SOW-7`'s other four changes) is cleared and does not need to be revisited.

**Still not pushed.** Nothing in this pilot goes to `origin/main` until the operator's eyes step,
still pending, completes — unchanged by this rev.

## CHANNEL AUDIT

The one finding, its verification method (a reproducible grep, not an assertion), and the
fix options are filed here, not left as a chat note.

— Master (profrod-site), 2026-08-16
