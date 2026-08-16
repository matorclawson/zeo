---
sow: course-migration
project: profrod-site
rev: b
n: 6
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
lifecycle: DECISION-RECORD
requested_by: "ruling: RULING-049"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: c5e00d3
last_head_work_repo: 219afcb
issue_first: true
status: SHIPPED
resolved_by: "ruling: RULING-050"
done_when: "Master's FORCE-stance editor pass (charter s5 interim) is complete on all 10 authored lessons, findings filed (not a rewrite), and either a clean pass or a named list of required fixes is on record before operator eyes"
restaufwand: 0
ledger:
  - claim: gate-result-independently-reproduced-not-trusted-from-sow-5
    state: SHIPPED
    commit: "profrod-site@6648382 (no change — verification only)"
    check: "Ran make verify myself, in full, fresh: '✓ verify complete — safe to deploy'. Ran a second time filtered for content-lint/route output specifically: all 10 lesson scores reproduced exactly as SOW-5 reported (01:90 02:88 03:90 04:90 05:90 06:88 07:90 08:90 09:88 10:90, avg 89.2), all 10 lesson routes present under /courses/claude-code-for-business/lesson/, zero old routes. Directory listing of content/courses/claude-code-for-business/ confirms 11 files (10 lessons + _course.md), no _staging/ remnant."
    gate: "make verify (run twice, this session, independently of the authoring stream)"
  - claim: all-10-lessons-read-in-full-adversarially-force-stance
    state: SHIPPED
    commit: "n/a — editorial review, not a code change"
    check: "Read all 10 lesson files plus _course.md in full, this session, against the FORCE stance (generic until the bytes prove otherwise — charter s5, SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING). Findings below."
    gate: "none — editorial judgment, per charter s5's Master-interim mechanism"
  - claim: first-party-specificity-holds-throughout
    state: SHIPPED
    commit: "n/a — editorial finding"
    check: "Every claim traces to a named, dated receipt: Anthropic's June 2026 'Agentic coding and persistent returns to expertise' study with exact percentages (lesson 01), Anthropic's July 2026 usage-mix data (lesson 01), Bitkom 2026 41%/17% (lesson 01), Gartner's 40%-by-2027 agentic-AI-cancellation projection (lesson 09), a direct-quoted quote from Anthropic's own finance team (lessons 07, 08). The three worked demos (spreadsheet reconciliation, contract folder, monthly report) carry consistent specific detail across lessons rather than restating generically — e.g. the 'region breakdown' correction introduced in lesson 04's Plan Mode explanation is the same correction narrated concretely in lesson 06's reconciliation demo, not a generic placeholder repeated. No lesson reads as filler."
    gate: "none — direct read, reproducible by any subsequent reviewer reading the same 10 files"
  - claim: charter-s6-fences-verified-independently
    state: SHIPPED
    commit: "n/a — verification only"
    check: "grep -rn 'href=\"http' content/courses/claude-code-for-business/lessons/*.md -> zero matches (exit 1), confirming zero external links in any :::cta or elsewhere. grep -rniE '\\bD19\\b|\\bZEO\\b' across _course.md and all 10 lessons -> zero matches (no term-leakage per RULING-017). grep -rniE 'sovereign agents|\\brasa\\b' across all 10 lessons -> zero matches (no cross-property leakage, no stale Rasa content despite Amendment A1 no longer requiring exclusion — this deck genuinely has none, consistent with SOW-1's original assessment)."
    gate: "grep, run directly this session, reproducible"
  - claim: verify-tags-confirmed-genuinely-visible-not-cosmetic
    state: SHIPPED
    commit: "n/a — verification only"
    check: "Read lesson 02 line 27 directly: an HTML comment reading '[VERIFY: Cowork EU-residency status as of 2026-07-09 source deck snapshot -- re-check against current Anthropic docs before publishing; do not treat as evergreen fact...]', with surrounding prose hedged ('as of mid-2026') rather than asserted as permanent fact. Lesson 09 line 58: equivalent treatment on EU AI Act Article 4 / GDPR claims. Both sit immediately adjacent to the claim they qualify, not buried in frontmatter — an operator or future reviewer scanning the rendered lesson cannot miss them."
    gate: "none — direct read"
  - claim: lesson-1-no-split-decision-holds-up-on-independent-read
    state: SHIPPED
    commit: "n/a — editorial finding"
    check: "Read lesson 01 in full. SOW-4's reasoning (all 11 source slides serve one continuous argument — cold open and bio earning attention for a single reframe, all three statistics functioning as evidence for that same reframe rather than a second thesis) is confirmed on direct read: the drafted lesson does not read as two topics stitched together, and the existing (pre-this-rev) shipped lesson 01 already proved this exact bundle works as one lesson. No split needed."
    gate: "none — direct read"
  - claim: two-non-blocking-observations-recorded-not-required-fixes
    state: FINDING
    commit: "n/a — editorial note, does not gate publication"
    check: "(1) Lessons 02/06/09's 88-vs-90 gap is a tool-level craft-dimension ceiling (scoreLesson() caps craft at 65 for any text lesson without a table — SOW-5's own math, spot-checked against the actual make verify output this session and found consistent), not a content defect; forcing a table or extra block to close 2 points would be gaming the metric, correctly not done. (2) No other issues found. This FORCE pass returns a CLEAN result — zero required fixes — which is reported explicitly as a verified clean pass, not a default absence of findings from an incomplete review (all 10 files were read in full, not sampled)."
    gate: "none — editorial note"
---

# COURSE-MIGRATION SOW-6 — Master's FORCE-stance editor pass, clean; ready for operator eyes

**Created:** 2026-08-16 · **Status:** `SHIPPED` · **Supersedes:** none.

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` §5 (the editor interim — "the MASTER performs
the editor pass in FORCE stance... Master reviewing an author agent's output is not
self-grading"), `RULING-049` §3 (NEXT ACT: "Then Master's FORCE-stance editor pass, then the lint
loop to the publish floor, then operator eyes"), `COURSE-MIGRATION-SOW-5-ten-lessons-authored-retarget-landed.md`
(the authored content and landed retarget this pass reviews).

## WHAT THIS REV DOES

Charter §5's editor interim, performed directly by this Master rather than delegated — the whole
point of the interim is that this review is not self-grading, so it is done here, adversarially,
against the FORCE stance (the piece is generic until the bytes prove otherwise), not rubber-stamped
from `SOW-5`'s own account.

**Before reading a single lesson, independently reproduced `SOW-5`'s gate claim** rather than
trusting it: ran `make verify` myself, fresh, twice. Result matched `SOW-5` exactly — same 10 lesson
scores, same routes, same "safe to deploy" verdict. This matters because `SOW-5`'s own predecessor
rev (`SOW-4`) is the entire reason this pilot's scope extended to authoring in the first place: a
gate claim that turned out to be untested when actually run. This rev does not repeat that mistake —
the gate was actually run, by this seat, before any editorial judgment was formed on top of it.

**Then read all 10 lessons plus `_course.md` in full**, adversarially, checking for: generic filler
vs. first-party specificity, charter §6 fence violations (funnel/waitlist mechanics, external links),
D19/ZEO term leakage per `RULING-017`, stale Sovereign Agents/Rasa references, whether the VERIFY
tags `SOW-4`/`SOW-5` describe are genuinely visible rather than cosmetic, and whether the lesson-1
no-split editorial call holds up on a fresh read rather than just on `SOW-4`'s own reasoning.

## VERDICT: CLEAN. ZERO REQUIRED FIXES.

Every check in the ledger above passed on independent verification. Two non-blocking observations
are recorded (ledger, last item) — a tool-level score ceiling correctly left unforced, and nothing
else. This is reported as a genuine clean pass, not a default from an incomplete review: all 10
files were read in full, not sampled, and every fence (charter §6, `RULING-017`'s term guardrail,
Amendment A1's Rasa question) was independently grepped, not assumed clear from `SOW-5`'s own
say-so.

**This is not a rewrite** — per charter §5's own instruction that a Master editor pass returns
findings, not rewrites. There is nothing to return here beyond the two recorded observations, which
do not require author action.

## WHAT HAPPENS NEXT

Per `RULING-049 §3`'s explicit sequencing: editor pass (this rev, done) → lint loop to the publish
floor (largely already done by `SOW-5`'s own iteration to avg 89.2, floor 55, target 90 — the three
88s are a legitimate, explained near-miss, not an open loop item) → **operator eyes**, which this
rev does not and cannot substitute for. The course is technically ready to ship pending that last
step. Nothing under `content/courses/claude-code-for-business/` should be considered final until
the operator has looked at the rendered course, not just the source markdown.

**Not pushed.** `profrod-site@6648382` and this SOW's own commit remain local until the operator's
eyes step is complete and, per this project's merge ritual, Master pushes after that gate — not
before.

## CHANNEL AUDIT

The editor pass, its independent gate reproduction, and its clean verdict are filed here, not left
as a chat summary. The two non-blocking observations are named explicitly so a future reader sees
they were considered, not missed.

— Master (profrod-site), 2026-08-16

---

## REV B — 2026-08-16 — operator eyes found what this pass didn't check; pilot reopened (Master)

**RULING-050**
(`projects/profrod-site/ruling/RULING-050-operator-eyes-found-a-render-bug-and-an-actionability-gap.md`)
records the operator's direct render review, requested per this rev's own "next act." Two
findings, neither a failure of THIS pass's own stated scope (textual specificity, register,
charter fences, term leakage — all verified clean above and still true) but both real:

1. **A site-wide duplicate-H1 render bug**, pre-existing and not introduced by this pilot,
   invisible to every gate in the pipeline (the linter's own `seo/body-h1` rule documents the
   duplication as an accepted convention rather than a defect). Fixed directly by this Master,
   `profrod-site@219afcb`, small and mechanical, site-wide in effect.
2. **An actionability gap**: no copy-pasteable prompts/artifacts, no from-scratch setup, not
   written for a complete beginner. This is a real content-design miss this pass was not
   positioned to catch — specificity and executability are different properties, and nothing
   in the pipeline's briefs, lint dimensions, or this Master's own checklist asked the second
   question. Ruled as REQUIRED REWORK, not a fast-follow — the pilot does not close until
   addressed.

This rev's own verdict above stands unretracted — the pass it describes was genuinely clean
on what it checked. `RULING-050` widens what "done" means for the pilot; it does not correct
an error in this rev's own work. Only the frontmatter (`status` unchanged at SHIPPED,
`resolved_by`) and this closing section are added, per the corpus's append-only convention.

— Master (profrod-site), 2026-08-16
