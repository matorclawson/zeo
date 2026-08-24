---
sow: quackster-variant-ingress
n: 18
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DECISION-RECORD
created: '2026-08-24'
updated: '2026-08-24'
genre: sow
supersedes: 17
requested_by: 'operator directive 2026-08-24: reopen new seeded variant generation using exactly one approved genuine SVG per variant and narrowly authored prompts'
resolved_by: 'ruling: RULING-369'
incarnation: 996be5c0
resume_cost: 1
restaufwand: 3
standdown_cause: GATE-CLOSED
standdown_ground: 'provider spend remains zero until the single-SVG source/transport, one-image multipart, budget, raw-quarantine, alpha, and receipt-persistence tests in the paired design pass on current DuckTyper main'
next_three_acts:
  - 'implement the design as a dedicated review-only pilot path on DuckTyper current main, without weakening the existing ordinary candidate adapter'
  - 'run focused typecheck, strict lint, stubbed behavioral tests, and dry-run plan generation; confirm exact prompt bytes and the 6-call / $0.15 hard ceiling before credentials are used'
  - 'execute at most the three configured one-generation candidates with conditional one-removal bounds, then file a successor with exact receipts and review artifacts before requesting operator eyes'
abweichung: SCOPE-CHANGED
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-single-svg-seeded-pilot
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-single-svg-seeded-pilot
branch: stream/quackster-single-svg-seeded-pilot-20260824
last_host: matormini-01.local
last_head_sow_repo: 2c3e15b047e580bb508ca4d75441e925d6e78083
last_head_work_repo: 618db0582071750565c7542a37cd01aa049eb990
issue_first: true
done_when: 'this pre-spend SOW is self-lint-clean and committed before spend; then the dedicated pilot tests prove one approved SVG-derived transport per request, a six-attempt hard cap, raw opacity quarantine, receipt-first persistence, and zero live asset/registry writes'
ledger:
  - claim: single-svg-seeded-pilot-pre-spend-contract
    state: FINDING
    commit: self
    gate: official-provider contract, historical failure audit, RULING-369 and RULING-373 reconciliation, and SOW self-lint
    check: 'three exact source SVG hashes match the approved Quackster V4 catalog; official Recraft docs read 2026-08-24 require raster multipart image transport and list V3 image-to-image at 40 units/$0.04 plus removal at 10 units/$0.01; zero provider calls occurred before this filing'
---

# SOW-18: Single-SVG seeded pilot pre-spend hold

## Operator direction and corrected method

The operator reopened new seeded Quackster variant generation because the existing Recraft
results were not good. The new binding method is exactly one approved genuine SVG seed per
variant, one narrow action prompt, and review-only output until operator eyes. Old PNG sources,
old raster-wrapper payloads, pose collages, multiple references, and live registry mapping are
forbidden.

This SOW records the full historical failure audit, official provider contract, three exact
inputs/actions/seeds, hard economics, isolation model, behavioral gates, falsifiers, and
RULING-373 motion relationship. It is the durable pre-spend checkpoint required by the operator;
provider calls remain at zero until its tests are implemented and green. A separate `design/`
filing is deliberately absent: the operator has already chosen the method, so there is no open
approach comparison for the nonbinding design genre to carry.

## Ruling receipts

RULING-369 is read and applied, closing the inherited alpha-strategy fork: one separately
receipted background-removal step is permitted only after an opaque generation. Raw opaque bytes
remain quarantined outside ordinary `CacheManifest.entries`; processed output must pass alpha
validation and is still unapproved until operator `SAME HAND=true`. No bulk generation follows
from a successful mechanical gate.

RULING-373 is also read. Meaningful Quackster movement remains named, independently addressable
full-SVG cels with action-local timing and operator cadence review. This pilot does not construct
or approve a sequence. Its staff-flourish, hover/land, and portal-release candidates are chosen
because each can express a distinct recurring narrative transition if the drawing method proves
same-hand, rather than generating another generic emotion or idle loop.

## Exact economics and call cap

Recraft's official documentation, read immediately before this filing, lists raster V3
image-to-image at 40 API units / $0.04 per image and background removal at 10 units / $0.01 per
request. The pilot authorizes exactly three `recraftv3`, strength-0.2, `n=1` generation attempts,
one per configured variant, with zero retries. Each raw result may trigger zero or one removal
attempt only if it is opaque.

The entire ceiling is therefore six attempted provider operations, 150 API units, and $0.15:
three generation calls / $0.12 plus at most three removal calls / $0.03. A provider, auth,
response, reported-credit, or gate deviation stops the pilot without retry or later-source calls.
Every successful receipt is persisted before downstream processing.

## Source and transport ground

The approved genuine seed hashes were remeasured on current DuckTyper main:

- `quackster-casting.svg` -> `88402595524a6e92ed03b2d625906285507ec1a81dc8bc515bf1e118f32dba24`;
- `quackster-flying.svg` -> `b9a51f8b6c1f9b4fe56213ec6f1ed8081e9f08d71e43458320502a1607b7075a`;
- `quackster-portal-casting.svg` -> `a5a918515f40643ccbf111ed3b6f582399cdb33cdf153123ea7f7783405094c9`.

Each value matches `QuacksterVariantCatalog.ts`. Recraft documents only PNG/JPG/WEBP input for
image-to-image, so the implementation may rasterize that one source SVG to a transparent 1024px
PNG solely for transport. Provenance must retain both the source SVG and transport PNG hashes.
No historical PNG is a seed.

## Exact pilot matrix

| Candidate id | One approved genuine SVG seed | Narrow action delta | Fixed random seed | Future narrative use |
|---|---|---|---:|---|
| `staff-flourish-apex` | `quackster-casting.svg` | `deliberate staff-flourish apex: feet planted; staff sweeping overhead; free wing counterbalances; cloak tip trails the motion; preserve the seed's exact staff and costume orientation; no portal or extra magic` | 24082401 | possible apex cel for a named staff flourish |
| `hover-landing-contact` | `quackster-flying.svg` | `instant before landing from a brief hover: body upright; both orange feet extended toward the ground; staff stabilizes the descent; cloak lifts slightly; preserve the seed's exact staff and costume orientation; no rocket, vehicle, or scenery` | 24082402 | possible transition cel for hover/land |
| `portal-cast-release` | `quackster-portal-casting.svg` | `portal-cast release beat: one circular portal fully open beside Quackster, never behind the body; staff extended toward it; free wing braced; full silhouette and both feet visible; no extra character, text, or second portal` | 24082403 | possible release/hold cel for portal cast |

Each action composes with the existing Quackster identity/style lock. Before its request, the
pilot persists the exact final prompt, negative prompt, UTF-8 byte counts, source SVG path/hash,
transport PNG hash, model, strength, and fixed seed. The default SVG may appear beside a result
for operator context, but it is review evidence only and never a second provider input.

## Required gates before call one

1. The source guard rejects embedded raster, missing path geometry, catalog/hash mismatch, and
   any SVG outside the three exact configured inputs.
2. The transport test proves one transparent 1024px PNG is derived from the one SVG and no old
   PNG/reference path is read.
3. The multipart test proves exactly one `image`, `n=1`, `recraftv3`, strength `0.2`, fixed seed,
   prompt and negative prompt, with no image URL, plural images, style set, or second reference.
4. The budget test proves a fourth generation or seventh overall provider attempt is refused;
   each candidate permits at most one generation and one conditional removal attempt.
5. The isolation test proves raw opaque bytes are excluded from ordinary cache/candidate
   manifests and only independently transparent processed bytes become review candidates.
6. The persistence test proves a successful receipt lands before downstream alpha/evidence gates
   and a rerun refuses rather than silently spending again.

All runtime products must live below
`SA_Media/tmp/quackster-single-svg-seeded-pilot/<timestamp>/`: immutable preflight plan, exact
source/transport provenance, raw-provider quarantine, conditional processed candidate, response
metadata, cost ledger, per-candidate seed/raw/processed/checker/black/white/amplified-difference
review, and one batch contact sheet. Nothing may enter the ordinary cast-art cache, live assets,
registry, sequence manifest, or `SA_Media/renders`.

## Falsifier and blind spot

The method is falsified if any request uses other than one hash-approved SVG-derived transport,
the provider/cost contract differs, raw opaque output becomes ordinarily reachable, processed
alpha fails, or operator eyes judge the result off-hand, damaged, semantically muddled, or unable
to express the named beat. Source purity, alpha, hashes, palette, and contact sheets cannot
establish illustrator hand or motion cadence. This pilot can identify candidate drawings only;
it cannot approve a sequence or asset.

## Resting boundary

No provider call, credential read, source/media mutation, DuckTyper edit, generated candidate,
asset promotion, registry mapping, or production render occurred before this filing. Temporary
pilot products will remain under `SA_Media/tmp`; no output path under `SA_Media/renders` is in
scope.

All decisions, ruling-requests, and findings from this checkpoint are filed in the SOW chain:
yes.
