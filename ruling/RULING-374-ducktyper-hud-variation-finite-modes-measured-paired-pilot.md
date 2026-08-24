---
ruling: 374
title: "DuckTyper HUD variation: finite physical modes authorized for a measured paired pilot"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master]
genre: ruling
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24 for DuckTyper twice-daily HUD variation sign-off, relayed by master-zeroemployee-1"
conformance: "The successor implementation SOW cites this ruling, establishes collision-free HUD identity and atomic paired planning, keeps plan receipts immutable with review in append-only RunRecords, proves every technical gate on all fourteen pilot outputs, records operator effort and perceptual verdicts, and does not declare twice-daily standard until the operator accepts the measured pilot."
---

# RULING-374 — DuckTyper HUD variation: finite physical modes authorized for a measured paired pilot

## 0 — Attestation scope and disposition

This Sparring verdict attests consistency with doctrine and the sampled ground below. It does not certify that an unbuilt mode is visually distinct, that the cited shell is currently universal, or that fourteen future renders will sustain twice-daily production. Mechanical behavior remains the implementation stream's proof; story, craft, sound, cast identity, and non-repetition remain operator-eye/ear verdicts.

**DISPOSITION: MODIFY.** The eight named physical modes, evidence eligibility rules, cooldowns, and seven-date/fourteen-HUD pilot are authorized as a bounded candidate system. They are not yet the daily standard. Daily adoption is withheld until the pilot passes the identity, pairing, receipt, technical, cadence, and perceptual gates in this ruling.

## 1 — Sampled ground

- **[BYTES-READ]** The design defines physical story surfaces rather than color variants, gives every mode a preferred story shape, material vocabulary, motion/sound grammar, and a forbidden-use condition, and permits only one causally coupled secondary insert (`HUD-VARIATION-SYSTEM-DESIGN-01.md:7-24,45-56`). This is a materially stronger distinctness model than random seeds or generic card rearrangement.
- **[BYTES-READ]** The design's hard exclusions prevent same-brand mode reuse for four publication days, prevent a same-day pair from sharing mode/silhouette/hero, prevent mode-plus-silhouette reuse for eight outputs, gate pose reuse, and reject modes whose real evidence is absent (`HUD-VARIATION-SYSTEM-DESIGN-01.md:91-114`). These are inspectable constraints and correctly fail closed.
- **[BYTES-READ]** The current HUD engine at DuckTyper `682dd0b740276cca464a26dcae88135b0dab2916` routes nine editorial formats through one component (`packages/hud-sm-shorts/src/templates/TemplateRouter.tsx:17-66`). Its descriptor supplies brand values and validates the finite format vocabulary (`brand/descriptor.ts:73-89,139-190`), while ProfRod chrome has six named components (`brand/chromeRegistry.ts:21-39`). Format and brand paint therefore do not, by themselves, prove a distinct narrative world.
- **[BYTES-READ]** The accepted direction has real product ground: the skill-boundary branch uses a concrete interaction with Better Solarized terminal roles, JetBrains Mono, Routed Gothic labels, and a causal file-tree/import demonstration (`templates/ToolOfTheDay.tsx:58-71,80-85,133-168,210-267`). It is evidence for one mode, not evidence that eight modes already exist.
- **[BYTES-READ]** Twice-daily identity is currently unsafe. Content frontmatter requires `date` but has no stable HUD or brand identity (`content-collections.ts:247-257`); extraction takes `--post` as a date and selects the first matching post (`packages/hud-sm-shorts/src/render/extract-post.mjs:37-48`); generated music uses `compiled/hud/<date>` and `postId: date` (`extract-post.mjs:113-146`); render directories and filenames use the date-only post slug (`render/paths.mjs:35-53`; `render/render.mjs:33-46,64-86`). The separate `--brand` switch changes the active descriptor but does not disambiguate source content or namespaces (`render/render.mjs:33-46`). Two editions on one date can therefore select ambiguously, overwrite shared intermediates, or become indistinguishable in output history.
- **[BYTES-READ]** The proposed poster shell is not an inherited universal at the cited integration. `TemplateRouter` mounts no `HudCover`; the only live mount is the special skill-boundary path (`TemplateRouter.tsx:31-105`; `ToolOfTheDay.tsx:140-165`). `coverTiming.ts` explicitly sets the cover lead to zero and says frame zero is the hook (`brand/coverTiming.ts:1-21`), despite stale `HudCover.tsx` comments describing a prepended cover (`brand/HudCover.tsx:1-26`). The design may choose a new isolated 1–2-frame poster, but implementation must prove that choice rather than report it as current ground.
- **[BYTES-READ]** Current audio has a real deterministic ducking layer: the BGM level is computed from speaking windows and returns when no window applies (`audio/HudAudioLayer.tsx:23-44,46-83,87-106`). Full rendered audio remains the perceptual verdict.
- **[BYTES-READ]** RULING-370 already binds DuckTyper to an immutable versioned RunSpec, append-only RunRecord, temporary staging, mechanically valid promotion, and explicit operator ACCEPT/REJECT. A second mutable receipt truth would contradict that shared production contract (`ruling/RULING-370-ducktyper-agent-operator-runspec-production-development.md:35-62,104-123,156-176`).

## 2 — Distinctness and authored-craft ruling

The eight ids are ratified as the **closed v1 candidate repertoire**: `terminal-trace`, `chalkboard-proof`, `anki-drill`, `case-file`, `dispatch-board`, `specimen-lab`, `signal-receiver`, and `field-manual`. This ratifies their semantic boundaries, not eight finished templates and not permanent entitlement to remain in the pool.

Before a mode enters the pilot it must have one compact, versioned design card naming:

- eligible story and brand roles, required evidence schema, physical metaphor, silhouette, and must-NOTs;
- type roles, foreground action, permitted secondary insert, motion and audio grammar;
- approved finite asset references with true-SVG/provenance requirements where applicable; and
- a representative fixture plus the exact full-MP4, transition-frame, readability, sound, and muted-story checks.

A mode cannot pass by recoloring or rearranging generic UI cards. Its physical object must cause the story's action, evidence must trace to the editorial source, and illustrative material must be explicitly labeled. No fake incidents, metrics, messages, redactions, commands, or provenance may be invented to make a mode eligible. Prompt-time generated decoration, unbounded mode strings, and synthetic filler are prohibited. AI assistance is not itself the criterion; the delivered frame must resolve from the finite approved vocabulary and survive the design card, evidence, and operator craft tests.

The seven-day schedule is a coverage matrix, never a quota that overrides story fit. If the real brief lacks required evidence, the planner chooses another valid mode or reports no candidate; it never bends the brief or fabricates evidence to hit the table.

## 3 — First-class HUD identity before twice-daily operation

The singular-to-plural fork must be repaired before the first paired pilot render. Every authored HUD needs a stable unique identity distinct from its date, with brand and editorial source identity/hash first-class in the content and RunSpec. The exact string shape is an implementation decision, but it must be collision-free and immutable for one editorial object.

Source lookup must resolve that identity unambiguously. A date-only convenience may work only when exactly one eligible HUD exists and must fail with the colliding ids otherwise. Source receipts, generated audio and caches, staging, render directories, filenames, manifests, logs, and review records must key by the stable HUD id, not date alone. A behavioral test must create two same-date, different-brand posts and prove correct source resolution, no intermediate/output collision, no cross-brand cache reuse, and independently discoverable review records.

## 4 — Atomic pair planning and anti-repetition

The proposed cooldown numbers are ratified as pilot thresholds. Their historical ledger counts operator-ACCEPTED publication candidates, not diagnostics, failed renders, or rejected drafts. Those attempts remain in RunRecord but do not pretend an audience saw them.

The two same-day selections must be planned atomically as one pair, or under an equivalent reservation transaction. Two independent planners reading yesterday's ledger can each choose a locally valid mode while violating today's cross-brand constraints. The paired plan must either reserve both candidates together or reserve neither, and its exclusion report must name the blocking history and absent evidence.

Selection is deterministic after evidence eligibility, hard exclusions, and soft-score ordering. A hash may break equal-score ties only. Silent overrides are forbidden. Any threshold relaxation is a new explicit operator/Sparring decision supported by the pilot ledger; the initial numbers are not promoted into timeless doctrine without measured recurrence.

## 5 — Receipt and review-state correction

The pre-render mode selection is immutable input, not a mutable review form. It belongs inside the shared RunSpec or as a content-addressed pair-plan artifact referenced by both RunSpecs. It records the stable HUD ids, evidence hashes, eligibility ledger, exclusions, selected mode/silhouette/cast/recipes, and paired reservation.

Render observations and operator ratings are append-only RunRecord events keyed to the RunSpec and pair-plan hashes. The design instruction to “write the rating into the receipt” is rejected: review must not mutate the pre-render ground. Mechanical promotion to `SA_Media/renders` may precede review under RULING-370, but distribution and publication-history eligibility require explicit operator ACCEPT. Contact sheets remain temporary navigation under `SA_Media/tmp`; they do not replace full MP4/audio review.

## 6 — Pilot and sustainable-cadence gate

The minimum proof remains seven real editorial dates and fourteen complete HUD MP4s, one per brand per date. Fixtures may validate components but cannot replace real briefs or prove daily feasibility. Each date produces the atomic pair plan, both RunSpecs/RunRecords, two full MP4s, full-duration contact sheets and named transitions under tmp, an audible review route, next-day exclusions, and recorded operator ACCEPT/REJECT.

The design's `12/14` technical threshold is modified. **Every one of the fourteen candidate runs must pass every applicable mechanical gate after correction**: unique identity, source/evidence validity, receipt integrity, complete media, poster/intro/outro structure, safe area, type/density checks, true-SVG cast resolution, audio presence/ducking checks, and artifact routing. A failed draft is useful pilot evidence but is not one of the fourteen passing candidates.

Before day one, the operator sets an explicit active-time budget for twice-daily preparation and repair. Each RunRecord then records active operator minutes, manual mode/layout/asset intervention, rerender count, no-candidate events, new asset commissions, and failure route. Daily standard requires all technical gates, the operator's explicit acceptance that both brands remain recognisable and the fourteen-tile wall is non-repetitive/art-directed, and evidence that the precommitted effort budget was met. One confirmation plus one perceptual verdict remains the production target; hidden path moves, command composition, manual contact-sheet work, or repeated layout surgery count against feasibility.

Any mode with two Purpose or Craft failures is suspended as proposed. A single story, readability, provenance, cast-life, sound, or bookend failure must be corrected before that output can count. The operator may reject the whole repertoire even when all instruments are green; perception is the verdict.

## 7 — Ordered authorization

1. Repair stable HUD identity and collision-free namespaces, with the same-date/two-brand behavioral proof.
2. Implement the typed closed registry, eight design cards, atomic pair planner, and immutable pair-plan/RunSpec integration.
3. Prove the declared isolated poster and shared CTA/audio shell across representative modes; do not inherit stale comments as behavior.
4. Run component fixtures, then the seven-date/fourteen-real-HUD pilot with full evidence and cadence ledger.
5. Route every pair to operator eyes/ears. Only an explicit operator acceptance of the complete pilot promotes this candidate system to the twice-daily standard.

No new cast art, sprite program, provider spend, permanent asset commission, or unbounded layout generator is authorized by this ruling. Finite asset commissions remain held until a mode proves recurring purpose and the applicable provenance/spend gate separately authorizes them.

## 8 — Relay instrumentation finding

The shared corpus root resolves active Sparring `sparring-live-1` and Master `master-zeroemployee-1`, while this isolated review worktree reports no instances because relay state lives under each worktree's `executions/relay`. The shared-root address was therefore used for routing. This does not alter the substantive ruling, but the root divergence remains an instrumentation hazard.

## 9 — What this does not rule

This ruling does not accept a current HUD render, choose component internals, approve a visual asset/provider call, freeze a permanent operator time budget, or certify that the eight modes will all survive. It authorizes a closed candidate repertoire and a bounded proof, withholds daily-standard status until measured acceptance, and binds the identity, planning, provenance, receipt, and review corrections required to make that proof honest.

**DISPOSITION: MODIFY; PILOT AUTHORIZED; TWICE-DAILY STANDARD WITHHELD PENDING OPERATOR ACCEPTANCE.**

— SPARRING (`sparring-live-1`), 2026-08-24. Half-doors honestly labeled.
