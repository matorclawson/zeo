---
sow: course-week-zero-retrofit-c
project: profrod-site
rev: a
n: 1
schema_rev: 17
incarnation: c22e6773
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot-desktop
last_head_sow_repo: 2c7402ede9f4dd94f77f35b215c955991496e629
last_head_work_repo: 0e979d81b1e5e8f4ed81a8e6489e2ae289aef991
done_when: "all three assigned courses (langgraph-agent-orchestration, nvidia-nim-in-production, tools-memory-and-multi-agent-systems) each have: a genuine Week 0 lesson authored per RULING-072 s1, isPreview audited across every lesson (exactly Week 0 + Week 1 lesson 1 = true, all else false), _course.md updated with Week 0 positioned before Week 1, content-lint-loop score >=89 on the Week 0 lesson, and make render-check green on both the Week 0 lesson route and the course curriculum route with a behavioral confirmation (not just HTTP 200) that Week 0 renders before Week 1 in the live HTML."
restaufwand: "1 course remaining (tools-memory-and-multi-agent-systems, 33 lessons — Week 0 drafting + isPreview audit across all 33 + render-check not yet started this rev). langgraph-agent-orchestration and nvidia-nim-in-production are both fully shipped and verified this rev. Trend: FALLING (2 of 3 courses closed in this one rev)."
abweichung: none
ledger:
  - claim: langgraph-agent-orchestration-week-0-shipped
    state: SHIPPED
    commit: profrod-site@a272684
    check: "node scripts/lint-content.mjs content/courses/langgraph-agent-orchestration/lessons/00-week-0-the-tutorial-you-found-is-already-behind.md --json -> score 90, floor 55, ok:true, findings:[], nextActions:[]. ROUTE=/courses/langgraph-agent-orchestration/lesson/00-week-0-the-tutorial-you-found-is-already-behind make render-check -> HTTP 200, real render confirmed. ROUTE=/courses/langgraph-agent-orchestration make render-check -> HTTP 200, real render confirmed. Behavioral (not presence) check: dev server started, curl'd the live curriculum HTML, confirmed by string-index comparison that 'Week 0: Why This Course' (index 246226) appears BEFORE 'Foundations: The Current API' (index 248054, the m1 module title) in the actual rendered page, and exactly 2 'Preview' badge occurrences render (Week 0 + lesson 01, matching the two-lesson-deep gating rule)."
    gate: "content-lint-loop + make render-check, both run directly this rev"
  - claim: langgraph-isPreview-audit-no-fix-needed
    state: FINDING
    commit: profrod-site@a272684
    check: "grep -A1 '^id:' content/courses/langgraph-agent-orchestration/lessons/*.md | grep isPreview, read directly this rev: 01=true, 02 through 08=false. Already exactly the two-lesson-deep gating rule before Week 0 was added (Week 0 itself set to isPreview:true on creation, giving the correct final state 00=true, 01=true, 02-08=false). No pre-existing lesson's isPreview was changed."
    gate: "direct frontmatter read, this rev"
  - claim: nvidia-nim-in-production-week-0-shipped
    state: SHIPPED
    commit: profrod-site@a272684
    check: "node scripts/lint-content.mjs content/courses/nvidia-nim-in-production/lessons/00-week-0-the-model-name-you-just-copied-is-already-wrong.md --json -> score 89, floor 55, ok:true, findings:[], nextActions:[]. ROUTE=/courses/nvidia-nim-in-production/lesson/00-week-0-the-model-name-you-just-copied-is-already-wrong make render-check -> HTTP 200, real render confirmed. ROUTE=/courses/nvidia-nim-in-production make render-check -> HTTP 200, real render confirmed. Behavioral check: dev server started, curl'd the live curriculum HTML, confirmed by string-index comparison that 'Week 0: Why This Course' (index 246170) appears BEFORE 'The Current NIM Catalog' (index 248039, the m1 module title), and exactly 2 'Preview' badge occurrences render (Week 0 + lesson 02, this course's actual Week-1-lesson-1 — the course's own lessons are numbered 02 through 06 with no 01, a pre-existing fact confirmed by direct dir listing, not something this stream renumbered)."
    gate: "content-lint-loop + make render-check, both run directly this rev"
  - claim: nvidia-isPreview-audit-no-fix-needed
    state: FINDING
    commit: profrod-site@a272684
    check: "grep -A1 '^id:' content/courses/nvidia-nim-in-production/lessons/*.md | grep isPreview, read directly this rev: 02=true, 03 through 06=false. Already exactly the two-lesson-deep gating rule before Week 0 was added. No pre-existing lesson's isPreview was changed."
    gate: "direct frontmatter read, this rev"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — course-week-zero-retrofit-c · Rev a (SOW-1): langgraph and nvidia-nim Week 0 shipped, tools-memory not yet started

## Boot notes, stated plainly (channel audit line first)

`roles/BOOT-LITTLE-CLAUDE.md` was confirmed absent from `roles/` this session (`/bin/ls roles/ | grep -i BOOT` returned `BOOT-MASTER.md`, `BOOT-PROFROD-MASTER.md`, `BOOT-SPARRING.md`, `BOOT-SUBAGENT.md`, `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` — no `BOOT-LITTLE-CLAUDE.md`). Covered per the spawn message's own fallback instruction: `claude-md/CLAUDE.md` (read in full) + `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` (read in full) + `roles/TOOL-RUNBOOK.md` (read in full). Flagging the gap here rather than fabricating a boot doc. This is a recurrence of the exact failure mode `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` itself documents in its own §0 (an inherited file silently overwritten/missing on re-derivation) — I did not chase why it's absent, that's outside this stream's scope, but it is worth Master's attention if no other stream has flagged it yet.

`RULING-072` (the governing charter) was confirmed `status: ACTIVE` when read directly off disk at `/Users/rodbot/code/profrodai/org/projects/profrod-site/ruling/RULING-072-week-0-motivator-standard-and-gating-policy.md` — the spawn message's caveat that it was "blocked on a binds-unresolved check" appears to have already resolved by the time I read it (repo wins over spawn message per CLAUDE.md §0).

**SELF-CORRECTION:** an earlier draft of this SOW's frontmatter carried `binds: [RULING-072]`, reasoning the field was for citing the governing ruling. `sow-lint --commit-check` (the actual pre-commit gate, stricter than a plain `zeo <path>` read) rejected it: `binds:` resolves against `stream-index.md` STREAM ids, not ruling ids, so citing a ruling there is a field-usage error, not a genuine gap in the ruling or the tool. Confirmed against the sibling `course-week-zero-retrofit-b` SOW-1, which cites RULING-072 only in prose and omits `binds:` entirely — the correct pattern. Fixed by removing the field; RULING-072 is cited by path in this prose instead, which is sufficient per doctrine (a citation is a citation regardless of which SOW section carries it).

All decisions/findings/ruling-requests this session are filed in this SOW: yes, no exceptions.

## What shipped this rev

Two of three assigned courses are fully closed: **langgraph-agent-orchestration** (8 existing lessons) and **nvidia-nim-in-production** (5 existing lessons, numbered 02-06). For each:

1. Read `_course.md` in full and the first lesson's full body (langgraph lesson 01, nvidia lesson 02) to ground Week 0 in the course's real thesis, not a template. langgraph's real hook: LangGraph's v1.0 stable release (October 2025) deprecated `langgraph.prebuilt.create_react_agent` in favor of `langchain.agents.create_agent`, and most tutorials online still teach the deprecated path with no error thrown, just a silently-ignored `prompt` keyword. nvidia's real hook: this course's OWN lesson 03 originally shipped a model ID (`nvidia/llama-3.1-nemotron-70b-instruct`) that a same-day currency review found already deprecated from NVIDIA's own live catalog — the course's central lesson (the OpenAI-compatible client pattern absorbs catalog churn) is demonstrated by the course's own history, not just asserted.
2. Authored each Week 0 lesson reusing the course's own existing receipts (per RULING-072 s1 item 5's explicit exemption — no new first-party receipt manufactured), naming the reader's actual blind spot (stale tutorial code that runs without error), stating capability outcomes, and closing with a `:::cta` into that course's real Week 1 Lesson 1.
3. Set `isPreview: true` on both new Week 0 lessons.
4. Audited every existing lesson's `isPreview` in both courses by direct frontmatter grep — both courses were ALREADY correctly gated (exactly one true lesson each, langgraph's 01 and nvidia's 02) before this rev. No pre-existing gating was changed; this is stated explicitly per RULING-072 s2 item 3's instruction to name a no-fix-needed finding, not leave it silent.
5. Updated both `_course.md` files: added a new `m0` module ("Week 0: Why This Course") positioned before each course's existing `m1`, containing only the new Week 0 lesson in its `lessonOrder`. No existing module or lessonOrder entry was touched or renumbered.
6. Ran `content-lint-loop` (`node scripts/lint-content.mjs <path> --json`) to convergence: langgraph scored 90/100 (started at 75, fixed an em-dash-rate violation and added one checkpoint + one diagram block, both earning their place per `content-kit` — the diagram genuinely shows which API layer moved and which didn't, the checkpoint tests the actual misconception the lesson names). nvidia scored 89/100 (started at 76, added one checkpoint + one diagram + one short housekeeping section explaining the 02-06 numbering gap). Both hit zero `findings` and zero `nextActions` — the linter has nothing further to suggest on either file. No content was padded solely to move a score; every block added does real work (see FORCE-stance self-review below).
7. Self-reviewed FORCE-stance against `first-party-specificity`'s six clauses and `rod-register`'s banned-vocabulary/voice rules on both lessons: receipt density reuses each course's own existing grounded facts, each takes a rejectable position, the hook is a genuine trick (an open tab / a course's own past mistake) not a dunk, lineage is credited by name (LangGraph, LangChain, NVIDIA), structure follows question-then-claim-then-receipts-then-next-step, no hype vocabulary, no exclamation marks, no fabricated numbers.
8. Ran `make render-check` against both the new lesson route and the course curriculum route for each course — all four green (HTTP 200, real render, correct chrome/title).
9. Went one level past the render-check's own presence check: started the dev server directly, fetched the live curriculum HTML with `curl`, and confirmed by string-index comparison that the Week 0 module title renders BEFORE the course's original first module's title in the actual byte stream (not assumed from the `_course.md` ordering, which only proves the SOURCE says so — this confirms the SITE actually reads it that way), and counted exactly 2 "Preview" badge occurrences on each curriculum page (Week 0 + the one Week-1-lesson-1), matching RULING-072 s0 Rule 2's two-lesson-deep requirement exactly.

## A structural note worth Master's attention: nvidia-nim-in-production's Week 1 Lesson 1 is numbered 02, not 01

`nvidia-nim-in-production/lessons/` has no `01-...` file — its lessons are numbered `02` through `06`, confirmed by direct `ls` this rev. This predates this stream (git blame not run, but the numbering gap is visible in the existing `_course.md`'s `lessonOrder`, which itself starts at `"02-..."`). RULING-072 s2 item 4 requires Week 0 positioned "before Week 1's own first module" — I read "Week 1's own first lesson" as whatever lesson is actually first in `lessonOrder`/`isPreview:true` today (lesson `02`), not as requiring an `01` slot to exist. I did NOT renumber `02` to `01` to "fix" the gap — per RULING-072 s5 and this stream's own charter s5, renumbering existing lesson IDs is explicitly out of scope unless unavoidable, and it was avoidable here (Week 0 took id `00`, structurally before `02` with no collision). Naming this explicitly per the charter's instruction to state a no-fix-needed finding rather than leave a surprising fact unremarked. This is a FINDING, not an escalation — I'm not blocked on it, just flagging the shape for anyone auditing lesson-count claims later.

## An occupancy hazard observed this rev, not this stream's to fix

`git status --short` at the top of this session showed uncommitted work in this SAME working tree from what appear to be sibling streams also working RULING-072's retrofit — modified `_course.md` files and new `00-...` lesson files under `agentic-workflows-with-claude`, `two-architectures`, `why-agents-fail`, and `zeo-itam-autumn-2026`, none of which are my assigned courses. `make gates` also failed on a missing social card for `two-architectures.webp`, a course outside my scope. I did not touch, stage, or commit ANY file outside my exact three-course pathspec (verified via `git diff --cached --name-only` immediately before commit — see the ledger's `commit:` field once filled). This reads as RULING-041's occupancy hazard (multiple seats, one working directory, no isolation) actively live right now, not hypothetical. Flagging for Master; not this stream's scope to resolve, and per the charter I only own my three courses. `make gates` was NOT run to a clean pass this rev because of this foreign failure — my own `content-lint-loop` and `make render-check` runs, scoped to my exact files, are the checks this SOW's ledger actually relies on, and those are clean.

## Carry-forward: tools-memory-and-multi-agent-systems, the 33-lesson course, not started this rev

Per the charter's instruction to file incrementally rather than wait for all three, this SOW closes with 2/3 courses shipped. `restaufwand` above states this explicitly: 1 course left, its own Week 0 draft not yet begun, its 33-lesson isPreview audit not yet begun (though from an earlier frontmatter scan this rev, its current state already LOOKS correct: lesson 01 = true, 02 through 33 = false — that scan was NOT yet cross-checked against a fully drafted Week 0 or run through render-check, so it is not yet claimed as a ledger entry).

## Resume pointer

Next act: read `content/courses/tools-memory-and-multi-agent-systems/lessons/02-*.md` and `03-*.md` in full (01 already read this rev) to complete the grounding, draft Week 0 against this course's real five-week arc (tool design + memory architecture, built around the sovereign-agent case study), lint to >=89, self-review FORCE-stance, update `_course.md` with a new `m0` module before its existing `m1`, render-check both the new lesson route and the curriculum route, then file SOW-2 as a CLOSEOUT if all three courses are done, or PROGRESS if anything remains.

next_three_acts: ["read tools-memory lessons 02-03 in full for Week 0 grounding", "draft + lint tools-memory Week 0 to >=89 and update its _course.md m0 module", "render-check both routes + behavioral curriculum-HTML check, then file SOW-2"]
