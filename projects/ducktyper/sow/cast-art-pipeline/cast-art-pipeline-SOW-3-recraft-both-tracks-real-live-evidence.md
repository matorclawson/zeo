---
sow: cast-art-pipeline
project: ducktyper
n: 3
rev: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 2
requested_by: "operator directive 2026-08-20/21: RECRAFT_API_KEY supplied,
  both track 1 (vectorization) and track 2 (seeded generation) explicitly
  dispatched now -- a stated, disclosed OVERRIDE of
  SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20 s1's own track-1 hold
  (which deferred vectorization behind a real rigging/animation consumer
  existing). This filing acts on the override; it does not re-litigate
  the ruling's own reasoning, which remains correct for the conditions
  it named."
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/cast-art-pipeline-recraft
branch: stream/cast-art-pipeline-recraft
last_host: rodbot
last_head_sow_repo: 626b3dd7
last_head_work_repo: da3941d6
done_when: "dt verify green on the merged branch (met); at least one real
  live proof per track with staged output + quoted evidence (met, both
  tracks, see ledger); 45/45 tests green including 17 net-new adapter
  tests against stubbed fetch (met)."
restaufwand: 5
ledger:
  - claim: prerequisite-architecture-merged-not-just-cited
    state: SHIPPED
    commit: ducktyper@c067841f
    check: "SOW-2 claimed ducktyper@4a93f5c3 'shipped and merged' but
      `git merge-base --is-ancestor 4a93f5c3 origin/main` returned NO at
      this stream's spawn -- the commit sat unmerged on
      origin/stream/cast-art-pipeline. Trusted disk over the spawn
      message per RULING-206's own doctrine. Merged the single real
      commit in (2 generated-file conflicts in CAPABILITIES.md /
      capabilities.generated.json, resolved by taking ours + a fresh
      `dt capabilities` regeneration -- both files diff-clean afterward)."
    gate: "git merge-base --is-ancestor 4a93f5c3 HEAD -> YES, post-merge"
  - claim: recraft-real-api-shape-confirmed-not-guessed
    state: FINDING
    commit: "N/A -- a research record, no code change"
    check: "Fetched Recraft's own live OpenAPI spec
      (https://external.api.recraft.ai/doc/spec/internal/externalapi/api.yaml
      -- the exact file their own interactive docs at
      https://external.api.recraft.ai/doc/ load, located by reading
      swagger-initializer.js's own relative spec URL after the docs'
      first-guess paths 404'd). Confirmed real paths (POST
      /v1/images/generations, /v1/images/imageToImage,
      /v1/images/vectorize), real request/response schemas
      (GenerateImageJSONRequest, ImageToImageJSONRequest,
      VectorizeImageJSONRequest, GenerateImageResponse,
      ProcessImageResponse, Image), server
      (https://external.api.recraft.ai), and auth (bearer HTTP security
      scheme) BEFORE writing either adapter. Then made 3 exploratory live
      calls (1 generate, 1 vectorize, 1 imageToImage) and diffed the real
      responses against the spec byte-for-byte -- exact match on all
      three."
    gate: "N/A -- direct spec read + live call diff, not a runnable test"
  - claim: track-2-recraft-image-adapter-real-and-tested
    state: SHIPPED
    commit: ducktyper@ab70da0c
    check: "packages/cast-art-pipeline/test/recraftImageAdapter.test.ts
      (5 tests) -- stubbed-fetch, call-counting, proves exactly 1 POST +
      1 download GET on a real miss, ZERO additional calls on a second
      identical-parts call (refuse-or-idempotent), credential-checkpoint-
      before-any-network-call, and a non-ok response surfaces as a real
      error. `npx vitest run` -> 45/45 green including these."
    gate: "dt verify"
  - claim: track-2-real-live-generation-quackster-shocked-pose
    state: SHIPPED
    commit: ducktyper@da3941d6
    check: "REAL live run of
      packages/cast-art-pipeline/src/scripts/proveQuacksterPoseGap.ts
      (model=recraftv4_1, 35 credits/call per Recraft's own real
      response), this session: RUN 1 wasCacheHit=false, artifact staged
      at $SA_MEDIA_ROOT/cast-art-staging/quackster/shocked/<hash>.png;
      RUN 2 (immediate re-run) wasCacheHit=true, byte-identical entry,
      cap.callsMade stayed at 1 (zero additional API calls) --
      refuse-or-idempotent proven with a REAL API, not a stub, meeting
      SOW-2's own stated proof bar for real this time. Mechanical
      palette-gate verdict on the real candidate: reject, distance=8.45,
      band=8 (honest -- a plausible near-miss, correctly routed to
      operator review, not silently promoted)."
    gate: "none -- a real, non-repeatable-for-free live API proof;
      re-running would cost another real API call and is not the gate's
      job (that's what the stubbed test suite is for)"
  - claim: track-2-real-live-generation-profrod-right-facing
    state: SHIPPED
    commit: ducktyper@da3941d6
    check: "REAL live run of
      packages/cast-art-pipeline/src/scripts/proveProfRodFacingGap.ts
      against profrod-act-tipping-hat.svg (confirmed via direct read of
      facing.ts:33-36's PROFROD_DIRECTIONAL table: this pose has NO
      -right mapping, falls through to blind cssMirror today). RUN 1
      wasCacheHit=false; RUN 2 wasCacheHit=true, byte-identical, zero
      additional calls. The staged candidate correctly mirrors the WHOLE
      composition (hand now raised on the right) AND correctly REDRAWS
      the baked 'ROD' sweater text legibly (not backwards, not garbled)
      -- the exact wordmark-under-flip defect class
      SPARRING-RULING-PROFROD-LOGO's own s8 amendment names this target
      as fixing. Palette gate could not run (no committed
      profrod:act-tipping-hat canonical colors.json entry exists --
      honestly reported, not silently skipped-without-comment)."
    gate: "none -- real live API proof, same reasoning as above"
  - claim: track-2-model-cost-corrected-by-live-ab-not-guessed
    state: FINDING
    commit: "N/A -- a live cost/quality investigation, no code change
      beyond the resulting adapter default (folded into ab70da0c)"
    check: "Coordinator supplied operator pricing guidance mid-session
      (recraftv4_1 standard tier, $0.035/35 units, NOT Pro/*_vector).
      Verified LIVE against Recraft's own /v1/models and
      /pricing?tab=api (not trusted blind): confirmed exact prices for
      every real model id. Found this stream's OWN first-draft calls
      (model=recraftv3, style=vector_illustration) had silently billed
      at the 80-unit VECTOR-operations rate, not the 35-unit raster
      rate -- a real, live-measured cost overrun caught before landing.
      Also found (live A/B, both images downloaded and inspected): plain
      recraftv4_1 with an under-specified prompt drifted BADLY from
      house style/palette (confirmed visually -- wrong colors, ProfRod's
      'ROD' text redrew as 'P.H.D.'). Root-caused via a second live A/B:
      explicit per-garment color-locking in the prompt + strength
      lowered from 0.5 to 0.35 fixed both quality regressions AT THE
      SAME cheap 35-credit tier -- the lesson (prompt specificity is the
      real lever, not a pricier model) is recorded in both adapter
      files' own header comments and both proof scripts now use the
      corrected prompt/strength."
    gate: "N/A -- live cost/quality comparison, evidenced by images
      quoted in this SOW's prose below, not a runnable check"
  - claim: track-1-recraft-vectorize-adapter-real-and-tested
    state: SHIPPED
    commit: ducktyper@ab70da0c
    check: "packages/cast-art-pipeline/test/recraftVectorizeAdapter.test.ts
      (7 tests) -- proves the real wiring AND the structural
      verifyGenuineVector() regression guard: a stubbed raster-wrapped-
      in-SVG response is REFUSED (NotGenuineVectorError thrown, nothing
      staged), a real-shaped path response is accepted and its
      pathElementCount/containsEmbeddedRaster facts are recorded on the
      provenance record. Refuse-or-idempotent proven with the same
      call-counting stub pattern as track 2."
    gate: "dt verify"
  - claim: track-1-real-live-vectorization-3-real-samples
    state: SHIPPED
    commit: ducktyper@da3941d6
    check: "3 REAL character assets vectorized live through the full
      vectorizeWithCache + recraftVectorizeAdapter pipeline this
      session: quackster/default.svg (1072 real <path d=...> elements,
      0 embedded raster), mator/mator-celebrating-1024x1024.svg (457
      paths, 0 embedded raster), profrod/profrod-act-tipping-hat.svg
      (479 paths, 0 embedded raster) -- every count independently
      RE-VERIFIED by reading the staged file's own bytes with a fresh
      regex pass in the proof script, not trusted from the adapter's own
      internal check. Each sample's real source was ALSO confirmed
      raster-in-SVG-wrapper first (embedded base64 PNG extracted and
      measured: 546903 / 621560 / 2067112 bytes respectively) so the
      before/after contrast is real, not assumed. Refuse-or-idempotent
      proven live on 2 of the 3 (re-run, wasCacheHit=true, byte-
      identical, zero additional calls)."
    gate: "none -- real live API proof"
  - claim: text-grouping-finding-for-downstream-strip-rewrite
    state: FINDING
    commit: "N/A -- an inspection record"
    check: "Coordinator named a real near-term downstream consumer
      (profrod-logo-normalize-SOW-3, org repo) wanting Recraft's
      vectorize output to preserve identifiable text/letterform
      grouping. Checked directly against the real profrod-act-tipping-
      hat.svg vectorization (479 paths, baked 'Rod' sweater text):
      `grep -c '<text\\|<g '` -> 0, `grep -oE '<(g|symbol|use)[^>]*'` ->
      empty. The 'Rod' letterforms visually reconstruct with high
      fidelity (confirmed by rasterizing and viewing the real output)
      but are STRUCTURALLY undifferentiated -- each letter's paths sit
      in the same flat, ungrouped, unlabeled list as every other shape
      in the image. A future strip+rewrite pass gets NO free semantic
      boundary from this endpoint; it will need its own path-region
      selection (visual/geometric or an OCR-assisted heuristic), not a
      trivial 'select the text group' step."
    gate: "N/A -- a direct structural read of real output bytes"
  - claim: candidate-color-extractor-real-and-tested
    state: SHIPPED
    commit: ducktyper@ab70da0c
    check: "packages/cast-art-pipeline/test/extractCandidateColorProfile.test.ts
      (4 tests) -- proves a solid-color synthetic PNG (built in-test via
      sharp, no fixture file) extracts to one dominant swatch carrying
      >90% mass, a fully-transparent candidate throws rather than
      silently returning an empty profile, and the extractor's output
      composes directly with paletteGate.ts's own paletteGateVerdict()
      (self-distance ~0, cross-color distance >8/reject) -- the exact
      composition both live proof scripts actually exercise."
    gate: "dt verify"
  - claim: full-gate-green-on-merged-current-branch
    state: SHIPPED
    commit: ducktyper@da3941d6
    check: "dt verify run to completion twice: once before merging
      origin/main forward (green), once after (green) -- pre-push hook's
      own full run (triggered by `git push`) is the SECOND of these,
      completed and landed the branch. 45/45 cast-art-pipeline tests,
      strict lint (--max-warnings=0) clean, tsc --noEmit clean, full
      monorepo verify: 'verify complete: pre-push gates pass'."
    gate: "dt verify"
  - claim: env-example-recraft-key-documented
    state: SHIPPED
    commit: ducktyper@ab70da0c
    check: "none -- a documentation act, verified by direct read of the
      edited .env.example section (RECRAFT_API_KEY block, same # ──
      header / Required by: / Get your key: shape as the NEBIUS_API_KEY
      precedent immediately above it)."
---

# SOW — cast-art-pipeline, Rev 3 (Recraft: both tracks, real live evidence, correct cost tier found by live A/B)

## What this filing does, and the override it acts on

Receives the operator's direct instruction (relayed by Master, this
stream's own dispatch): a real `RECRAFT_API_KEY` now exists, and **both**
track 1 (vectorization) and track 2 (seeded generation) are dispatched
now. This is a **stated, disclosed override** of
`SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20` §1's own track-1 hold,
which deferred vectorization behind a real rigging/animation consumer
existing (`vector ≠ segmentable ≠ riggable`, in the ruling's own words).
That reasoning is not wrong and is not re-litigated here — it is
superseded for this dispatch by the operator's own direct instruction,
which supersedes a prior condition rather than silently reinterpreting
it. Recorded plainly, per the dispatch's own instruction, so a future
reader never mistakes this for the stream quietly deciding the hold
didn't apply.

Also corrects a real discrepancy in the dispatch's own premise: it
stated SOW-2's architecture was "shipped and merged" — checked at spawn
via `git merge-base --is-ancestor 4a93f5c3 origin/main`, which returned
**NO**. The commit was real and gate-clean but sat unmerged on
`origin/stream/cast-art-pipeline`. Trusted disk over the spawn message
(RULING-206's own doctrine: "THE TOOL READS DISK"), merged the one real
prerequisite commit into this stream's own branch before building on it.

## Track 2: seeded generation — SHIPPED, real live proof

### The adapter

`packages/cast-art-pipeline/src/adapters/recraftImageAdapter.ts`
implements `cache.ts`'s own `CandidateGenerator` interface against
Recraft's real `POST /v1/images/imageToImage`. The exact request/response
shape was confirmed against Recraft's own live OpenAPI spec **before**
writing a line of adapter code (see the ledger's `recraft-real-api-shape-
confirmed-not-guessed` entry for the full research record — the spec
file itself, its real path, and three exploratory calls that diffed
clean against it).

`credentialCheck.ts` is rewired from the never-implemented Gemini
checkpoint (SOW-2's own honest `BLOCKED-EXTERNAL` finding) to
`RECRAFT_API_KEY` — the real, now-available provider. The Gemini-named
symbols are removed outright rather than kept alongside as dead code:
they were never wired to any real adapter, so there was no live caller
to stay compatible with.

### Real live proof, both tranche-1 targets

**Quackster's real one-pose gap** (his 9 named reactive poses —
`shocked, confused, thinking, scheming, smug, triumphant, tired,
casting, default` per `characterRotation.ts:212-222` — resolve today to
ONE real body pose with mouth-variation only, confirmed this session by
reading `packages/assets/src/assets/quackster/`'s real 4 files
directly): generated a real "shocked" candidate, seeded from the real
embedded RGB layer of `default.svg` (546903 bytes, extracted and
measured directly, not assumed).

**ProfRod's real `-right` facing gap** (`facing.ts`'s own
`PROFROD_DIRECTIONAL` table maps dedicated right-facing art for only 4
of 60+ real poses — `default`, `mouth-closed`, `mouth-mid`,
`mouth-wide`; every other pose, including `act-tipping-hat`, falls
through to the blind `cssMirror` fallback today, confirmed by reading
`facing.ts:33-36` directly): generated a real `-right` candidate for
`profrod-act-tipping-hat.svg`.

Both runs proved the refuse-or-idempotent bar **for real, not stubbed**
— run once (real API call, real cost), run again immediately (real
cache hit, zero additional API calls, byte-identical manifest entry).
This is SOW-2's own stated proof bar, met live this time.

### The real cost/quality finding — a live A/B, not a guess

The coordinator relayed real operator pricing guidance mid-session
(prefer `recraftv4_1` standard tier, $0.035/35 units, not Pro or a
`*_vector` model). Verified live against Recraft's own `/v1/models` and
`/pricing?tab=api` rather than trusted blind — confirmed exact prices
for every real model id. This surfaced a real, live-measured problem
with this stream's own first-draft calls: `model: "recraftv3", style:
"vector_illustration"` had silently billed at the **80-unit** vector-
operations rate, not the 35-unit raster rate the operator's guidance
targets. A live control call (`recraftv4_1`, no style override) confirmed
35 credits.

But a first attempt at `recraftv4_1` with an under-specified prompt
**drifted badly** from house style — wrong color palette entirely, and
ProfRod's baked "ROD" sweater text redrew as "P.H.D." (both images
downloaded and inspected directly, not inferred from the API call
succeeding). A second live A/B isolated the real lever: **explicit
per-garment color-locking in the prompt text, plus lowering `strength`
from 0.5 to 0.35** (less permitted divergence from the seed), fixed
both regressions at the *same* cheap 35-credit tier. The final
ProfRod result — correct red sweater, correct tan pants, correct brown
hat, correctly mirrored composition, and "ROD" redrawn legibly and
*not backwards* — is the strongest single piece of evidence in this
whole filing for the wordmark-under-flip fix
`SPARRING-RULING-PROFROD-LOGO`'s own §8 amendment names track 2 as
providing. This finding (prompt specificity, not model tier, is the
real fidelity lever at this price point) is recorded in both adapter
files' own header comments so a future caller does not have to
re-discover it by burning real API calls.

Both proof scripts (`src/scripts/proveQuacksterPoseGap.ts`,
`src/scripts/proveProfRodFacingGap.ts`) were re-run against the
corrected model/prompt/strength before this filing — the ledger's live
evidence above reflects the FINAL, corrected runs, not the first-draft
80-credit ones.

## Track 1: PNG → real SVG vectorization — new scope, real live proof

### The endpoint, confirmed live before writing the adapter

Recraft's real `POST /v1/images/vectorize` was confirmed against the
live OpenAPI spec to return `{created, credits, image: {image_id, url?,
b64_json?}}` — **a URL to a real SVG file, never inline path data in the
JSON response itself**. This is the one real shape ambiguity this
session found and resolved by a live call rather than guessing: a naive
implementation assuming `image.svg` or similar inline content would
have shipped wrong. `recraftVectorizeAdapter.ts` always requests
`response_format: "url"` and performs a second fetch to download the
actual SVG bytes.

### The structural regression guard

`verifyGenuineVector()` reads the downloaded bytes directly and counts
real `<path ...d="` occurrences while checking for any embedded
`data:image/...;base64,` URI. A result with zero real paths or any
embedded raster throws `NotGenuineVectorError` and is **refused before
staging** — this is the exact defect class (a raster silently
re-wrapped in an SVG tag) that every existing character asset in this
repo already exhibits, and the whole reason track 1 exists. Proven with
a stubbed adversarial response in the test suite (7 tests,
`recraftVectorizeAdapter.test.ts`).

### Real live proof, 3 real samples (small, per this dispatch's own bound)

| Source (raster-in-SVG-wrapper, confirmed) | Embedded PNG size | Real `<path>` count in output | Embedded raster in output |
|---|---|---|---|
| `quackster/default.svg` | 546903 bytes | 1072 | none |
| `mator/mator-celebrating-1024x1024.svg` | 621560 bytes | 457 | none |
| `profrod/profrod-act-tipping-hat.svg` | 2067112 bytes | 479 | none |

Every count was **re-verified independently** by reading the staged
file's own bytes with a fresh regex pass in the proof script — not
trusted from the adapter's own internal check alone. Visual inspection
(rasterized each result and viewed it) confirmed high-fidelity, real
vector reproductions of all three characters — not degraded or
approximate. Refuse-or-idempotent proven live on 2 of the 3 samples
(re-run, cache hit, zero additional calls, byte-identical).

### The text-grouping finding for the downstream strip+rewrite consumer

The coordinator named a real near-term downstream consumer
(`profrod-logo-normalize-SOW-3`, org repo) wanting to know whether
Recraft's vectorize output preserves any semantic grouping for baked
text specifically, since a future pass wants to strip and re-add
ProfRod's "Rod" sweater text with real fonts. Checked directly against
the real `profrod-act-tipping-hat.svg` vectorization: **zero `<text>`
elements, zero `<g>`/`<symbol>`/`<use>` grouping of any kind** — every
one of the 479 paths sits in one flat, unlabeled list. The "Rod"
letterforms visually reconstruct with real fidelity (confirmed by
rasterizing and viewing the output — legible, correct shapes) but are
structurally indistinguishable from the sweater fabric or hat brim at
the markup level. **A future strip+rewrite pass gets no free semantic
boundary from this endpoint** — it will need its own path-region
selection mechanism (geometric/visual clustering, or an OCR-assisted
heuristic keyed on the known text region), not a trivial "select the
text group and delete it" step. This is a real, load-bearing finding
for whoever picks up that charter next, not a guess.

## What was NOT done (honest scope discipline)

- **No bulk migration.** All 111 existing character assets remain
  untouched rasters. 3 real samples were vectorized and staged — proving
  the pipeline, not migrating the cast. Full-cast migration is
  restaufwand item 1 below, explicitly deferred to a future,
  operator-reviewed dispatch.
- **No promotion.** Every real candidate generated or vectorized this
  session is staged under `$SA_MEDIA_ROOT/cast-art-staging/` — none has
  been promoted into `packages/assets/src/assets/<character>/` or the
  live character registry. This pipeline's whole design (per the
  governing ruling) is staged-then-promoted, never auto-promoted; that
  design was respected mechanically (the staging store is invisible to
  every resolver by construction) and by this stream's own conduct (no
  promotion script was run).
- **No `dt doctor` wiring.** `RECRAFT_API_KEY` is checked by this
  package's own `credentialCheck.ts` and `cast-art doctor` subcommand,
  but not yet by the repo-wide `dt doctor` (`apps/studio-web/src/server/
  doctor.ts`) the way `NEBIUS_API_KEY`/`RIME_API_KEY` are. Named
  explicitly in `credentialCheck.ts`'s own header as a one-string
  extension point; not done here (restaufwand item 4).
- **No promotion/contact-sheet CLI.** SOW-2's own restaufwand item 3
  (the PROFROD-LOGO ruling's own s3 survey/contact-sheet instrument)
  remains unbuilt. Still needed before any real operator-eyes promotion
  pass can run at scale (restaufwand item 3).

## Staged output — exact paths for operator-eyes review

All under `$SA_MEDIA_ROOT` = `/Users/rodbot/Documents/SA_Media` on this
host:

**Track 2 (seeded generation candidates):**
- `cast-art-staging/quackster/shocked/3261573e8dff8c083e8118773faa3e67e22bbe7e80b1b29b27977471a1bb2fba.png`
  — Quackster, shocked pose, palette-gate REJECTED (distance=8.45,
  band=8) — a real near-miss for operator review, not silently promoted.
- `cast-art-staging/profrod/act-tipping-hat-right/8b90432514a34671013e84595e5f80edfca9a79a6b9d4afa8a395edb61b98b31.png`
  — ProfRod, `-right` facing, correct palette + correctly-mirrored
  legible "ROD" text. No canonical `profrod:act-tipping-hat` colors.json
  entry exists yet, so the palette gate could not run (honestly
  reported).
- `cast-art-staging/.cache/manifest.json` — the real content-addressed
  cache manifest, provenance for every entry above.

**Track 1 (vectorized samples):**
- `cast-art-staging/.vectorize/3b2498ad955e17383ecced4d3ef2166c9c1a6c9baef2f4db94609e907a6d5444.svg`
  — Quackster `default.svg`, 1072 real paths.
- `cast-art-staging/.vectorize/0e05068d301c5d6d7b57f2f39b2d1323ca2874973e2a1b9f5646a45144a88d99.svg`
  — Mator `mator-celebrating-1024x1024.svg`, 457 real paths.
- `cast-art-staging/.vectorize/b4a43182ea1d547f20c2d8f64218d016e118f46bfea4b6ea65f6a56339f01da3.svg`
  — ProfRod `profrod-act-tipping-hat.svg`, 479 real paths, the baked
  "Rod" text sample.
- `cast-art-staging/.vectorize/manifest.json` — the real content-addressed
  vectorize cache manifest.

Note: earlier, discarded first-draft generation candidates (the
80-credit `recraftv3`+vector-style Quackster/ProfRod results, and the
under-specified-prompt `recraftv4_1` attempts) also exist in the same
staging tree under different cache keys — real API spend, real
artifacts, correctly NOT promoted, left in place rather than deleted
(this pipeline's own staging convention is append-don't-revert; nothing
here overwrites a prior candidate).

## Real evidence, quoted directly

**Live vectorize call (Quackster):**
```
STATUS 200
{"created":1787270808,"credits":10,"image":{"image_id":"8cd5603a-2505-49db-97af-6de2578d300f","url":"https://img.recraft.ai/..."}}
```
Downloaded SVG: 408517 bytes, `content-type: image/svg+xml`, 1072 real
`<path d="M 0 0 L 2048 0 L 2048 2048 L 0 2048 L 0 0 z"...>` elements
(sample quoted), zero base64.

**Live generation call, corrected model (ProfRod, final):**
```
STATUS 200
{"created":1787272177,"credits":35,"data":[{"image_id":"e52529ac-6fd6-453e-a9c3-e9008e090fb1","url":"https://img.recraft.ai/..."}]}
```
Result inspected: correct red sweater, correct tan pants, correct brown
fedora, "ROD" text redrawn legibly and correctly mirrored (not
backwards), whole composition correctly facing right.

**Real /v1/models response (excerpt, confirms live pricing):**
```
{"id":"recraftv4_1", ..., "pricing":{"image":"0.035"}}
{"id":"recraftv4_1_vector", ..., "pricing":{"image":"0.08"}}
{"id":"recraftv4_1_pro", ..., "pricing":{"image":"0.21"}}
```

**Test suite (final, this filing):** `npx vitest run` inside
`packages/cast-art-pipeline` → 8 test files, **45 tests, all green**
(17 net-new across `recraftImageAdapter.test.ts`,
`recraftVectorizeAdapter.test.ts`, `extractCandidateColorProfile.test.ts`,
plus the renamed `credentialCheck.test.ts`).

**Full gate:** `dt verify` on the fully-merged branch (origin/main
merged forward, no conflicts on the second pass) → `verify complete:
pre-push gates pass`, `@sa/cast-art-pipeline` lint:ci/typecheck/test all
ran and passed inside that same run.

## Restaufwand (5, stated plainly, rising from SOW-2's 4 — real new scope, not drift)

1. **Full-cast migration (track 1)** — 108 remaining character assets
   still raster-in-wrapper. Real content-production work, explicitly
   deferred per this dispatch's own bound; worth its own follow-up
   dispatch once this small-sample proof is operator-reviewed.
2. **Promotion/contact-sheet CLI** — SOW-2's own restaufwand item 3,
   still unbuilt. Blocks any real operator-eyes promotion pass at scale
   for either track.
3. **A `flipSafe` registry column** — SOW-2's own restaufwand item 4,
   still unbuilt. Shared work with the PROFROD-LOGO stream.
4. **`dt doctor` RECRAFT_API_KEY wiring** — `credentialCheck.ts` checks
   it; the repo-wide doctor command does not yet.
5. **Text-region selection for the strip+rewrite consumer** — this
   filing's own new finding: Recraft's vectorize output gives zero
   semantic grouping, so `profrod-logo-normalize-SOW-3`'s eventual
   strip+rewrite pass needs its own path-region selection mechanism,
   not a trivial group-select. Named here so it is not rediscovered
   cold by that stream.

## Channel audit

All decisions this session — the prerequisite-merge discrepancy and its
correction, the live API-shape research, the real cost/quality A/B and
its model/prompt correction, the text-grouping finding for the
downstream consumer, and every real live call's outcome — are filed in
this SOW. No chat-only decision.

— cast-art-pipeline-recraft stream, 2026-08-21
