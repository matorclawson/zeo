---
ruling: 067
title: "The NVIDIA NIM course map is approved at 5 lessons, lesson 01 folded to course intro and lesson 02 preamble; lessons 05-06 (self-hosting, production deployment) are HELD unreceipted, not shipped fact-substituted, until the ZEO ITAM course's Verda/vLLM exercise produces a real receipt or another grounds a fresh one"
authority: master
scope: stream:tutorial-courses-nim
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "tutorial-courses-nim#1"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [tutorial-courses-nim]
genre: ruling
conformance: "the stream's next SOW cites this ruling and either lesson 01 is folded per s1 below or a stated reason overrides it, and lessons 05-06 stay HELD (no brief, no draft) until a receipt lands or this ruling is amended"
---

# RULING-067 — the NVIDIA NIM course map, ruled: 5 lessons, and the harder call on 05-06

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling.

Cites: `TUTORIAL-COURSES-NIM-SOW-1-course-map-proposal.md` and `TUTORIAL-COURSES-NIM-SOW-2-
lessons-02-03-drafted-and-lint-clean.md` (both read in full this session), `RULING-065` (this
program's charter, s5 the modernization mandate and refusal-rule instruction, s6 the 89 floor),
`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING` s3 (the refusal rule this ruling turns on).
Both SOW-2 lessons independently re-verified this session (`node scripts/content-lint/index.mjs
<file> --json`, run directly, not trusted from the SOW's own report): lesson 02 scores 95, lesson
03 scores 94, both `ok: true`, zero findings — matching the SOW's own claims exactly.

## (A) LESSON COUNT: 5, LESSON 01 FOLDED — APPROVED AS PROPOSED

SOW-1's lean is correct and is ruled. A pure landscape/catalog-survey lesson fails the lesson-unit
law's own "one theme, one capability" test (`MASTER-CHARTER-PROFROD-COURSE-MIGRATION` s2) — "here
is NVIDIA's current model roster" is not a capability a reader leaves with, and it has no receipt
path even in principle, unlike every other lesson in this map. **Fold lesson 01 into `_course.md`'s
own intro/prerequisites framing plus a short preamble inside lesson 02**, exactly as proposed. Five
lessons total (02-06 renumber to 01-05 at the stream's own discretion when `_course.md` is written
— a mechanical renumbering, not a new ruling).

## (B) LESSONS 05-06 (SELF-HOSTING, PRODUCTION DEPLOYMENT): HELD, NOT SHIPPED FACT-SUBSTITUTED

This is the harder call, and it is ruled differently from lessons 02/03's own precedent, on
purpose — the two cases are not the same shape.

**Why 02/03's fact-substitution was legitimate.** Both are MECHANICAL API-PATTERN lessons — "here
is how the OpenAI-compatible client shape works against NIM's endpoint," "here is how embeddings
and reranking compose in a retrieval pipeline." The concrete specificity a first-party receipt
normally supplies (a real number, a real incident) is substituted by a genuinely dated, checked,
citable FACT about the vendor's own catalog (current-model staleness; the reranker's own
double-deprecation) — and critically, **the claim being taught ("here is the pattern") does not
depend on Rod having personally run it at scale or hit its failure modes.** A worked code example
plus an honestly-flagged receipts field is enough to teach the mechanical pattern honestly.

**Why the same move does not work for self-hosting.** Lessons 05-06 teach a fundamentally
different KIND of claim: "here is how to actually self-host a NIM container in production,"
"here is how to size GPUs and decide hosted-vs-self-hosted." These are exactly the claims where a
first-party receipt is not decoration, it is the evidence the claim is true beyond the vendor's
own marketing — did this actually work, what broke, what did it cost. A vendor fact ("TensorRT-LLM
auto-selects a backend") substituted for that is not a genuine specificity swap, it is the
generic-tutorial-with-serial-numbers-filed-off failure the charter (`RULING-065` s5) and the
refusal rule (`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING` s3) both name and both ban. The
gap between "the vendor says this works" and "here is what happened when someone tried it" is the
entire pedagogical point of a lesson that claims production-readiness.

**RULED: lessons 05-06 stay HELD — no brief, no draft — until one of two things happens:**
1. The ZEO ITAM course's week 3-4 Verda/vLLM self-hosting exercise (`SPARRING-HANDOFF-ITAM-ZEO-
   COURSE-2026-08-04.md` s2.5, named as planned, not yet run) actually runs and produces a real,
   citable receipt, or
2. This stream or another finds a different genuine first-party NIM/GPU-serving receipt on record
   that this SOW's search did not surface, or
3. The operator directs otherwise, explicitly, having weighed the tradeoff between shipping the
   course's stated self-hosting scope now (fact-only, honestly flagged as such in the lesson's own
   receipts field) versus waiting for a real receipt — this is a legitimate call ONLY the operator
   should make, because it trades this program's own first-party-voice mandate against completing
   the course's advertised scope, and that tradeoff is not this Master's to resolve unilaterally
   on the stream's behalf.

**What this does NOT rule.** Does not forbid the stream from DRAFTING a brief for 05-06 once a
receipt exists — only from authoring the lesson body before one does. Does not touch lessons 01-04.
Does not change the 89 floor or any other RULING-065 term. Does not fold lessons 05-06 into notes
or cut them from the map outright — they stay named, held, visible, per the same
append-don't-revert discipline this corpus applies to open questions generally (a held lesson is
recorded as held, not silently dropped).

## WHAT THIS STREAM DOES NEXT

Per its own SOW-2 resume pointer: lesson 04's image/video model-currency recon (Stable Diffusion
XL / LLaVA / NEVA / Stable Video Diffusion) is unfenced by either fork above and proceeds now.
Lesson 01 folds into `_course.md`/lesson-02-preamble whenever the stream reaches that stage. Cite
this ruling in the stream's next rev.

*A mechanical pattern can be taught honestly with the pattern itself as the evidence. A production
claim needs someone to have actually run it.*

— PROFROD Master, 2026-08-20.

## AMENDMENT A1 — 2026-08-20 — THE OPERATOR LIFTS THE HOLD, BRANCH 3 OF §(B) INVOKED

**The operator ruled directly, in-session: "I want all courses finished," and on the explicit
follow-up question naming this exact tradeoff — ship lessons 05-06 fact-only, honestly flagged,
now, versus keep the hold and finish everything else — the operator chose "yes, ship them now,
fact-only, honestly flagged."** This is branch 3 of the original ruling's §(B) invoked exactly as
written: the operator, not this Master, weighing the program's own first-party-voice mandate
against completing the course's advertised scope.

**What changes:** lessons 05-06 (self-hosting a NIM container; production deployment, cost, and
GPU sizing) may now be drafted and shipped using the SAME fact-substitution discipline lessons
02-04 already used — a genuinely dated, checked, citable vendor fact standing in for the concrete
specificity a first-party receipt would otherwise supply, with the receipts field honestly stating
that no first-party Rod-specific incident exists for self-hosting/GPU-serving as of this writing.
This is NOT a retroactive claim that the mechanical-pattern-vs-production-claim distinction drawn
in this ruling's original body was wrong — that reasoning stands, and the receipts field on both
lessons must say so plainly (something in the shape of: "no first-party receipt exists for
self-hosting at the time of writing; this lesson teaches the current, correct vendor-documented
pattern, verified against NVIDIA's own current docs, and will be strengthened with a first-party
incident if one lands" — stated honestly, not smoothed over or hidden in the frontmatter alone).

**What does NOT change:** the 89 floor, the API-currency-verification requirement, the refusal
rule's application to every OTHER lesson in this program, and the standing preference for a real
receipt over a fact-substitute wherever one exists or later surfaces — if the ZEO ITAM course's
Verda/vLLM exercise (or any other genuine receipt) lands later, lessons 05-06 are STRENGTHENED
with it, not left as they shipped tonight. This amendment does not retroactively bless a future
lesson's own receipt gap in ANY other course — it is scoped to these two named lessons, this one
operator decision, recorded here so a future reader sees why the shape changed rather than
re-deriving or second-guessing it.

— PROFROD Master, 2026-08-20, at the operator's direct, explicit instruction.
