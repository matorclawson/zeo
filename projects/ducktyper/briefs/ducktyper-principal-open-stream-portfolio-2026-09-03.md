---
brief: ducktyper-principal-open-stream-portfolio
n: 01
slug: hard-byte-disposition-and-animated-generated-props
project: ducktyper
genre: brief
created: '2026-09-03'
updated: '2026-09-03'
status: ACTIVE
prepared_by: 'Principal (DuckTyper)'
provenance: 'Board census from org main 5a6b8c6b2afb3edbec724ded689abb964ecba91b; moving GitHub state rechecked 2026-09-03; DuckTyper code inspected at c3da054f18db8335d7c95bd5f67d5bc1300885af. Nonbinding working brief; decisions travel as linted envelopes on org issue #412.'
---

# Principal brief: close the board by evidence, build the generated-asset studio

## 1. Outcome

The board reports **68 DuckTyper streams whose latest tail is neither SHIPPED
nor CLOSEOUT**. That number is not 68 independent implementation packets. It
combines four materially different things:

1. landed behavior with a stale HELD/FINDING tail;
2. historical handovers and superseded evidence that need a terminal successor;
3. real product work that should converge into a small number of shared systems;
4. release or Operator checkpoints that must remain fail-closed.

The highest-value ordering is:

1. **Recover the release lane.** DuckTyper PRs #121 and #122 plus org PRs #407
   and #411 are the live v0.1.x engineering seam. No production acceptance may
   claim a green release until the immutable tag attests.
2. **Land the asset-store contract.** Org PR #396 is the approved design for a
   single versioned `ducktyper-assets` source of definitive genuine SVGs. This
   prevents every worktree from copying 271 MB of art while keeping release
   bundles self-contained.
3. **Build the animated information-prop seam.** The four Booster Jet TV cels
   are already genuine Recraft SVGs and already animate. The registry currently
   types that prop as a backdrop, which makes live screen content impossible.
   Generalize animation as a prop capability, bind one frozen screen region to
   all four exact cel hashes, and render the selected cel through the existing
   clipped data-surface kernel.
4. **Productize generated art.** Generalize the existing Nano Banana character
   pilot and Recraft vectorizer into one descriptor-driven prop candidate
   workflow. Raster candidates and provider responses stay in `SA_Media/tmp`;
   only Operator-approved genuine SVGs enter `ducktyper-assets`.
5. **Close landed blink work, then extend it.** Mator, ProfRod and Quackster
   blink SVGs are on trunk and the character kernel selects them while silent.
   Close those old HELD chains on behavioral proof. Treat look shifts and other
   micro-animation as a new bounded perceptual packet, not as proof that blink
   never landed.

This sequence maximizes sustainable publication cadence: first make production
truthful and reproducible, then turn expensive one-off art work into a reusable
studio system, then spend Operator eyes on perceptual extensions.

## 2. Hard-byte findings

### 2.1 Board and live delivery state

- `zeo --board` at the cited org tree emitted 68 non-terminal DuckTyper rows:
  27 FINDING, 27 HELD, 8 HANDOVER, 3 PROGRESS, 1 DESIGN, 1 STALE and 1
  SUPERSEDED.
- DuckTyper has two open PRs: #121 for deterministic JetBrains Mono delivery in
  release CI and #122 for `cancelRender` hygiene. Both were BLOCKED when this
  brief was measured.
- The matching org records are #407 and #411. Org PR #396 carries the approved
  dedicated asset-store brief and remains open.

### 2.2 Generated SVG and animation ground

- `packages/assets/src/assets/` contains 159 tracked SVGs and 39 tracked raster
  files. The definitive-store policy therefore has real migration work; it is
  not a hypothetical repository split.
- The Booster Jet TV has four distinct SVG cels with exact SHA-256 values:
  `6f7901a0…`, `da556afd…`, `f152c9a0…`, and `52cfb86e…`. All share a
  `0 0 2048 2048` viewBox.
- `PropTypes.ts` places `animation` only on `BackdropPropEntry`, while
  `DataSurfacePropEntry` alone may carry `dataRegion` and its frozen art hash.
- `PropsRegistry.ts` consequently declares `booster-jet-tv` as `backdrop`.
- `PropDispatcher.tsx` routes animated backdrops to a Booster-specific `<img>`
  component and routes data surfaces to `PropRenderer`. The selected animated
  frame therefore never reaches the clipping/data-content kernel.
- `PropRenderer.tsx` already clips code-rendered children to the frozen region.
  The missing work is composition of two proven capabilities, not another
  renderer.
- The episode IR prop schema carries only `id`, `position`, and `size`. Thus a
  full long-text/code feature also needs a small safe display model; the
  existing `dataContent?: ReactNode` dispatcher seam is not reachable from
  authored episode bytes.

### 2.3 Character and provider ground

- Mator, ProfRod and Quackster each have a tracked `*-blink.svg` asset.
- `characterKinematics.ts` selects `blink` only from default pose, only when the
  character is not speaking and has no lip sync, and only when the registry
  resolves a blink asset. Basic blinking is landed behavior.
- `runNanoBananaBlinkCharacterPilotV2.ts` calls
  `gemini-3.1-flash-image`, but hard-codes a two-character catalog and a blink
  prompt. It is a proven pilot, not a generic prop generator.
- `runBoosterJetTvPropStaging.ts` already performs the second half of the desired
  workflow: measured raster, Recraft background removal, Recraft vectorization,
  genuine-vector verification, hashes, receipts, difference images and an
  Operator contact sheet.

## 3. Scheduling algorithm

For each board tail `s`, classify from current bytes:

```text
class(s) = first matching predicate

RELEASE-GATE       live immutable-release conjunction is red
OPERATOR-CHECKPOINT implementation exists; perceptual or credential verdict remains
ACTIVE-PRODUCT     current trunk lacks the requested end-to-end behavior
TERMINALIZE-LANDED current trunk proves the goal; only the chain tail is stale
TERMINALIZE-RECORD handover/finding/superseded item has no independent product work
DEPENDENCY-HELD    a named upstream gate is still false
```

Within ACTIVE-PRODUCT, rank lexicographically by:

```text
release safety
> repeatable Operator minutes removed
> number of old streams converged by one shared seam
> complete publishable output
> smallest new Operator review burden
```

No weighted score may override a false release or human predicate.

## 4. Exhaustive 68-row disposition

The “next act” column is deliberately executable. `Terminal successor` means a
new append-only SOW that cites the current trunk proof; it never rewrites the
old record.

| Stream | Tail | Reconciled class | Next act |
|---|---|---|---|
| adaptive-music-ducking | FINDING | ACTIVE-PRODUCT | Reproduce on the current audio render, then bind ducking to speech envelope and route one listen packet |
| board-openquestion-visibility | FINDING | TERMINALIZE-RECORD | Close by the current board/open-question implementation or file the one surviving counterexample |
| board-opportunity-recon | FINDING | TERMINALIZE-RECORD | Supersede with this portfolio and close |
| booster-jet-tv-prop | FINDING | ACTIVE-PRODUCT | Animated data-surface packet; frozen screen across four hashes; code/text render |
| bubble-reveal-precision | HANDOVER | DEPENDENCY-HELD | Re-run its exact fixture on current bubble engine; close if landed, else one delta |
| cast-svg-animation-architecture | HELD | TERMINALIZE-LANDED + ACTIVE-PRODUCT | Close blink pilot; separate look-shift/micro-idle packet for eyes |
| cast-variant-animation-bundles | HELD | TERMINALIZE-LANDED | Re-run all three blink variants and file terminal successor |
| character-agent-prototype-contract-census | FINDING | TERMINALIZE-RECORD | Preserve census; promote only surviving contract gaps into named streams |
| comic-flagship-evidence | FINDING | OPERATOR-CHECKPOINT | Re-render from the next green engine and route one flagship review packet |
| comic-motion-harvest-retirement | HELD | TERMINALIZE-RECORD | Confirm replacement paths on trunk, then close the retirement record |
| comic-premium-editorial-grammar | HELD | ACTIVE-PRODUCT | Compile the grammar into the cover/comic template catalog; do not fork a renderer |
| comic-premium-visual-catalog | FINDING | ACTIVE-PRODUCT | Reconcile catalog candidates against current templates and retain measured survivors |
| comic-slides-bubbles | PROGRESS | ACTIVE-PRODUCT | Reconstruct on current main; one five-by-two brand fixture and phone-scale eyes |
| comic-slides-containment | FINDING | TERMINALIZE-LANDED | Cite the merged cover containment predicates and close |
| comic-slides-release | HELD | OPERATOR-CHECKPOINT | Render from green release engine, then route carousel acceptance |
| containment-proof-step2-regression | FINDING | TERMINALIZE-LANDED | Cite current negative controls or open one exact failing case |
| cover-compiler | HELD | TERMINALIZE-LANDED | PR #98 is on trunk; file SHIPPED successor with exact tree proof |
| covers-palette-quackster-art | SUPERSEDED | TERMINALIZE-RECORD | File terminal pointer to the governing palette/extraction chain |
| covers-palette-quackster-f1 | HELD | OPERATOR-CHECKPOINT | Re-run only the ruled delta pairs through the current palette gate and eyes |
| d5-evidence-rerunnability | FINDING | TERMINALIZE-LANDED | Cite landed D5 rerun contract and close |
| d5-guard-census-tripwire | FINDING | TERMINALIZE-LANDED | Cite landed census exclusion repair and close |
| determinism-identity-audit | HELD | ACTIVE-PRODUCT | Run exact double-render identity on the green release, then terminalize |
| ducktyper-agent-operator-ux-research | FINDING | TERMINALIZE-RECORD | Convert only measured manual-time findings into product packets; close research tail |
| ducktyper-cold-start | FINDING | ACTIVE-PRODUCT | Replace the partial five-of-ten 2026-08-27 record with a fresh full cold start |
| ducktyper-engine-release-hardening | HELD | RELEASE-GATE | Merge/review #121/#122 and #407/#411; cut no tag until attestation is green |
| ducktyper-painted-bounds-principal-research | HELD | TERMINALIZE-LANDED | Cite landed painted-bounds implementation and close remaining research record |
| ducktyper-release-freeze | DESIGN | RELEASE-GATE | Close design against current tag/release predicates after the first green GitHub Release |
| ducktyper-runspec-production-kernel | HELD | RELEASE-GATE | Verify digest acceptance and immutable-release proof in the next engine |
| e04-integrated-packet | HELD | DEPENDENCY-HELD | Resume only after green release and shared Episode 004 prerequisites |
| editorial-recon | HELD | TERMINALIZE-RECORD | Promote surviving rules into template descriptors, then close recon |
| episode-004-final-integration | PROGRESS | DEPENDENCY-HELD | One materialized IR and one final mux after release prerequisites; no parallel render |
| episode-music-release | HELD | DEPENDENCY-HELD | Re-run sidecar and ducking checks inside the final Episode 004 packet |
| episode-zeppelin-infoprop | HELD | TERMINALIZE-LANDED + OPERATOR-CHECKPOINT | Zeppelin SVG/region are on trunk; re-render its display once and close |
| falsegreen-production-gates | HELD | RELEASE-GATE | Close only when vault-less CI and provisioned local gates both prove their scopes |
| fixture994-integrated-packet | FINDING | DEPENDENCY-HELD | Re-run from the green engine as the Episode 004 integration fixture |
| hud-shortform-narration-recon | FINDING | ACTIVE-PRODUCT | Convert current findings into one bounded narration-mode packet |
| hud-variation-system | FINDING | TERMINALIZE-LANDED + ACTIVE-PRODUCT | Close landed template catalog; preserve HUD-of-the-day expansion as new packet |
| information-display-props | HELD | TERMINALIZE-LANDED + ACTIVE-PRODUCT | Close zeppelin/boards; converge Booster animation and safe display model |
| master | STALE | TERMINALIZE-RECORD | Historical Master chain; terminal pointer only, no work recovery from prose |
| merge-prep-acting-flinch-verb-rescue | FINDING | TERMINALIZE-RECORD | Close against current trunk ancestry or preserved archive |
| merge-prep-cli-lint-v2-r2 | FINDING | TERMINALIZE-RECORD | Close against current trunk ancestry or preserved archive |
| merge-prep-covers-derive-from-ir | FINDING | TERMINALIZE-RECORD | Close against current trunk ancestry or preserve one surviving diff |
| merge-prep-gate-cli-r2 | FINDING | TERMINALIZE-RECORD | Close against current trunk ancestry or preserved archive |
| merge-prep-voice-cast-002-r2 | FINDING | TERMINALIZE-RECORD | Close against current trunk ancestry or preserved archive |
| production-baked-cover-contract | FINDING | TERMINALIZE-LANDED | Cite current cover compiler and isolated target tests, then close |
| production-verification-census | HELD | RELEASE-GATE | Re-run census at the exact release head and attach whole-log receipt |
| productionrun-lifecycle-design | HELD | RELEASE-GATE | Verify lifecycle/acceptance memory against the next green release |
| profrod-site | HELD | DEPENDENCY-HELD | Resume brand surface only from accepted ProfRod outputs and current template taxonomy |
| prop-variation-grammar | FINDING | ACTIVE-PRODUCT | Replace hand-drawn expansion with descriptor-driven Nano Banana to Recraft candidates |
| quackster-variant-ingress | HELD | OPERATOR-CHECKPOINT | Re-run genuine-SVG ingress and approved-variant contact sheet; close landed subset |
| rasa-episode | HELD | DEPENDENCY-HELD | Reproduce only after green engine; converge with release-regression packet |
| rasa-episode-release-regression | PROGRESS | DEPENDENCY-HELD | Re-run music, mouth and URL checks against the named release, not moving main |
| rasa-hud | HELD | OPERATOR-CHECKPOINT | Re-render current HUD modes from green engine and route one mobile review |
| recraft-character-identity | FINDING | TERMINALIZE-LANDED + ACTIVE-PRODUCT | Close landed identity guards; keep provider drift as a negative-control suite |
| render-taxonomy | HELD | ACTIVE-PRODUCT | Fold remaining formats into the first-class cover/HUD/episode template registries |
| runtime-obstacle-geometry | HELD | ACTIVE-PRODUCT | Add animated data-surface swept envelope and prove bubble avoidance |
| sa-media-restructure-recon | FINDING | TERMINALIZE-RECORD | Supersede with dedicated `ducktyper-assets` contract and close |
| sa-site | HELD | TERMINALIZE-RECORD | Confirm current site ownership and terminalize obsolete handover |
| session-handover-2026-08-19 | HANDOVER | TERMINALIZE-RECORD | Historical handover closeout |
| session-handover-2026-08-20 | HANDOVER | TERMINALIZE-RECORD | Historical handover closeout |
| session-handover-2026-08-21 | HANDOVER | TERMINALIZE-RECORD | Resolve ambiguous duplicate path, then historical closeout |
| session-handover-2026-08-22 | FINDING | TERMINALIZE-RECORD | Historical handover closeout |
| session-handover-2026-08-23 | HANDOVER | TERMINALIZE-RECORD | Historical handover closeout |
| session-handover-2026-09-01-ducktyper-master | HANDOVER | TERMINALIZE-RECORD | Cite receiving Master session and close |
| session-handover-2026-09-02-ducktyper-master | HANDOVER | TERMINALIZE-RECORD | Cite receiving Master session and close |
| session-handover-2026-09-03-ducktyper-master | HANDOVER | TERMINALIZE-RECORD | Keep current only until its live PRs settle, then close |
| sfx-vault | HELD | DEPENDENCY-HELD | Run vault/provider checks on provisioned release host; never make CI require the vault |
| six-output-acceptance | FINDING | OPERATOR-CHECKPOINT | Re-render all six formats and two brands from one accepted release, then route eyes |

Count check: 68 rows; every non-terminal board stream appears exactly once.

## 5. Product architecture

### 5.1 One generated-art pipeline

```text
descriptor + canonical references
  -> Nano Banana candidate raster
  -> SA_Media/tmp receipt + source/result/diff sheet
  -> Recraft remove-background
  -> Recraft vectorize
  -> genuine-vector structural gate
  -> Operator eyes
  -> approved SVG + provenance manifest in ducktyper-assets
  -> pinned asset revision in DuckTyper engine release
```

Must-NOTs:

- never promote PNG/WebP/JPEG;
- never promote `<image>` or base64 raster payload inside SVG;
- never call either paid provider without a bounded explicit authorization;
- never overwrite an accepted SVG under the same identity;
- never let a generated candidate acquire registry authority before Operator
  approval;
- never make a development worktree own a private copy of the full asset store.

### 5.2 Animated data surfaces

Animation, backdrop/data-surface role, display content and collision geometry
are orthogonal capabilities:

```text
prop identity
  + role: backdrop | data-surface
  + art: one canonical default SVG
  + animation?: ordered SVG cels + deterministic cadence
  + display?: frozen region + every governing art hash
  + runtime obstacle: swept art envelope + reserved display region
```

For the Booster Jet TV, every cel has the same canvas but that does not prove
the screen aperture is identical. A debug overlay over all four frames goes to
Operator eyes before registry promotion to data-surface. The production text
renderer must use a safe authored model (`text` or `code`, bounded string),
deterministic wrapping, explicit line/character limits and clipped overflow.

### 5.3 Character micro-animation

Use authored states, not procedural deformation:

- blink: landed three-character asset state, silent-only selection;
- look shift: separate approved SVG cel bundle, lip-sync-safe selection window;
- body idle: existing deterministic residual transforms;
- talk: existing mouth-state assets.

The scheduler composes these with a priority order so two face states never
fight in one frame:

```text
authored/lip-sync mouth > blink > look shift > default face
body residual remains independent of face state
```

## 6. Acceptance sequence

1. Exact-unit tests for shared animation typing, four-hash freeze, selected-cel
   routing, backdrop refusal, safe text/code model and invalid-content refusal.
2. Whole DuckTyper `make verify` at the exact PR head.
3. Four-cel debug-region sheet, then text and code sheets at the smallest real
   output size. Operator judges legibility and aperture fit.
4. Sparring exact-head review on the code PR; Master merges only that reviewed
   head or obtains a fresh review after update-branch.
5. Terminal successors close the stale blink, zeppelin, cover-compiler and
   historical handover tails by cited trunk evidence.
6. The generic provider workflow follows without paid calls until its dry-run,
   cache, cap and refusal fixtures are green.

Half-doors remain named: this brief does not claim v0.1.x green, does not claim
the Booster screen region approved, does not claim a generic Nano Banana prop
generator exists, and does not treat old FINDING rows as shipped merely because
they are old.
