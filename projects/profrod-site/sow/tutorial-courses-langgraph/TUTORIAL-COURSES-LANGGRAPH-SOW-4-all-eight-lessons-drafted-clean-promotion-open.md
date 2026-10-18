---
sow: tutorial-courses-langgraph
project: profrod-site
rev: d
n: 4
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: c
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: d692d6f5834a96cfd51aa36144a62e4fbeb5099e
last_head_work_repo: fceea443139eef197aeb1ca498d0880c083e5253
issue_first: true
resolved_by: "ruling: RULING-066"
done_when: "all 8 lessons promoted from content/courses/_staging/langgraph-agent-orchestration/lessons/ to content/courses/langgraph-agent-orchestration/lessons/ (live courseLessons schema), _course.md authored and committed, real (non-probe) content-lint scores confirmed at the live path >= 89, and operator eyes taken per the inherited charter's own pipeline closing step"
restaufwand: 3
ledger:
  - claim: ruling-066-verified-in-real-git-history-before-citation
    state: FINDING
    commit: "n/a — read-only verification, no work_repo touch"
    check: "git fetch origin && git log --oneline --all -- projects/profrod-site/ruling/RULING-066-langgraph-course-map-approved.md -> d692d6f, this session, after the Master's own confirmation message. Content read in full and confirmed byte-identical in substance to the working-tree copy this stream read and cited earlier in the same session (same two forks ruled, same conformance predicate, same self-lint-clean note) — no drift between the pre-landing read and the now-committed version."
    gate: "git fetch + git log --all against the real ref, this session, per the re-read-off-disk-at-cite-time doctrine (RULING-011 s0(a))"
  - claim: lesson-06-multi-tool-agent-systems-drafted-clean-kept-single-lesson-reasoned
    state: SHIPPED
    commit: "profrod-site@3272e74"
    check: "Non-destructive full-pack probe (temp copy outside _staging/, deleted immediately after each read, methodology per COURSE-MIGRATION-SOW-17) -> ok: true, score: 92, floor: 55, 0 findings, 0 nextActions after removing one tier-1A ai-writing hit (genuinely). Split-decision recorded directly in the lesson's own non-rendering audit block per RULING-066's instruction to decide at brief/draft stage with a stated reason: kept as ONE lesson, not two — unit-22's 10 source files confirmed by direct read (4 files) plus metadata-scan (6 more) to be one progressive build culminating in a named 'complete multi-tool agent system' file, the same over-split pathology COURSE-MIGRATION-SOW-15 diagnosed and fixed for its own many-file source, not 10 distinct themes."
    gate: "content-lint full pack via non-destructive probe, this session; direct read of all 10 source files (4 full, 6 metadata) before the split decision"
  - claim: lesson-07-parallel-execution-drafted-clean-real-api-currency-finding-grounds-its-thesis
    state: SHIPPED
    commit: "profrod-site@7b8c606"
    check: "Same probe methodology -> ok: true, score: 91, floor: 55, 0 findings. Core API-currency finding, confirmed by two independent fetches this session (a LangChain forum thread on parallel-node best practices at forum.langchain.com/t/best-practices-for-parallel-nodes-fanouts/1900, cross-checked via WebSearch summarizing LangGraph's own current docs): the source material's own unit-23-exercise-4 calls asyncio.gather() inside a single node function body (confirmed by direct read this session, no graph-level fan-out edges present), while current LangGraph guidance recommends the graph-native Send primitive specifically because imperative concurrency inside a node risks MULTIPLE_SUBGRAPHS checkpointing/namespace conflicts. This became the lesson's misconception-first hook rather than a footnote, matching the modernization mandate's own 'rewrite to current, don't merely disclaim' standard from lesson 01's create_react_agent finding."
    gate: "content-lint full pack via non-destructive probe, this session; two independent WebFetch/WebSearch checks against current LangGraph/LangChain sources, this session, before treating the Send-over-asyncio claim as fact"
  - claim: lesson-08-human-in-the-loop-new-material-drafted-clean-grounded-in-quickstarts-own-gap
    state: SHIPPED
    commit: "profrod-site@fceea44"
    check: "Same probe methodology -> ok: true, score: 92, floor: 55, 0 findings after fixing one directive/cta-type finding (used type=\"cta\", an invalid value; corrected to type=\"next\" per the kit's own enum next|download|try). Grounded directly in _langgraph-tutorial-get-started/page.mdx lines 169-180 (confirmed by direct read this session): the quickstart's own 'Deploy & Scale' section names 'consider human-in-the-loop: for critical decisions, incorporate human approval steps' as one of four bullet points, zero code across all four. The lesson builds the actual interrupt()/Command/checkpointer mechanism, confirmed against reference.langchain.com/python/langgraph/types/interrupt (fetched this session, exact signature and Command(resume=...) pattern) and cross-checked against a second independent source. Ties the 'which nodes need interrupt()' design decision to tools-memory-and-multi-agent-systems lesson 07's own side-effect-tier framework (Destructive requires human approval) rather than inventing a new rule, per this program's own citation-over-re-derivation discipline established across all 8 lessons."
    gate: "content-lint full pack via non-destructive probe, this session; direct read of the quickstart's own Deploy and Scale section; direct WebFetch of the current interrupt() reference page, this session"
  - claim: push-race-with-sibling-stream-resolved-cleanly-zero-file-overlap-confirmed-before-rebase
    state: FINDING
    commit: "profrod-site@fceea44 (the post-rebase push)"
    check: "git push origin main rejected once (remote moved from 7b8c606 to 2c3c5f1 via two unrelated commits: a tutorial-courses-nim lesson landing and a local-dev-resilience fix). Before rebasing, ran git diff 7b8c606..origin/main --name-only and confirmed ZERO overlap with any file this stream touched (the two remote commits' files: nvidia-nim-in-production/lessons/05-06, Makefile, supabase config, unrelated src/ auth/error-boundary files). git pull --rebase origin main replayed this stream's single commit on top cleanly (a linear replay of one commit with no shared history rewritten, distinct from the shared-base rebase CLAUDE.md s4 restricts for a stream's own feature branch against a trunk others depend on). Pushed clean: 2c3c5f1..fceea44, pre-push gate 0 errors."
    gate: "git diff --name-only against the two competing commit ranges, this session, confirming zero overlap before choosing to rebase rather than escalate; the real profrod-site pre-push gate (lint:ci, vitest, astro check), this session"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# TUTORIAL-COURSES-LANGGRAPH SOW-4 — all 8 lessons drafted and clean; promotion out of `_staging/` and `_course.md` assembly are OPEN, not done

**Created:** 2026-08-20 · **Status:** `PROGRESS` · **Supersedes:** SOW-3 (`c`).

Cites: `RULING-066` (verified in real git history this session at `d692d6f`, cited only after
that verification, per `RULING-011` s0(a)'s re-read-off-disk-at-cite-time doctrine — the Master's
own confirmation message was the trigger to re-check, not treated as sufficient on its own),
`COURSE-MIGRATION-SOW-17` (the non-destructive probe methodology and the promotion-as-a-separate-
step precedent this rev follows), `TUTORIAL-COURSES-LANGGRAPH-SOW-3` (this rev's direct
predecessor, recording lessons 01 and 05).

## THE HEADLINE, STATED PLAINLY: DRAFTING IS DONE, PROMOTION IS NOT

**All 8 lessons of the `langgraph-agent-orchestration` course are drafted, adversarially
self-edited (this stream performing both the content-author and content-editor FORCE-stance
roles, interim, per the inherited charter's s5 shape), and score above the program's 89 floor
with zero content-lint findings.** This is real, verified progress — every score in the table
below comes from the non-destructive full-pack probe methodology (`COURSE-MIGRATION-SOW-17`'s
own technique, applied here), never the meaningless `_staging/`-path frontmatter-pack score.

**Confirmed directly, this session, before writing this claim:** `content/courses/
langgraph-agent-orchestration/` does not exist. `ls` against it returns "No such file or
directory." All 8 lesson files remain at `content/courses/_staging/langgraph-agent-orchestration/
lessons/`. No `_course.md` has been authored anywhere. **Promotion out of `_staging/` and
`_course.md` assembly are OPEN, not done** — named explicitly per the Master's own direct
instruction to flag this clearly rather than let "course complete" imply more than drafting is.

## SCORES, ALL EIGHT LESSONS

| Lesson | Score | Floor | Findings | Commit |
|---|---|---|---|---|
| 01 — Get Started with LangGraph, the Current Way | 94/100 | 89 | 0 | `7334c4d` |
| 02 — State as a Typed Contract, and the Cost of Getting It Wrong | 93/100 | 89 | 0 | `6f6f810` |
| 03 — State Management at Depth, Sliding Windows and Summaries | 90/100 | 89 | 0 | `6f6f810` |
| 04 — Conditional Routing and Confidence-Scored Classification | 91/100 | 89 | 0 | `6f6f810` |
| 05 — Tools, the Basic Loop, and Why Keyword Matching Fails | 92/100 | 89 | 0 | `7334c4d` |
| 06 — Multi-Tool Agent Systems with ToolNode | 92/100 | 89 | 0 | `3272e74` |
| 07 — Parallel Execution the Graph-Native Way, Not with asyncio.gather | 91/100 | 89 | 0 | `7b8c606` |
| 08 — Human-in-the-Loop and Production Deployment, Built Not Bulleted | 92/100 | 89 | 0 | `fceea44` |

Every score clears the floor by at least 1 point, most by 2-5. Zero lessons carry an outstanding
content-lint finding. This table is the receipt for `RULING-065` s6's own conformance predicate
("each course's final content-lint score is recorded in its own frontmatter ledger at >= 89") —
**with the explicit caveat that these are non-destructive probe scores against a temporary
full-pack copy, not yet the scores of the files at their real, live `courseLessons` path**,
because that path does not exist yet. The probe methodology is well-precedented (`COURSE-
MIGRATION-SOW-17` ran the identical technique across 33 files and independently re-confirmed
identical scores at the real live path after promotion) but it is a prediction of the post-
promotion score, not yet a direct measurement of it.

## LESSONS 6/7'S SPLIT DECISION, PER RULING-066'S OWN INSTRUCTION

`RULING-066` left lessons 6 and 7's possible 2-way split to this stream's own brief/draft-stage
discretion, explicitly requiring a stated reason whichever way it landed. **Both stayed single
lessons.** Reasoning recorded directly in each lesson's own non-rendering audit block (not just
here, so a future reader of the lesson file itself sees it): both unit-22 (10 files) and unit-23
(10 files) were confirmed by direct read (4 files each sampled in full, the remainder metadata-
scanned) to be one progressive build culminating in a named "complete" exercise file, the exact
over-split pathology `COURSE-MIGRATION-SOW-15` already diagnosed and fixed for its own many-file
source — not 10 distinct themes artificially bundled. Both lessons landed at 91-92/100 with zero
findings as single lessons, which is itself evidence the reading-band law (8-15 minutes) held
without forcing a split.

## THE RECEIPT SEARCH, FULLY CLOSED

Per `SOW-1` s5 and `RULING-066`'s confirmation: lessons 1 and 5 were grounded from the start.
Lessons 2, 3, and 4 (flagged ungrounded in `SOW-1`) each resolved via a real search this session
(recorded in `SOW-3`): lessons 2 and 3 cite `tools-memory-and-multi-agent-systems` lesson 18's
Saturday 1/2/3 Edinburgh cost comparison, explicitly framed as cross-session memory contrasted
against LangGraph's own in-graph state, never blurred into a false LangGraph-specific claim.
Lesson 4 cites `two-architectures` lesson 02's `classify_ticket` tool-call example and context-
window budget table. Lessons 6, 7, and 8 each carry their own grounded or new-material receipt
path, recorded in their own briefs and in `SOW-3`/this rev. **Zero lessons in this course were
authored on generic tutorial prose with the serial numbers filed off** — every receipt traces to
a specific, named, credited source, or the lesson is honest about carrying only a fact-driven
hook (lesson 1) rather than a Rod-specific incident.

## TWO REAL API-CURRENCY FINDINGS, BEYOND THE ORIGINAL `create_react_agent` DEPRECATION

Named across this rev and `SOW-3` but worth restating together now that the course is complete:
(1) `langgraph.prebuilt.create_react_agent` is deprecated in favor of `langchain.agents.
create_agent` (lesson 01's own finding, `SOW-1`); (2) the source's own tool-calling exercises use
a pre-2023 substring-match pattern instead of native structured tool-calling (lesson 05's finding,
`SOW-3`); (3) the source's own parallel-execution exercise uses `asyncio.gather()` inside a single
node rather than the graph-native `Send` fan-out primitive current guidance recommends (lesson
07's finding, this rev). Three distinct, confirmed, dated API/pattern gaps, each grounding a
lesson's misconception-first hook rather than being smoothed into a generic "this is old" claim.

## `ToolNode` CONFIRMED STILL CURRENT — NOT EVERYTHING IN `prebuilt` MOVED

Named explicitly in lesson 06 and worth recording here: `langgraph.prebuilt.ToolNode` was checked
directly against its own current reference page (fetched this session) and carries no deprecation
notice, unlike `create_react_agent`. This matters for the course's own honesty: the modernization
mandate is about rewriting what actually changed, not applying a blanket "prebuilt is legacy"
assumption that would itself be inaccurate.

## WHAT THIS REV DOES NOT DO

Does not promote any lesson out of `_staging/`. Does not author `_course.md`. Does not run the
content-editor role as a separate agent (still this stream's own interim FORCE-stance self-review,
per the inherited charter's s5 shape, since `content-agents` remains `HELD`). Does not take
operator eyes — the inherited charter's pipeline's own closing step, not reached yet. Does not
touch any NVIDIA NIM file or the sibling `tutorial-courses-nim` stream's own output tree (confirmed
this session: two untracked/modified sibling-stream files were observed in the shared working
tree during this rev's work and left untouched in every commit, verified via `git diff --cached
--name-only` before each commit).

## RESUME POINTER

Next act: promote all 8 lessons from `content/courses/_staging/langgraph-agent-orchestration/
lessons/` to `content/courses/langgraph-agent-orchestration/lessons/`, setting each file to the
live `courseLessons` schema fields (already present and correct: `id`/`moduleId`/`courseSlug`/
`title`/`duration`/`type`/`isPreview`) and carrying the brief-of-record forward per `RULING-053`
s3(2)(i)'s established convention (already done in every lesson's own non-rendering audit block).
Author `_course.md` (modeled on `tools-memory-and-multi-agent-systems/_course.md`, read in full at
SOW-1's own recon stage: `whatYouWillLearn` as capability statements, `modules` grouping lessons,
an `instructor` block, honest `prerequisites`). Re-run `content-lint` at the real live path (not a
probe) to confirm scores hold post-promotion, matching `COURSE-MIGRATION-SOW-17`'s own verification
discipline (it independently re-confirmed identical avg/min/max scores at the real path after its
own 33-file move). Then operator eyes, per the inherited charter's own closing gate.

## CHANNEL AUDIT

All 8 lessons' scores, the split-decision reasoning, the receipt-search closure, the three
API-currency findings, the push-race resolution, and the explicit promotion-is-open status are
filed here in full. Nothing is summarized only in chat or left for a resuming Claude to
rediscover.

— `tutorial-courses-langgraph` stream, 2026-08-20.
