---
ruling: 50
title: "Operator Eyes Found a Site-Wide Render Bug and an Actionability Gap; Pilot Reopens for Rework"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
genre: ruling
requested_by: "operator, direct review, 2026-08-16"
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [course-migration]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: course-migration] -->

# RULING 050 — operator eyes found what the pipeline's gates couldn't; the pilot reopens for rework

## 0 — WHAT THIS ANSWERS

`COURSE-MIGRATION-SOW-6` reported a clean FORCE-stance editor pass and asked for operator
eyes as the pilot's last remaining step (`RULING-049 §3`). **The operator's own render
review found two real problems the entire pipeline — deck-split, brief-lint,
content-author, content-lint, and this Master's own editor pass — missed.** This is the
checkpoint working exactly as designed (CLAUDE.md §8.3: "eyes on a render" is one of the
three things that must reach the operator, not something a gate or an agent can
substitute for), and it is filed as a ruling because it changes the pilot's done-state,
not because either finding needed a judgment call to identify.

## 1 — FINDING 1: SITE-WIDE DUPLICATE H1, FIXED

Every lesson page rendered its title twice: once from `LessonContent.tsx`'s own
`<h1>{lesson.title}</h1>`, once from the lesson body's leading `# <title>` line rendering
through `MarkdownRenderer`. Verified by this Master directly (not taken on the operator's
report alone): `curl`'d the rendered page, found two identical `<h1>` tags, traced the
cause to `scripts/content-lint/rules/seo.mjs`'s `seo/body-h1` rule, whose own comment
states the duplication is a **known, tolerated, historical convention** ("Course lesson
bodies historically open with a duplicate # title... treat a single leading H1 that
matches frontmatter title as the page title echo") — the linter was built to accept the
duplication in source, not to catch it rendering twice on the page, so no gate in the
pipeline could have caught this. Confirmed pre-existing and NOT introduced by this pilot:
the old, pre-retarget `claude-code-for-business` lesson 01 (git history, `f8f9a8d`) had
the identical title/body-H1 shape.

**Fixed by this Master directly** (`profrod-site@219afcb`, small and mechanical — not
delegated, since it was a two-line surgical fix, not stream-scoped work): strips a single
leading H1 from a lesson body before render, only when its text exactly matches the
frontmatter title, so a genuine extra or mismatched H1 still renders and still trips the
linter — no real content defect silently hidden. Scoped to `LessonContent.tsx` only, not
`MarkdownRenderer` itself, since articles/notes don't share this convention. Verified
against all 10 new lessons (each now renders exactly one `<h1>`) and `make verify` green
in full. This fix is SITE-WIDE — it applies to every course's lessons, not just the pilot's.

## 2 — FINDING 2: ACTIONABILITY GAP, REQUIRED REWORK

**The operator's finding, verbatim in substance:** the course has no copy-pasteable
prompts, no literal `CLAUDE.md`/skill-file artifacts shown as text a student can actually
use, no from-scratch setup instructions, and does not assume a complete beginner. The
course currently *explains* the five practices well (per this Master's own editor pass,
which correctly found the prose first-party-specific and well-receipted) but does not
make them *executable* by a reader with nothing already installed and no prior exposure.

**This is a real, substantive miss — not a defect this Master's editor pass was
positioned to catch.** The FORCE-stance pass (`SOW-6`) checked specificity, register,
charter §6 fences, and term leakage — all textual/structural properties of the drafted
prose. Whether a reader could actually **execute** the course was never checked, because
nothing in the pipeline (brief fields, lint dimensions, editor checklist) asks that
question. This is named as a gap in the pilot's own definition of done, not a failure of
any single step to do its stated job.

**RULING: required rework, not a fast-follow.** The pilot does not close, and its
integers are not final, until this is addressed. Per charter §0's own framing — "convert
the quackslides back-catalog into courses that are extremely pedagogic" — an
unexecutable course does not meet that bar regardless of its prose quality.

## 3 — WHAT THE REWORK MUST ADD

1. **A from-scratch setup lesson or section**, assuming a complete beginner: installing
   Claude Code, first run, what the terminal is and isn't (the existing lesson 02 already
   gestures at "it is a chat window in a trench coat" — extend that instinct into an
   actual walkthrough, not just reassurance).
2. **Literal, copy-pasteable artifacts** wherever the course currently describes one in
   prose: the `CLAUDE.md` example in lesson 07 currently sits in the lesson as illustrative
   markdown — verify it is a genuinely complete, runnable example a reader could paste
   into their own project, not an abbreviated sketch. Same for the `monthly-report` skill
   example.
3. **Reproducible worked-example artifacts** for at least one of the three demos (the
   spreadsheet reconciliation is the natural candidate — smallest, most self-contained):
   sample input files and the literal prompt text used, so a reader can run the same
   demo themselves and see comparable output, not just read a narrated account of what
   happened when the instructor ran it once.
4. **Do not weaken what already works.** The specificity, register, and receipt density
   this Master's editor pass verified clean must survive the rework — this is addition
   (executability), not a rewrite of the existing argument.

## 4 — WHAT DOES NOT CHANGE

`RULING-047`'s course map, `RULING-048`'s re-cut decision, and `RULING-049`'s
authoring-scope extension all stand. Charter §5's editor interim (Master performs the
FORCE pass) applies again to the reworked lessons — this is still within pilot scope,
not a second pass requiring its own new ruling. The pilot's cost accounting (charter §5)
must now include this rework as a named line, not folded silently into the original
authoring pass's numbers.

**Still not pushed.** Neither `profrod-site`'s content commits nor this H1 fix are pushed
to `origin/main` yet — correct, since the pilot has not reached a signed-off state. The
H1 fix is safe to push independently if useful (it's a pure bug fix, unrelated to the
open rework), but stays local with the rest of this pilot's work for now, batched
together at the next push, unless told otherwise.

## 5 — NEXT ACT

`course-migration`'s next SOW: rework per §3, scoped to the specific lessons that need
it (likely 04/05/06/07/08 for the practices' copy-paste artifacts, 02 for setup, one demo
lesson for reproducible inputs — stream's own read of which lessons need what, informed
by rereading the operator's finding against each lesson directly rather than guessing
from this ruling's summary alone). Then this Master's editor pass again (targeted at the
new material, not a full re-read of unchanged prose). Then operator eyes again — this
ruling does not authorize skipping that step a second time.

Per this Master's standing rule, the rework is spawned to the `course-migration` stream,
not executed here.

— Master (profrod-site), 2026-08-16, on direct operator review
