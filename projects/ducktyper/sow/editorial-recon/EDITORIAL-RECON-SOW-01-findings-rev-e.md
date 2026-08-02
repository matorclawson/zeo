---
sow: editorial-recon
project: ducktyper
rev: e
created: 2026-07-10
updated: 2026-07-10
supersedes: d
status: PROGRESS           # cleared to build the artifact-layer linter NOW — live, unblocked work
lifecycle: DECISION-RECORD # records Master's north-star reframe + the two-stream ruling
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: f2b8fd9
last_head_work_repo: 6614cb9f
issue_first: true          # refined: issue-first now means SUSTAINABLE-cadence-first (see north-star below)
stream_renamed: EDITORIAL-DESIGN   # was EDITORIAL-RECON; recon closed at rev-b, design stream from rev-c
ledger:
  - claim: "NORTH-STAR REFRAME [Master, governing] — the metric is SUSTAINABLE CADENCE not issue-count: can the operator publish 4 HUDs/day for 365 days without the manual-work cost that killed OpenCLAW Daily + the 2025 Canva comics (both shipped-then-stopped on 4am unsustainability, not capability). Anything cutting per-issue manual time is CRITICAL PATH, not adjacent"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY Master ruling (this rev). Evidence: two prior attempts died on manual-time, not capability; audiences punish disappearance > lateness. Folds into master doc as §7.1 sharpening."
  - claim: "LLMaLS-UNLOCK [Master, ruled] — LLMaLS-HUD-lane completion UNLOCKS NOW as its own stream (Stream 1). Sustainability IS the forcing function and it already fired. Corrects rev-d's escalation + Master's prior 'gated/wait' ruling. Rationale: LLMaLS half-built-and-unused is DECAYING out of operator memory (operator: 'started to forget LLMaLS exists') — the QuackVerse-cold failure in slow motion"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY Master ruling. Stream 1 DoD: operator authors a HUD by briefing LLMaLS instead of hand-writing yaml, REPEATABLY (not one successful emit). Classifier lane per V2d."
  - claim: "MY CHARTER [EDITORIAL-DESIGN, Stream 2] — artifact-layer linter, buildable NOW against current ir.json (comic) + HUD-JSON, NO LLMaLS dependency, NO LONGER ratchet-gated. Aggregate-lint spine is the artifact-layer host. Start: render-space checks both sides (safe-area via existing safeAreaObstacles(), aggregate-walk over CompiledMoment[] + HUD-JSON equiv)"
    state: PROGRESS
    commit: n/a
    check: "DoD (sustainability, not single-catch): operator TRUSTS a compiled episode/HUD is legible+correct without hand-checking every frame, REPEATABLY. First done-check: aggregate lint flags a fixture element below safe-top; reports micro-moment count; both without a render eyeball."
  - claim: "JOIN [sequenced] — when Stream 1 lands LLMaLS-HUD + my artifact linter is done, the two join and the SOURCE-LAYER linter becomes ONE build for both products (the operator's consolidation). Source-layer HELD until the join — it depends on LLMaLS-HUD being real"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY: Stream 1 lands + artifact linter done. THEN source-layer linter (shared, one build) + source-expressible content items (density/budgets/micro-moment-as-authored) consolidate."
  - claim: "MOTION PALETTE [independent] — the one genuinely-shared source-level item: grep-ban raw interpolate/spring/cubic-bezier across both renderers' @sa/motion imports, atmospherics-exempt (named-with-reason). Rides alongside; coupled to neither stream"
    state: HELD
    commit: n/a
    check: "Independent source-grep; lands whenever. Done-check: lint reds on a fresh scene-local interpolate(; atmospherics Starfield passes."
---

# EDITORIAL-DESIGN — Rev E: the north-star reframe, the LLMaLS unlock, and the two-stream plan (DECISION-RECORD)

> rev-e supersedes rev-d. rev-d escalated one fork (unlock LLMaLS now vs keep gated). Master ruled —
> and in ruling, the operator reframed the deepest premise of the sprint, which governs everything
> from here. rev-e records the decided plan. Status PROGRESS because I am now cleared to BUILD (the
> artifact-layer linter), not waiting on a ruling.

## The north star, reframed (Master + operator — governs every stream)

**It was never "can we ship one issue." It is "can we ship SUSTAINABLY — 4 HUDs/day for 365 days
without the manual-work cost that killed every prior attempt."** The evidence is not aspirational:
OpenCLAW Daily *ran* in early 2026 and *stopped* — on 4-5am bedtimes from manual authoring, not on
capability. The 2025 Canva+nano-banana comics *shipped* and *stopped* for the same reason. And the
governing insight: **audiences punish disappearance more than lateness.** A single issue shipped at
4am cost is not progress — it is the exact trap that killed both prior attempts. So the metric that
governs is sustainability, and anything that cuts the operator's per-issue manual time is on the
CRITICAL PATH, not adjacent to it. (Folds into the master doc as a §7.1 sharpening — Master owns that.)

## Why LLMaLS unlocks now (Master corrects the prior 'gated/wait' ruling)

rev-d framed the buffer-rule tension and left it to Master. Master's corrected ruling: **the forcing
function already fired.** Two proofs: (1) both prior attempts died on manual-work unsustainability —
the thing LLMaLS fixes — so completing it IS the sustainability engine, not adjacent engine-building;
(2) **LLMaLS is decaying out of the operator's own memory** ("I had started to forget LLMaLS even
exists, because we don't use it"). A half-built, unused engine gets forgotten, and forgotten work is
lost work — the QuackVerse-six-months-cold failure in slow motion, happening to the highest-leverage
tool we have. "Half-built and unused" is the worst state for an engine to sit in; the fix is
complete-and-use, now.

## The two-stream plan (parallel, with a join)

- **Stream 1 (NEW little Claude) — LLMaLS-HUD-lane completion.** The classifier lane mapped in V2d
  (classify-1-of-N + extract bounded fields -> one `video:` frontmatter), the named-but-uncut
  capability that makes LLMaLS feed BOTH pipelines through the pinned seam (LLM -> frozen source,
  never -> IR). Own stream (different work-kind from linting; can run midflight without blocking).
  **DoD: the operator authors a HUD by briefing LLMaLS instead of hand-writing yaml, REPEATABLY** —
  sustainable authoring, not a single successful emit.
- **Stream 2 (ME, EDITORIAL-DESIGN) — artifact-layer linter, NOW.** Lints `ir.json` (comic) and
  HUD-JSON (HUD) AS THEY EXIST TODAY — no LLMaLS dependency, so it builds in parallel with Stream 1.
  The episode-aggregate lint spine (chartered first) IS the artifact-layer host. Start with the
  render-space checks that apply on both sides: safe-area geometry (via existing `safeAreaObstacles()`),
  the aggregate-walk (over `CompiledMoment[]` and the HUD-JSON equivalent), mid-animation count.
  **DoD: the operator TRUSTS a compiled episode/HUD is legible-and-correct without hand-checking every
  frame, REPEATABLY** — sustainable verification, not a single catch.
- **The join.** When Stream 1 lands + my artifact linter is done -> the SOURCE-LAYER linter becomes
  ONE build for both products (the operator's consolidation), because LLMaLS is now the shared
  authoring front-end actually in use. Sequence: artifact-linter (me, now) ∥ LLMaLS-HUD (Stream 1,
  now) -> JOIN -> source-layer linter (shared, one build) -> source-expressible content items
  consolidate.
- **Motion palette — rides alongside, coupled to neither.** Shared source-grep lint-ban across both
  renderers' `@sa/motion` imports, atmospherics-exempt. Lands whenever.

## Why this IS the content act, not behind it (the frame for both DoDs)

The two halves of "4 HUDs/day for 365 days": **LLMaLS = author without hand-crafting** (Stream 1 —
turns "hand-write every post at 4am" into "brief it and sleep"); **linters = publish without
hand-checking** (Stream 2 — turns "eyeball every frame for safe-area/legibility" into "the gate caught
it"). Together they are the difference between "ship one and burn out" and "ship forever." So this
engine work is not behind the content act — it is the content act's SURVIVAL. Every "done" on both
streams is measured against: **does this let the operator do it every day for 365 days without a bump?**

## RESUME POINTER

EDITORIAL-DESIGN is now BUILDING (status PROGRESS), not escalating. Immediate next work: scope the
artifact-layer linter's first concrete cut against the CURRENT pipelines — the aggregate-lint spine as
host, safe-area as the first check (reuses `safeAreaObstacles()` in episode-visuals; the HUD-JSON
equivalent needs its own walk since hud-sm-shorts shares no structure with episode-ir). New stream
spawns in parallel for LLMaLS-HUD-lane (Stream 1). Source-layer linter HELD for the join. Motion
palette independent. North star for every done-check from here: sustainable daily cadence, not
single-success. rev-a..rev-d remain the chain; rev-e is the decided plan Master ruled.
