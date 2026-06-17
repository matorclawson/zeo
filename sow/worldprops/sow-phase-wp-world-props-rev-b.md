# SOW — Phase WP: World Props & Scene System (Rev B — living program state)

> **Rev B is written for master Claude to follow the program mid-flight.** Rev A
> (the original plan) stands as the contract; this rev records what the bytes
> changed, which forks were taken, what broke and how it was caught, and the
> two decisions now awaiting master. The operator's bar, recorded as the
> program's first line: *70% of Kurzgesagt's polish at daily cadence; scenes
> that look composed by a crew, produced by a pipeline.*

**Branch:** `feat/54-arxiv` · **HEAD at this writing:** `16ecd1b2`
**Status line:** WP-00 ✅ · WP-00b ✅ · WP-00c ✅ · WP-01 ✅ · WP-02 ✅ (+02b/02c fixups) · **WP-03 split, 03a designed, awaiting master on the split + the §7-a A/B**

---

## A. What shipped, and the one ruling that reshaped the plan

**WP-00 — census + the pill.** The seed-replay instrument (SOW §3) did its job and
overturned the SOW's own §3 suspect. Replaying `buildScene("lab", <IR seed>,
"9x16")` for the offending beats convicted **not** a living-variant orbital but
the **foreground-promoted `WorkflowCapsule`**: `resolveSuspendedLayer`'s 32%
promotion (`canPromote = !hasForeground && index>=1 && rng.bool(0.32)`) flips one
suspended prop to `zLayer:"foreground"` (L6, z3, above z2 characters by design)
with blur 2, op ~0.4–0.65 and **character-blind x placement**. 913 is `scene:lab`,
not living. Arithmetic in `docs/phase-wp/WP-00-CENSUS.md`.

**The ruling that reshaped the plan (master, WP-00):** the fix —
`FOREGROUND_PROP_PROMOTION = false` — was consumed at `placeSuspended`'s **call
site**, demoting the returned `zLayer` *after* an untouched `resolveSuspendedLayer`,
**because the RNG draw count is part of a scene's identity.** Gating inside the
function would reshuffle every prop placed afterward. Master upgraded this from a
flagged deviation to "the correct design." **This is now the binding constraint on
WP-03:** any character-aware branch must consume identical draws on both paths or
the transcript golden fails — that failure is the constraint enforcing itself.

Also in WP-00: the `FurnitureDispatcher` TEMP `zIndex:9999` box deleted (rider,
labeled latent-furniture not-913); `sceneEngine.determinism.test.ts` (deep-equal
+ full 16-prop transcript golden for seed 3051192893) as the program's first test.

**WP-00b — the fixture.** Operator doctrine: *every feature ships a dedicated
fixture that renders end-to-end; installed ≠ shipped until the fixture renders.*
Built `915-fixture-scene-stress` (11 beats: 8 classic + 3 living-overlay) via an
offline seed search (`tools/build-915.mts`, 676 nonce candidates/beat) — because
**seeds are ids** (`bgSeed(episodeId|momentId)`), adversarial scenes are
*searchable* for free. 915 is now the program's permanent oracle: WP-01's no-op
baseline, WP-03's clearance proof, WP-04's taste brief.

**WP-00c — the program brief.** Recorded the operator's bar, the 915 verdict, and
the WP-04 split (below) verbatim in `docs/phase-wp/README.md`.

**WP-01 — z-contract.** `Z = {living:0, background:0, characters:2, foreground:3}`
exported from `@sa/core`, consumed by NarrativeStage. **Deviation from Rev A §4's
illustrative `background:1`, approved-by-evidence:** today L1.5/L2 are
`z-index:auto`, painting in the *same tier* as `0` below the auto-tier floor/grain;
`background:1` would lift props **above** the cardstock grain and strip the paper
texture off every prop — a visible change forbidden by a no-op cut. Floor/grain
documented as deliberately auto-tier. No-op verified: 915 re-rendered
beat-identical.

**WP-02 — pure-core extraction.** `SceneSpec` + `composeScene(variant,seed,ratio)`
in `@sa/core`, designed **slot-model-first** (per the 915 verdict below): the scene
recipe is the backend-agnostic contract WP-04a/04b and the future PixiJS backend
extend. Decisions moved out of React: the living→"void" remap, the zLayer
partition, per-variant geometry. **Acceptance met literally:** a no-DOM Node script
(`packages/core/tests/print-scene-spec.ts`) prints the full scene description for
any (variant, seed, ratio); `# 16 props · propVariant=lab · isLiving=false` is the
shipped artifact and the future PixiJS fixture generator. Prop grammar
single-sourced: `PROP_GRAMMAR` in worldProps (zero external importers) now derives
from core's `PROP_CLASS`; stale `animated-comic` header fixed. The brand/world
husk inventoried (3 zero-byte stubs + nature.tsx + a third grammar dup),
**recorded not deleted**, one targeted grep pending before any future delete.

---

## B. The 915 verdict and the WP-04 split (master's brief, recorded — still governs)

The 11-beat contact sheet made the gap legible. Master's verdict, condensed:

1. **Outdoor/garden work** — the only beats with real depth (sky→clouds→skyline→
   hills→props→floor). *Depth planes are the difference.*
2. **Indoor is a structural gap, not density** — cream void, furniture on an
   invisible floor, a city skyline ghosting through where a wall should be. No
   room. More props won't fix a naked canvas; indoor needs a room treatment.
3. **Living-as-full-bleed-scene is wrong** — character pasted on wallpaper. Living
   fields are **atmosphere layers, not scenes**: a scene is a *recipe of slots*
   (atmosphere → far → mid → floor → near), living primitives fill the atmosphere
   slot of *any* variant.
4. **9x16 is first-class** — the slice-crop discards ~half each scene; the upper
   third is dead canvas (scenes authored as a landscape band).

**Verdict: not yet at bar; the gap is compositional, not prop-count.** This split
**WP-04 into 04a (composition model: rooms, atmosphere slots, portrait layout —
engineering) and 04b (the art/taste pass, judged on the 915 re-render).** WP-02's
`SceneSpec.slots` was built to receive 04a.

---

## C. The WP-03 fork (THIS is what needs master's blessing)

Rev A §5 scoped WP-03 as one cut ("character anchors/band as engine inputs +
repulsion/clipping/saturation"). **Recon #7–#9 show it must split, and why is a
data-flow fact, not a preference:**

- The promotion lives in the engine (`placeSuspended`/`resolveSuspendedLayer`).
- To be character-aware it needs Rod's rect **in viewBox space** at that line.
- **The rect cannot reach the engine without new plumbing across three layers.**
  `buildScene(variant,seed,ratio)` has no character channel; `composeScene` has
  none to pass; `NarrativeStage` receives characters as **opaque `children`** and
  does not know their positions; `EnvironmentDispatcher` passes **only**
  `scene/seed/palette/opacity` and has zero knowledge of character layout
  (characters are dispatched by a *different* dispatcher). The speaker rect the FX
  side already computes (`settledCharacterRect` via `characterStatesAt`) lives in
  the episode layer and is never threaded to the stage.
- **Second mount site:** comic-slides `PanelCore` mounts NarrativeStage by a
  *different* path (`panel.characters` + `CharacterAdapter`, no `characterStatesAt`).
  So the band must be **optional at the stage** — the slides path computes none in
  03a and keeps working untouched.

**Proposed split (per the fork doctrine — surfaced with evidence, not chosen
silently):**

- **WP-03a — the band channel (pure, no-op by design).** Ship the
  canvas→viewBox **inverse transform** (mirror of WP-00's verified forward map;
  all datums now pinned — `getFloorY` incl. the −18 for 9x16, `VIEWPORT_H`
  matching STAGE_GEOMETRY, the `resolveCharacterAnchorPx`+`characterSizePx` rect)
  and a `characterBand` builder (a **union of rects** — recon #9 [C] confirms
  `characterStatesAt` returns a *map*, beats can carry several actors). Thread an
  **optional** `characterBand?` from EnvironmentDispatcher (computed from the
  *existing* episode-layer machinery) → NarrativeStage → composeScene → buildScene
  → placeSuspended. **Defaulted to `undefined` everywhere → identical behavior;
  promotion stays OFF; 915 stays pixel-identical** (same no-op proof as WP-01/02).
  Golden: the band for the three 915 promote beats maps to vb-rects that *contain*
  the would-promote prop's x — proving the channel is correct and **armed** before
  03b pulls the trigger. Reuses `@sa/core`'s existing `Rect` type (recon #9 [F] —
  no duplication). `getEnergyCenters(seed,w,h)` takes no band → the orbital pass's
  draws are **structurally** unperturbable (draw-neutrality guaranteed, not hoped).

- **WP-03b — character-aware promotion (the cut that moves pixels).** Flip the
  promotion to consume the band; when a would-promote prop's x lands in any band
  rect, apply the chosen cure (the §7-a A/B). Draw-neutrality (the WP-00 ruling)
  binds hard here. Judged on the three 915 promote beats, purpose-built for this:

  | beat | variant | would-promote prop | canvas pos | speaker rect |
  |---|---|---|---|---|
  | 01 | outdoor | BoomerangBanner blur2 op.47 | (217,1124) | left/md HEAD |
  | 02 | lab | WallPanel blur2 op.64 | (891,962) | right/lg HEAD |
  | 06 | factory | WorkflowCapsule blur2 op.65 | (441,1158) | center/md HEAD |

**Master's call requested:** bless the 03a/03b split (or rule it one cut), and
decide §7-a (below). I will not cut 03a until the split is blessed, since it
commits the program to a two-cut shape Rev A didn't specify.

---

## D. §7-a, reopened for decision (the A/B)

When a would-promote prop's x lands inside a character band rect:

- **Repulse** — slide x outside the band, **keep** the prop. Preserves near-plane
  depth; busier mid-band; risk of colliding with a second actor on multi-char beats.
- **Attenuate** — demote to background / floor opacity. Face dead-clear; depth
  flattens. (= today's WP-00 behavior, made *selective*.)

**WP Claude's engineering bias (not a vote):** repulse — the program is climbing
toward the bar on depth; attenuate is the blunt instrument WP-00 used and that we
are trying to retire. **Default absent a ruling:** build 03b with **both behind an
operator flag** (Rev A §7-a already anticipated this) so the operator picks on the
915 re-render. Master may simply confirm "both behind the flag."

---

## E. Challenges hit, and how the doctrine caught them (for master's confidence)

1. **The pill was misattributed twice** (SOW §3 + two prior teams). Seed replay —
   not more theory — convicted the real culprit. *Standing lesson #3 paid off; it
   caught the SOW's own author.*
2. **WP-02 verify FAILs on first run, three of them, all instructive:** (a) my
   verify mis-counted props — the SceneSpec JSON lists each prop twice (props +
   slot), so 32 `"kind"` hits = 16 props; the acceptance had **passed**. (b) the
   acceptance script, parked in `packages/core/scripts/`, was **outside the core TS
   project** and failed typed-lint — relocated to `tests/` (a lesson the recon-#3
   replay already taught by running from `/tmp`, and I re-learned). (c) a
   **pre-existing** `bubblePlacementUtils` complexity warning surfaced only because
   my new files invalidated the eslint cache — not WP's, flagged for the
   bubble-placement program. Fixups shipped as 02b.
3. **02b's rider FATALed correctly** — its static line-anchor (line 352) went stale
   when the **tail-aim cut** landed one commit between the lint run and the install.
   The fail-loud aborted rather than editing the wrong line. **02c removed the
   failure class:** the rider tool now **runs eslint itself at install time** and
   inserts at the live-reported line — or skips if the warning is gone. It skipped:
   the tail-aim refactor had *already* cured the complexity warning. No dead
   disable-comment in the tree.

**The throughline:** every no-op cut (WP-01, WP-02) proved itself by re-rendering
915 pixel-identical, and every fail-loud anchor aborted instead of guessing. The
program has not yet moved a pixel toward the bar — by design. WP-03b is the first
cut licensed to, and it moves them *toward* depth.

---

## F. Pending items (not blocking the WP-03 decision)

- **Commit hygiene:** HEAD has advanced through the WP cuts; confirm the WP-02 blob
  (sceneSpec.ts, parity test, relocated acceptance script, NarrativeStage, core
  index, worldProps, README) landed as a labeled commit, kept separate from
  `docs/phase-df/` (another program) and the `*.actions.json` render byproducts.
- **909 run1/run2 `magick compare`** (405,567 px / ~19.6% AE) — one operator
  sentence on what produced the two PNGs decides render-nondeterminism-ticket vs
  nothing. Owed to an earlier master flag.
- **914 closed** (benign): frontmatter `id:"906"`→`"914"` correction rode
  mislabeled into the WP-00b commit; recorded, not rewritten (pushed). Candidate LS
  lint: frontmatter id must match filename numeric prefix.
- **boЯ mirrored sprite text** on right-position beats (02/05/08): render-side
  auto-flip mirrors the legible "Rod" sweater. Real product defect on every
  right-position frame, **out of WP scope** (character/sticker pipeline) — recorded
  for master's assignment.

---

## G. §7-b/§7-c standing (unchanged from Rev A, recorded so master needn't reread)

- §7-b: pure core stays in `@sa/core` until WP-05 forces extraction (rule-of-three).
  WP-02 honored this.
- §7-c: prop-budget direction is a WP-04 taste call, deferred.

---

## H. Ledger forward

WP-03a (band channel, no-op) → WP-03b (character-aware promotion, the A/B, first
pixel movement) → WP-04a (composition model: rooms / atmosphere slots / portrait)
→ WP-04b (art pass, taste-gated on the 915 re-render). WP-05 (PixiJS spike) remains
out of this SOW's commitment. **Next concrete action on master's word:** cut WP-03a.
