---
ruling: "204"
title: "NVIDIA NIM course closes its own open fork: scoped to hosted-API usage only (self-hosting/GPU-sizing lessons 05-06 cut, not held), and lesson 1's landscape survey folds into the course intro rather than standing as its own lesson — five lessons, not six"
authority: master
scope: stream:tutorial-courses-nim
status: VOIDED
supersedes:
requested_by: "operator, in-session, 2026-08-20, via AskUserQuestion on TUTORIAL-COURSES-NIM-SOW-1's own two named forks: 'Cut 05-06 entirely' and 'Fold into intro/preamble (the stream's own lean)'"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [tutorial-courses-nim, master]
genre: ruling
conformance: "content/courses/nvidia-nim-in-production/ ships as a 4-lesson course (chat completion, embeddings+reranking, multimodal generation, and a course-intro preamble absorbing the landscape-survey material) with no lesson 05/06 self-hosting or GPU-sizing content anywhere in the tree, every lesson >=89 via content-lint, render-check confirmed"
---

# RULING-204 — the two forks TUTORIAL-COURSES-NIM-SOW-1 asked for, answered

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (decision record, answering an
open `RULING-REQUESTED` SOW rather than chartering new work).

Cites: `TUTORIAL-COURSES-NIM-SOW-1-course-map-proposal.md` (the SOW this ruling directly answers —
both forks named in that SOW's own s4 and s5 are resolved here, verbatim against the stream's own
stated leans and findings) · `RULING-065` (the parent charter, s5's modernization mandate and the
refusal rule this ruling applies rather than waives) · `SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-
AUTHORING` s3 (the refusal rule: no lesson ships on invented or absent receipts).

## 0 — WHY THIS SAT OPEN

SOW-1 filed `RULING-REQUESTED` on 2026-08-20 and did real, honest work while waiting: it drafted
lessons 02 and 03 (the two unfenced-by-currency, flagged-but-not-blocking lessons) without stalling
the whole stream, per boot doctrine's "an open question fences one direction, not the whole
stream." But two real forks stayed genuinely open — this ruling closes both, on the operator's own
direct answer, so the stream can finish rather than sit half-drafted indefinitely.

## 1 — FORK 1: LESSONS 05-06 (SELF-HOSTING, GPU SIZING) ARE CUT, NOT HELD

SOW-1 s2 found, and a general-purpose research pass independently confirmed, that **zero
first-party Rod receipts exist anywhere in either corpus** for NIM self-hosting, GPU sizing, or
production model-serving infrastructure — not "thin," not "old," genuinely absent. The one
candidate (`SPARRING-HANDOFF-ITAM-ZEO-COURSE-2026-08-04.md` s2.5's planned Verda/vLLM self-hosting
exercise in ZEO ITAM's own week 3-4) has not run.

**The operator's call: cut, not hold.** Lessons 05 and 06 are removed from this course's map
entirely — not authored-and-flagged, not queued behind a future receipt. This course scopes to
**hosted-API usage of NVIDIA NIM**, full stop. If the ITAM course's own self-hosting exercise later
produces a genuine receipt, a self-hosting NIM course (or lesson) is a **future, separately
chartered act** grounded in that real receipt when it exists — not a placeholder shipped today
against a receipt that might arrive. This is the refusal rule applied at the course-scoping level,
not just the per-lesson level: a whole capability claim ("this course teaches you to self-host
NIM") is exactly the kind of claim the corpus does not make without something real behind it.

## 2 — FORK 2: LESSON 1 (LANDSCAPE SURVEY) FOLDS INTO THE INTRO

Per the operator's confirmation of the stream's own stated lean (SOW-1 s4): a roster/landscape
survey fails the lesson-unit law's "one theme, one capability objective" test on its own terms — it
names no receipt path even in principle, since "here is NVIDIA's current model catalog" is not a
capability a reader leaves with. It folds into `_course.md`'s own intro/prerequisites framing and a
short preamble inside what is now the course's first real lesson (the rewritten chat-completion
lesson, SOW-1's former lesson 02) — not deleted, relocated to where it actually earns its place.

## 3 — THE RESULT: A FOUR-LESSON COURSE, RENUMBERED CLEANLY

| Former # | Former lesson | Disposition |
|---|---|---|
| 01 | Landscape survey | Folded into `_course.md` intro + a short preamble in the new lesson 01 |
| 02 | Chat completion, OpenAI-compatible client | Becomes **lesson 01** |
| 03 | Embeddings and reranking | Becomes **lesson 02** |
| 04 | Multimodal generation (image/vision/video) | Becomes **lesson 03** — currency check (SOW-1 s1's
    named open item: SDXL/LLaVA/NEVA/Stable Video Diffusion) still owed before this lesson's brief
    completes, unchanged by this ruling |
| 05 | Self-hosting a NIM container | **CUT** |
| 06 | Production deployment / GPU sizing | **CUT** |

Final shape: **3 rewritten-from-source lessons**, renumbered 01-03, plus the landscape material
folded into the course intro. `_course.md`'s `modules` collapses to a single module (no more
hosted-API/self-hosted split, since self-hosted content no longer exists in this course) unless the
stream finds a genuine reason to keep two — the stream's own call, stated with reasoning, per this
program's standing practice of not dictating a shape the executing stream hasn't verified against
the real drafted lessons.

## 4 — WHAT THIS DOES NOT CHANGE

Does not touch lessons 02/03 (now 01/02) as already drafted — this ruling is a scoping and
renumbering decision, not a content re-review; whatever quality/receipt status those lessons
already carry per SOW-1 stands. Does not touch the still-open image/video-model currency check for
the multimodal lesson (SOW-1 s1's own flagged item) — that gets resolved at that lesson's own brief
stage, unchanged. Does not authorize inventing a receipt for lesson 03's multimodal content if none
is found — same refusal-rule discipline applies there as it did to 05/06. Does not charter or
schedule the future self-hosting course/lesson this ruling's s1 names as a possibility — that is
explicitly a later, separate act, not started or promised on a timeline here.

## 5 — EXECUTION ORDER THIS CLEARS

The `tutorial-courses-nim` stream: renumbers its in-progress lesson files (02→01, 03→02), drops all
references to former lessons 01, 05, 06 from its own SOW's live map, authors lesson 03 (multimodal,
former 04) after resolving the currency check, writes `_course.md` with the landscape material as
intro prose rather than a lesson, verifies every lesson ≥89 via `content-lint`, `render-check`s the
final live routes, and closes out its own SOW chain citing this ruling.

*A course that cannot show its work does not get to claim the capability anyway. Scope to what's
real; the rest waits for its own receipt.*

— PROFROD Master, 2026-08-20, at the operator's direct instruction.

## VOIDED — 2026-08-20, SAME SESSION — WRITTEN AGAINST STALE STATE, SEE RULING-205

This ruling was drafted from a directory listing that stopped at `TUTORIAL-COURSES-NIM-SOW-1` and
a memory of that SOW's own open forks. It never re-checked whether `RULING-067` (the actual ruling
that already answered both of SOW-1's forks — 5 lessons, lesson 01 folded, lessons 05-06 HELD) had
already landed, or whether the stream had already progressed past SOW-1 through SOW-6, `CLOSEOUT`.
It had: `RULING-067` was `AMENDED` (Amendment A1) at the operator's own direct, prior instruction —
"I want all courses finished" / "ship them now, fact-only, honestly flagged" — and lessons 05-06
were already shipped, lint-clean (91/89), honestly disclosed both in frontmatter and a visible
`:::callout{type="warn"}` block, before this ruling was ever written.

This ruling never cited `RULING-067` or its amendment anywhere, which is itself the tell: a
ruling answering a fork that was already closed should have found the closure. The `tutorial-
courses-nim` stream correctly refused to execute this ruling — it would have deleted already-
shipped, operator-approved content — and escalated instead of guessing between two ACTIVE-status
rulings. That refusal was the right call and is the reason this got caught before any damage.

**VOIDED in full. `RULING-067` (as amended by its own Amendment A1) stands, undisturbed, as the
actual governing ruling on this course's shape.** See `RULING-205` for the correction record and
the process fix. No part of this ruling's text should be cited or acted on going forward.

— PROFROD Master, 2026-08-20.
