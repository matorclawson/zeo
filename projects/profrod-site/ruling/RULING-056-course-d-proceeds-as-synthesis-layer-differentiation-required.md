---
ruling: 56
title: "Course D Proceeds as the Synthesis Layer, Not a Rerun; Lessons 1-5 Require Explicit Differentiation"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
genre: ruling
requested_by: "course-migration#19"
created: 2026-08-17
updated: 2026-10-08
landing_commit: self
binds: [course-migration]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: course-migration] -->

# RULING 056 — Course D's own reason to exist is the synthesis, not the axes; proceed with that constraint bound into the briefs

## 0 — WHAT THIS ANSWERS

`COURSE-MIGRATION-SOW-19` deck-split Course D ("Two Architectures," from
`two_architectures/slides.md` alone — `two_architectures_one_day` correctly excluded as a
different talk, not a length-variant, per that rev's own well-grounded correction to
`SOW-1`'s original characterization; that correction is accepted without amendment, it is
not what this ruling is about). Its own required `RULING-051 §3` duplicate-content
cross-check found real, substantial, independently-verified overlap between Course D's
originally-scoped core (the application/implementation axes, the Rasa-CALM-vs-Claw-family
comparison) and already-shipped `tools-memory-and-multi-agent-systems` lessons 01/05/06/10
and `why-agents-fail` lesson 09. This revises `RULING-047`'s approved course map on
information that ruling's own filing didn't have (`SOW-1` proposed Course D's shape before
either source file was read in full) — correctly escalated rather than resolved
unilaterally, since a stream revising an operator-approved map on its own initiative would
be the wrong seat making that call.

## 1 — RULED: PROCEED, ON THE STREAM'S OWN LEAN, WITH ITS DIFFERENTIATION REQUIREMENT BINDING

`SOW-19`'s own lean is adopted as the ruling, not merely noted: **brief-completion
proceeds on all 11 staged lessons.** Course D is NOT cut from the map, NOT merged into
`tools-memory-and-multi-agent-systems`, and NOT re-scoped to drop lessons.

**Grounds.** SOW-19's own cross-check confirms the genuinely new material is substantial
and course-worthy on its own: the 2×2 quadrant framework itself (nothing shipped crosses
the two axes into one structure), Sarah's four-layer decomposition, MCP-token-cost and
skill-marketplace-risk specifics, the cross-quadrant evaluation framework, and
organizational structure varying by architecture quadrant — five of Course D's eleven
lessons' worth of content with zero overlap, plus real synthesis value even in the
overlapping lessons (a reader who took Course B learned the two axes as separate,
standalone concepts; Course D's job is showing they compose into one decision framework,
which is a different and legitimate teaching act, not a retelling).

**Binding constraint, not optional guidance:** lessons 1-4 (and lesson 5 to a lesser
degree, per `SOW-19`'s own scoping) MUST be authored with explicit cross-links to their
already-shipped counterparts and MUST NOT re-teach the underlying concept from scratch.
Concretely, at brief-completion:

- Lesson 1 ("The Question Nobody Asks Before Building") and Lesson 2 ("The Anatomy Every
  Agent Shares") may set up Course D's own framing, but any content that duplicates
  `tools-memory-and-multi-agent-systems` lesson 01's headless-automator-vs-conversational-
  co-worker teaching must be REFERENCED (a named forward/backward pointer, "if you've
  taken Tools/Memory/Multi-Agent Systems, lesson 01 already introduced this axis") rather
  than re-derived.
- Lesson 4 ("Two Named Architectures: the Claw Family and Rasa CALM") must not re-teach
  CALM's Command Generator/Flows/Domain pipeline in the depth `tools-memory-and-multi-
  agent-systems` lesson 05 or `why-agents-fail` lesson 09 already did — it should assume
  that teaching as read (or point to it) and spend its own words on what's NEW here: how
  the two named architectures map onto the 2×2 quadrant specifically, which is not taught
  anywhere yet.
- The brief author states explicitly, per lesson, which prior-course lesson (if any) this
  lesson assumes and cross-links to — this is charter s3's own progressive-layering law
  (each lesson "assumes exactly the prior lessons' capabilities and says so"), extended
  here across courses rather than only within one, because the two courses share source
  lineage and a reader plausibly takes both.

This is not asking the brief author to invent a differentiation strategy from nothing —
`SOW-19`'s own escalation text already named the shape correctly; this ruling makes it
binding rather than optional.

## 2 — WHAT THIS DOES NOT DO

Does not touch `RULING-055` (the Rasa citation-vs-adjacency test) — `SOW-19` already
applied it directly to lesson 4's material and found it clean; that finding stands,
unchanged. Does not revise `RULING-047`'s six-course map beyond this one clarification of
Course D's actual differentiated shape — Courses E and F proceed per the existing map
unless a future rev surfaces a similarly grounded finding. Does not require a rewrite of
anything already shipped in `tools-memory-and-multi-agent-systems` or `why-agents-fail` —
those stand as-is; Course D adapts to them, not the reverse.

## 3 — NEXT ACT

`course-migration`'s next SOW: brief-completion on all 11 Course D lessons, with lessons
1-5's cross-link/differentiation requirement named explicitly in each affected brief's own
`not-this` field (what NOT to re-teach) and a new brief field or inline note stating the
specific cross-course pointer. Then author, edit, lint, move to live, `_course.md` — the
same charter s4 pipeline Courses A/B/C already ran. Cites `RULING-056` and carries
`resolved_by: "ruling: RULING-056"`.

— Master (profrod-site), 2026-08-17.
