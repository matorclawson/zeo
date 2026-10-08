---
ruling: "203"
title: "ZEO ITAM runs two classes per week, not one — modules rename from week-N to class-N going forward, class 3/4 fall inside real Week 2, and Class 4's material (tokens, context windows, attention dilution, RAG structuring) is authored fresh against this course's own Xolo Consulting world, not the raw source's Nebius/Edinburgh-pub filler"
authority: master
scope: stream:zeo-itam
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: We now have class 4 of our itam course, something important is that we have 2 classes per week, you are assuming that this is weekly, we have to adjust that."
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [zeo-itam, master]
genre: ruling
conformance: "the zeo-itam stream's next SOW cites this ruling; module ids/titles in _course.md read class-N (not week-N) for every existing and new module; Class 4's four content units land as real lesson files scored >=89, grounded in Xolo Consulting/Claude Code rather than the transcript's own Nebius-API/Edinburgh-pub examples, with the Python needle-in-haystack code adapted (not copy-pasted) to that world; render-check confirms the new lessons live"
---

# RULING-203 — the calendar was wrong, not just uncounted

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (charter).

Cites: `RULING-063` s2a (the lesson-splitting principle this ruling keeps — split at the
source's own recorded-unit/section boundaries — while fixing the label it was wrongly
folded into) · `RULING-072` (Week 0 standard, unaffected, stays module `week-00` since it
predates the calendar entirely and isn't a class) · the live `_course.md` confirmed this
session: three modules (`week-01`, `week-02`, `week-03`) each hold one class session's
worth of lesson-splitting, with no module yet existing for today's material.

## 0 — THE MISTAKE, STATED PLAINLY

`RULING-063` got the *lesson-splitting* call right — split each class's material at its
own internal section boundaries, not into one giant page — but the module id/title
scheme it produced (`week-01`, `week-02`, `week-03`) silently encoded an assumption
nobody actually ruled on: one class session per calendar week. The operator states
directly, from the room, that ITAM runs **two classes per week**. That means the course's
own navigation has been telling readers a false cadence since Week 1 shipped: what the
site calls "Week 2" and "Week 3" are actually the **second and third class sessions**,
both of which may fall inside the same real calendar week as each other or as "Week 1."
Today's transcript is **Class 4** — the operator's own term, used throughout the intake
— and it is not "Week 4" of anything.

This is not a cosmetic renaming. A SERIAL course whose own navigation misstates how often
new material arrives is making a durability claim (implicitly: "expect one new week of
content per real week") that this specific course cannot keep, because the real cadence
is twice that. Fixing the label is fixing an honesty gap, not tidying a naming scheme.

## 1 — THE FIX: MODULES RENAME FROM week-N TO class-N

1. **Module ids and titles.** `week-01` → `class-01`, `week-02` → `class-02`, `week-03`
   → `class-03`, new `class-04` for today's material. Title strings drop "Week N —" in
   favor of "Class N —", keeping each module's existing descriptive subtitle. `week-00`
   (the Week 0 motivator lesson, per `RULING-072`) is explicitly **not renamed** — it is
   not a class session, it predates the semester's first class, and `RULING-072`'s own
   site-wide module id convention for Week 0 stands as-is.
2. **Lesson `id` fields and file paths are untouched.** `RULING-063` s2a's split-by-
   recorded-unit principle already produced good, stable lesson ids (`01-why-now-2026-
   landscape`, `03-claude-code-from-the-inside`, etc.) that carry no "week" language
   needing correction and are not renumbered — per that same ruling's own s5 caution
   against breaking stable, potentially-linked IDs without real cause. This is a
   `moduleId` and `_course.md` `modules[].title` fix only.
3. **Course-level copy** (`_course.md` `description`/`longDescription`, any lesson prose
   that says "Week N" to mean a class session rather than a real calendar week) is swept
   and corrected to `Class N` where it means the session, and left as `Week` only where
   it genuinely means the real calendar week (e.g. "the 17-week semester" in
   `longDescription` refers to the actual semester length, which is real and unaffected
   by this fix — two classes per week does not change how many real weeks the course
   spans, only how many classes happen inside each).
4. **Going forward, this is the standing cadence model for this course**: each new class
   session is authored as its own `class-N` module, in session order, regardless of which
   real calendar week it falls in. A stream does not need to re-derive or re-litigate this
   per future class — cite this ruling.

## 2 — CLASS 4: WHAT WAS COVERED (the operator's transcript + slides, this session)

Confirmed by direct read of the supplied transcript and slide deck: a single 25-minute
class (7:30-7:55, one 10-minute break) covering, in order: generative vs. discriminative
models and next-token prediction as the mechanism under every agent; tokenization
(fragments not words, cost-by-token, language/programming-language variance); model
selection economics (small vs. large, prompt caching, the two-tier plan-with-a-big-model/
execute-with-a-small-one strategy); context windows and the "lost in the middle"
phenomenon (attention dilution via softmax, the U-shaped recall curve, Liu et al. and the
2025 "context rot" findings); the needle-in-a-haystack code demo (Gemma-2B failing,
larger models succeeding, the Gatsby-corpus variant); brackets/XML as structural signal
for attention and as a prompt-injection defense; document rotation and query injection as
engineering fixes for the U-curve; and the maintenance burden of prompt-engineering tricks
that are tied to a specific model/product rather than durable like classical ML theory.

## 3 — THE ADAPTATION MANDATE (why this isn't a transcript-to-lesson copy job)

The raw source material — both the transcript's live coding demo and the slide deck's own
Python cells — runs its examples against a **Nebius-hosted Gemma-2B endpoint**, a
**Great Gatsby text dump**, and, in the slides' RAG-structuring section, **fictional
Edinburgh pubs with vegan/vegetarian capacity trivia**. None of that touches this course's
own established world. Every other lesson in this course runs its examples against
**Xolo Consulting** (the seeded-error small-business case study, `01-meeting-the-tool.md`
onward) and **Claude Code** as the agent harness (per `03-claude-code-from-the-inside.md`
and this week's whole architecture). A reader who has spent three classes inside Xolo's
books and Claude Code's tool belt should not suddenly land in a generic ML-pedagogy demo
about Edinburgh bars with no connection to anything they've built — that is exactly the
"feels bolted-on" failure the operator is naming.

**The stream authoring Class 4 does the following, not a transcript transcription:**

1. **Keeps the theory faithfully** — generative vs. discriminative, next-token
   prediction, tokenization mechanics, the softmax attention-budget math, the U-shaped
   curve, the maintenance-burden argument. This is the strongest, most durable material
   in the transcript and none of it needs inventing; it needs teaching well.
2. **Re-grounds every worked example in Xolo Consulting and Claude Code specifically.**
   Concretely, at minimum:
   - The token-cost / model-selection economics example uses Xolo's own reconciliation
     task (the seven seeded errors from `01-meeting-the-tool.md`) as the worked case for
     "when does a cheap model suffice vs. when do you need the expensive one," not a
     generic SaaS-product cost table.
   - The needle-in-a-haystack demo is re-cast against something a reconciliation agent
     would actually search — e.g. finding the one seeded currency-mismatch deposit or the
     duplicate invoice inside a long, synthetic transaction log the size of Xolo's real
     data — rather than a secret code buried in Gatsby prose or repeated blue-sky
     sentences. The pedagogical shape (primacy/recency/middle, filler volume as the
     independent variable) is preserved exactly; the cover story changes.
   - The brackets/XML/prompt-injection section uses Xolo's own contracts and invoices
     (already named in `01-meeting-the-tool.md`: the self-contradicting amendment, the
     scanned contract with no text layer, the near-duplicate client names) as the
     documents being structured and defended, not a restaurant-recommendation agent or a
     bank-account chatbot.
   - The document-rotation / query-injection technique is taught against rotating Xolo's
     own contract set, tying directly back to the near-duplicate-client-name trap named
     in Week 1 — this is a genuine opportunity to pay off a Chekhov's gun this course
     already planted, not invent a new scenario.
   - The Class 4 slides' Python cells (Nebius client setup, `build_context`, the benchmark
     loop, the plain-vs-XML comparison) are **kept as real, runnable Python** — this
     ruling does not authorize dropping code from the lesson — but every cell is rewritten
     against Xolo's data shape and, where the model/endpoint choice was purely a slide-
     deck convenience (Nebius-hosted Gemma), swapped for the course's own established
     tooling posture (Claude Code / the Claude API, consistent with this whole course's
     voice) unless a specific pedagogical point genuinely requires a small, weak model to
     demonstrate a failure mode — in which case the small-model choice is kept and named
     honestly as deliberate, not silently left as an unexplained Nebius dependency.
3. **Splits at the transcript's own internal structure**, per `RULING-063` s2a's
   still-good principle: the source materials show roughly four natural units — (a)
   generative models, tokens, and model-selection economics; (b) context windows and why
   information gets lost; (c) the needle-in-a-haystack lab; (d) brackets, XML, document
   rotation, and RAG structuring. A stream confirms this split against the actual byte
   content rather than assuming this ruling's own read is final — this is the stream's
   call to make against the source, same discipline `RULING-063` already established.
4. **Names, in its SOW, every place it departed from the transcript's literal examples**
   — this ruling authorizes re-grounding, not silent invention. A reviewer reading the
   stream's SOW should be able to see exactly which worked examples are new inventions
   grounded in Xolo/Claude Code versus material carried over faithfully from the
   transcript's theory.

## 4 — QUALITY BAR, UNCHANGED

Every Class 4 lesson runs the full pipeline — draft, self-review FORCE-stance,
`content-lint-loop` to the **89 floor** (this program's already-ruled standard, `RULING-
065` s6, not a new number invented for this ruling), `make render-check` (`RULING-070`)
against each new lesson's real route. `isPreview` follows the existing site-wide rule
(`RULING-072`): Class 4's lessons are gated exactly like every other post-Week-0/post-
Class-1-Lesson-1 lesson — nothing about this ruling changes the two-lesson-deep free tier.

## 5 — WHAT THIS RULING DOES NOT AUTHORIZE

Does not touch Week 0's module id or the two-lesson-deep gating boundary. Does not
retroactively renumber or re-split Class 1/2/3's existing lessons beyond the module
title/id rename in s1 — their internal lesson structure was already correct per
`RULING-063` and stays as-is. Does not decide how many total classes the semester has, or
resolve calendar week numbers for Class 5 onward — future classes are future SOW revs in
the same open `zeo-itam` stream, citing this ruling for the `class-N` convention rather
than re-litigating it. Does not authorize inventing Xolo Consulting details not already
established in the course's own prior lessons — new fixture data (e.g. the exact shape of
a "long transaction log") is invented freely for the needle-in-a-haystack demo since the
transcript's own version was equally synthetic, but it must stay consistent with Xolo's
already-published facts (seven seeded errors, the specific ones named in
`01-meeting-the-tool.md`) rather than contradict them.

## 6 — EXECUTION ORDER THIS CLEARS

The `zeo-itam` stream proceeds: (a) rename the three existing modules `week-0N` →
`class-0N` in `_course.md` and sweep "Week N" class-session language in existing prose to
"Class N" where it means a session; (b) author Class 4 as a new `class-04` module, split
per s3, each lesson grounded per s2, each scored ≥89 and render-checked. File its own SOW
citing this ruling before requesting anything further.

*The class count was never wrong. The calendar under it was. Fix the calendar, then teach
the class.*

— PROFROD Master, 2026-08-20, at the operator's direct instruction.
