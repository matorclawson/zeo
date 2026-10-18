---
sow: course-week-zero-retrofit-c
project: profrod-site
rev: b
n: 2
schema_rev: 17
incarnation: c22e6773
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot-desktop
last_head_sow_repo: 66a78a2e854cabc8b14a5d90f9d7f14f9c4a6b1d
last_head_work_repo: 82a0430278454369bb74957147f67407aa044cc4
restaufwand: "0 items in this stream's own charter (all three assigned courses shipped and verified). Trend: FALLING to zero — SOW-1 closed 2/3, this rev closes the third."
abweichung: none
ledger:
  - claim: tools-memory-and-multi-agent-systems-week-0-shipped
    state: SHIPPED
    commit: profrod-site@82a0430
    check: "node scripts/lint-content.mjs content/courses/tools-memory-and-multi-agent-systems/lessons/00-week-0-the-demo-that-said-it-booked-a-table.md --json -> score 90, floor 55, ok:true, findings:[], nextActions:[]. ROUTE=/courses/tools-memory-and-multi-agent-systems/lesson/00-week-0-the-demo-that-said-it-booked-a-table make render-check -> HTTP 200, real render confirmed. ROUTE=/courses/tools-memory-and-multi-agent-systems make render-check -> HTTP 200, real render confirmed. Behavioral check: dev server started, curl'd the live curriculum HTML, confirmed by string-index comparison that 'Week 0: Why This Course' (index 246671) appears BEFORE 'Week 1: Foundations' (index 248564, the m1 module title), and exactly 2 'Preview' badge occurrences render (Week 0 + lesson 01)."
    gate: "content-lint-loop + make render-check, both run directly this rev"
  - claim: tools-memory-isPreview-audit-all-33-lessons-no-fix-needed
    state: FINDING
    commit: profrod-site@82a0430
    check: "All 33 existing lesson files' isPreview frontmatter read directly this rev via 'for f in content/courses/tools-memory-and-multi-agent-systems/lessons/*.md; do grep -m1 isPreview: \"$f\"; done' filtered to non-false results: exactly one hit, lesson 01 (isPreview: true). Lessons 02 through 33 all isPreview: false. Already exactly the two-lesson-deep gating rule before Week 0 was added. No pre-existing lesson's isPreview was changed."
    gate: "direct frontmatter read, all 33 files individually, this rev"
  - claim: all-three-assigned-courses-shipped
    state: SHIPPED
    commit: profrod-site@82a0430
    check: "Three courses (langgraph-agent-orchestration SOW-1, nvidia-nim-in-production SOW-1, tools-memory-and-multi-agent-systems this rev) each carry: a Week 0 lesson file with isPreview:true, an m0 module in _course.md positioned before the course's own m1, a content-lint-loop score >=89 (90, 89, 90 respectively) with zero findings and zero nextActions on the final pass, a green make render-check on both the Week 0 lesson route and the course curriculum route, and a behavioral (curl'd live HTML, not just render-check's own HTTP-200 presence check) confirmation that the Week 0 module renders before the course's original first module and that exactly 2 Preview badges render per curriculum page. This is the full RULING-072 s2 retrofit checklist (items 1-4; item 5's pipeline is the content-lint-loop + render-check chain just named) for all three of this stream's chartered courses."
    gate: "content-lint-loop + make render-check + direct behavioral HTML verification, all three courses, this and the prior rev"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — course-week-zero-retrofit-c · Rev b (SOW-2, CLOSEOUT): all three assigned courses shipped

## Channel audit

All decisions/findings/ruling-requests this session are filed in this SOW chain (SOW-1 + this SOW-2): yes, no exceptions.

## What closed this rev

The third and final assigned course, **tools-memory-and-multi-agent-systems** (33 lessons, this stream's largest), is now shipped, closing this stream's full charter under `RULING-072`.

Per the charter's instruction to read enough of a 33-lesson course to write a genuine Week 0 without reading all 33: read `_course.md` in full and lessons 01, 02, and 03 in full body. The course's real thesis, confirmed by direct read rather than assumed from the title: it teaches two disciplines (safe tool design and memory that survives past one session) through one continuous real logistics scenario (the Edinburgh 160-person meetup) that grows harder across five weeks, culminating in a real framework (sovereign-agent v0.1.0) built and debugged live. Lesson 03's own worked lab — a Planner correctly decomposing a goal, then an Executor "confirming a booking" by generating confident prose with no tool wired to it — became Week 0's hook, because it's the course's own strongest, most concrete demonstration of the exact gap Week 0 needed to name (a system that talks like an agent versus one that acts like one), not an invented framing.

Authored `content/courses/tools-memory-and-multi-agent-systems/lessons/00-week-0-the-demo-that-said-it-booked-a-table.md`. First lint pass scored 73/100 with a hard FINDING (`richness/diversity`: only 2 distinct directive types, needs 3) — fixed by adding a `:::checkpoint` testing the exact narration-vs-action misconception the hook names, and a `:::diagram` showing the two disciplines and what breaks without each. That reached 86, still under the 89 floor with zero remaining nextActions to mechanically chase, so a further genuine section (why the course is five weeks, with a `:::steps` block walking the actual week-by-week arc — order is load-bearing here, each week's material assumes the last, so `:::steps` earns its place per `content-kit` rather than being decorative) was added, reaching 90/100 with zero findings and zero nextActions. One AI-writing tell (`paradigm`) surfaced in that pass and was rephrased before the final score. `duration` in frontmatter was corrected from an initial 3 min to 5 min once the honest word count (1106 words) was known, rather than left inaccurate.

Audited `isPreview` across all 33 existing lesson files individually (not sampled) — already exactly correct (lesson 01 = true, 02 through 33 = false) before this rev. No pre-existing gating changed, per the charter's instruction to name a no-fix-needed finding explicitly rather than leave it silent.

Updated `_course.md`: added a new `m0` module ("Week 0: Why This Course") positioned before the existing `m1`, containing only the new Week 0 lesson in its `lessonOrder`. No existing module, lessonOrder entry, or lesson id was touched, renumbered, or reordered.

Self-reviewed FORCE-stance against `first-party-specificity` and `rod-register`: the hook (the booking-narration failure) is drawn directly from the course's own lesson 03 lab, not invented; the "two disciplines" framing and the week-by-week arc are both grounded in the course's actual `_course.md` module descriptions, not generic agent-course boilerplate; no hype vocabulary, no exclamation marks, no fabricated numbers; takes a rejectable position (most agent material teaches prompting, this course teaches the two disciplines underneath it).

Ran `make render-check` against both the Week 0 lesson route and the course curriculum route — both green. Went one level past render-check's own HTTP-200 presence check by starting the dev server directly, curling the live curriculum HTML, and confirming by string-index comparison that the Week 0 module title renders before the course's original first module's title in the actual byte stream, and counting exactly 2 "Preview" badge occurrences on the curriculum page.

Committed by explicit pathspec (4 files: `_course.md`, the new lesson, and its two social-card assets) at `profrod-site@82a0430`, pushed, confirmed an ancestor of `origin/main` via `git merge-base --is-ancestor`.

## Full-stream summary (SOW-1 + this SOW-2, the whole charter)

| Course | Lessons | Week 0 score | isPreview fix needed | Status |
|---|---|---|---|---|
| langgraph-agent-orchestration | 8 | 90/100 | No — already correct | SHIPPED (SOW-1) |
| nvidia-nim-in-production | 5 (numbered 02-06, pre-existing gap, not renumbered) | 89/100 | No — already correct | SHIPPED (SOW-1) |
| tools-memory-and-multi-agent-systems | 33 | 90/100 | No — already correct | SHIPPED (this rev) |

All three courses had already-correct gating before this stream touched them — every fix this stream made was additive (a new Week 0 lesson + a new `m0` module), never a correction to existing `isPreview` state. Zero lesson IDs were renumbered across all three courses. Zero files outside this stream's exact three-course scope were touched, despite multiple sibling streams' uncommitted work sharing the same working tree at various points this session (`git status --short` showed `agentic-workflows-with-claude`, `two-architectures`, `why-agents-fail`, `zeo-itam-autumn-2026`, and `transformation-tracker-with-claude-code` files at different points — none from this stream, none committed by this stream, confirmed via `git diff --cached --name-only` immediately before every commit).

## Two things flagged for Master across this chain (carried from SOW-1, still open, not this stream's to resolve)

1. `roles/BOOT-LITTLE-CLAUDE.md` was confirmed absent from `org/roles/` at boot this session. Covered via the documented fallback (`CLAUDE.md` + `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` + `TOOL-RUNBOOK.md`). Not re-checked this rev; if it's still absent, worth a dedicated fix.
2. SOW-1 self-corrected a misuse of the `binds:` frontmatter field (citing a ruling id where the field expects a stream id) — fixed within that same rev before commit, no lingering effect, recorded here only for the chain's own completeness per append-don't-revert.

## Resume pointer

This stream's charter is complete. No further action expected from this seat under `RULING-072`'s course-week-zero-retrofit-c scope. A future Claude resuming this chain would find: three courses shipped, all verified via content-lint-loop >=89 and behavioral render-check, zero open questions, zero blockers. If `RULING-072` itself needs a citation from a Master-level rollup of all lettered retrofit streams (b/c/d and any others), this SOW-2's ledger is the source for this stream's own three-course slice.
