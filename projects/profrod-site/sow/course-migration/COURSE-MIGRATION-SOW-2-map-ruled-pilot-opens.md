---
sow: course-migration
project: profrod-site
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 224d652d5ff60638f22f399b3bd18c58ecdcc246
last_head_work_repo: c793b61eb7fd4e9537b3b72068afdb0ddc536cd4
issue_first: true
resolved_by: "ruling: RULING-047"
restaufwand: 8
done_when: "Course C (claude-code-business) is authored end-to-end through the pipeline (charter s4), lint-scored, editor-passed (Master interim, s5), and reaches operator eyes; its pilot integers are filed"
ledger:
  - claim: course-map-ruled-and-both-held-items-resolved
    state: SHIPPED
    commit: "profrodai/org@self (RULING-047, filed same session)"
    check: "RULING-047 (projects/profrod-site/ruling/RULING-047-course-map-approved.md) rules week14-devrel-update set aside (not converted, not an ownership exclusion), packt fully owned and back in scope for course placement, and the six-course map (A-F) approved as proposed with Course C (claude-code-business) as the operator-picked pilot per charter s5."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# COURSE-MIGRATION SOW-2 — the map is ruled, the pilot opens on Course C

**Created:** 2026-08-16 · **Status:** `PROGRESS` · **Supersedes:** SOW-1 (`a`).

`RULING-047` answers SOW-1 in full. Both held items resolved (`week14-devrel-update`
ignored, `packt` fully owned) and the six-course map approved without amendment,
including the pilot pick. This rev is the receipt and the transition into charter s5's
PILOT phase.

## WHAT HAPPENS NEXT

**Pilot: Course C, "Delegation for Business," from `claude-code-business/slides.md`
alone.** Per charter s4's pipeline, in order:
1. deck-split (content-tools) — segment the 90-minute deck's ~47 slides into lesson
   groups (charter s2: slide GROUPS become lessons, never slide-per-lesson).
2. per-lesson scaffold + brief stub, one per lesson.
3. brief completed per lesson (brief-lint; the refusal rule — no receipt, no brief).
4. content-author drafts from each brief.
5. content-editor FORCE pass — **interim: this Master performs it**, since
   `content-agents` is `HELD` per charter s5's explicit interim clause. The hard rule
   applies: this interim covers the PILOT ONLY; batch does not open until `content-agents`
   ships a real editor.
6. content-lint loop to the publish floor.
7. operator eyes on the finished course.

**`packt`'s course placement** is not yet decided — a minor map amendment is owed in a
later rev, separate from and not blocking the Course C pilot.

**Course F's final form** (notes vs. courses, for cdtm_thursday / reorder_week01) also
remains open, not blocking the pilot.

## RESUME POINTER

Next act: charter s4 step 1, deck-split on `claude-code-business/slides.md`. This is
stream-execution work (spawn a `zeo-stream`/content-tools-capable seat to run the actual
deck-split and scaffold, per this Master's own standing rule — spawn, don't execute).

## CHANNEL AUDIT

The ruling and its receipt land in the same session, same batch, per the lesson this
session already paid for once (RULING-045's original receipt gap) and corrected for since.

— Master (profrod-site), 2026-08-16.
