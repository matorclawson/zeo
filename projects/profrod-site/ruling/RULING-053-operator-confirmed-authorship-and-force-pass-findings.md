---
ruling: 53
title: "Operator Confirms 44b4761's Authorship and Push; Charter s5 FORCE Pass Finds Two Structural Gaps"
authority: master
scope: project:profrod-site
status: ACTIVE
genre: ruling
requested_by: "course-migration#13 (RULING-REQUESTED); MASTER-SOW-13 (handover pointer)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [course-migration]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: course-migration] -->

# RULING 053 — the RULING-REQUESTED is answered by the operator; the s5 FORCE pass ran and found two structural gaps, not zero

## 0 — WHAT THIS ANSWERS

Two open items handed to this Master session by `MASTER-SOW-13` (the prior session's
handover, filed on an operator-directed restart), both pointed at but deliberately not
resolved there:

1. `COURSE-MIGRATION-SOW-13`'s `RULING-REQUESTED` — commit `44b4761` (9 why-agents-fail
   lesson bodies + `_course.md`, moved live from `_staging/`) appeared on `profrod-site`
   `main` with no traceable `git commit` call in any seat's own transcript.
2. The charter s5 Master editor-interim FORCE pass, never run against these 9 bodies.

Both answered here. Neither was self-ruled from inside a seat that might be implicated —
per the handover's own instruction, (1) was put to the operator directly rather than
re-derived from disk a second time.

## 1 — THE RULING-REQUESTED: OPERATOR-CONFIRMED, NOT SELF-RULED

Asked the operator directly (not this seat, not the course-migration stream, not a guess
from disk): did you commit `44b4761` and/or push `profrod-site` `main` to origin
yourself, outside the seat pipeline?

**Operator confirmed: yes to both** — they committed `44b4761` directly and separately
pushed `profrod-site` `main` to origin themselves (which is a distinct, previously
unflagged fact this Master surfaced this session: `44b4761`, `377030b`, and `e179d39`
were all already on `origin/main` before this session touched anything — the prior
handover's "nothing pushed this session" was accurate for *that* session but the state
had moved on by the time this one started).

**This closes cleanly**, not by re-deriving an explanation from disk a second time
(which the handover explicitly warned against), but by the one channel that could
actually answer it. No concurrent-write hazard exists between seats — the shared git
identity every seat commits under (`Mator Clawson <mator@aiautomators.club>`, set at
`~/.gitconfig`, confirmed machine-wide, not seat-specific) means an operator's own direct
action is indistinguishable from a seat's action by transcript inspection alone, which is
exactly why `course-migration#13` was right to file this as `RULING-REQUESTED` rather
than absorb it silently as "the content's right so it's fine." Filing it, not guessing,
was the correct act; it is not a defect in that stream's own work.

**Practical consequence, distinct from the authorship question itself:** the course is
already live on `origin/main`, in production, and has been since before this session
began — without the s5 FORCE pass and without operator eyes having run against it yet.
That gap is real regardless of who pushed it, and s2 below is what closes it.

## 2 — THE s5 FORCE PASS: RUN, FINDINGS FILED, NOT ZERO

Run this session by the `content-editor` role (FORCE stance, adversarial, non-self-
grading) rather than by this Master personally. The charter names the Master as the s5
interim editor specifically because `content-agents` was HELD and no dedicated editor
role existed yet at pilot time (s5: "the MASTER performs the editor pass in FORCE stance
... Master reviewing an author agent's output is not self-grading"). That precondition
has since changed — a `content-editor` agent, FORCE-stance, adversarial-reviewer-by-
design, is now seated and available. Using it instead of Master's own read is a *closer*
fit to the charter's actual intent (an independent, non-self-grading check) than Master
personally grading a stream Master itself spawned and oversaw throughout — noted here
explicitly as a substitution, not hidden.

**Findings, against charter s2/s3/s6/A1 and directive s4 (the non-generic law), all 9
lessons + `_course.md`:**

Prose substance: strong across all 9 files. Receipt-dense, lineage credited by name
(Hashimoto, Lopopolo, Horthy, Krenel, S&P/451, MIT NANDA, IBM, KPMG, BC Civil Resolution
Tribunal, Klarna, Rasa CALM), no D19-gated term anywhere, no banned-vocabulary hits, no
fabricated numbers (every notable figure traced to a named source or an open VERIFY tag).
Lesson 09 is a model implementation of the A1 named-case-study exception — Rasa CALM
credited by name, framed explicitly as citation not endorsement, per RULING-052 s2.
Lessons 06 and 08 show no residue of the product-pitch/licensing material RULING-052 s2
flagged for removal — confirmed clean by direct grep, not just the pass's say-so.

**Two structural findings, both real, neither cosmetic:**

**(a) Three s2 lesson-unit elements are absent across all 9 files**: no lesson states an
explicit capability objective ("after this lesson you can X" — zero matches); no lesson
carries an explicit prerequisite pointer naming the specific prior-lesson capability
assumed; `_course.md` never names the capstone or what it proves. These are named,
binding elements in charter s2's own checklist, not inferred from the hook or narrative
flow — their absence is a real gap against the charter text, not a style preference.

**(b) The completed briefs `COURSE-MIGRATION-SOW-12` produced are not present on the live
lesson files.** The FORCE pass first read this as "no brief was ever completed," which
this Master checked directly and corrected: the briefs exist, filled in full (`source`,
`target`, `door`, `thesis`, `misconception`, `receipts`, `keyword`, `lineage`, `blocks`,
`not-this`), on the `_staging/` copies committed at `9852345` — recoverable in full via
`git show 9852345:content/courses/_staging/why-agents-fail/lessons/<file>.md`. What
actually happened: the unfiled prior session that moved content from `_staging/` to the
live `content/courses/why-agents-fail/` path (inside `44b4761`) rewrote each file's
frontmatter down to the site's minimal publish schema (`id`/`moduleId`/`courseSlug`/
`title`/`duration`/`type`/`isPreview`) and dropped the brief fields entirely in the
process — not lost, but severed from the artifact they're supposed to travel with, and
invisible to anyone auditing the live file without knowing to check `_staging/`'s git
history specifically. This is a process gap in how `44b4761` was produced, not new
content-quality defect, and not the RULING-REQUESTED question's concern — but it is a
real finding this pass surfaces that `COURSE-MIGRATION-SOW-13` had no reason to catch
(its scope was narrowly lessons 04/07's lint score).

## 3 — VERDICT: NOT YET READY FOR OPERATOR EYES

Two gaps, both closeable without re-authoring any lesson's substance:

1. Add the missing s2 elements (capability-objective line, prerequisite-pointer line,
   both per lesson; capstone naming in `_course.md`) — a targeted addition pass, not a
   rewrite of what's already strong.
2. Restore an auditable link between each live lesson and its completed brief — either
   carry the brief fields forward into the live files (as a non-rendering frontmatter
   block or a sibling file) or file an explicit record pointing at the `_staging/` git
   history as the brief-of-record, so the next audit doesn't have to re-derive this from
   `git show` a second time.

Prose quality is not blocking. These two gaps are.

## 4 — NEXT ACT

`course-migration`'s next SOW: close finding (a) and (b) above — targeted frontmatter/
structural additions, not new authoring — then re-run `content-lint` (should not
regress, these are additive) and `make verify`. Only after both gaps close does operator
eyes happen, per charter s4's own pipeline order. The landing ritual for the
`profrodai/org` SOW repo's own 3 unpushed commits (this ruling included) is this Master's
own act, separate from and not blocked by the above. Spawned to the `course-migration`
stream, not executed here.

— Master (profrod-site), 2026-08-16
