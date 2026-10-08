---
sow: motion-elements
rev: a
n: 1
schema_rev: 16
created: 2026-07-28
updated: 2026-07-28
supersedes:
status: VOIDED
lifecycle: RECON
project: profrod-site
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 3fc9386
last_head_work_repo: 3fc9386
issue_first: true
ledger:
  - claim: engine-repo-identified-by-recon-not-assumption
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C /Users/riverar/repos/profrodai/sovereignagents/ducktyper remote -v | sed -n 1p  -> git@github.com:sovereignagents/ducktyper.git; git -C /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-ep01 rev-parse --git-common-dir  -> ducktyper/.git (the 14 sovereignagents-* siblings are WORKTREES of ducktyper, not repos); sovereign-agent is a DIFFERENT remote with no packages/ dir"
  - claim: named-transition-palette-has-four-members-and-no-wipe
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '221,233p' packages/core/src/compositionMath.ts  -> SwapEffectKind = smoke-puff | star-burst | sparkle | pop-rings; zero wipe/exit/morph members. Eraser wipe is therefore a NEW MECHANIC, not a reskin - charter section 3 item 3 asked for exactly this verification"
  - claim: motion-package-is-timing-math-not-an-element-palette
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '12,26p' packages/motion/src/index.ts  -> 8 easings + 4 interpolators + 1 spring, zero elements; grep -c -i 'linear' packages/motion/src/easing.ts  -> 0, confirming charter section 5's no-linear-easing law at the bytes"
  - claim: sa-brand-motifs-are-named-as-such-by-the-engine-itself
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '8,12p' packages/dynamics/src/shapes/index.ts  -> 'Brand biomorphic: blob (amoeba / kidney, Eames/Noguchi)' and 'Brand motifs: starburst, atomic_orbital, boomerang'. The engine's own taxonomy names Eames, matching visual-identity section 1's SA row - the keep-out list is cited, not judged"
  - claim: the-operators-kidney-is-the-blob-shape
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -n -i kidney packages/dynamics/src/shapes/blob.ts  -> :3 'Biomorphic blob - the mid-century amoeba, kidney, palette shape'; component form at packages/brand/src/primitives/RetroShapes.tsx:203 and packages/render-remotion/src/worldProps.tsx:1422, dispatched :3066"
  - claim: living-background-variant-slot-fails-OPEN-to-an-sa-starfield
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '50,55p' packages/brand-descriptor/src/schema.ts  -> LivingBgSchema.variant is NonEmpty (a STRING, not an enum; z.strictObject rejects unknown KEYS, never an unknown VALUE); sed -n '31,34p' packages/atmospherics/src/registry.ts  -> 'return REGISTRY[kind] ?? Starfield'. An unrecognised Prof Rod variant renders SA's starfield instead of throwing - against charter section 5's fail-closed law"
  - claim: drift-particle-union-is-closed-to-sa-motifs
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '29,45p' packages/atmospherics/src/primitives/DriftField.tsx  -> DriftShapeKind = kidney | sparkle | atomic_orbital | boomerang | circle | starburst, DEFAULT_MIX weights kidney and sparkle 2x. Its own header claims 'every brand motif can ride the same current'; the union contradicts the claim - only SA's motifs can"
  - claim: pose-inventory-delta-measured-five-of-eight-absent
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '37,47p' packages/assets/src/characters/ProfRodTypes.ts  -> 9 authorable poses, 6 of them speech/utility; against visual-identity section 5's 8 needed poses: 0 exact, 3 partial, 5 absent. grep -n 'rope-jump' packages/assets/src/characters/ProfRodRegistry.ts  -> :52 maps to _todoProfRodFallback with its 5 SVGs commented out at :26-30"
  - claim: a-classroom-whiteboard-variant-exists-but-is-fenced-from-meaning
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '1,33p' packages/episode-visuals/src/furniture/Whiteboard.tsx  -> :30 WhiteboardVariant = office | classroom, procedurally drawn, entrance easing :28; BUT :8-11 'Ambient means decorative, never doing pedagogical work - doodles MUST NOT spell out concepts'. Visual-identity section 4.1 wants the opposite, so the chalkboard SPLITS into an ambient field (precedent exists) and a meaning-carrying chalk diagram (new mechanic)"
  - claim: recon-was-read-only-in-the-foreign-lane
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> rev-parse --short HEAD  -> a749cf3f at the open and close of all 5 recon blocks (J0/K0, L0/M0, N0/P0, Q0/R0, S0/T0); git -C <ducktyper> status --short  -> exactly 2 UNTRACKED fixture files, pre-existing, no tracked file modified, no branch opened, no commit made by this stream"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# MOTION-ELEMENTS SOW-1 - the Prof Rod classroom element gap map

> **Created:** 2026-07-28 · **Last-updated:** 2026-07-28 · **Status:** FINDING
> Cites `ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md` and
> `brand/PROFROD-VISUAL-IDENTITY-v1.md` BY NAME - that citation is the receipt for both.
> Also binding here: `profrodai/RULING-004` (section 5, the element fence and the own-vocabulary
> rule) and `profrodai/RULING-005` (the launch surface and the LSE golden page).

**Recon ground:** the DuckTyper engine monorepo at
`/Users/riverar/repos/profrodai/sovereignagents/ducktyper`, remote
`git@github.com:sovereignagents/ducktyper.git`, pinned at **`a749cf3f`** (main). Located by
recon and verified with `rev-parse --show-toplevel`; never assumed. **Every `file:line` below
reads identically at `ducktyper@a749cf3f`** - the only dirty paths in that tree are two
pre-existing untracked fixtures under `packages/assets/public/episodes/`, neither of them cited.
This stream is READ-ONLY there per `profrodai/RULING-003 section 3`: no edit, no branch, no
commit. `work_repo: same-as-sow_repo` is therefore literally true - the engine is read ground,
not a work repo, and a SOW that named it as one would be claiming an authority this stream does
not hold.

## 0 - THE HEADLINE

**The engine gives Prof Rod its physics for free and almost none of its furniture.** Timing,
springs, ambient sine motion, sticker treatment and the transition scaffold are all brand-free
and portable at zero cost. Every named on-screen object in the library is Sovereign Agents'.
So the gap map is lopsided in a useful way: SHARED-RESKIN is a small bucket confined to
prop-free layers, and nearly every classroom element is MECHANIC-PORTABLE-PROP-NEW - the
mechanic exists, the prop must be drawn.

Three of the charter's own guesses were falsified by the bytes, and each falsification changes
a cost or a queue position. That is the return on reading rather than listing from memory
(charter section 1).

## 1 - THREE SEAMS RAISED, WITH LEANS (not resolved silently)

**Seam 1 - `RULING-004 section 5` post-dates the charter and narrows SHARED-RESKIN.** The
charter (2026-07-23, Sparring) defines SHARED-RESKIN as brand-agnostic mechanics re-rendered
with props swapped, and says "cheapest wins; find all of them." `RULING-004` (2026-07-27,
operator) rules that profrod.ai does not reuse SA's brand elements, drawing the line precisely:
construction is shared, props and register are distinct; the furniture changes, the
architecture does not. **Lean, applied throughout this map:** SHARED-RESKIN survives but is
restricted to genuinely **prop-free** layers. The moment an element puts an SA prop on screen it
is at minimum MECHANIC-PORTABLE-PROP-NEW. Every SHARED-RESKIN row below states what makes it
prop-free.

**Seam 2 - the three-bucket taxonomy cannot express a genuinely new mechanic.** Charter
section 2.3 lists three buckets; section 4 lists four (adding NEW). The seating brief mandates
exactly three, one per element. But section 5 explicitly contemplates an element needing a new
primitive, and under three buckets that element has no seat - MECHANIC-PORTABLE presumes the
mechanic exists. **Lean:** keep the three mandated buckets, and carry needs-new-primitive as the
**cost class `new-mechanic`**, which charter section 4 already names. No fourth bucket invented
by this stream. Every `new-mechanic` row is simultaneously a palette-extension request routing
to the DuckTyper Master per section 5.

**Seam 3 - `RULING-004 section 5` fence 1 removes most of Tier 2 from the engine queue
entirely.** It rules that a local primitives module in the site repo importing no engine code is
not element creation, needs no ratchet, and is not this stream's job. Several catalog elements
render only on the web. Putting them in an engine build order would misroute work that
`RULING-004 section 7` has already unfenced for the build stream. **Every row therefore carries
a surface verdict**, and the build order in section 6 covers the ENGINE queue only. This is the
finding most likely to shorten that queue.

The same fence binds this stream the other way, and it is taken: gap map, nothing else.

## 2 - THE GAP MAP

Buckets: **SR** = SHARED-RESKIN · **SAX** = SA-EXCLUSIVE · **MPN** = MECHANIC-PORTABLE-PROP-NEW.
Surface verdicts: **engine** (ratchet, DuckTyper Master sequences) · **site-local** (build
stream, no ratchet, `RULING-004 section 5`) · **both**.
All paths relative to `ducktyper@a749cf3f`. Descriptor slots from
`packages/brand-descriptor/src/schema.ts`.

### 2a - The prop-free floor (what every element gets free)

| name | prop (spec section 4) | bucket | primitive(s) at file:line | renders | tier | cost | descriptor slots |
|---|---|---|---|---|---|---|---|
| Element timing | — (no prop) | **SR** | `packages/motion/src/index.ts:13-20` (8 easings), `:23` (lerp/remap), `:25` (`analyticalSpring`) | all | 0 | **zero** - import as-is | none |
| Ambient idle motion | — (no prop) | **SR** | `packages/core/src/compositionMath.ts:237-241` (`AmbientMotion`), `:243-251` (`evaluateAmbientMotion`) | comic / card | 0 | **zero** | none |
| Sticker-cutout treatment | universe DNA, spec section 1 | **SR** | `packages/comic-primitives/src/index.ts:14` (`StickerWrapper`), `:35` (`seedRotation`) | all | 0 | **zero** | `palette:149` |
| Transition scaffold | — (no prop) | **SR** | `packages/comic-primitives/src/SwapEffect.tsx:296-317` - `color` is a PROP (`color = BRAND_PRIMARY` default), so the descriptor can supply Sweater Red | comic | 0 | **zero** | `palette:149` |

`RULING-004 section 5` names precisely these as shared construction. This floor is what makes
SHARED-RESKIN survivable under Seam 1.

### 2b - TIER 1 (EP-01 and the first Prof Rod HUD cards)

| name | prop (spec section 4) | bucket | primitive(s) at file:line | renders | tier | cost | descriptor slots |
|---|---|---|---|---|---|---|---|
| Chalk dust puff | 4.1 chalkboard | **SR** *(provisional)* | `compositionMath.ts:222` (`smoke-puff`, the DEFAULT at `:232`); `SwapEffect.tsx:313` -> `<SmokePuff>` | comic / card | 1 | **reskin — UNVERIFIED**: the `SmokePuff` component body is UNREAD. If it draws atomic geometry this is MPN/redraw | `palette:149` |
| Chalk line draw-on (concept diagram) | 4.1 chalkboard | **MPN** | no draw-on/stroke-reveal member exists: `compositionMath.ts:221-225`. Nearest precedent `Whiteboard.tsx:28` (entrance easing) is fenced from meaning at `:8-11` | comic | 1 | **new-mechanic** | `palette:149`, `fonts:150` |
| Chalkboard field (ambient) | 4.1 chalkboard | **MPN** | `episode-visuals/src/furniture/Whiteboard.tsx:30` — a `classroom` variant ALREADY EXISTS, procedural, SVG-free | comic | 1 | redraw | `palette:149` |
| Eraser wipe | 4.1 chalkboard | **MPN** | **none** — `compositionMath.ts:221-225` has four burst/puff members, zero wipe/exit/morph. Charter section 3 item 3 asked; answer is negative | transition | 1 | **new-mechanic** | `palette:149` |
| Chalk word write-on | 4.1 + 3 annotation face | **MPN** | timing floor only (`motion/src/index.ts:13-20`); word-level alignment source UNREAD (LLMaLS) | comic / card | 1 | **new-mechanic** | `fonts:150`, `palette:149` |
| Index card deal/flip | 4.4 index cards | **MPN** | `comic-primitives/src/index.ts:13` (`PanelLayout`) is the panel-entrance precedent | **site-local** + card | 1 | redraw | `palette:149` |
| Gold star award | 4.6 gold stars | **MPN** | mechanic `compositionMath.ts:224` (`sparkle`), `SwapEffect.tsx:309`; prop `dynamics/src/shapes/sparkle.ts:8-9` | card | 1 | **redraw** (see note) | `palette:149` (Golden Brass) |
| Red margin-rule draw | 4.2 red margin rule | **MPN** | timing floor only | **site-local** | 1 | redraw | `palette:149` |

**The gold-star correction.** The charter implies a cheap reskin. `sparkle.ts:8-9` fixes the
geometry at four long cardinal points plus four short diagonals — the point count is
**structural, not a parameter**; `:13` notes the 0.3–0.5 ratio "reads as a soft 8-point star,"
which is close enough to have tempted the call. It cannot produce a schoolroom five-point star.
**Redraw, not parameter change.** Also recorded: `sparkle` is NOT on the keep-out list —
`shapes/index.ts:11-12` classifies only blob, starburst, atomic_orbital and boomerang as brand
shapes, and `sparkle.ts:3-6` describes era-generic advertising idiom, which `RULING-004
section 5` fence 2 expressly permits.

**The chalk-dust correction.** The charter proposes a reskin "of an existing burst-class
element." Burst-class is SA-exclusive and radial (`starburst.ts:15-17`: always outlined, never
filled). But `smoke-puff` is the palette's own default and is not a brand motif, so the cheap
path exists — just not the one named.

### 2c - TIER 2 (site build and episode archive)

| name | prop (spec section 4) | bucket | primitive(s) at file:line | renders | tier | cost | descriptor slots |
|---|---|---|---|---|---|---|---|
| Filmstrip advance | 4.3 filmstrip | **MPN** | timing floor `motion/src/index.ts:13-20` | **site-local** | 2 | redraw | `palette:149` |
| Projector flicker & cone | 4.3 filmstrip | **MPN** | `compositionMath.ts:237-241` (`opacity` ambient) | **site-local** | 2 | redraw | `palette:149` |
| Page turn | 4.5 graph paper / notebook | **MPN** | timing floor | **site-local** | 2 | redraw | `palette:149` |
| Pointer-stick tap | section 5 character | **MPN** | `compositionMath.ts:224` + a pose (absent, section 4) | comic | 2 | redraw + **pose** | `palette:149` |
| Graph-paper draw-in | 4.5 graph paper | **MPN** | `FormatEntrySchema:62` exposes `gridOpacity` — a grid slot already exists | **site-local** | 2 | redraw | `formats:167` (`gridOpacity:62`) |
| Pennant wave | 4.8 pennants | **MPN** | `compositionMath.ts:237-241` (`rotate`, sine), `:243-251` | **both** | 2 | redraw | `palette:149` |
| Report-card stamp | 4.7 report card | **MPN** | timing floor (`easeOutBack:54` fits a settle) | **both** | 2 | redraw | `palette:149`, `fonts:150` |
| Halftone dissolve | 4.9 halftone | **MPN** | none found | **site-local** | 2 | **new-mechanic** | `palette:149` |
| Chalk-mote drift | 4.1 chalkboard | **MPN** | `DriftField.tsx:29-35` — union CLOSED to six SA-motif kinds | comic | 2 | **new-mechanic** (union extension) | `livingBg:50-55` |

### 2d - TIER 3 (deferred; assessed, not priced in detail)

School-bell ring (16, audio-paired — `packages/assets/public/audio/sfx/` exists, unread),
slide-carousel clunk (17), chalk ghosting (18 — pairs with the eraser wipe and should be
specified with it, not after), filmstrip countdown leader (19), due-date card slot (20). All
**MPN**; none blocks EP-01.

### 2e - The SA library as found (charter section 2a enumeration)

| element | at file:line | bucket | disposition |
|---|---|---|---|
| Starburst — the operator's "atomic burst" | `dynamics/src/shapes/starburst.ts`; classified `shapes/index.ts:12` | **SAX** | stays home |
| Atomic orbital | `dynamics/src/shapes/atomic-orbital.ts`; `index.ts:12` | **SAX** | **REMOVED, not replaced** (spec section 4; `RULING-004 section 5` table) |
| Boomerang | `dynamics/src/shapes/boomerang.ts`; `index.ts:12` | **SAX** | stays home (Eames curves) |
| Blob / kidney | `dynamics/src/shapes/blob.ts:3,:33`; `index.ts:11`; `RetroShapes.tsx:203`; `worldProps.tsx:1422,:3066` | **SAX** | stays home |
| Molecule | `dynamics/src/shapes/molecule.ts` | **SAX** | atomic-industry prop |
| Orbital cluster | `atmospherics/src/primitives/OrbitalCluster.tsx:46` | **SAX** | orbital badge |
| Orbiting satellites | `atmospherics/src/primitives/OrbitingSatellites.tsx:45` | **SAX** | satellite-era panels |
| Boomerang field | `atmospherics/src/primitives/BoomerangField.tsx:32` | **SAX** | stays home |
| Starfield | `atmospherics/src/primitives/Starfield.tsx:42` | **SAX** | the fail-open default (section 5) |
| Diamond wave lattice, gradient/marble atmosphere, infinity dance, weather field, drift field | `atmospherics/src/registry.ts:17-28` | **SAX** | living-background set; none is a classroom prop |

## 3 - THE SA-EXCLUSIVE KEEP-OUT LIST (charter section 4, closing section 1)

**Nobody re-skins one of these by accident.** Prop level, from the corpus:

| keep-out | source | disposition |
|---|---|---|
| Atomic orbitals as primary iconography | visual-identity section 4 "Motifs Prof Rod does NOT use"; `RULING-004 section 5` table | **REMOVED, not replaced**; permitted only in cross-brand pointer blocks |
| Starburst, molecule, boomerang, blob/kidney | visual-identity section 1 SA row; corroborated by `shapes/index.ts:11-12` naming them "Brand motifs" / "Brand biomorphic ... Eames/Noguchi" | stay home |
| Orbital badges, teal structural panels, satellite panels, chunky machinery | visual-identity section 1 SA row | the workshop's furniture |
| Transmutation circles, alchemy glyphs | visual-identity section 4 | AIPE's; only where Quackster is |
| Atomic Orange, Retro Teal as layout accents | visual-identity section 2 (DEMOTED) | cross-brand blocks and character bodies only |
| Gradient meshes, cool-blue neutrality, pixel art, 3D, photorealism | visual-identity section 4 | universe-wide |

The strength of this list is that the engine's own taxonomy agrees with the spec: `index.ts:11`
names **Eames**, the exact term visual-identity section 1 uses for SA. These rows are cited, not
judged.

## 4 - THE POSE-INVENTORY DELTA (charter section 4, closing section 2)

Source of truth `packages/assets/src/characters/ProfRodTypes.ts:37-47` (9 authorable poses) and
`ProfRodRegistry.ts:39-52` (mapped-type registry). Poses ride the pose-library backlog, not the
element pipeline.

| needed (visual-identity section 5) | status | nearest existing | note |
|---|---|---|---|
| at-the-board (pointing) | **PARTIAL** | `pointing` (`ProfRodRegistry.ts:41`) | reads at-a-board only with a board in frame; perceptual, operator's eyes |
| presenting-toward (gesturing) | **PARTIAL** | `pointing` / `poking` (`:44`) | same asset serving two spec poses |
| small celebration | **PARTIAL** | `thumbs-up` (`:43`) | spec says earnest, not hype — `thumbs-up` may read hype; operator's verdict |
| chalk-in-hand (writing) | **ABSENT** | `typing` (`:42`) is keyboard, wrong prop | the signature teaching pose |
| lectern | **ABSENT** | — | |
| book-stack (carrying) | **ABSENT** | — | |
| seated-reading | **ABSENT** | — | |
| thinking (hand to chin) | **ABSENT** | — | |

**Delta: 8 needed, 0 exact, 3 partial, 5 absent.** Of the 9 existing poses, 6 are speech/utility
(`default`, `mouth-closed|mid|wide`, plus 4 directional keys at `:49-51`).

Two structural facts the build must respect:

- **Pose addition fails closed.** `PROFROD_ASSETS` and `PROFROD_ALT_TEXTS` are mapped types over
  `ProfRodVariant` (`ProfRodRegistry.ts:39`, `:55`), and `ProfRodTypes.ts:31-33` names
  `PROFROD_POSES` the single source of truth from which the registry and
  `profrodVariantGuard.ts`'s `KNOWN_VARIANTS` derive. Add a pose without art and alt-text and it
  will not typecheck. Derive, never mirror.
- **`rope-jump` is a live hole, not mine.** Declared authorable at `ProfRodTypes.ts:46`, mapped
  to `_todoProfRodFallback` at `ProfRodRegistry.ts:52`, its five SVGs commented out at `:26-30`.
  Recorded for the DuckTyper Master.

## 5 - CROSS-LANE REQUESTS TO THE DUCKTYPER MASTER (filed as rows; none actioned here)

Under charter section 5's closed-palette law and fail-closed descriptor law. **Items 1-3 are
prerequisites: until they land, no Prof Rod element renders fail-closed**, and 3 is a live
brand-leak path.

1. **A wipe/exit primitive** for `SwapEffectKind` (`compositionMath.ts:221-225`) — blocks the
   eraser wipe, the transition the spec calls THE Prof Rod move.
2. **A brand parameter on `getSwapEffect()`** (`compositionMath.ts:227-233`) — selection is
   regex-on-emotion with hardcoded returns, including `:231` `/teaching|explain|present/ ->
   pop-rings`. The teaching register already routes, but no descriptor can override it.
3. **Enum-validate `LivingBgSchema.variant`** (`schema.ts:50-52`) or make
   `registry.ts:33` throw — today an unrecognised Prof Rod variant silently renders SA's
   `Starfield` on a classroom surface. Charter section 5 says a missing slot throws; this one
   substitutes.
4. **A classroom member for `AtmosphericPalette`** (`atmospherics/src/types.ts`, closed union of
   five: atomic, solar_radiance, blueprint, midcentury, lounge).
5. **Classroom members for `DriftShapeKind`** (`DriftField.tsx:29-35`) — chalk motes.

**Recorded, not requested (circle of control, another Master's lane):** `shapes/types.ts:3` says
"the four concrete shape kinds" while `:12-22` imports eleven — a stale comment. `Whiteboard.tsx:28`
uses Remotion's `Easing.bezier` with a comment approximating `easeOutQuint` rather than importing
`@sa/motion`'s named easing — a small drift from the closed-palette law. `assets/src/assets/rod/`
holds Prof Rod's art while `ProfRodTypes.ts:6-8` reserves the id `rod` for the human video
character — a latent collision.

## 6 - RECOMMENDED BUILD ORDER (ENGINE queue only — INPUT to sequencing, never an override)

Charter section 5's ratchet governs: element CREATION is engine work, earned by shipped content,
sequenced by the DuckTyper Master. This order is input. Site-local rows (section 2, surface
verdict `site-local`) are the build stream's under `RULING-004 section 7` and are deliberately
absent.

**Two queues, not one contradiction.** Charter section 4 orders by needed-by-EP-01;
`RULING-005 section 2` puts LSE-first sequencing on `/teaching/caio/lse-2026`. Fence 1
reconciles them: LSE-first governs the SITE queue, EP-01 governs the ENGINE queue. This order
covers only the second.

0. **The three descriptor prerequisites** (section 5 items 1-3, cheapest first: 3, then 2, then
   1). Item 3 is a brand-leak fix and should not wait on element work.
1. **Chalk dust puff** — MPN, mechanic is the palette default, colour already a prop. Cheapest
   Tier-1 with EP-01 need. *(Confirm `SmokePuff`'s body first — see section 7.)*
2. **Gold star** — MPN/redraw on the `sparkle` mechanic. Ceremonial rule applies: earned marks
   only, never decoration.
3. **Chalkboard field (ambient)** — MPN/redraw with a real precedent at `Whiteboard.tsx:30`.
4. **Chalk line draw-on (concept diagram)** — new-mechanic, and the signature reveal the
   five-beat structure wants. Most valuable, third-most expensive.
5. **Chalk word write-on** — new-mechanic, gated on the word-level alignment source.
6. **Eraser wipe (+ chalk ghosting, specified together)** — new-mechanic and the largest item.

**The premise this order rests on, stated as a fork rather than assumed:** the charter orders by
"needed for EP-01," and **whether Prof Rod appears in EP-01 is UNREAD by this stream.** A
`sovereignagents-ep01` worktree exists, and upstream doctrine puts EP-01 above everything — but
if EP-01 is a Sovereign Agents episode without Prof Rod, then *no* row above is EP-01-blocking
and the whole engine queue drops behind the site queue. **Lean:** treat the order as correct
*conditional on* Prof Rod appearing in EP-01, and resolve the condition before any build request
leaves the lane. Filed for the PROFROD Master and Sparring.

## 7 - WHAT IS UNREAD (named, never guessed)

- `SmokePuff`, `StarBurst`, `SparkleEffect`, `PopRings` component bodies in
  `SwapEffect.tsx` (dispatch read at `:296-317`; bodies not). Fixes four Tier-1 cost classes and
  the one provisional bucket in this map.
- Prof Rod's presence in EP-01 (section 6's premise).
- The word-level voice-alignment surface the chalk write-on would sync to.
- `episode-visuals`' "native diagram primitives" — named in `Whiteboard.tsx:10` as the things
  that legitimately carry meaning; likely the true parent of the chalk diagram.
- `packages/assets/public/audio/sfx/` for Tier-3 item 16.

## 8 - GOVERNANCE NOTE (governance-docs-first, CLAUDE.md section 13)

**All eight governance documents are CURRENT at Rev 16, verified off disk** - the four
`authoring/*SKILL.md` at `:28` and the four `roles/BOOT-*.md`, against
`claude-md/CLAUDE.md:29` (`Rev 16, 2026-07-22`). `sow-lint 0.11.0` grades them first and passes
all eight. `schema_rev: 16` is therefore authored against a live schema.

**This section previously said the opposite, and the retraction is the lesson.** A draft of this
SOW recorded the four skills as STALE at Rev 15 and told the PROFROD Master they owed a re-sync.
That was FALSE: the Rev-15 headers were read from the read-only project-context copies supplied
at this stream's boot, never off disk. The live headers say Rev 16 and carry a fold the snapshot
lacks (`sow-authoring-SKILL.md:28`, the `seat:` field, per the seat-definition ruling). A
context copy of a governance document is an INSTRUMENT; the landed file is the GROUND -
`roles/BOOT-SPARRING.md:3` states that rule in the very corpus the claim was aimed at.

Two things worth banking rather than tidying away. **The gate fired and did its job:** the
governance block is graded BEFORE the target file, so the linter reported the eight docs current
in the same run that passed this SOW, which is what exposed the contradiction - and it fired
while the file was still uncommitted, the cheapest possible moment. **And the correction was
made against bytes, not against the linter:** two instruments disagreed (snapshot said 15,
linter said 16) and neither was trusted until `grep -n "Teaches CLAUDE.md Rev"` was run on the
live headers, because a linter mis-grading its own corpus would have been the larger finding.
Verified consequence of the same read: `seat:` is multi-seat-only (`:49`, `:179`) and is
correctly OMITTED here; `FINDING` is a RESTING status under the Rev 16 terminal-state rule
(`CLAUDE.md:403-410`), which this chain's last SOW at a committed pause requires.

Fleet-wide docs are not this stream's to edit; nothing here asks the Master for one.

## 9 - RESUME POINTER

A fresh Claude resumes by: pinning `ducktyper` at `a749cf3f` (or re-pinning and re-verifying
every cited line if it has moved — a line number without its SHA is unverifiable); reading
section 7's five unreads, `SwapEffect.tsx` bodies first; then hardening the one provisional
bucket in section 2b. **No element work.** The ratchet holds: this stream assesses, the
DuckTyper Master sequences, and the operator's eyes are the verdict on every frame that
eventually renders.

**Channel audit: all decisions and ruling-requests this session are filed in this SOW chain:
yes.** The three seams (section 1), the three cross-lane requests (section 5), the EP-01
premise fork (section 6) and the skill-staleness note (section 8) are all here, not in chat.

MOTION-ELEMENTS-SOW-1 · gap map assessed from bytes at `ducktyper@a749cf3f`, 2026-07-28

---

## TOMBSTONE (2026-07-28, PROFROD Master) - VOIDED AS AN ARTIFACT; ITS FINDINGS ARE NOT VOIDED

**This file was never filed by its stream.** It was written as UNCOMMITTED WORKING FILES in the
corpus's primary checkout and was relocated, committed, merged and pushed by the **PROFROD
Master** at block `PM-RECOVER-21`, on the mistaken assumption that untracked files in a checkout
were a finished artifact. `CLAUDE.md §SOW-COMMIT` reserves that act to the stream. The `§8`
retraction visible above at `63894c8` is this document's drafting seat correcting a section the
Master had already published on its behalf.

**Consequences, recorded rather than absorbed:** it caused a second `n: 1` in this stream
directory, it fenced two sessions on an identity question neither created, and it placed a stream
document on trunk.

**Disposition, ruled at `profrodai/RULING-008`:**
- **The stream's SOW-1 is `MOTION-ELEMENTS-SOW-1-engine-element-gap-map.md`.** This file is not a
  member of the chain and never was; its `n: 1` is void, not live.
- **The bytes stay.** Append-don't-revert: a future reader should find the incident, not a clean
  slate.
- **The FINDINGS here are NOT withdrawn.** Three carry forward into `MOTION-ELEMENTS-SOW-2` with
  citation: the `RULING-004 §5` narrowing of SHARED-RESKIN to prop-free layers; the site-local vs
  engine surface verdict that SHORTENS the engine queue; and the EP-01 premise fork.
- **No criticism attaches to the seat that drafted this.** Its work was good and in three
  respects sharper than the surviving map's. The error was the Master's.

**Do not cite this file as a filed SOW.** Cite the engine gap map, or `RULING-008`.
