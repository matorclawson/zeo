---
sow: course-migration
project: profrod-site
rev: a
n: 9
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
lifecycle: EXECUTION-RECORD
requested_by: "ruling: RULING-050, finding: COURSE-MIGRATION-SOW-8"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 8dc511b
last_head_work_repo: 32518f0270ee69e8d5e402310608eb943470d813
issue_first: true
status: SHIPPED
done_when: "Lesson 07's INV-1006 'duplicate' claim is corrected to match its own sample CSV data (either the prose or the data changes, not both left inconsistent), re-linted, gate re-run green, before the rework returns to operator eyes"
restaufwand: 0
ledger:
  - claim: sow-8-finding-independently-reproduced-before-editing
    state: SHIPPED
    commit: "profrod-site@7eee64e (no change — verification only, pre-edit)"
    check: "Reproduced crm_export.csv and accounting_export.csv exactly as committed into literal local files (not eyeballed) and re-ran SOW-8's own check: grep -c 'INV-1006' crm_export.csv returns 1, not 2 — confirmed INV-1006 is NOT a duplicate invoice_id anywhere. Also confirmed the other three claims independently: INV-1002 amount mismatch (1875.50 vs 1950.50) holds, INV-1003 present in CRM (count=1) and absent from accounting (count=0) holds, INV-1005 currency mismatch (USD vs EUR, same amount) holds. Confirmed SOW-8's characterization of what IS true: INV-1003 and INV-1006 are two distinct invoice_ids sharing identical customer/region/amount/date (Bergmann AG, East, 930.00, EUR, 2026-06-05)."
    gate: "manual reproduction of both CSVs + grep, this session"
  - claim: fix-direction-chosen-and-applied
    state: SHIPPED
    commit: "profrod-site@32518f0"
    check: "Chose fix (a) from SOW-8's two named options: changed the PROSE to describe what the data actually shows, not the CSV data. Reasoning: this is pedagogically stronger for a 'demand evidence, not assurances' chapter — a real judgment call (same invoice billed twice under different numbers, vs. two genuinely separate charges that happen to match) that a human has to resolve from a source document, not a spreadsheet, models the lesson's own thesis inside the demo itself. Fix (b) — literally duplicating an invoice_id in the CSV — would have been more mechanical and less interesting, and SOW-8 itself called out (a) as 'a good complication for an evidence-focused lesson.' Edited three passages in content/courses/claude-code-for-business/lessons/07-practice-03-demand-evidence-not-assurances.md: (1) the CSV-seeding description ('a duplicate row' -> 'a near-duplicate that isn't quite what it first looks like'), (2) the four-seeded-mismatches paragraph (replaced the false 'INV-1006 is a duplicate... appearing twice in the CRM file' claim with a description of the actual INV-1003/INV-1006 identical-fields-different-ID pattern, framed as the same-invoice-twice-vs-two-separate-charges question), (3) the narrated-outcome paragraph describing what a comparable agent run reports (replaced 'INV-1006 flagged as a duplicate' with 'INV-1003/INV-1006 flagged as a possible duplicate billing under two invoice numbers — surfaced as a question for a human to resolve, not a fact the agent asserts on its own', and updated the trailing sentence about reading exceptions out loud to match). Zero bytes of the CSV data were touched — both csv blocks in the file are byte-identical to what SOW-8 reproduced and checked."
    gate: "git diff shows exactly 3 hunks changed, 0 lines touched inside the two ```csv fenced blocks, this session"
  - claim: all-four-mismatch-claims-reverified-against-actual-data-post-edit
    state: SHIPPED
    commit: "n/a — verification, data unchanged from SOW-8's own reproduction"
    check: "Since fix (a) touches only prose, the CSV data is byte-identical to what SOW-8 already verified — but re-ran the check anyway rather than assuming: (1) INV-1002 amount: crm=1875.50, accounting=1950.50 -- mismatch confirmed. (2) INV-1003: count=1 in crm_export.csv, count=0 in accounting_export.csv -- missing-from-accounting confirmed. (3) INV-1005 currency: crm=USD, accounting=EUR, same amount 1120.00 -- currency mismatch confirmed. (4, revised claim) INV-1003 and INV-1006 rows: both read 'Bergmann AG,East,930.00,EUR,2026-06-05' with different invoice_id -- identical-fields-different-ID pattern confirmed, matching the new prose exactly (no claim of literal duplication, no claim of absence -- the new prose asserts only what the grep shows: same customer/region/amount/date, different invoice number, ambiguous as to whether it's one invoice or two)."
    gate: "reproduced CSVs + grep, this session, commands and output shown below"
  - claim: narrated-agent-outcome-paragraph-also-checked-not-just-the-seeded-mismatches-list
    state: SHIPPED
    commit: "n/a — editorial verification"
    check: "Per the spawn instruction's explicit warning, read the whole lesson, not just the CSV block. Found and fixed a SECOND occurrence of the false claim later in the file: the paragraph narrating what 'a comparable run reports' after Plan Mode approval also said 'INV-1006 flagged as a duplicate' and referred back to 'the seeded duplicate' / 'the planted duplicate' twice more in the same paragraph. All three references in that paragraph updated to match the revised framing. Grepped the full file post-edit for 'duplicate' and '1006' -- the only remaining mention of 'duplicates' is inside the literal user prompt block (line 63, 'flag ... duplicates'), which is untouched and correct as-is: asking the agent to check for duplicates is the right instruction, and the agent's honest answer -- 'possible duplicate, needs a human call' -- is exactly what practice 03 teaches. No stray reference to the old claim survives anywhere in the file."
    gate: "grep -n -i 'duplicate\\|1006\\|1003' on the full file post-edit, this session, output reviewed line by line"
  - claim: content-lint-score-not-regressed
    state: SHIPPED
    commit: "profrod-site (pre-commit check)"
    check: "Ran node scripts/content-lint/index.mjs content/courses/claude-code-for-business/lessons/07-practice-03-demand-evidence-not-assurances.md --json directly (not just as part of make verify). Result: ok=true, score=92, floor=55, dimensions seo=100 structure=95 richness=100 media=90 engagement=85 craft=65, zero findings, zero nextActions. 92/100 exactly matches SOW-7's own prior number for this file -- no regression, and no content was padded to inflate the score beyond what the fix required."
    gate: "node scripts/content-lint/index.mjs <file> --json, this session, full JSON output captured"
  - claim: make-verify-full-green-post-fix
    state: SHIPPED
    commit: "profrod-site@32518f0"
    check: "Ran make verify in full (not verify-full/clean-install, per spawn instructions this was the requested gate). All 9 stages passed: [1/9] static gates green including repo-wide content-lint (57 files, avg 72, min 48, max 93 -- this file's 92 is well above both the floor and the average, not the min), [2/9] lint clean, [3/9] typecheck clean (astro check + tsc, only pre-existing FormEvent deprecation warnings unrelated to this change), [4/9] test: 15 files / 98 tests passed including scripts/content-lint/content-lint.test.mjs, [5/9] build: 88 pages built clean, [6/9] discovery OK (88 pages, no client:only, GEO artifacts present), [7/9] client deps OK (122 island chunks, no Node APIs), [8/9] js budget OK (chrome capped at 15KB on all pages), [9/9] content-ready OK (no Placeholder in published collections). Final line: '✓ verify complete — safe to deploy'."
    gate: "make verify (this session), full log captured, final line quoted above"
  - claim: charter-fences-and-scope-respected
    state: SHIPPED
    commit: "n/a"
    check: "Exactly one file touched: content/courses/claude-code-for-business/lessons/07-practice-03-demand-evidence-not-assurances.md. Confirmed via git status and git diff --stat before committing -- no other file in the working tree was modified. Did not touch ruling/ (the known ruling-collision gate defect referenced in the spawn brief was never encountered, as expected). Nothing pushed, merged, or rebased -- branch remains main, 3 commits ahead of origin/main as it was at spawn, plus this session's 2 new local commits (content fix + this SOW)."
    gate: "git status / git diff --stat, this session"
---

# COURSE-MIGRATION SOW-9 — Lesson 07's INV-1006 duplicate-claim fix landed

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** none.

Cites: `RULING-050-operator-eyes-found-a-render-bug-and-an-actionability-gap.md` (the operator-eyes
sequencing this rev completes one step of), `COURSE-MIGRATION-SOW-8-master-targeted-editor-pass-one-required-fix.md`
(the finding this rev fixes — read in full before starting, per the spawn instruction).

## WHAT THIS REV DOES

Fixes the one required-fix finding from `SOW-8`: lesson 07's sample-data demo claimed `INV-1006`
was "a duplicate of the same invoice appearing twice in the CRM file," which does not hold against
the lesson's own CSV data (`INV-1006` appears exactly once in each file). Narrow, one-file fix —
no other lesson touched, no CSV data changed, no rework of `SOW-7`'s other four changes.

## FIX DIRECTION CHOSEN: (a), PROSE CHANGE, NOT DATA CHANGE

`SOW-8` named two legitimate fix directions and left the choice to whoever executed it, "based on
which reads better pedagogically, not just patch the smallest diff." Chose **(a)**: rewrite the
prose to describe what the data actually shows, rather than **(b)**: edit the CRM CSV so
`INV-1006`'s row becomes a literal repeat of `INV-1003`.

**Why (a):** the lesson's whole thesis is "demand evidence, not assurances." Fix (a) turns the
fourth seeded mismatch into a genuine judgment call — two invoice IDs with identical customer,
region, amount, and date, and no way to tell from the spreadsheet alone whether that's the same
invoice billed twice under different numbers or two separate charges that happen to match. That's
a sharper teaching moment than a flat, mechanically-detectable duplicate row: it's the kind of
ambiguity a reconciliation actually produces in the real world, and resolving it requires exactly
the kind of source-level verification the lesson is arguing for. `SOW-8` itself flagged this
framing as "a good complication for an evidence-focused lesson." Fix (b) would have been simpler
but strictly less interesting, and would have required editing the sample data that `SOW-6`,
`SOW-7`, and `SOW-8` had all already independently verified clean elsewhere.

## VERIFICATION: ALL FOUR MISMATCH CLAIMS RE-CHECKED AGAINST ACTUAL DATA, POST-EDIT

Reproduced both CSVs as literal files (byte-identical to what `SOW-8` reproduced — this fix does
not touch the data), then re-ran the check rather than assuming the earlier verification still
applied:

```
$ grep 'INV-1002' crm_export.csv accounting_export.csv
crm_export.csv:INV-1002,Alpen Logistik,South,1875.50,EUR,2026-06-04
accounting_export.csv:INV-1002,Alpen Logistik,South,1950.50,EUR,2026-06-04
→ amount mismatch confirmed (1875.50 vs 1950.50), matches prose claim 1

$ grep -c INV-1003 crm_export.csv accounting_export.csv
crm_export.csv:1
accounting_export.csv:0
→ missing-from-accounting confirmed, matches prose claim 2

$ grep 'INV-1005' crm_export.csv accounting_export.csv
crm_export.csv:INV-1005,Seestern Handel,West,1120.00,USD,2026-06-09
accounting_export.csv:INV-1005,Seestern Handel,West,1120.00,EUR,2026-06-09
→ currency mismatch confirmed (USD vs EUR, same amount), matches prose claim 3

$ grep -E 'INV-1003|INV-1006' crm_export.csv
INV-1003,Bergmann AG,East,930.00,EUR,2026-06-05
INV-1006,Bergmann AG,East,930.00,EUR,2026-06-05
→ identical customer/region/amount/date, different invoice_id, confirmed —
  matches the REVISED prose claim 4 exactly (no false claim of literal
  duplication, no false claim of "appearing twice")
```

All four claims in the revised prose are provably true against the actual CSV data. The revised
prose asserts only what the grep output shows — it does not overclaim (does not call it a
duplicate) and does not underclaim (does not ignore the anomaly).

**Second pass, per the spawn instruction's explicit warning not to stop at the CSV block:** the
lesson also narrates, later in the same file, what "a comparable run reports" after the agent
executes the reconciliation. That paragraph independently repeated the same false claim
("`INV-1006` flagged as a duplicate") plus two more references to "the seeded duplicate" / "the
planted duplicate" in the same paragraph — three total false references outside the CSV-seeding
paragraph. All three were found and corrected to match the revised framing (a possible-duplicate
flag surfaced as a question for a human to resolve). Post-edit, `grep -n -i
'duplicate\|1006\|1003'` across the whole file shows the only remaining "duplicate" reference is
inside the literal user-facing prompt block ("flag ... duplicates"), which is correct as written —
asking the agent to check for duplicates is the right instruction; the agent's honest answer under
the new framing is "possible duplicate, needs a human call," which is exactly what this lesson
teaches.

## LINT SCORE: 92/100, UNCHANGED

```
$ node scripts/content-lint/index.mjs content/courses/claude-code-for-business/lessons/07-practice-03-demand-evidence-not-assurances.md --json
{
  "ok": true, "score": 92, "floor": 55,
  "dimensions": { "seo": 100, "structure": 95, "richness": 100, "media": 90, "engagement": 85, "craft": 65 },
  "findings": [], "nextActions": [], "bodyWords": 1698
}
```

Exactly matches `SOW-7`'s own prior score (92/100) for this file. No regression from the factual
fix; no padding added to inflate the score past what the fix required.

## MAKE VERIFY: GREEN

Ran `make verify` in full, post-fix. All 9 stages passed:

```
[1/9] static gates          ✓ (repo-wide content-lint: 57 files, avg 72, min 48, max 93 —
                                this file's 92 sits well above the floor and the average)
[2/9] lint                  ✓
[3/9] typecheck              ✓ (astro check + tsc; only pre-existing unrelated FormEvent
                                deprecation warnings in SchoolReadiness.tsx)
[4/9] test                  ✓  15 files / 98 tests passed
[5/9] build                 ✓  88 pages built in 6.42s
[6/9] discovery              ✓  88 pages served with content, GEO artifacts present
[7/9] client deps            ✓  122 island chunks, no Node APIs
[8/9] js budget              ✓  chrome capped 15KB on all pages
[9/9] content ready          ✓  no Placeholder in published collections

✓ verify complete — safe to deploy
```

## SCOPE DISCIPLINE

Exactly one file changed: `content/courses/claude-code-for-business/lessons/07-practice-03-demand-evidence-not-assurances.md`.
Confirmed via `git diff --stat` before committing. No CSV data touched (fix direction (a) is
prose-only by construction). No other lesson, no `ruling/` path, nothing pushed/merged/rebased.
Did not hit the known `ruling-collision` gate defect (never touched `ruling/`, as expected).

## WHAT HAPPENS NEXT

Per `SOW-8`'s own "what happens next": this Master re-checks this one file (not a full re-pass),
then the rework returns to operator eyes. `SOW-7`'s other four changes remain cleared and are not
reopened by this rev. Still not pushed — nothing goes to `origin/main` until the operator's eyes
step completes.

## CHANNEL AUDIT

The fix, its rationale, and full reproducible verification (both the mismatch-claim re-check and
the lint/gate results) are filed here, not left as a chat note or an unverified assertion — which
matters more than usual in a fix to a lesson about not shipping unverified assertions.

— course-migration stream (profrod-site), 2026-08-16
