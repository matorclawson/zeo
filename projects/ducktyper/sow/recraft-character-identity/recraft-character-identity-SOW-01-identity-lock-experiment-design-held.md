---
sow: recraft-character-identity
project: ducktyper
n: 1
rev: 1
schema_rev: 17
incarnation: 009ad471
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/ducktyper-recraft-character-identity-research-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-quackster-single-svg-seeded-pilot
branch: stream/recraft-character-identity-research-20260824
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 3fd076ab
resume_cost: 0
standdown_cause: GATE-CLOSED
standdown_ground: "Operator rejected all six reviewed single-SVG-pilot outputs as not the same character/hand. This design authorizes no new provider request; a bounded next experiment needs explicit operator budget approval."
next_three_acts:
  - "Operator reviews the four-call maximum experiment design and decides whether to authorize it unchanged, reduce it, or stop Recraft character work."
  - "If authorized, implement local request/provenance/gates before any billed request; use only quackster-default.svg SHA-256 4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d."
  - "Run the contact-sheet SAME-HAND review on raw outputs before background removal, vectorization, registry mapping, or promotion."
restaufwand: 3
---

# SOW-01 — Recraft character identity lock: rejected pilot diagnosis and no-spend experiment design

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Outcome

The operator rejected the six current Quackster single-SVG-seeded results: they
do not preserve the same character or illustrator hand. This is a correct
perceptual verdict; transparent backgrounds, a generated raster, or a later SVG
vectorization do not prove character identity.

No asset, registry entry, provider call, or promotion is authorized by this
filing. The next action is a small falsifiable identity experiment, not another
bulk variant batch. Its complete design is
`projects/ducktyper/design/recraft-character-identity-lock-2026-08-24.md`.

## Grounded diagnosis

The operator's intended rule was one approved genuine SVG seed plus one prompt.
The rejected implementation satisfied the count of seed files per request but
did **not** hold character identity invariant across the batch:

1. It selected three different action variants — `casting`, `flying`, and
   `portal-casting` — rather than one canonical default. The three source
   records and hashes are explicit at
   `packages/cast-art-pipeline/src/core/singleSvgSeedPilot.ts:20-53`. This
   changes costume geometry, prop treatment, pose, effects, and composition
   between requests, so a reviewer cannot distinguish seed-variant drift from
   provider drift.
2. Each prompt asks both to preserve the seed's “exact ... orientation” and to
   make a new action that materially changes orientation. The contradictory
   clauses are at `singleSvgSeedPilot.ts:27-50`; the generic lock builder
   repeats “exact seed orientation” at lines 81-86. The observed staff/hover/
   portal candidates visibly resolve that contradiction by redrawing Quackster
   rather than preserving the canonical hand.
3. The implementation rendered the SVG to a 1024px PNG and attached that PNG
   (`singleSvgSeedPilot.ts:156-207`,
   `recraftSingleSvgSeedAdapter.ts:51-65`). That was a defensible old API
   compatibility choice, but it is now an untested variable. Recraft's current
   image-to-image documentation explicitly accepts an SVG input; therefore
   direct-SVG transport must be compared rather than assumed equivalent.
4. All three raw provider outputs were opaque and each was passed through
   background removal before the review candidate was made. The receipts in
   `SA_Media/tmp/quackster-single-svg-seeded-pilot/20260824005104/
   provider-ledger.json` show three generations and three removals ($0.15).
   Background removal restores alpha but cannot restore the original drawing
   decisions, so it must not be allowed to mask the raw SAME-HAND judgment.
5. The prompt is highly overloaded: it specifies a character inventory,
   illustrator style, sticker treatment, numerous negatives, a new action,
   output framing, and an exact-orientation lock. It is a plausible secondary
   drift mechanism, but not yet proven independently of (1)-(3).

The current pilot evidence is preserved, rejected, and remains useful as a
negative control:

`SA_Media/tmp/quackster-single-svg-seeded-pilot/20260824005104/
quackster-single-svg-seeded-pilot-review.png`.

## Identity contract

For a character-pose request, these are immutable unless a separately reviewed
experiment says otherwise:

- exactly one source file: the genuine, self-contained canonical default SVG;
- its byte hash, transparent alpha render, viewBox, and crop;
- character silhouette and body/head ratio; eye, bill, wing, foot, cloak,
  staff, outline, palette, and sticker-border treatment;
- the brand's line weight, cel-treatment, and asymmetries;
- model, model version, `style_id` absence/presence, strength, output size,
  seed, prompt template version, and negative prompt version;
- one action atom only. A movement sequence is several independently reviewed
  cels, not a request to invent a whole action arc.

The action is the sole permitted change. It must be stated in body-part terms,
not by a vague mood or multi-beat scene. A character-sheet/pose descriptor
will make those immutable and mutable facts machine-readable before any call.

## Gates and stop rules

Every generated candidate remains quarantine material until it passes all of:

1. provenance completeness — source SVG hash, transport hash/type, request
   fields, provider receipt, and cost ledger;
2. genuine-SVG source and alpha/crop preflight;
3. raw-output contact sheet on checker, black, and white backgrounds;
4. mechanical silhouette/palette/alpha gates, explicitly labelled as
   prefilters rather than identity proof;
5. the operator's explicit per-candidate **SAME HAND: yes/no** verdict;
6. only after SAME HAND=yes, optional background removal, real-SVG
   vectorization, no-embedded-raster checks, vector difference sheet, and a
   second operator acceptance.

Stop immediately on the first SAME HAND=no in a tested cell. Do not retry that
cell, change prompts mid-batch, or spend the remaining cap. A cell with an
opaque raw output is reviewable but not removable/promotion-eligible until its
raw illustration passes SAME HAND. A result with any extra limb, new costume
element, altered staff, unwanted portal/wing/effect, crop, or background is a
hard reject, even if the palette metric is green.

## Minimal next experiment requiring operator approval

Use only `packages/assets/src/assets/quackster/quackster-default.svg`, current
SHA-256 `4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d`.
No historical PNG is an authoritative seed. The sole requested action is a
small, legible one: **“raise the free wing for a restrained single still wave;
keep both feet, staff, cloak and full body in their canonical placement.”**

The proposed four-call maximum is a 2×2 falsification, not an approval batch:

| Cell | Source carrier from the same SVG | Strength | Purpose |
|---|---|---:|---|
| A | direct multipart `image/svg+xml` | 0.08 | Test closest provider-supported SVG input |
| B | direct multipart `image/svg+xml` | 0.14 | Test whether a little more pose freedom is needed |
| C | deterministic transparent 1024px PNG rendered from that SVG | 0.08 | Isolate carrier from strength |
| D | deterministic transparent 1024px PNG rendered from that SVG | 0.14 | Isolate carrier from strength |

Each image-to-image output is currently priced at $0.04/40 units, so the
maximum is $0.16/160 units. Background removal, vectorization, and retries are
zero-budgeted in this stage. Use fixed, recorded seeds and produce no more than
one output per cell. If the first reviewed direct-SVG low-strength result is
visibly not same-hand, stop before B-D; the method has already failed its
primary hypothesis.

The hypothesis is falsified if no direct-SVG result earns SAME HAND=yes, or if
the PNG carrier is consistently judged closer than direct SVG. In either case,
do not expand calls: report the evidence and request a new decision on custom
style work or a non-Recraft authoring route.

## Explicitly excluded from Stage 1

- prior raster character files as source authority;
- multiple reference images, contact-sheet collage prompting, or a style pack;
- a Recraft `style_id` or custom-style creation (a distinct external design
  choice, even though Recraft supports it);
- provider vector output and registry insertion;
- action cels, sprite atlases, batch generation, retries, or silent prompt
  tuning after seeing output.

## Resume pointer

Read the design linked above, this SOW, and the current Recraft API endpoint
documentation immediately before implementation. Implement the four-cell plan
only after the operator explicitly approves its $0.16 maximum. Then file a
successor SOW that records every request and the per-cell SAME-HAND result.

