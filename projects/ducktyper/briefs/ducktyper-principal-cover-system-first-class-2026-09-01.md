---
brief: ducktyper-principal-cover-system-first-class
n: 01
slug: cover-compiler-consolidation
project: ducktyper
genre: brief
created: '2026-09-01'
updated: '2026-09-01'
status: SUPERSEDED-BY ducktyper-principal-cover-system-first-class-brand-taxonomy-2026-09-01.md
superseded_by: ducktyper-principal-cover-system-first-class-brand-taxonomy-2026-09-01.md
prepared_by: 'Principal (DuckTyper), current binding seated 2026-08-31'
provenance: >-
  Authored from a clean detached DuckTyper origin/main worktree at
  3234da3ec9f6e0b6d9b74fbdec55ecf763677ace and an isolated org branch rooted
  at 8bf34391489d4e979ba06f1886bf184edba2426a. Reconciles RULING-290,
  RULING-295 as superseded context, RULING-297, RULING-316, the covers package
  charter and SOW-7, and issue #176 messages msg_f96e4539 and msg_1d68139b.
  This is a nonbinding Principal working brief; decisions extracted from it
  travel as separately linted envelopes.
---

# Principal brief: make covers a first-class compiler, not a folder

## 1. Executive recommendation

Do not create another `cover/` package. The proposal the Operator remembers was
adopted and shipped as `packages/covers/` / `@sa/covers` under RULING-290,
`COVERS-DESIGN-02`, the package-unification charter, and covers-SOW-7. The live
manifest calls it the dedicated cover-authoring package and exports five
subsystems (`packages/covers/package.json:2-23`). It has received 72 commits at
the audited DuckTyper head.

The remaining problem is semantic ownership. The package owns many designs and
algorithms, but it does not own one request contract, one target registry, one
gate chain, one artifact receipt, or one public command. Seven live cover
vocabularies still render through different roots, and three important product
paths retain cover components outside the package. The result is exactly what
the Operator observed: a large amount of individually capable machinery with no
single place where “this is a legal mobile cover for this brand and target” is
decided.

Evolve `@sa/covers` into a **cover compiler**:

```text
source content + explicit brand + delivery target + design policy
  -> normalized CoverRequest
  -> target/dialect resolution
  -> deterministic candidate plans
  -> shared containment and mobile-legibility gates
  -> backend adapter (Playwright or Remotion)
  -> independent painted-output probe
  -> selection/ranking
  -> brand-scoped artifact + machine-readable receipt
```

The package boundary is the place where policy becomes executable. Rendering
backends remain different where the product requires it; they become adapters,
not independent cover systems.

## 2. What exists at the audited bytes

### 2.1 The prior unification decision really shipped

`@sa/covers` currently owns:

- a shared deterministic registry selector;
- three Playwright poster designs under `comicCover`;
- three Playwright daily-post designs under `videoCover`;
- two Remotion-native episode designs under `episodeCover`;
- the v2/v3 `coverFrame` archetype, layout, palette, recency, DPP, preference,
  and assertion machinery; and
- protocol-carousel cover-slide synthesis and rendering.

This is not a proposal fossil. The root barrel exports the registry,
`renderComicCover`, `renderProtocolCarousel`, `renderVideoCover`, and the
episode registry (`packages/covers/src/index.ts:22-58`). covers-SOW-7 records the
original move, byte-identical comic/video rerenders, and the new episode
registry. Later rulings and SOWs substantially deepened `coverFrame`.

### 2.2 Seven live cover vocabularies remain

| ID | Product meaning | Owning bytes today | Render root | Shared hard gate? | Disposition |
|---|---|---|---|---|---|
| C1 | Protocol poster PNG | `packages/covers/src/comicCover/**` | Playwright through `@sa/image` | No; caused the current Operator rejection | Keep designs; compile through the common contract |
| C2 | Daily-post standalone thumbnail | `packages/covers/src/videoCover/**` | Playwright through `@sa/image` | No common post-render contract | Keep designs; merge semantically with HUD-poster dialect |
| C3 | Numbered-episode opening poster | `packages/covers/src/episodeCover/**` plus orchestration in `packages/comic-episodes/src/components/EpisodeCover.tsx` | Remotion | Registry only; legacy branch bypasses package ownership | Adapt into compiler; preserve the Remotion backend |
| C4 | Episode candidate/selection system | `packages/covers/src/coverFrame/**` plus batch orchestration in `packages/comic-episodes/scripts/**` | Remotion still + Sharp | `assertCover` is wired here | Make this gate/selection machinery shared compiler infrastructure |
| C5 | Legacy protocol/episode cover | `packages/comic-primitives/src/ComicCover.tsx:621` | Remotion | No universal compiler receipt | Retain temporarily as a registered legacy design, then retire only after equivalence proof |
| C6 | HUD first-frame poster | `packages/hud-sm-shorts/src/brand/HudCover.tsx:74` | Remotion frame 0 | Local checks only | Register as the motion-poster adapter; stop treating it as a private HUD subsystem |
| C7 | Carousel cover slide and exported thumbnail | `packages/covers/src/protocolCarousel/synthesizeCoverSlide.ts:169` and `render.ts:470` | Playwright carousel | Carousel-local gates | Keep slide semantics distinct, but compile its cover plan through the same policy core |

These are seven **vocabularies**, not seven legitimate public products. The
actual product dialects are fewer: protocol poster, carousel promise slide,
episode poster, short-video stopping frame, and long-form thumbnail. Platform
dimensions such as LinkedIn square and YouTube 16:9 are delivery targets, not
new design systems.

### 2.3 The fragmentation is behavioral

1. **The package dependency is circular.** `@sa/covers` imports the Playwright
   driver and format registry from `@sa/image`
   (`packages/covers/src/comicCover/render.ts:16-24`), while `@sa/image` declares
   `@sa/covers` as a dependency (`packages/image/package.json:30-41`) because
   its CLI and browser bundle import cover components. This prevents either
   package from being a clean ownership boundary.
2. **Target classification is duplicated and already diverged.** Comic covers
   infer only `1x1|4x5|9x16` from substrings and silently default everything
   else to square (`packages/covers/src/comicCover/render.ts:41-53`). Video
   covers independently implement a different substring classifier with a real
   `16x9` branch (`packages/covers/src/videoCover/render.ts:31-47`). The live
   YouTube defect is the consequence.
3. **The strongest gate has one call-site family.** The DPP episode batch imports
   `assertCover` and its assertion input (`packages/comic-episodes/scripts/
   render-cover-batch.mjs:88-107`). `image-cover-one`, HUD cover frames,
   episode-registry layouts, and carousel S0 do not all pass through it.
4. **The same semantic surfaces exist twice.** Protocol content has both
   `comicCover` and the Remotion `ComicCover`; daily posts have both
   `videoCover` and `HudCover`; episode covers have the legacy component, two
   registry layouts, and the separate `coverFrame` candidate pipeline.
5. **Output identity is not part of the request.** Live paths include
   `generated/covers`, `renders/covers*`, `renders/episodes`, `renders/hud`, and
   `renders/comic-slides`. The recent fixture used a brandless path and an
   ambient brand until the Operator caught it. That is an absent type, not a
   directory typo.
6. **Dead cover-shaped code remains credible.** `packages/image/src/covers/
   layouts.ts` and `typography.ts` define another aspect/layout/word-wrap
   vocabulary but have zero consumers at the audited head. Their comments still
   describe them as the cover renderer, so discovery by filename produces a
   false system map.
7. **There is no one public front door.** Operators encounter `image-cover-one`,
   `image-covers-all-protocols`, HUD still/render commands, episode render and
   batch commands, comic-slide render/thumbnail behavior, and internal
   `generate-*cover` commands. Some are aliases, some are independent products,
   and some bake a cover as a side effect.

## 3. Correct abstraction: grammar, dialect, target, backend

Do not organize the new contract around current folder names. Use four
orthogonal axes:

| Axis | Examples | Owns |
|---|---|---|
| Grammar | title, dek, chrome, subject, cast, CTA, provenance | Semantic fields and required/optional policy |
| Dialect | protocol-poster, carousel-cover, episode-poster, short-video-poster, longform-thumbnail | What the cover promises and which fields may dominate |
| Target | LinkedIn carousel, Instagram post/story, YouTube thumbnail, baked video frame | Exact dimensions, aspect, safe areas, mobile preview, file contract |
| Backend | Playwright still, Remotion still/frame | Pixel production only; no product policy |

A design declares compatibility across these axes. It must never infer aspect
from a format-name substring or read brand identity from ambient state.

### 3.1 Canonical contracts

```ts
type CoverRequest = {
  requestVersion: string;
  brandId: string;                 // required, never ambient
  dialect: CoverDialect;
  target: CoverTargetId;
  source: ContentAddress;          // type + id + source digest
  fields: CoverFields;             // title/dek/chrome/CTA, normalized once
  subject: CoverSubject;           // staged scene/cast/visual idea
  designPolicy: "auto" | { designId: string };
  seed: string;
};

type CoverPlan = {
  request: CoverRequest;
  designId: string;
  backend: "playwright" | "remotion";
  targetSpec: CoverTargetSpec;
  layout: CoverLayoutDescriptor;
  hardGateInputs: CoverAssertionInput;
};

type CoverReceipt = {
  requestDigest: string;
  sourceHead: string;
  brandDescriptorDigest: string;
  designRegistryVersion: string;
  planDigest: string;
  backendTuple: string;
  preflight: GateReceipt;
  paintedProbe: GateReceipt;
  artifactSha256: string;
  artifactPath: string;
};
```

`CoverLayoutDescriptor` is the single geometry representation shared by the
React component and the gate. It includes safe bounds; painted text boxes and
resolved fonts; subject/cast boxes; chrome/footer boxes; minimum clearance; and
mobile-scale floors. A design that cannot produce a legal descriptor does not
render.

### 3.2 Registry contract

Each design module registers:

- stable `designId` and version;
- supported dialects, targets, aspects, brands or brand capabilities;
- backend adapter;
- content limits and semantic-tier floors;
- a pure `plan(request, targetSpec)` function;
- a renderer consuming only the plan; and
- optional taste features used for ranking, never for hard-gate relaxation.

The registry rejects unknown targets, duplicate IDs, unsupported
dialect/target/backend combinations, and designs that omit a gate descriptor.
No fallback may turn “unsupported” into square.

## 4. Compiler algorithm

```text
compileCover(request):
  1. validate request schema and require explicit brandId
  2. resolve targetSpec by exact target ID, never string heuristics
  3. resolve and hash the brand descriptor
  4. normalize content fields and derive one subject from canonical source data
  5. enumerate compatible design modules in stable order
  6. for each design:
       a. compute a pure layout descriptor
       b. fit production fonts by bounded search against width and height
       c. enforce semantic mobile floors
       d. reject edge, text-text, text-subject, chrome, CTA and safe-area collisions
  7. if explicit design: refuse when illegal
     if auto: rank only legal plans; never rank illegal plans
  8. render through the declared backend into a temporary artifact
  9. independently measure painted bounds at canonical and mobile review sizes
 10. reject and remove the temporary artifact on any post-render failure
 11. select using hard gates first, then relevance/recency/DPP/taste score
 12. atomically publish artifact + receipt into the brand-scoped taxonomy
```

Hard validity is Boolean and precedes scoring:

```text
LEGAL(plan) = schema
           AND explicit-brand
           AND supported-target
           AND measured-text-fit
           AND mobile-floors
           AND containment
           AND collision-clearance
           AND subject-available
           AND post-render-painted-bounds
```

Preference-GP, relevance, recency and DPP may rank only the set for which
`LEGAL(plan)` is true. They can never compensate for unreadable type or a
collision.

## 5. First-class package shape

```text
packages/covers/src/
  contract/       CoverRequest, CoverPlan, CoverReceipt, reason codes
  targets/        exact platform and baked-frame specifications
  grammar/        semantic fields, mobile floors, brand/chrome contract
  layout/         descriptor, measured text fit, collision graph
  gates/          pre-render assertion + painted-output probe
  selection/      candidates, relevance, recency, DPP, preference data
  backends/
    playwright/   generic adapter; no content policy
    remotion/     generic adapter; no content policy
  dialects/
    protocol-poster/
    carousel-cover/
    episode-poster/
    short-video-poster/
    longform-thumbnail/
  cli/            cover render, matrix, inspect, designs
```

`coverFrame`'s proven algorithms move by responsibility into `layout/`,
`gates/`, and `selection/`; they are not reimplemented. Existing design
components move only when their consumer has been cut over and pixel/behavioral
equivalence has been demonstrated. Remotion and Playwright remain separate
backends because the earlier approach-C decision was correct: unifying policy
does not require pretending the rendering roots are identical.

Break the `@sa/image` cycle without inventing a new external dependency:

1. keep generic Playwright capture and format-independent image operations in
   `@sa/image`;
2. move the cover-specific browser entry/bundle and cover CLI wrappers into
   `@sa/covers`;
3. let `@sa/covers -> @sa/image` be the sole dependency direction; and
4. have `dt` call `@sa/covers` directly.

If the generic Playwright API cannot accept a cover-owned entry without
importing cover code, extract that small generic adapter as a separately ruled
internal package. Do not preserve the cycle merely because npm tolerates it.

## 6. One command surface and one artifact taxonomy

Canonical commands:

```text
dt cover render --brand=<id> --dialect=<dialect> --source=<id> --target=<id>
dt cover matrix --brand=<id> --fixture=<fixture-id>
dt cover designs --dialect=<dialect> --target=<id>
dt cover inspect --receipt=<path>
```

Current commands become compatibility aliases that print the canonical command
and resolve to the same request bytes. An alias is retired only after the
command census proves no production script invokes it.

Canonical output:

```text
$SA_MEDIA_ROOT/renders/<brand>/covers/<dialect>/<source-id>/<target>/
  <design-id>--<request-digest>.png
  <design-id>--<request-digest>.cover-receipt.json
```

Carousel decks and videos retain their product directories, but their chosen
poster is copied or linked by receipt from this canonical cover artifact; they
must not synthesize an unreceipted alternate. Legacy media moves only from an
explicit per-item brand-attribution manifest. No path is inferred from visual
appearance or ambient brand state.

## 7. Migration program

### Packet 0 — census and freeze

- Mechanize the seven-vocabulary census and every public/internal command.
- Add an architecture test that refuses a new `*Cover*` render root outside an
  explicit adapter allowlist.
- Record each current path as `CANONICAL`, `ADAPTER`, `LEGACY`, `ORPHAN`, or
  `NOT-A-COVER`.
- Delete nothing. The current dead `packages/image/src/covers` files become an
  explicit ORPHAN finding until history confirms retirement.

### Packet 1 — contract nucleus

- Land `CoverRequest`, exact target registry, explicit brand requirement,
  stable refusal codes, artifact receipt, and canonical output resolver.
- Reuse current format dimensions by importing structured data, not by keeping
  substring classifiers.
- Proven-to-fail controls: unknown target, missing brand, unsupported design,
  brandless output, receipt hash mismatch, and 16:9-to-square alias.
- No design pixels change in this packet.

### Packet 2 — common legality gate

- Promote the existing title fitter, layout/collision solver and `assertCover`
  into the compiler descriptor/gate contract.
- Implement the already-ratified comic-cover containment packet as the first
  adopter; do not delay that Operator-visible correction behind the full
  consolidation.
- Add the independent painted-output/mobile probe and the exact nine-image
  regression fixture with explicit brand and brand-scoped output.

### Packet 3 — Playwright adapters

- Cut `comicCover` and `videoCover` over to compiler requests and receipts.
- Move cover-specific bundle entry and CLI ownership from `@sa/image` to
  `@sa/covers`, ending the dependency cycle.
- Keep byte identity where layout branches are untouched; otherwise require
  localized pixel deltas and the common gates.

### Packet 4 — Remotion adapters

- Register `EpisodeCover`, `CoverArchetype`, legacy `ComicCover`, and `HudCover`
  as compiler designs/adapters.
- Keep the episode two-frame and HUD frame-zero consumption contracts.
- Make the baked video frame and standalone PNG cite the same plan digest.
- A video render must fail when its poster receipt is absent or differs from
  frame-zero/poster-chapter pixels.

### Packet 5 — carousel and front-door convergence

- Make carousel S0 consume a compiler cover plan while preserving its distinct
  “promise the swipe” dialect.
- Route all `dt` and Makefile cover commands through `dt cover`.
- Deprecate aliases with telemetry/census; remove only after zero consumers.
- Migrate output paths from explicit attribution manifests. Never bulk-move
  legacy media by guessed brand.

### Packet 6 — iteration laboratory

- Maintain a versioned fixture corpus spanning short, long, unbreakable and
  multilingual titles; empty/long deks; 1/2/3+ cast; every target; and at least
  two brands.
- Produce deterministic contact sheets at native and mobile review sizes.
- Store pairwise Operator preference rows against exact receipt digests.
- Keep post-publish performance observations separate from hard validity. CTR
  may tune ranking later; it cannot legalize clipping or illegibility.
- Require each design change to state which fixture cells should change and
  prove the remainder stable.

## 8. Sequencing with current product lanes

The consolidation is not permission to stall shipping.

1. The already-authorized comic-cover containment correction remains first
   because the Operator has rejected real output. Its descriptor and gate become
   the first compiler nucleus rather than a throwaway local repair.
2. S6 carousel containment remains a separate execution/evidence lane but must
   consume the same promoted text-fit and painted-bounds contract where its
   geometry permits.
3. The brand-first render taxonomy begins with Packet 1's explicit brand and
   output resolver. Broad legacy migration waits for attribution manifests.
4. D5-P3 may prepare off-render work, but product evidence retains renderer
   priority under the existing non-preemptive scheduler.
5. No packet above authorizes a visual redesign. Structural migration is
   pixel-preserving unless a separately identified defect requires a reviewed
   correction.

## 9. Acceptance matrix

The program closes only when all statements are mechanically true:

| Property | Acceptance proof |
|---|---|
| One policy entry | Every product cover command produces a canonical `CoverRequest` and receipt |
| Explicit brand | Missing brand refuses; every artifact path begins `renders/<brand>/covers/` |
| Exact targets | Registry covers every supported target; unknown/unsupported targets refuse |
| One legality chain | Every design reaches the same pre-render and painted-output gate interfaces |
| Backend parity | Playwright and Remotion receipts expose the same policy fields and reason codes |
| Mobile safety | Fixture matrix passes semantic floors, containment and clearance at target review sizes |
| No hidden bypass | Architecture census has zero unclassified cover render roots |
| Reproducibility | Same request/backend tuple is byte-identical; changed tuple is receipt-visible |
| Product linkage | Carousel/video/episode artifacts cite the exact cover receipt they use |
| Iterability | A new design is one registry module plus fixtures, not a new CLI/render/output pipeline |

## 10. Must-not invariants

DuckTyper MUST NOT:

1. create a second canonical cover package;
2. equate colocation with unification;
3. infer target geometry from a filename or substring;
4. read an ambient default brand for a production render;
5. write a final artifact before both legality gates pass;
6. rank an illegal candidate or choose a least-bad failure;
7. maintain separate title-fit/collision policies per dialect;
8. require Playwright and Remotion components to share an implementation when
   they need only share a contract;
9. move legacy media without explicit per-item brand attribution;
10. delete legacy render paths before consumer census and equivalence proof;
11. treat a contact sheet or preference score as a substitute for mobile eyes;
12. let this infrastructure program preempt the Operator's production session.

## 11. Principal disposition requested from this brief

Extract the following binding decisions through the coordination issue after
review:

1. `@sa/covers` is the canonical package; no new `cover/` package is created.
2. Its target state is a cover compiler with grammar/dialect/target/backend as
   orthogonal axes.
3. The current containment packet is the first adopter and is not held behind
   the whole migration.
4. Brand identity and brand-scoped output enter the request contract in Packet
   1; legacy migration remains manifest-gated.
5. Master charters Packet 0 and Packet 1 as bounded, independently reviewable
   work before dispatching later migration packets.

This brief does not authorize implementation by itself.

> Supersession notice: the concurrent artifact-writer census arrived after
> this exact-head brief was filed. Its cover-system diagnosis remains current,
> but its proposal that `@sa/covers` own the output resolver is superseded by
> `ducktyper-principal-cover-system-first-class-brand-taxonomy-2026-09-01.md`.
> The existing canonical resolver is `@sa/render-cli`; the cover compiler must
> consume it rather than compete with it.
