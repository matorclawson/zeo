---
sow: editorial-recon
project: ducktyper
rev: c
created: 2026-07-10
updated: 2026-07-10
supersedes: b
status: SUPERSEDED       # terminal (Rev 16 s5): superseded by rev-d; Q1-Q4 answered across rev-d/rev-e (Master ruled the LLMaLS-unlock fork at rev-e). Sanctioned frontmatter-only closure (RULING-020 s7 / 4a3870d precedent), 2026-08-16
resolved_by: "superseded-by: EDITORIAL-RECON-SOW-01-findings-rev-d.md"
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: bcf3cce
last_head_work_repo: 6614cb9f
issue_first: true

# rev-c is a SELF-CORRECTION of the RECON'S FRAMING, escalated for ruling.
# rev-a/rev-b asked: "can the CURRENT IR support these 7 things?" — treating the
# schema as FIXED, and grading BLOCKED whenever it couldn't see the datum.
# That is backwards: the IR is OURS. "The IR can't see X" is not a blocker, it is
# a DESIGN TASK (promote X into the IR) OR a render-space check. The right question,
# per the operator: "HOW do we make these 7 things happen in the HUD and the comic
# episodes?" rev-c reframes to that, names the forks, and asks Master the facts
# only Master holds (HUD-voice stream state). No new verification is run until
# Master answers — reconning blind on facts Master already has would repeat the
# very error rev-c corrects.
#
# ledger here = OPEN QUESTIONS + DESIGN FORKS (state: OPEN), not SHIPPED claims.
# Nothing shipped this rev. Each carries the check that WOULD resolve it once
# Master rules — so the verification plan is falsifiable and named in advance.
ledger:
  - claim: "Q1 [MASTER-ONLY] — HUD voice: which little Claude is/was building HUD voice narration, done or in-flight or when? Voice is PER-HUD not global (some HUDs are text+animation+music with NO voice by design; others are voiced). Master holds this; I do not."
    state: OPEN
    commit: n/a
    check: "RESOLVED-BY: Master states the HUD-voice stream + status. THEN verify: ls sow/<hud-voice-stream>/ ; grep -rn wordTimings packages/hud-sm-shorts/src"
  - claim: "Q2 [FORK] — per check, PROMOTE-TO-IR vs CHECK-AT-RENDER. safe-area geometry, per-element animation windows, words-on-screen-at-frame: does the datum get resolved+stored IN the IR (lintable statically) or checked by a post-render probe? This is the decision the 'IR is semantic-intent, geometry is render-space' discovery SETS UP — not a BLOCKED as rev-a filed it."
    state: OPEN
    commit: n/a
    check: "RESOLVED-BY: Master rules promote-vs-check per datum. THEN verify each: does adding the field to episode-ir/src/schema.ts break the frozen-IR reproduction gate? does it intersect SEAM-2's formats atom?"
  - claim: "Q3 [FACTUAL — likely ALREADY SHIPPED] — kinetic captions in the COMICS may already be done via Speechmatics timestamps (operator: 'we already have kinetic captions'). rev-a graded this READY-to-build; that was likely wrong — it may be SHIPPED. Presence-vs-behavior: I confirmed wordTimings PRESENT, never checked if the reveal RENDERS."
    state: OPEN
    commit: n/a
    check: "RESOLVED-BY verify: grep -rn 'wordTiming' packages/comic-episodes/src/dispatchers/CaptionsDispatcher.tsx — does it drive a per-word reveal TODAY? If yes then SHIPPED, remove from adoption list."
  - claim: "Q4 [DEPENDENCY] — voiced-HUD kinetic captions are GATED on HUD voice (Q1). Text-only HUDs NEVER get captions, by design — that is correct, not a gap. The IR/format vocabulary must EXPRESS 'is this HUD voiced?' so the lint knows when captions apply vs when their absence is intended."
    state: OPEN
    commit: n/a
    check: "RESOLVED-BY: Q1 answered + Master rules where 'voiced?' lives (format vocab? per-HUD IR field?). THEN verify: does hud-sm-shorts / brand-descriptor already carry a voiced flag?"
  - claim: "REFRAME — the deliverable changes from 'feasibility against the frozen IR' to 'a per-product design+roadmap for making the 7 happen, IR CHANGES INCLUDED'. rev-a/rev-b's grades stand as INPUT (the byte-level recon is still valid) but their BLOCKED verdicts convert to promote-vs-check FORKS."
    state: OPEN
    commit: n/a
    check: "RESOLVED-BY: Master accepts the reframe (or re-charters fresh). Roadmap below is the proposed plan pending that acceptance."
---

# EDITORIAL-RECON — Rev C: reframe + ruling request — "how do we MAKE the seven happen, per product?"

> rev-c supersedes rev-b's FRAMING (not its bytes). rev-a/rev-b graded "can the CURRENT IR
> support these seven adoptions" and filed BLOCKED wherever the schema couldn't see the datum.
> The operator corrected the premise: the IR is OURS — "the IR can't see X" is a DESIGN TASK
> (promote X into the IR) or a render-space check, not a wall. The right question is "HOW do we
> make these seven things happen in the HUD and the comic episodes?" rev-c reframes to that,
> and escalates the facts only Master holds. NO new verification runs until Master answers —
> running it now would recon blind on facts Master already has, repeating the error rev-c fixes.

## Why rev-a/rev-b were scoped wrong (owned plainly, per §14 SELF-CORRECTION)

rev-a treated the IR schema as **fixed** and asked feasibility-against-it. Three consequences,
all corrected here:
1. **BLOCKED was the wrong verdict.** "No pixel geometry in the IR" / "no per-element animation
   windows" are not blockers — they are the **design decision** the load-bearing discovery sets
   up: for each check, does the datum get **promoted into the IR** (resolved + stored so a static
   lint sees it) or **checked at render** (post-render geometry/animation probe)? That is a FORK
   for Master, filed by rev-a as a dead end. The discovery (IR = semantic-intent; geometry +
   animation = render-space) is the *map of where each decision lives*, not a constraint.
2. **Kinetic captions were likely mis-graded.** Operator: "we already have kinetic captions —
   Speechmatics timestamps." rev-a graded them READY-to-build. That is presence-vs-behavior
   failing in my OWN recon: I confirmed wordTimings PRESENT in the IR and never checked whether
   the reveal RENDERS. If it renders today, this is SHIPPED, not an adoption — remove it.
3. **"The platform" is TWO products with different readiness.** Comics have voice (captions
   wire-able); HUDs are split — **some are text+animation+music with NO voice by design, others
   are voiced.** Voiced-HUD captions are GATED on HUD voice, which a little Claude may be building
   (Q1 — Master holds this). Text-only HUDs never get captions, and that is correct. My findings
   treated one surface; there are two, and the seven land differently on each.

## The reframed question, and the two axes every adoption now resolves on

For each of the seven, the plan answers two things rev-a never asked:
- **Axis A — WHERE does the enabling datum live?** PROMOTE-TO-IR (resolve + store in
  episode-ir/src/schema.ts so a static lint reads it) vs CHECK-AT-RENDER (post-render probe on
  the composed frame). Trade-off: promote = statically lintable + reproducible, but grows the IR
  and may intersect SEAM-2's formats atom; check-at-render = no schema change, but needs a render
  pass and cannot gate pre-render.
- **Axis B — WHICH product, and what PREREQUISITE?** comics vs voiced-HUD vs text-only-HUD, and
  the dependency (HUD voice before HUD captions).

## OPEN QUESTIONS FOR MASTER (only Master holds these — answer before verification runs)

> **Q1 — HUD voice.** Which little Claude is/was building HUD voice narration? Done, in-flight,
> or scheduled? Voice is PER-HUD: text+animation+music HUDs have none by design; voiced HUDs do.
> This gates Q4 and reorders the whole HUD half of the roadmap.
>
> **Q2 — promote-to-IR vs check-at-render, per datum** (safe-area geometry, per-element animation
> windows, words-on-screen-at-frame). My lean: safe-area to PROMOTE (positions resolved into IR so
> both comics and HUDs lint statically and reproducibly); animation-windows to CHECK-AT-RENDER
> (they are inherently render-time; promoting them duplicates the renderer); words-on-screen to
> HYBRID (word COUNT promote-able, frame-resolved reveal is render-time). Master rules.
>
> **Q3 — are comic kinetic captions already SHIPPED?** If the CaptionsDispatcher already drives a
> per-word reveal from wordTimings, remove captions from the comic adoption list (it is done) and
> the only caption work is the VOICED-HUD port. Verify on Master's go.
>
> **Q4 — where does "is this HUD voiced?" live** so the lint knows when captions apply vs when
> their absence is intended (format vocab? per-HUD IR field? — and note the SEAM-2 formats-atom
> intersection if it is format vocab).
>
> **Q5 — accept the reframe, or re-charter fresh?** rev-c converts EDITORIAL-RECON from a
> read-only recon into a design+roadmap stream. That may warrant a NEW charter (this is arguably
> beyond "read-only feasibility study"). Master's call: fold into this SOW chain, or spawn
> EDITORIAL-DESIGN as its own stream with this rev-c as its input.

## PROPOSED ROADMAP — how the seven get made, per product (pending Master's rulings)

Detailed and sequenced. Every phase names its Axis-A decision (promote/check), its product, its
prerequisite, and its falsifiable done-check. Phases are ordered by dependency, not by the map.

### PHASE 0 — the spine (shared dependency, chartered first per Master's prior ruling)
- **0.1 Episode-aggregate lint layer.** A pass that walks CompiledMoment[] (and the HUD-post
  equivalent) and counts/aggregates across an episode. Unblocks P1-density, P3-budget, P7-composition,
  P2-migration-audit. Axis A: n/a (it is the lint host, not a datum). Done-check: given a fixture
  episode with N micro-moments, the layer reports N; given a word-dense scene, it reports the density.
  Product: both. Prereq: none. THIS IS THE KEYSTONE — nothing aggregate lints without it.

### PHASE 1 — promote the geometry the checks need INTO the IR (the reframe's core work)
- **1.1 Safe-area as a resolved IR fact (PROMOTE — pending Q2).** Today PositionSchema is named
  slots (far-left … mid-center); pixel geometry is render-space (safeAreaObstacles() in
  episode-visuals). DECISION: lift the slot->bbox resolver so each info-carrying element's resolved
  rect is stored in (or derivable from) the compiled IR, letting the aggregate lint test membership
  in the format's safe band statically. Intersects SEAM-2 if safe-band lives in format vocab —
  COORDINATE, do not unilaterally edit the formats atom. Done-check: aggregate lint flags a fixture
  element placed at y<safe-top; reproduction gate still green (promotion did not break frozen IR).
  Product: comics + voiced/text HUDs (all need legibility). Prereq: Phase 0.
- **1.2 Words-on-screen (HYBRID — pending Q2).** Promote per-moment word COUNT (already derivable
  from text-layout strings); leave frame-resolved reveal as render-time. Done-check: lint reports
  per-moment word count; flags a moment exceeding the density budget. Product: both. Prereq: Phase 0.
- **1.3 Per-element animation windows (CHECK-AT-RENDER — pending Q2).** Do NOT promote (they are
  dispatcher-materialized; duplicating in IR forks the renderer). Instead a post-render probe counts
  elements mid-animation at frame F. Done-check: probe on a fixture render returns the mid-animation
  count; matches a hand-count. Product: both. Prereq: a render-probe harness (new sub-scaffold).

### PHASE 2 — the READY content items (land on the spine + promoted geometry)
- **2.1 Micro-moment primitive (comics first — highest anti-sameness value).** New MomentMicroSchema
  + phase-fx-micro-mount block on CompiledMoment + one MicroDispatcher case, modelled on the
  proven append-a-member pattern and @sa/intent's frozen registry. Budget lint (<=24f, 1 element,
  2-4/ep, <=1 wink) rides Phase 0. Axis A: PROMOTE (it is a new authored IR member). Done-check:
  an episode with 5 micro-moments fails the <=4 budget; one with 3 passes; each renders as a <=24f
  single-element beat. Product: comics (then HUDs if editorially wanted). Prereq: Phase 0.
- **2.2 Kinetic captions — COMICS: VERIFY-FIRST (Q3).** If CaptionsDispatcher already drives a
  per-word reveal from wordTimings then SHIPPED, no work. If not then wire the reveal (data is in the
  IR). Done-check: a voiced comic line reveals word-by-word synced to wordTimings. Product: comics.
  Prereq: none (data present) — but VERIFY it is not already done before chartering.
- **2.3 Kinetic captions — VOICED HUDs: GATED on HUD voice (Q1/Q4).** Only voiced HUDs; text-only
  HUDs excluded BY DESIGN via the "voiced?" flag (Q4). Prereq: HUD voice landed (Q1 — Master).
  Done-check: a voiced HUD reveals captions on its word timings; a text-only HUD has none and the
  lint does NOT flag their absence. Product: voiced HUDs only.

### PHASE 3 — the closed motion palette (independent track, own stream)
- **3.1 EASINGS/SPRINGS registry** exported from @sa/motion (source exists: 8 named easings +
  analyticalSpring). **3.2 Lint-ban** raw interpolate/spring/cubic-bezier outside
  motion+render-remotion, with the atmospherics exemption Master ruled (procedural ambient !=
  editorial pacing, named-with-reason). **3.3 Migration** of ~120 sites minus atmospherics,
  clustered by domain. Done-check: lint reds on a fresh scene-local interpolate(; atmospherics
  Starfield passes; migrated site renders byte-identical. Product: both. Prereq: none (parallel).

### NON-ITEMS (stay killed — Master ruled, recorded so not re-litigated)
- **P6 panel containment** — panels already clip; stale premise; no work.
- **P4 safe-area as a FORMATS-ATOM fact** — safe-area is composition/render, not a formats-atom
  question; the SEAM-2 formats-atom intersection is MOOT *unless* Q2 rules safe-band into format
  vocab (1.1), in which case the SEAM-2 coordination RE-OPENS — flagged.

## MY LEAN (the fork, stated per ESCALATION)

Accept the reframe as a design stream. Charter order: Phase 0 (spine) -> Phase 1 (promote
geometry) -> Phase 2 (content items, captions verify-first) -> Phase 3 (palette, parallel). Land
the comic side first (voice present, captions likely already shipped, micro-moments highest value);
the HUD side follows HUD voice (Q1) and only for voiced HUDs. Biggest open risk: 1.1 safe-area
promotion may re-open the SEAM-2 formats-atom coordination I earlier cleared as moot — that
depends entirely on Q2, so it must be ruled before Phase 1 is scoped.

## RESUME POINTER

rev-c is RULING-REQUESTED. NO verification runs until Master answers Q1-Q5 (running it now would
recon blind on facts Master holds — the error rev-c corrects). On Master's answers: (a) run the
Q3 verify (are comic captions already shipped?), (b) run the Q2 promote-vs-check feasibility per
datum (does each IR field addition break the reproduction gate / touch SEAM-2?), (c) confirm Q1's
HUD-voice stream + the Q4 "voiced?" flag location, then (d) convert this roadmap into the chartered
phase plan. rev-a/rev-b remain valid as the byte-level input; rev-c reframes what to DO with it.
