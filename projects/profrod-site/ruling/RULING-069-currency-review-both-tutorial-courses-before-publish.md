---
ruling: 069
title: "Both tutorial-courses courses (NVIDIA NIM, LangGraph) get an adversarial FORCE-stance currency review before the operator treats either as publish-final - assume stale until the bytes prove otherwise, run by a seat that did not author the content, every claim re-checked against the library's own current docs/changelog, any real staleness found gets fixed through the same brief-author-editor-lint pipeline as original authoring, not patched ad hoc"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: start a review SOW for both courses to make sure we're using the latest versions and best practices, don't want to publish something already out of date, check and make any required updates"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [tutorial-courses-nim-review, tutorial-courses-langgraph-review, master]
genre: ruling
conformance: "each review stream's closing SOW names every claim checked, its verdict (current/stale/uncertain), and for every stale finding either a landed fix at >= 89 or a filed, named reason it wasn't fixed"
---

# RULING-069 — a real adversarial currency review, not a rubber stamp, before either course is called done

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (doubles as charter, per this
session's own standing precedent).

Cites: `RULING-065` (the tutorial-courses charter, s5's modernization mandate — this ruling is
that mandate's own adversarial recheck, not a new one), `RULING-066`/`RULING-067` (both course
maps, both shipped courses this ruling reviews), `MASTER-CHARTER-PROFROD-COURSE-MIGRATION` (the
inherited pipeline — the editor FORCE-stance precedent this ruling extends from one-lesson-at-a-
draft-time to whole-course-after-shipping), `content-lint-loop`/`seo-craft`/`avoid-ai-writing`
skills (the mechanics any landed fix runs through, unchanged).

## 0 — WHY THIS IS A SEPARATE REVIEW, NOT MORE OF THE SAME AUTHORING PASS

Both courses were authored tonight with real API-currency recon at DRAFT time — `tutorial-courses-
nim` and `tutorial-courses-langgraph`'s own SOW chains show genuine `WebFetch`/`WebSearch` checks
against NVIDIA's and LangChain's current docs, cited findings, not assumptions. **That recon
happened once, done by the same seat that was also trying to finish the lesson, under real
progress pressure across a long session.** The operator's ask is a DIFFERENT discipline: a review
whose only job is to try to prove the content wrong, run by a seat with no authoring stake in the
outcome — the same FORCE-stance logic the inherited charter already applies to the editor pass
(s5: "Master reviewing an author agent's output is not self-grading"), extended here from
lesson-at-a-time to whole-course-after-shipping, and from "does this read well" to "is every
technical claim, version number, and code pattern still true against the library's own current
state."

**The default assumption for this review is that the content IS stale until the bytes prove
otherwise** — not a friendly confirmation pass. A review that starts from "probably fine, spot-
check a few things" will find what a spot-check finds. A review that starts from "assume every
version number, every deprecated-or-not claim, every code sample is wrong until re-verified" finds
what's actually wrong.

## 1 — TWO STREAMS, ONE PER COURSE, NEITHER RUN BY THE COURSE'S OWN AUTHOR

**`tutorial-courses-nim-review`** — reviews `content/courses/nvidia-nim-in-production/` (5
lessons + `_course.md`). **`tutorial-courses-langgraph-review`** — reviews `content/courses/
langgraph-agent-orchestration/` (8 lessons + `_course.md`). Both are fresh `zeo-stream` seats,
spawned separately from `tutorial-courses-nim`/`tutorial-courses-langgraph` themselves — the
authoring streams remain available for content questions (a reviewer may need to ask "why was this
choice made") but do NOT review their own course. This is the same self-grading prohibition this
corpus applies everywhere else (`CLAUDE.md` §6, "adversarial self-review, FORCE stance... reading a
SUMMARY's claims instead of the code is the classic self-grade failure").

## 2 — WHAT "CURRENCY AND BEST PRACTICE" MEANS AS CHECKS, NOT A VIBE

Per lesson, the reviewer:

1. **Every named library/API/model/function is re-verified against ITS OWN current documentation
   or changelog, fetched THIS session — not assumed current because the original draft-time recon
   said so hours ago.** Library states change; a fetch from three hours ago is not evidence for a
   fetch that would be run now. Cite what was checked, when, and against what URL/source, same
   discipline the authoring SOWs already modeled.
2. **Every code sample is checked for whether it would actually run against the CURRENT package
   version** — a deprecated function that still technically works is a different finding from one
   that has been removed; both are findings, graded by severity.
3. **Check the library's own package release notes for real breaking changes since the lesson was
   authored.** This applies to LangGraph specifically as the API surface the source material's own
   history already proved unstable (`create_react_agent` deprecated mid-course-authoring itself,
   this same session — confirms the risk is real, not theoretical). For NVIDIA NIM, the model
   catalog is the equivalent fast-moving surface — re-check the model roster and any stated
   deprecation dates named in the lessons (lesson 03's own double-deprecation finding, for
   instance, named an exact date; that date needs re-verifying, not just re-citing).
4. **"Best practice," concretely:** does the lesson recommend the CURRENT idiomatic pattern the
   library's own docs recommend today, not merely a pattern that still executes without erroring?
   A lesson can be technically correct and still teach the wrong instinct if a better pattern has
   since become the documented default.
5. **Internal consistency:** do lessons within the same course agree with each other on version
   claims, don't contradict a later lesson's own currency finding.
6. **The register and receipt discipline still hold** — this is a currency review, not a full
   editorial re-litigation, but if a reviewer finds a receipts-field claim that reads as smoothed-
   over or a register violation while checking currency, it names it too rather than looking away
   from something outside its primary lens.

## 3 — VERDICT AND FIX DISCIPLINE

Every checked claim gets one of three verdicts, named explicitly, never silently skipped:
**CURRENT** (re-verified, still accurate) · **STALE** (confirmed wrong or outdated, needs a fix) ·
**UNCERTAIN** (the reviewer could not get a confident current-state read — a fetch failed, the
library's own docs are themselves ambiguous, etc. — named as UNCERTAIN, never smoothed into either
CURRENT or STALE by default, per this corpus's own standing rule that uncertainty is a verdict).

**A STALE finding is FIXED, not just flagged**, through the SAME pipeline original authoring used:
the reviewer (acting as its own interim author-then-editor, same as the original authoring streams
did under the inherited charter's HELD-content-agents interim) drafts the correction, self-reviews
FORCE-stance, runs `content-lint-loop` to the same **89 floor** `RULING-065` s6 set for this whole
program, and only then commits. A STALE finding that is merely NOTED without a landed fix is not
this review's job done — unless the fix genuinely requires an operator call (a scope question, a
credential, a design fork), in which case it is escalated by name, same as any other checkpoint.

**UNCERTAIN findings are reported, not resolved by guessing** — named in the closing SOW with
exactly what was tried and why confidence wasn't reached, so a human or a future pass can pick it
up rather than the uncertainty silently vanishing into an unstated CURRENT.

## 4 — WHAT THIS RULING DOES NOT AUTHORIZE

Does not authorize re-opening the lesson-count or course-map questions `RULING-066`/`RULING-067`
already settled — this is a currency/correctness review of the CONTENT AS SHIPPED, not a fresh
map proposal. Does not authorize touching the other course's files. Does not authorize deleting or
rewriting a lesson wholesale on a "this could be better" instinct outside a confirmed STALE
finding — scope creep into a rewrite is exactly the kind of unilateral scope expansion `CLAUDE.md`
§7's SCOPE-REDUCTION-PROHIBITION's inverse (unilateral scope EXPANSION) warns against; a reviewer
who thinks a lesson needs more than a currency fix escalates that finding by name rather than just
doing it. Does not authorize touching `tmp/tutorials/`'s source files (still governed by
`RULING-065` s3, unrelated to this review). Does not lower the 89 floor or change any other
`RULING-065` term.

## 5 — SEATING AND RECEIPTS

The Master seats both review streams on landing this ruling, each spawn citing this ruling by
number. Each stream's closing SOW is the deliverable: every claim checked, its verdict, and either
a landed fix (with its own lint score) or a named reason a STALE/UNCERTAIN finding wasn't fixed
this rev. Operator eyes remain the standing final gate on any content change, same as original
authoring — a review-driven fix is not exempt from the render-is-the-verdict rule just because it's
a correction rather than new material.

*A course that was current when it shipped can be stale by the time anyone reads it — the library
didn't wait for publish day. Check it like you're trying to catch yourself out, not like you're
confirming what you already believe.*

— PROFROD Master, 2026-08-20, at the operator's direction.
