# Comic premium visual catalog and art bible — pre-freeze proposal

**Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** FINDING

## Purpose and non-goals

RULING-390 requires an original DuckTyper visual grammar for static 6–8 page
comic decks. This document turns that requirement into a reviewable catalog,
art-bible and evidence plan. It does not authorize third-party trade-dress
imitation, asset generation, layout coordinates, renderer changes, or a comic
video route. `@sa/comic-slides` remains the sole future static-product owner.

## Current evidence census

| Surface | Verified current ground | Gap before it can be catalog evidence |
|---|---|---|
| Editorial vocabulary | `SlideTypeSchema` has hook/intro/explainer/cta; `PanelLayoutSchema` has single, split-h, split-v, trio, quad, feature. | Neither says what visual explanation is being made or supplies quality goldens. |
| Composition | `ComicSlideCore` delegates per-panel work to `PanelCore`; panel bubble/cast placement is solver-led. | Existing placement archetypes are solver hints, not an art direction catalog. |
| Cast | Registry contains canonical, blink and speaking cels for ProfRod, Mator and Quackster. | Each selectable cel needs canonical source/hash, style-family, use limits and an approved golden. |
| Props | Registry supplies in-world displays: Archivist, Robot Arm Display, Departures Board and Periscope Placard. | Screen-safe regions, text hierarchy and evidence use are unspecified. |
| Visual tests | Five focused comic-slides test files exist; package `test` is a no-op. | No accepted golden/failure corpus asserts premium deck quality or static product completeness. |
| Corpus | 972/973/974/975 supply current protocol fixtures. | No two accepted, materially distinct R390 decks; legacy fixture output cannot certify the new product. |

## Catalog contract — candidate archetypes

The selector consumes only frozen semantic intent (purpose, information-state
delta, relation, cast relevance, facts and prohibited misreadings). It emits a
candidate family and abstains if the semantic facts, density or accessibility
requirements cannot be satisfied. It never emits coordinates, asset IDs,
timing, audio gains or renderer instructions.

| Archetype | Supported editorial role / cast pattern | Panel & density band | Attention path / required material | Contraindication and abstention |
|---|---|---|---|---|
| Hero cover | deck promise; one protagonist or one object | single; sparse | title → hero silhouette → one proof cue; needs a quiet world/prop | abstain if title/fact needs a second competing idea |
| Character hook | surprise, misconception, question; one active cast member | single or feature; sparse-to-standard | face/gesture → short line → visual contradiction | abstain for multi-step explanation |
| Two-character exchange | disagreement, hand-off, comparison | split-v or feature; standard | speaker A → reply B → shared object | abstain above two active speakers or if dialogue becomes exposition |
| Silent reaction | emotional punctuation or comprehension check | single or small feature panel; sparse | reaction → consequence, no explanatory wall | abstain when a fact must be introduced |
| Before/after | state delta or repair | split-h or split-v; standard | old state → changed operation → new state | abstain if no concrete before-state can be shown |
| Process sequence | ordered transformation | trio or quad; standard | numbered sequence, one action per cell | abstain above four steps or with non-sequential causal claims |
| System map | relationship/ownership boundary | single or feature; standard | source → relation → destination; display prop or schematic surface | abstain if relationships are uncertain or graph is too dense to label |
| Layer/cutaway | hidden structure, containment, local/global distinction | feature or split-h; standard | outer layer → cutaway → protected inner layer | abstain if the semantic relation is not containment/layering |
| Scale/comparison | magnitude, scope, trade-off | split-v or single; standard | common baseline → contrasted scale | abstain without comparable units or a shared baseline |
| Metaphor transformation | make an abstract relation memorable | single or trio; sparse-to-standard | familiar object → mapping cue → return to fact | abstain when metaphor could introduce a prohibited misreading |
| Evidence/example | prove one claim with a concrete artifact | single or feature; standard | claim → authentic excerpt/example → annotation | abstain if provenance/licensing is unresolved or text becomes illegible |
| Payoff/reframe | synthesize the deck's established facts | single; sparse | prior motif → concise reframe → retained consequence | abstain if it introduces a new concept |
| CTA/outro | nonduplicative next action | single; sparse | final outcome → follow/read action → handle | abstain if it repeats prior cover hierarchy or contains unverified destination claims |

Every implementation record for one candidate must additionally declare:
aspect-ratio eligibility (1:1, 4:5, 9:16), text budget, minimum contrast,
caption/bubble roles, background/prop family, named accessible alt-text intent,
and a deterministic layout candidate set. The set may be ranked, but no
candidate may silently force a composition: unsatisfied constraints return a
typed abstention reason.

## Art bible — original DuckTyper grammar

1. **Shape and line.** Flat 2D atomic-age optimistic forms, rounded industrial
geometry, deliberate silhouette separation and consistent charcoal line weight.
It must read as DuckTyper's in-world schematic/retro-futurist language, never
as a copy of an identifiable third-party franchise or publisher.
2. **Cast compatibility.** Canonical cast poses/cels retain their source
palette and transparent negative space. Blink/speaking frames are only allowed
when their canonical-frame parity checks pass. A cast pose is not a generic
icon or a decorative bullet.
3. **Palette, contrast, depth and texture.** Warm cream, retro teal, atomic
orange/yellow and charcoal have role assignments, not random decoration.
Information-bearing text and linework must meet a measured contrast threshold;
depth comes from overlapping planes and outlined shapes, not gradients or
illegible low-alpha decoration.
4. **Bubbles, captions and diagrams.** Bubbles carry speech only; captions
set context; diagrams must explain one relation. All must use the shared
obstacle inventory and preserve cast/prop readable regions. A screen prop is a
framed display with its own safe inset, never a paper rectangle pasted over it.
5. **Environment and props.** A scene chooses one coherent world family
(office, lab, outdoor, etc.) and compatible foreground props. A skyline plus
office furniture requires an explicit established setting; otherwise it is
invalid. Decorative props serve a named attention or world-building role.
6. **Density and whitespace.** One dominant focal path per page. Each page has
a text cap determined by aspect ratio and band; if it cannot be read at
distribution size, select a process/multi-page archetype or abstain.
7. **Continuity.** Repeated object/cast/location identity is deliberate:
establish once, vary only when semantic change warrants it. A deck cannot
teleport a prop, character state or location between pages without an
explanatory transition.
8. **Thumbnail, safe area and accessibility.** Cover hierarchy is designed
independently from interior pages. Critical text stays inside platform safe
areas; every final page has alt text that describes the information-state
change, not merely its colors.

## Golden and failure corpus plan

The future catalog namespace must contain immutable manifests, not only image
files. A golden record minimally contains: deck/fixture ID, exact DuckTyper
head, semantic intent hash, catalog version, asset hashes/source provenance,
aspect ratio, final PNG/PDF/contact-sheet paths, objective checks and explicit
operator verdict. A failure record contains the same inputs, a named failure
class, expected reject/abstention outcome and an annotated reference image.

Required failure classes before catalog acceptance:

- text wall or below-minimum distribution-size type;
- bubble/caption/prop/cast collision, including tail geometry;
- no single focal path or insufficient intentional whitespace;
- incoherent world/foreground family;
- wrong cast cel/palette/alpha or noncanonical pose;
- unreadable display-surface text or screen-safe-inset breach;
- duplicate cover/outro hierarchy or unsupported CTA destination;
- third-party trade-dress resemblance, unlicensed evidence or provenance gap;
- deterministic mismatch at equal semantic inputs; and
- semantic fact/prohibited-misreading mismatch.

Goldens are operator-approved verdicts; pixel identity, a schema fixture or an
asset file merely supports the verdict. New artistic goldens require an operator
review, while a regression against an existing approved golden must fail closed.

## Ownership and sequencing

| Owner | Owns | Must not own |
|---|---|---|
| `comic-premium-visual-catalog` | catalog descriptors, art-bible, visual goldens/failure corpus, candidate comic-primitives additions after freeze | CLI, ProductionRun, StoryPackage, ComicPlan/DeckIR, renderer/orchestration |
| `comic-flagship-contract-owner` | ComicPlanV1, ComicDeckIRV1, cardinality and contract fixtures | visual candidate selection or goldens |
| `comic-premium-editorial-grammar` | comic-room prompts, evaluation and StoryBank semantic fixtures | geometry, final asset choice or rendering |
| `comic-production-owner-migration` | static deck orchestration, raster/PDF/contact/caption/alt-text delivery gates | changing art bible to escape a gate |
| `comic-flagship-evidence` | real briefs, final packets and operator review receipts | source repair while presenting evidence |

## Acceptance gates for the later implementation stream

1. RULING-390 contract freeze has landed; the semantic input is frozen and
does not carry coordinates/asset IDs/timing instructions.
2. All thirteen archetypes above have complete descriptor records, including
all required bands, roles, contraindications and typed abstention.
3. Art-bible rules have machine-checkable portions where possible and explicit
operator-review prompts where perception is irreducible.
4. Each candidate cast/prop family has source/license/provenance metadata,
style-family label and at least one accepted golden before live registry use.
5. The corpus contains both named reject cases and operator-approved positive
goldens across at least two aspect ratios.
6. The catalog is proven as a consumer of the frozen semantic contract on two
materially different static decks; it does not create an E04-specific route.
7. Final product gate produces exactly 6–8 final pages inclusive of cover and
CTA/outro plus PNG, PDF, contact sheet, caption and alt text. No comic MP4 is
accepted as a substitute.

## Open decisions for Master/Sparring before implementation

- Whether catalog candidate selection lives entirely in a new
`@sa/comic-primitives` namespace or in a frozen-product package adjacent to
the static compiler; this cannot be decided before the contract owner freezes
the semantic interface.
- The measured thresholds for text size, contrast and whitespace by final
distribution aspect ratio require operator acceptance against actual goldens,
not values invented in source.
- The authoritative provenance record location for existing cast/prop assets
must be confirmed before the catalog makes registry eligibility claims.

**Resting conclusion:** the current supply is sufficient to begin a governed
catalog after freeze, but it is not a premium visual catalog yet. The missing
work is semantic-to-candidate contract alignment plus accepted positive and
negative visual evidence, not another unbounded asset-generation pass.
