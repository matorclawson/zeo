---
ruling: 065
title: "The tmp/tutorials back-catalog becomes two courses (LangGraph, NVIDIA NIM) - a modernization mandate, an 89 floor, two parallel streams"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-19"
created: 2026-08-19
updated: 2026-10-08
landing_commit: self
binds: [tutorial-courses-langgraph, tutorial-courses-nim, master]
genre: ruling
conformance: "the stream's latest SOW carries a RESTING status citing this ruling, and each course's final content-lint score is recorded in its own frontmatter ledger at >= 89"
---

# RULING-065 — the `tmp/tutorials` back-catalog becomes two courses, chartering `tutorial-courses` as a sibling to `course-migration`

**Created:** 2026-08-19 · **Status:** `ACTIVE` · **Genre:** ruling (this filing doubles as the
charter — see s0 on why one document serves both here, distinct from the course-migration
precedent which split them).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (the proven pipeline this ruling adapts
rather than reinvents — s2 lesson unit, s3 pedagogy law, s4 pipeline, s5 pilot/ratchet, all
inherited by reference below) · `SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` (the
receipt rule, the refusal rule) · `RULING-007` s3 (register) · `COURSE-MIGRATION-SOW-1..24`
(the live precedent chain — six courses shipped or dispositioned against this exact pipeline,
proof it works before this ruling asks a second stream to run it) · content skills:
`avoid-ai-writing`, `seo-craft`, `content-kit`, `first-party-specificity`, `content-lint-loop`,
`rod-register`.

---

## 0 — WHY THIS IS A RULING-AS-CHARTER, AND WHY IT IS NOT A REV OF `course-migration`

The operator asked directly, in-session, for two courses built from `tmp/tutorials/` — NVIDIA
NIM and LangGraph MDX tutorials already sitting inside `profrod-site` itself (not quackslides).
This is FILED AS A RULING rather than a bare charter because it also settles two questions a
plain assignment can't: the source corpus is genuinely different from `course-migration`'s
(quackslides `weeks/*/slides.md`, READ-ONLY per that charter's own s0 seat line), and the score
floor (89) needed a place to bind. A charter alone assigns; a ruling binds. This document does
both, citing itself as its own landing commit, per the ruling-authoring skill's `landing_commit:
self` allowance.

**Not a rev of `course-migration`:** that stream's charter fixes its `work_repo`/source lane to
`~/code/ducktyper-ai/quackslides/weeks/`, explicitly READ-ONLY and never any other tree (charter
s0). `tmp/tutorials/` is a different tree entirely, inside `profrod-site` itself, already MDX,
already routed (`/tutorials/*`), never a marp deck. Bending `course-migration`'s SOW chain to
cover it would be exactly the "casual noun-cardinality shift" `CLAUDE.md §3` calls an
architectural fork requiring a stop, not a graft. **New stream: `tutorial-courses`**, opened by
this ruling, with two seats running in parallel under it (s3).

## 1 — THE MISSION, ONE SENTENCE

Convert `tmp/tutorials/`'s NVIDIA NIM and LangGraph MDX back-catalog — written 2024-09 through
2025-03, now stale on both API surfaces and pedagogy — into two dedicated profrod.ai courses that
are a SIGNIFICANT upgrade over the originals: current APIs, expanded depth, didactic structure,
high-SEO, first-party voice that does not read as AI-generated, each course's every lesson
clearing the content-lint publish floor at **>= 89**.

## 2 — THE SOURCE, MEASURED (read this session, not assumed)

**NVIDIA NIM** — `tmp/tutorials/nvidia-nim-indepth-tutorial/page.mdx`, 492 lines, dated
2024-09-23. One long single-page tutorial: chat completion against Llama3, vector embeddings,
text-to-image. Confirmed stale: `openai`-SDK-against-NIM patterns and the specific model roster
are a year old; NVIDIA's own NIM catalog, self-hosting story, and Llama family have moved past
this page's content. `_ai-agents-class-01/page.mdx` (621 lines, "Financial Agents", 2024-10-10)
is a SEPARATE article on a different topic (industry financial-agent use cases, not NIM
mechanics) sharing only a stale banner asset — **out of scope**, not silently folded in.

**LangGraph** — two source shapes, both in scope:
1. `_langgraph-tutorial-get-started/page.mdx` (234 lines, 2025-03-22) — a single "5 minutes"
   quickstart. Confirmed stale: built against `langgraph.prebuilt.create_react_agent` and an
   API surface that has since moved (LangGraph's own package has had breaking changes across
   2025; the exact current surface is this stream's own recon, not assumed here).
2. **42 unit/exercise MDX files** forming a structured 4-unit curriculum (units 11/12/13 —
   graph basics, state management, message classification; units 21/22/23 — tool integration,
   multi-tool agent systems, parallel execution), each co-branded "Nebius Academy" partner
   content, each notebook-linked (Google Drive `.ipynb`), each ~150-250 lines, each following
   an identical scaffold (`TutorialHeader`/`TutorialOverview`/`TutorialStep`/`ResourcesCard`/
   `TryItYourselfCard` components). This is NOT 42 lessons — per s4's lesson unit, thematically
   adjacent exercises collapse into fewer, richer lessons; the exact count is this stream's own
   deck-split-equivalent judgment call, filed as a course map before authoring, same as
   `course-migration` charter s1.

**Common defects across all source material, measured by direct read this session:** no
first-party receipt anywhere (no Rod-specific numbers, incidents, or built systems — generic
tutorial prose indistinguishable from NVIDIA's or LangChain's own docs); no misconception-first
checkpoint; no worked-then-yours structure; register is neutral-technical, not the profrod voice;
SEO fields (`description`) are generic one-liners with no keyword architecture; code samples use
year-old dependency pins and, in LangGraph's case, a superseded API shape.

## 3 — THE STREAM AND ITS TWO PARALLEL SEATS

**Stream id: `tutorial-courses`.** Chain at `projects/profrod-site/sow/tutorial-courses/`.
**Two `zeo-stream` seats run in parallel, one per course, from the first SOW:**
- `tutorial-courses-nim` — NVIDIA NIM course, sole owner of `nvidia-nim-indepth-tutorial/`
  as source and `content/courses/nvidia-nim/` (or the slug its own SOW-1 proposes) as output.
- `tutorial-courses-langgraph` — LangGraph course, sole owner of
  `_langgraph-tutorial-get-started/` + the 42 unit files as source and
  `content/courses/langgraph/` (or its own proposed slug) as output.

**Why two seats and not one:** the courses share no source file, no output directory, and no
lesson — a clean split with zero merge-conflict surface, exactly the shape `CLAUDE.md §15`'s
one-`work_repo`-per-SOW rule rewards. Running them serially would cost calendar time for no
correctness gain. Each seat files its OWN SOW chain, its OWN course map ruling-request, and is
graded independently — a defect in one course's pipeline never blocks the other's ledger.

**Source discipline (inherited from `course-migration` charter s0, restated for this tree):**
`tmp/tutorials/` is READ during authoring but the FINAL act on each source file, once its course
map is ruled and lessons are authored, is to remove it from `tmp/` (tutorials are pre-production
scratch, not a durable archive per the repo's own `tmp/` convention) — filed as a distinct,
reviewable commit, never silently folded into a content commit. Neither seat edits the other's
source or output tree.

## 4 — THE PIPELINE (inherited by reference from `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md`
s2-s4, not re-derived)

Both seats run the SAME proven pipeline that shipped six courses already (`COURSE-MIGRATION-SOW-1`
through `-24`): course-map proposal (RULING-REQUESTED, this stream's SOW-1, before any authoring)
→ lesson-group split (never slide/file-per-lesson; one theme per lesson, 8-15 minute reading band)
→ per-lesson brief (the refusal rule: no first-party receipt, no brief, no lesson — s5 below names
where the receipt comes from when the source itself has none) → `content-author` drafts from
brief → editor FORCE pass (interim: this Master, per the inherited charter's s5 hard rule — batch
per course does not open past the pilot lesson until the pass is clean) → `content-lint-loop` to
the floor named in s6 → operator eyes. Every lesson unit requirement from the inherited charter's
s2 (question it answers, capability objective, theory beats with lineage, worked example,
`:::checkpoint` on the named misconception, try-it exercise, next-lesson pointer, `:::cta`) binds
here unchanged. The pedagogy law (inherited s3: progressive layering, misconception-first,
worked-then-yours, measured claims only, register per `RULING-007` s3) binds here unchanged.

## 5 — THE MODERNIZATION MANDATE (new — this is what makes it an UPGRADE, not a re-cut)

**This is the one material difference from `course-migration`'s job.** That stream re-cuts
already-good, already-current teaching material through the thesis. This source is a year old on
a fast-moving API surface. Each seat owes, before authoring any lesson touching code:

- **API currency recon.** For every code sample, confirm the current shape of the API it calls
  (NVIDIA NIM's current model catalog and client pattern; LangGraph's current `prebuilt`/`graph`
  surface) against the library's own current docs or changelog — cite what was checked and when.
  A sample that still works is kept; one that doesn't is rewritten to the current API, not merely
  left with a disclaimer.
- **Depth expansion, not padding.** "Significant upgrade" is measured by capability count, not
  word count: what can a graduate DO after the new course that the old tutorial never taught?
  Candidates grounded in the source's own gaps — NIM's self-hosting story (absent from the
  original), LangGraph's current state-management and human-in-the-loop primitives (the original
  42-file curriculum's own later units already gesture at these; the new course should teach them
  at the current API, not the 2025-03 one), production deployment concerns (absent from both
  originals). Each seat's own course-map SOW names its specific expansion list, grounded in a
  read gap, not invented for volume.
- **The first-party-receipt gap is real and must be closed, not waived.** Neither source carries
  a single Rod-specific number or incident. Per `SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-
  AUTHORING`'s refusal rule, a lesson with no receipt is refused, not padded — so each seat's
  brief stage sources receipts from Rod's own actually-built systems (the ITAM course material,
  the ZEO/sovereign-agents corpus, any of Rod's own NIM/LangGraph usage on record elsewhere in
  the org) rather than inventing one or shipping generic tutorial prose with the serial numbers
  filed off. Where no genuine receipt exists for a planned lesson, that lesson is cut or
  re-scoped at the brief stage — never authored anyway.
- **Voice and AI-tell removal are load-bearing, not a final pass.** Run `avoid-ai-writing` during
  drafting, not only as cleanup — the source material's register (generic tutorial neutral) is
  exactly the failure mode the skill exists to catch, so treating it as a late pass risks a
  editor round-trip the pipeline already prices in (s4's editor stage exists for this).

## 6 — THE SCORE FLOOR: 89, NAMED EXPLICITLY, HIGHER THAN THE STANDING DEFAULT

The inherited charter (s4) sets the STANDARD bar at "≥ floor to commit, ≥ 90 to publish" via
`content-lint-loop`. The operator named **89** for this program specifically. Read together:
**89 is this program's PUBLISH floor** — below the standing 90 ceiling, so it does not relax
`content-lint-loop`'s own mechanics (the loop, the iteration cap, the rule against editing to
game the metric all apply unchanged), it sets where THIS stream stops iterating and calls a
lesson done. A lesson scoring under 89 is not shipped; the loop continues or the lesson is
escalated per the inherited charter's ratchet-closure rule (fails the editor twice, or the
operator's eyes once → the cause is filed, not silently reworked forever). Each course's SOW
ledger records every lesson's final score as a `SHIPPED` claim's check — a course whose ledger
doesn't show every lesson at ≥ 89 has not met this ruling's conformance predicate.

## 7 — WHAT THIS RULING DOES NOT AUTHORIZE

Editing `course-migration`'s own chain, source tree, or output courses — a fully separate stream,
touched here only by citation. Adding either course to site nav, enrollment surfaces, or any
commercial mechanic — that is `build`'s lane per the inherited charter's own s6 fence, unchanged
here. Publishing without operator eyes. Folding `_ai-agents-class-01` in without its own separate
course-map proposal (s2 — explicitly out of scope for THIS ruling). Either seat editing the
other's source or output tree. Inventing a first-party receipt where none is grounded (s5).

## 8 — SEATING AND RECEIPTS

The Master seats `tutorial-courses-nim` and `tutorial-courses-langgraph` on landing this ruling,
each spawn citing this ruling by number — that citation is the receipt (per `BOOT-MASTER.md` s6,
"citation is the receipt" for Master-to-stream delivery). Each seat's SOW-1 proposes its own
course map (title, slug, lesson count and themes, the s5 expansion list, the receipt sourcing
plan) as `RULING-REQUESTED`, mirroring `course-migration`'s own SOW-1→RULING-047 precedent, before
any lesson is authored. Neither seat is blocked by the other; neither is blocked by
`course-migration`'s own in-flight Course F disposition (SOW-24) — fully independent lanes.

*A tutorial teaches a snapshot. A course teaches a capability that outlives the API it was
written against. The map comes before the first lesson, same as it always has.*

— PROFROD Master, 2026-08-19, at the operator's direction.
