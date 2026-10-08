---
sow: motion-elements
project: profrod-site
rev: a
n: 1
schema_rev: 16
created: 2026-07-28
updated: 2026-07-28
supersedes:
status: FINDING
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 15cc893
last_head_work_repo: 15cc893
issue_first: true
ledger:
  - claim: engine-ground-located-and-pinned
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C /Users/riverar/repos/profrodai/sovereignagents/ducktyper rev-parse --show-toplevel --git-common-dir HEAD -> own .git plus a749cf3f96d315dfb21dd6d654f1fcb932f2022c; git -C same status --short -> two UNTRACKED fixture .ir.json only, zero tracked modifications (ME-RECON-04 [2][6])"
  - claim: twelve-sibling-dirs-are-worktrees-not-repos
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-ep01 rev-parse --git-common-dir -> .../ducktyper/.git; git -C .../ducktyper worktree list -> enumerates all twelve plus worktrees/assets (ME-READ-03 [3][5])"
  - claim: sa-element-inventory-enumerated
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/atmospherics/src/primitives/index.ts -> 10 named exports at lines 3-14; show a749cf3f:packages/brand/src/primitives/RetroShapes.tsx | sed -n '84p;177p;203p;256p;369p;385p;399p;407p' -> the 8 static brand components; show a749cf3f:packages/dynamics/src/shapes/index.ts | sed -n '65p;74p;77p;80p;83p;86p;89p' -> the 7 brand-native geometry exports"
  - claim: motion-vocabulary-is-distributed-not-a-registry
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/episode-visuals/src/diagrams/DiagramPrimitive.ts | sed -n '29p' -> DiagramPhase build reveal hold unbuild; show a749cf3f:packages/episode-visuals/src/kinetics/motionHooks.ts | sed -n '69p;110p' -> useStaggerBlur and useImpact; show a749cf3f:packages/episode-visuals/src/infographics/discovery.manifest.json -> 10 registered primitives, audit fails on either gap"
  - claim: no-wipe-or-exit-primitive-exists
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -rn 'panelWipe|MOTION_PRIMITIVE|MotionPrimitive|emphasisPulse' packages --include=*.ts --include=*.tsx -> zero definition sites; packages/motion/src is 4 files whose entire export surface is 8 easings plus analyticalSpring plus 4 interpolation helpers (ME-RECON-05 [6], ME-RECON-06 [2])"
  - claim: descriptor-carries-motion-and-chrome-slots
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/brand-descriptor/src/schema.ts | sed -n '55,95p' -> FormatEntrySchema with motion NonEmpty and gridOpacity and livingBg, then ChromeElementSchema with its component and svg arms"
  - claim: shared-diagram-module-hardcodes-brand-values
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/episode-visuals/src/diagrams/stickers.ts | sed -n '21p' -> INK is the literal #2A2520; show a749cf3f:packages/episode-visuals/src/diagrams/diagramGrammar.tsx | sed -n '14p' -> DISPLAY_FONT is the literal Space Grotesk string. Neither resolves through the descriptor."
  - claim: profrod-already-rendered-by-the-engine
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> show a749cf3f:packages/render-remotion/src/profrodVariantGuard.ts | sed -n '52p;64p;71p' -> toProfRodVariant, isProfRodVariant, listProfRodVariants; show a749cf3f:packages/render-remotion/src/RemotionRod.tsx | sed -n '24p' -> the RemotionRod component"
  - claim: no-sa-descriptor-instance-on-disk-under-packages
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "/usr/bin/find packages -name '*.brand.*' -o -name brands -type d -not -path '*/node_modules/*' -> EMPTY (ME-RECON-07 [9]). The schema was read; no instance was located, so no slot occupancy is claimed."
requested_by: "unknown - pre-schema prose"
resolved_by: "ruling: 008"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,resolved_by"
---

# SOW 1 — MOTION-ELEMENTS · the engine element gap map

**Created:** 2026-07-28 · **Last-updated:** 2026-07-28 · **Status:** `FINDING`

> Filed under `ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md` (my charter, read
> to EOF, 76 lines) against `brand/PROFROD-VISUAL-IDENTITY-v1.md` (the classroom
> vocabulary, read to EOF, 95 lines). Citing both by name is the receipt for both
> (charter §6). Scope-bound by `profrodai/RULING-004 §5` fence three (gap map, nothing
> else) and located by `profrodai/RULING-006 §1-§2` (one worktree, none in read-only
> ground).

**A verified OBSERVATION is not a landed change.** Nothing was built, no animation was
written, and no byte was changed in any repo but this one.

---

## 0 — THE GROUND, AND THE STATE IT IS TRUE AGAINST

**Recon ground:** the DuckTyper engine monorepo at
`/Users/riverar/repos/profrodai/sovereignagents/ducktyper`, remote
`git@github.com:sovereignagents/ducktyper.git`, located BY RECON and verified with
`rev-parse --show-toplevel` (never assumed). **`main` at `a749cf3f`, dated 2026-07-24.**
Working tree carries two UNTRACKED fixture `.ir.json` files and zero tracked
modifications, so every byte cited below is exactly what `a749cf3f` describes.

**No worktree was taken there** and nothing was written — `profrodai/RULING-003 §3` and
`RULING-006 §1`'s read-only row, which is a fence and not an optimisation.

**Twelve `sovereignagents-*` sibling directories are linked worktrees of this one repo,
not twelve repos** — proven, because pattern-matching on directory names offered
fourteen plausible wrong grounds. `sovereign-agent` (singular) is a genuinely separate
repo on a different remote and is NOT the engine.

**Boundary of this map, stated so it is not over-read:** those worktrees sit on live
feature branches (`feat/sb-bubble-motion`, `feat/editorial-design-density-matrix`,
`feat/d2-watcher-voice`) whose names suggest motion work that may not be merged. **This
map is true at `a749cf3f` and says nothing about unmerged branches.**

**Read depth, honestly:** export-surface reads (`grep -n`) at `file:line` for the
inventory; `brand-descriptor/src/schema.ts` lines 1-130 read as prose; one
`discovery.md` read in full as a sample of the vocabulary contract. **No component was
read in full.** Where that limits a verdict, the row says so.

---

## 1 — THE CHARTER PREMISE, CORRECTED AGAINST BYTES (self-correction, twice over)

Charter §2(2b) directs me to confirm "the closed motion-primitive palette itself (named
entrances, exits, emphasis pulses, morphs)". **No such single registry exists.** That is
`CLAUDE.md §3` charter-cause-is-an-instrument: the stated problem is real, the stated
shape of the answer was a hypothesis, and the executing stream grounds it.

**I also over-corrected mid-recon and am recording that too**, rather than filing only
the corrected version. At `ME-RECON-05` I read `packages/motion/src` — four files, whose
entire surface is eight easing curves, `analyticalSpring`, and four interpolation
helpers — and concluded no named vocabulary existed. `ME-RECON-06` and `-07` falsified
that. Absence at one read depth is not absence.

**What actually exists is a four-layer architecture with a distributed but genuinely
named and ENFORCED vocabulary:**

| layer | what it holds | cite |
|---|---|---|
| phase vocabulary | `DiagramPhase = build \| reveal \| hold \| unbuild` | `episode-visuals/src/diagrams/DiagramPrimitive.ts:29` |
| kinetics hooks | `useStaggerBlur`, `useImpact` | `episode-visuals/src/kinetics/motionHooks.ts:69`, `:110` |
| emphasis presets | `AttentionPreset`, `attention()` | `episode-visuals/src/diagrams/helpers/attention.ts:42`, `:190` |
| maths | 8 easings, `analyticalSpring` | `motion/src/easing.ts:32-96`; `motion/src/spring.ts:33` |

**The enforcement is stronger than a registry would be.** Every viz primitive must carry
a sibling `discovery.md` declaring what it is, when NOT to reach for it, and its params;
`infographics/discovery.manifest.json` is the authoritative list of ten and its
`$comment` states the audit **fails on either gap**. That is the closed-palette law with
a working gate, and a new element joins by joining it.

`grep` also returns **no `linear` easing export** in `motion/src/easing.ts` — the
doctrine's no-linear-easing rule is mechanically consistent with the bytes at that file.

**`lint-moments` was a false lead, recorded because the falsification is the useful
part:** its exports are `levenshtein`, `formatVocabulary`, `lintMoments` against a
`DailyVideoSchema` (`lint-moments/src/lint.mjs:21-93`). Its "moments" are content beats,
not animations. The package name implied a motion registry; the bytes disagreed.

---

## 2 — THE GAP MAP

Columns per charter §4. Buckets per my seating orders and charter §2.3: exactly one of
**SHARED-RESKIN / SA-EXCLUSIVE / MECHANIC-PORTABLE-PROP-NEW** — with the fourth-bucket
question raised in §6.1 rather than resolved by me.

`descriptor slots` names **engine-surface** slots only (HUD cards, comics).
**Site surfaces consume none:** `sovereignagents/RULING-090` re-scoped the descriptor
and `profrodai/RULING-004 §6` implements tokens directly as site tokens. Slot names are
read from the SCHEMA; **no SA descriptor instance was located on disk**, so no occupancy
is claimed.

### TIER 1 — needed for EP-01 and the first Prof Rod HUD cards

| # | name | prop §4 | bucket | primitive(s) at file:line | renders | cost | descriptor slots |
|---|---|---|---|---|---|---|---|
| 1 | Chalk line draw-on | §4.1 chalkboard | MECHANIC-PORTABLE-PROP-NEW | `DiagramPhase` build->reveal `episode-visuals/src/diagrams/DiagramPrimitive.ts:29`; `DiagramEdge` `diagrams/diagramGrammar.tsx:42`; nearest existing prop `furniture/Whiteboard.tsx` | comic, card | redraw | `palette`, `fonts` |
| 2 | Chalk dust puff | §4.1 chalkboard | MECHANIC-PORTABLE-PROP-NEW | `attention()` `diagrams/helpers/attention.ts:190`; `AttentionPreset` `:42`; `useImpact` `kinetics/motionHooks.ts:110` | comic, card | redraw | `palette` |
| 3 | **Eraser wipe** | §4.1 chalkboard | **NO BUCKET FITS — palette-extension request, §6.1** | none. Nearest is `DiagramPhase` `unbuild` `DiagramPrimitive.ts:29`, which is a diagram teardown, not a frame transition | transition | new-mechanic | UNKNOWN |
| 4 | Chalk word write-on | §4.1 chalkboard | MECHANIC-PORTABLE-PROP-NEW | `useStaggerBlur` `kinetics/motionHooks.ts:69` via `BulletReveal` `infographics/primitives.tsx:235`, alias `:1383` | card | redraw | `fonts` (annotation face is an OPEN FORK) |
| 5 | Index card deal/flip | §4.4 index cards | MECHANIC-PORTABLE-PROP-NEW | `StickyNotes` entranceFrame/entranceDuration `furniture/StickyNotes.tsx:56-62`; `LocationCard` scale-spring + tilt `infographics/primitives.tsx:754` | card, site | redraw | `roles.accent`, `palette` |
| 6 | Gold star award | §4.6 gold stars | MECHANIC-PORTABLE-PROP-NEW | `useImpact` `motionHooks.ts:110` — **REGISTER CONFLICT, §6.3**; nearest prop `Sparkle` `dynamics/src/shapes/index.ts:89` is a 4-point sparkle, not a 5-point school star | card, site | redraw | `palette` (Golden Brass) |
| 7 | **Red margin-rule draw** | §4.2 red margin rule | **SHARED-RESKIN** | `AccentBar` `infographics/primitives.tsx:60`; `Hairline` `:136`; `HAIRLINE` const `diagrams/stickers.ts:25` | card, site | **reskin — cheapest Tier 1** | `roles.accent` |

### TIER 2 — site build and episode archive (assessed at lower depth; labelled)

| # | name | prop §4 | bucket | primitive(s) at file:line | renders | cost | descriptor slots |
|---|---|---|---|---|---|---|---|
| 8 | Filmstrip advance | §4.3 filmstrip | MECHANIC-PORTABLE-PROP-NEW [LOW-DEPTH] | `ChromeElementSchema` svg arm + `spinRps` `brand-descriptor/src/schema.ts:76-95` | site, card | redraw | `chrome` |
| 9 | Projector flicker & light cone | §4.3 filmstrip | UNASSESSED | candidate `GradientAtmosphere` `atmospherics/src/primitives/GradientAtmosphere.tsx:39` — unverified | site | UNKNOWN | `formats.livingBg` |
| 10 | **Page turn** | **NO §4 PROP — see §6.4** | HELD | not assessed | site | UNKNOWN | UNKNOWN |
| 11 | **Pointer-stick tap** | **NO §4 PROP — character §5 — see §6.4** | HELD | not assessed | comic, card | UNKNOWN | UNKNOWN |
| 12 | Graph-paper draw-in | §4.5 graph paper | MECHANIC-PORTABLE-PROP-NEW | SA analogue `brand/src/primitives/SovereignGrid.tsx` is SA-EXCLUSIVE; `formats.gridOpacity` `schema.ts:63` is the live knob | site, card | redraw | `formats.gridOpacity` |
| 13 | Pennant wave | §4.8 pennants | MECHANIC-PORTABLE-PROP-NEW [LOW-DEPTH] | idle-class; nearest `BoomerangField` `atmospherics/src/primitives/index.ts:6` | site | redraw | `chrome` |
| 14 | Report-card stamp | §4.7 report card | MECHANIC-PORTABLE-PROP-NEW | `KeyValueGrid` `infographics/primitives.tsx:1005`; `ValueCounter` `:458`, alias `:1382` | card | redraw | `roles`, `fonts` |
| 15 | Halftone dissolve | §4.9 halftone | UNASSESSED — likely new-mechanic | **no halftone treatment found on any surface read** | site | UNKNOWN | UNKNOWN |

### TIER 3 — recorded, deliberately UNASSESSED

16 school-bell ring · 17 slide-carousel clunk · 18 chalk ghosting · 19 filmstrip
countdown leader · 20 due-date card slot. The charter defers these until the ratchet
earns them; assessing them now would be reading past the deliverable.

---

## 3 — THE SA-EXCLUSIVE KEEP-OUT LIST

Named so nobody reskins one by accident (charter §2.3).

**Ruled out by `profrodai/RULING-004 §5` and visual spec §4 — REMOVED, not replaced:**
`AtomicOrbital` (`brand/src/primitives/RetroShapes.tsx:256`; geometry
`dynamics/src/shapes/atomic-orbital.ts`; registry `shapes/index.ts:65`).

**The orbital family, same ground:** `OrbitingSatellites`
(`atmospherics/src/primitives/index.ts:8`), `OrbitalCluster` (`:4`), `AtomicTree` and
`OrbitalCloud` (`brand/src/primitives/world/index.ts:37`), `AtomicDecoration`
(`brand/src/compositions/AtomicDecoration.tsx`), and **`atomicOrbitalPath`
(`episode-visuals/src/diagrams/stickers.ts:136`)** — the last is SA badge geometry
sitting inside a SHARED diagram module, which is why it is listed rather than assumed
absent.

**The workshop's own industry props:** `SpaceRing` (`RetroShapes.tsx:407`),
`RadarSweep.tsx`, `SovereignGrid.tsx`, `BlueprintNodes.tsx`, `HardwareGlyphs.tsx`,
`ClawChevron.tsx`, plus `RemotionRadar.tsx` and `RemotionGrid.tsx`.

**Brand marks:** `RetroLogo.tsx`, `RetroSeal.tsx`.

**`KidneyShape` — flagged, not buried.** It stays out, but **on different and weaker
grounds than the orbital**, and the difference matters to anyone using this list.
`blob.ts:3` names it the mid-century amoeba/kidney/palette shape (Eames/Noguchi), which
`RULING-004 §5` puts under *shared construction* — the universe DNA both properties
keep. The visual spec's do-not-use list names orbitals and alchemy glyphs, **not the
kidney**. It does not travel to Prof Rod because it is **absent from the classroom's nine
motifs**, not because it is SA's badge. Same verdict, different strength; a future
operator ruling could admit it without disturbing the orbital fence. Its live cites:
`RetroShapes.tsx:203`, `shapes/index.ts:74`, and `blobPath` `stickers.ts:74`.

---

## 4 — THE POSE-INVENTORY DELTA (PARTIAL — the gap is named, not smoothed)

**Prof Rod is already a first-class character in the engine.** This changes the section's
shape: it is a delta against an existing roster, not a from-zero build.

Landed: `profrodVariantGuard.ts` — `toProfRodVariant`:52, `isProfRodVariant`:64,
`listProfRodVariants`:71, with a compiler wall (`DF-02`) against unauthored variants at
`:34-35`. `RemotionRod.tsx:24` renders it. Assets exist at
`packages/assets/src/assets/rod` and `packages/assets/src/characters`.

**THE ROSTER ITSELF IS UNREAD, AND NO DELTA IS CLAIMED.** My grep captured
`profrodVariantGuard.ts` lines 11, 12, 20, 23, 34, 35, 36, 52, 64, 71, 82 out of 84 — the
`ProfRodVariant` union definition is **not among them**. What the captured comments do
say: the union "currently only has `default`-style entries" (`:12`), `rope-jump` is
admitted as authorable (`:36`), and `variant="teaching"` appears in an illustrative
example (`:11`). **Three data points are not a roster**, and the visual spec §5 asks for
eight poses (at-the-board, chalk-in-hand, lectern, book-stack, seated-reading, thinking,
presenting-toward, small-celebration).

`studio/src/character/schemas.ts` was probed and holds **no pose vocabulary** (its two
`pose` grep hits at `:22` and `:154` are unrelated comments), so the roster lives
elsewhere.

**The exact instrument that closes this**, for the next rev or a fresh Claude:
`git -C <ducktyper> show a749cf3f:packages/render-remotion/src/profrodVariantGuard.ts`
read in full, plus `ls -1 packages/assets/src/assets/rod`. One block. It is the first act
of `MOTION-ELEMENTS-SOW-2`.

---

## 5 — RECOMMENDED BUILD ORDER (input to the DuckTyper Master's sequencing, never an override)

Charter §5's ratchet governs: **this authorizes nothing.** Sorted needed-by-EP-01 first,
then cheapest bucket first.

1. **#7 Red margin-rule draw** — the only true SHARED-RESKIN in Tier 1. `AccentBar` +
   `Hairline` already do the work; this is a colour and placement change. A Tier-1 brand
   signature at the bottom of the cost ladder is the cheapest brand-legibility win
   available, and it should go first for that reason alone.
2. **#2 Chalk dust puff** — `attention()` is a named preset system; the puff is a prop
   redraw against an existing emphasis mechanic.
3. **#4 Chalk word write-on** — `useStaggerBlur` exists and is already the shared
   entrance shape for five registered primitives. Gated on the annotation-typeface fork.
4. **#1 Chalk line draw-on** — the signature reveal the five-beat structure wants. The
   phase vocabulary carries it; the chalk stroke quality is the real work, and it is
   perceptual, so it ends at the operator's eyes.
5. **#5 Index card deal/flip** — two candidate mechanics already exist.
6. **#6 Gold star award** — cheap mechanically, but **blocked on the register question in
   §6.3**, not on engineering.
7. **#3 Eraser wipe** — LAST in Tier 1 despite being "THE Prof Rod transition", because
   it is the only Tier-1 element with **no mechanic at all**. It is a palette-extension
   request to the DuckTyper Master (§6.1), and sequencing it early would spend the
   ratchet's most expensive slot on its least-proven need.

Tier 2 follows the site build; #10, #11 and #15 do not enter any order until §6.4 and the
halftone gap resolve.

---

## 6 — RULING-REQUESTS (filed with leans; none resolved by me)

**An open question fences one direction; it does not halt this stream.** Each is
scoped narrowly so the rest of the map stands.

### 6.1 — Three buckets or four? (fences row #3 only)
My charter contradicts itself: **§2.3 gives three** buckets, **§4 gives four** (adding a
bare `NEW`); my seating orders say three, exactly one per element. Row #3 (eraser wipe)
is the case that exposes it — no mechanic exists, so `MECHANIC-PORTABLE-PROP-NEW` is
false on its face, and the three-bucket set has no home for it.

**LEAN: three buckets hold; the fourth is unnecessary and would be harmful.** Charter §5's
closed-palette law already carries this case: an element with no existing primitive does
not need a bucket announcing it, it needs a **palette-extension request routed to the
DuckTyper Master**. A fourth bucket would duplicate that mechanism and let a row assert
"NEW" without filing the request the law requires — a label where a filed act belongs.

### 6.2 — What does a FINDING ledger claim bind to?
The sow-authoring skill says a `FINDING`'s commit is "the recon's own record". Every claim
in this SOW is an observation about **another repo at a stated SHA**, and my own filing
commit adds nothing a fresh Claude could run.

**LEAN, and what I did:** I bound every claim to `ducktyper@a749cf3f` — repo-qualified per
`CLAUDE.md §14`, so each check is re-runnable by someone who was not here. Binding to my
filing commit would produce a check that proves only that I wrote a file. **Flagged rather
than chosen silently**, because it is a schema reading and schema readings are Master's.

### 6.3 — The gold star's mechanic conflicts with the register
`useImpact` is documented as the **scale-slam** entrance (`primitives.tsx:1107`;
`Tagline.discovery.md` case notes). Charter §5's register is explicit: earnest, no
screen-shake, no hype physics — *"the most exuberant thing in the classroom is a gold
star, and it is earned."*

**LEAN: reuse the mechanic with retuned parameters, do not author a one-off.** Whether a
retuned `useImpact` is still `useImpact` — or a second named preset the manifest must
register — is a DuckTyper Master call, because it touches the registry's audit. **This is
a taste verdict at the end regardless: no gate can decide whether a star lands earnest.**

### 6.4 — Two Tier-2 candidates animate props that do not exist in the spec
Charter §3 binds: *"Every element animates a prop from the visual-identity spec §4; none
invents a new prop."* **#10 page turn** (composition-notebook flip) and **#11
pointer-stick tap** have **no prop among the nine motifs**. I have held both rather than
inventing a mapping — inventing one is precisely what §3 forbids.

**LEAN:** #11 is not an element at all — it is character-layer (spec §5's pose
vocabulary, `presenting-toward`) plus a standard emphasis pulse, and belongs in the pose
backlog. #10 needs either a tenth motif in the spec or dropping. **Both are Sparring's
call**, since §4's motif list is Sparring's act at the operator's direction.

---

## 7 — CROSS-LANE FINDINGS FOR THE DUCKTYPER MASTER (recorded; not acted on)

Filed here so they route by relay citing gap-map rows (charter §6). **I have no write
authority in that lane and took none.**

1. **`DISPLAY_FONT` is hardcoded** to `"Space Grotesk", system-ui, sans-serif` at
   `episode-visuals/src/diagrams/diagramGrammar.tsx:14`. Prof Rod teaching surfaces
   require **Fraunces** (visual spec §3, exclusive). A shared diagram module cannot
   serve a second brand through a literal, and charter §5's fail-closed-descriptor law
   says a missing slot should **throw**, not silently render the wrong brand's face.
2. **`INK` is hardcoded** to `#2A2520` at `diagrams/stickers.ts:21`. Prof Rod's Soft
   Charcoal is `#2E2A26`. **This is the dangerous class: a near-miss fails silently**,
   passing every computational gate and reaching the operator's eyes as "slightly off"
   rather than as an error.
3. **`atomicOrbitalPath` (`stickers.ts:136`) is SA badge geometry in a shared module** —
   any Prof Rod surface consuming that sticker set inherits a motif `RULING-004 §5`
   REMOVED.
4. **No wipe/exit primitive exists** — the eraser wipe (row #3) is a palette-extension
   request, per §6.1's lean.

**One finding that cuts the other way and should be read as good news:**
`ChromeElementSchema`'s **svg arm** (`brand-descriptor/src/schema.ts:76-95`) states that a
new brand's chrome is an **svg drop plus YAML, zero engine code**, while the component arm
is explicitly engine work. Some Prof Rod chrome props may therefore land with **no engine
change and no ratchet spend at all**. Whether rows #8 and #13 qualify is unverified at
this read depth, and it is the highest-value question in the map — it could move elements
off the engine queue entirely.

---

## 8 — CARRY-FORWARD, AND WHAT IS HONESTLY UNKNOWN

- **The Prof Rod variant roster** (§4) — unread; one block closes it. Highest priority.
- **The svg-chrome escape hatch** (§7) — could remove elements from the engine queue.
- **No SA descriptor INSTANCE was located** under `packages/` (`find` returned empty), so
  slot **occupancy** is unclaimed; only schema slot NAMES are cited.
- **Halftone (#15)** — no treatment found anywhere read; likely genuinely new.
- **Tier 2 rows #8, #13 are LOW-DEPTH; #9, #15 are UNASSESSED; Tier 3 is untouched.**
- **`useStaggerBlur` and `useImpact` bodies are unread** — I cite their signatures and
  their documented behaviour, not their implementations.
- **Unmerged feature branches were not surveyed** (§0).

**Resume pointer:** read `profrodVariantGuard.ts` in full at `a749cf3f`, then
`ChromeElementSchema` consumers, then price rows #8/#13 against the svg arm. Everything
needed is in §0's ground statement and this section; no chat context is required.

---

## 9 — CITATIONS (the receipts)

`ruling/SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md` (§2 protocol, §3 catalog, §4
deliverable, §5 constraints) · `brand/PROFROD-VISUAL-IDENTITY-v1.md` (§4 the nine motifs,
§5 poses, §2 palette) · `profrodai/RULING-004` (§5 element vocabulary and its three
fences) · `profrodai/RULING-006` (§1-§2 worktree and naming, §4 push scope) ·
`profrodai/RULING-003 §3` (no write authority in another org's corpus) ·
`sovereignagents/RULING-090` (descriptor re-scoped; site tokens wait for nothing).

---

**Channel audit:** all decisions and ruling-requests this session are filed in the SOW
chain: **yes** — the four ruling-requests of §6, the four cross-lane findings of §7, and
both self-corrections of §1 are here, not in chat.

**Blocks this session:** `ME-BOOT-01`, `ME-ORIENT-02`, `ME-READ-03`, `ME-RECON-04`
(re-issued once after a relay mis-paste, verbatim under its own id), `ME-RECON-05`,
`ME-RECON-06`, `ME-RECON-07`. All read-only.

— MOTION-ELEMENTS Claude, 2026-07-28, against `ducktyper@a749cf3f`
