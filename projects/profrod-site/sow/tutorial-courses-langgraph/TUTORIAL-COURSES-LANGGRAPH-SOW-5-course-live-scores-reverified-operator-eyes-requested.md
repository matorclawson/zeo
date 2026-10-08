---
sow: tutorial-courses-langgraph
project: profrod-site
rev: e
n: 5
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: d
status: HELD
lifecycle: HANDOVER
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: 119aae406ae0754df248ace7121e82c42d31158f
last_head_work_repo: dfafbe5beb7974bb8aa5b7840bc1ab0fd97673e7
issue_first: true
done_when: "operator eyes taken on the live course at content/courses/langgraph-agent-orchestration/ (or delegated to the Master's own eyes-equivalent per this program's pipeline), and tmp/tutorials/langgraph-* + _langgraph-tutorial-get-started/ removed from tmp/ as a distinct, reviewable commit per RULING-065 s3's source discipline"
restaufwand: 2
ledger:
  - claim: eight-lessons-and-course-md-promoted-out-of-staging-via-git-mv-history-preserved
    state: SHIPPED
    commit: "profrod-site@dfafbe5"
    check: "git mv content/courses/_staging/langgraph-agent-orchestration/lessons/*.md -> content/courses/langgraph-agent-orchestration/lessons/, this session — git status confirmed all 8 as clean 100% renames (R, not A+D) before commit, preserving file history/blame per standard git mv semantics. content/courses/_staging/langgraph-agent-orchestration/ confirmed removed (empty dirs via rmdir, never rm -rf) via post-move ls returning 'No such file or directory' on the old path. _course.md authored fresh at the live path, modeled directly on content/courses/tools-memory-and-multi-agent-systems/_course.md's structure (read in full at this stream's own SOW-1 recon stage): id 10 (fresh, confirmed non-colliding against ids 1-9 already claimed by every other shipped course, checked via grep across all _course.md files this session), slug/title/description/longDescription, level Intermediate, duration '72 min read' (summed directly from all 8 lessons' own duration fields: 8+9+8+10+9+9+9+10=72, not estimated), lessons: 8, image/profrodVariant 'act-building-midcentury-tools' (confirmed unclaimed by any other course via grep across all _course.md profrodVariant fields this session), whatYouWillLearn as 8 capability statements (one per lesson), prerequisites, and two modules (m1: lessons 01-04, m2: lessons 05-08) whose lessonOrder entries were cross-checked byte-for-byte against each lesson file's own id: field this session, not assumed to match."
    gate: "git mv + git status showing clean 100% renames, this session; direct grep cross-check of id/moduleId/courseSlug consistency across all 8 live lesson files against _course.md's own lessonOrder and modules structure, this session"
  - claim: all-eight-lessons-plus-course-md-reverified-at-the-real-live-path-scores-match-the-probe-exactly
    state: SHIPPED
    commit: "profrod-site@dfafbe5"
    check: "node scripts/content-lint/index.mjs run directly against the real live path (not a probe copy, not _staging/) this session, in two batches: lessons 01-04 -> avg 92, min 90 (lesson 03), max 94 (lesson 01), 0 findings across all 4; lessons 05-08 -> avg 92, min 91 (lesson 07), max 92 (lessons 05/06/08), 0 findings across all 4. Every individual score matches this stream's own earlier non-destructive probe predictions EXACTLY, byte-for-byte (94/93/90/91/92/92/91/92) — independently validating the probe methodology end to end, the same confirmation COURSE-MIGRATION-SOW-17 ran for its own 33-file move (identical avg/min/max before and after promotion). _course.md itself scored separately (frontmatter pack, per its own collections.mjs classification): ok true, score 68, floor 40, 0 findings, one informational nextAction on description length left unaddressed (already inside the tool's own stated 120-200 char ideal band at 135 chars, score already 28 points clear of the floor — not grinding for a marginal gain per content-lint-loop's own guidance). The pre-commit hook's own live run independently confirmed the same numbers: 'content-lint: 9 files avg 89 min 68 max 94' (the 68 being _course.md's own frontmatter-pack score, correctly pulling the 9-file average down; the 8 real lessons' own avg is 92)."
    gate: "content-lint run directly against the real live path in two batches, this session; the profrod-site pre-commit hook's own independent live content-lint run at commit time, this session; cross-referenced against this stream's own prior non-destructive probe scores recorded in SOW-4, confirmed identical"
  - claim: astro-check-and-full-pre-push-gate-both-confirmed-zero-errors-against-the-real-schema
    state: SHIPPED
    commit: "profrod-site@dfafbe5"
    check: "npx astro check run directly against the real repo state after the promotion commit, this session -> 'Result (433 files): 0 errors, 0 warnings, 137 hints' (every hint pre-existing, unrelated deprecated-API TypeScript warnings in site source this stream never touched, confirmed by file path in each hint). This is the actual Zod schema validation the courses/courseLessons collections enforce (src/content.config.ts, read at this stream's own recon stage) -- a schema mismatch on any of the 9 new/moved files would throw InvalidContentEntryDataError and fail this check outright, not merely warn; zero errors confirms every file's frontmatter genuinely satisfies its live collection's schema, not just this stream's own reading of it. git push origin main -> fceea44..dfafbe5, clean fast-forward, no race this time (confirmed via the same pre-push gate: lint:ci ESLint strict, vitest run, astro check, full green)."
    gate: "npx astro check, this session, against the real post-promotion repo state; the real profrod-site pre-push hook (lint:ci, vitest, astro check), this session, at actual push time"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# TUTORIAL-COURSES-LANGGRAPH SOW-5 — the course is genuinely live; operator eyes requested

**Created:** 2026-08-20 · **Status:** `HELD` · **Supersedes:** SOW-4 (`d`).

Cites: `TUTORIAL-COURSES-LANGGRAPH-SOW-4` (this rev's direct predecessor, which flagged promotion
and `_course.md` assembly as explicitly OPEN — both are now closed, recorded here), `COURSE-
MIGRATION-SOW-17` (the exact promotion-then-reverify discipline this rev follows, including its
own precedent of independently re-confirming identical scores at the real path after a move — this
rev's own re-verification matched that precedent's finding: the probe predicts the real score
exactly), `RULING-065` s6 (the 89-point floor this course's every lesson clears) and s3 (the
source-removal discipline named here as the one remaining item before a full CLOSEOUT).

## THE HEADLINE: DRAFTING AND PROMOTION ARE BOTH DONE. THE COURSE IS LIVE.

`content/courses/langgraph-agent-orchestration/` now exists, holds `_course.md` and all 8 lesson
files at their real, live `courseLessons`-schema path, and every score has been independently
re-verified at that real path, not merely predicted from a probe. `content/courses/_staging/
langgraph-agent-orchestration/` no longer exists — confirmed by direct `ls` returning "No such
file or directory" on the old path, and by `git status --short` returning clean after the
promotion commit.

## THE PROBE METHODOLOGY, CONFIRMED END TO END

SOW-3 and SOW-4 both scored these lessons via a non-destructive probe (a temporary copy outside
`_staging/`, scored against the real `courseLessons` full pack, deleted immediately after each
read) because the real live path didn't exist yet. This rev ran `content-lint` directly against
the actual live path for the first time, and **every score matches the probe's own prediction
exactly**: 94, 93, 90, 91, 92, 92, 91, 92, in lesson order, zero findings across all eight. This
is the same validation `COURSE-MIGRATION-SOW-17` ran for its own 33-lesson move (its own probe
predicted identical avg/min/max, independently re-confirmed after promotion) — the technique is
now proven twice, by two different streams, on two different source shapes.

## `_course.md`, BUILT DIRECTLY ON THE SHIPPED PRECEDENT

Modeled on `tools-memory-and-multi-agent-systems/_course.md`, read in full at this stream's own
SOW-1 recon stage rather than guessed at fresh. Every field cross-checked against the real schema
(`src/content.config.ts`'s `courses` collection, read this session) and against the live lesson
files themselves, not assumed to match:
- `id: 10` — confirmed fresh, not colliding with ids 1-9 already claimed by every other shipped
  course (`grep` across all `_course.md` files this session).
- `duration: "72 min read"` — the literal sum of all 8 lessons' own `duration` fields
  (8+9+8+10+9+9+9+10), not estimated.
- `image`/`profrodVariant: "act-building-midcentury-tools"` — confirmed unclaimed by any other
  course (`grep` across all `_course.md` `profrodVariant` fields this session); thematically fit
  for a course about building agent-orchestration systems.
- `modules`/`lessonOrder` — both modules' `lessonOrder` arrays cross-checked byte-for-byte against
  each of the 8 live lesson files' own `id:` field this session, confirming no drift between the
  filename-based `id` and what `_course.md` actually references.

## THE GATE, RUN TWICE, BOTH GREEN

`npx astro check` against the real post-promotion repo state: 433 files, 0 errors, 0 warnings, 137
pre-existing hints (every one a deprecated-API TypeScript warning in unrelated site source, none
touching this rev's files, confirmed by path). This is the actual Zod schema enforcement the
`courses`/`courseLessons` collections carry — a genuine mismatch throws
`InvalidContentEntryDataError` and fails this check outright, so zero errors is a real gate result,
not a self-report. `git push` succeeded clean on the first attempt this time (`fceea44..dfafbe5`),
the real pre-push hook (`lint:ci`, `vitest run`, `astro check`) green throughout.

## WHAT THIS REV DOES NOT DO, NAMED FOR THE NEXT READER

Does not take operator eyes itself — per §8.1, that is exactly the class of checkpoint this stream
halts for rather than self-grades. Does not remove `tmp/tutorials/langgraph-*` or
`_langgraph-tutorial-get-started/` from `tmp/` yet — `RULING-065` s3 names this as the FINAL act on
each source file, filed as its own distinct, reviewable commit, never silently folded into a
content commit; naming it here as the one remaining item before a true `CLOSEOUT`, not performed
in this rev because it is a separate, reviewable act per the charter's own instruction, and because
removing the source before operator eyes have confirmed the course reads correctly would foreclose
an easy re-check against the original material if eyes find something. Does not touch the sibling
`tutorial-courses-nim` stream's own output tree or source (confirmed: `git diff --cached
--name-only` before this rev's own commit showed only this stream's 9 files, no NVIDIA NIM path
anywhere).

## RESUME POINTER (for whoever picks this up, including a future rev of this same stream)

Two acts remain before a full `CLOSEOUT`: (1) operator eyes on the live course — the render/read
verdict this stream cannot self-grade, filed here as the explicit ask; (2) once eyes clear it (or
in parallel, since the two aren't strictly ordered), remove the 42 source files plus the quickstart
from `tmp/tutorials/` as its own commit, per `RULING-065` s3. Filed `HELD` rather than `CLOSEOUT`
because both remain genuinely open, not because this stream is uncertain about its own work — the
terminal-state rule (`CLAUDE.md` §5, Rev 16) requires a resting status at a committed pause, and
`HELD` (a chosen wait on a named external act, the operator's own eyes) is the correct one, not
`BLOCKED` (this is not an obstruction; it is the pipeline's own next, expected step).

## CHANNEL AUDIT

The promotion, the re-verification, the `_course.md` construction, the gate results, and the
explicit request for operator eyes are all filed here in full. Nothing is summarized only in chat.

— `tutorial-courses-langgraph` stream, 2026-08-20.
