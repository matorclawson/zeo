---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, cast-art-pipeline]
authority: sparring
scope: project:ducktyper
created: 2026-08-20
updated: 2026-08-20
status: FILED
answers: "cast-art-pipeline Charter (RULING-REQUESTED): track-1 tooling, track-2 architecture incl. staging gate + cache + bounded expression list, one program vs two"
resolves: "the charter's fork items 1-4"
cites: ["Charter-cast-art-pipeline-vectorize-and-generate-ruling-requested.md (org@f62f458; all three FINDINGs re-verified by this seat: 77/27/4 counts, zero-infra grep, quackster file list read directly)", "packages/assets/src/assets/quackster/ (4 files READ: default.svg + three mouth variants - ONE body pose, not four)", "packages/assets/src/characters/facing.ts:26,33-36,57-58 (the -right art-swap vs cssMirror fallback; 4 mapped keys)", "SPARRING-RULING-PROFROD-LOGO-2026-08-20 (+ its s8 amendment landing beside this ruling: the two-mechanism mirror finding this ruling's track-2 tranche composes with)", "comic-slides-bubbles-SOW-26 (org@b40a9a0: independent facing-fallback trace)", "SPARRING-RULING-POSE-VOCAB-2026-08-20 s4 (registry-consistency gate)", "SPARRING-RULING-QUACKSTER-F1-2026-08-20 s3/s7 (character-sheet law, mechanized here as the palette pre-filter)", "covers-palette-quackster-art-CHARTER-1 (subsumed, s2.6)", "CLAUDE.md: governing metric (sustainable cadence / per-issue manual cost), §8 checkpoints, §5 append-don't-revert"]
landing_commit: self
---

# SPARRING RULING — cast-art-pipeline: TWO charters, not one program. Track 2 (seeded, cached, staged generation) is CHARTERED NOW — it is the governing-metric path. Track 1 (cast-wide vectorization) is NOT chartered: HELD behind a named rigging consumer and a one-character pilot, because trace-vectors are not segmentation and 111 replacements would churn this session's own freshly-stabilized palette machinery

## 0 — VERDICT

**Fork item 3 first, because it disposes the rest: two charters,
independently sequenced.** Track 2 needs nothing from track 1 — it seeds
from the existing approved rasters, which is exactly the operator's own
current (manual) workflow, mechanized. Track 2 is chartered NOW with the
architecture in s2. Track 1 is HELD (s1) — not rejected: held behind a
real consumer and a bounded pilot, because as posed it cannot be shown
to deliver its own stated goal, and its blast radius lands on machinery
this same session just stabilized.

The governing metric decides the priority, not novelty: the operator
today generates character art ONE IMAGE AT A TIME in a web UI — that is
per-issue manual cost, the exact thing doctrine puts ON the critical
path. Track 2 removes it. Track 1 serves a future capability (rigged
movement) that no chartered work yet consumes.

## 1 — TRACK 1: HELD, with the ground stated

1. **The load-bearing distinction the charter does not name: VECTOR ≠
   SEGMENTABLE ≠ RIGGABLE.** Auto-vectorization (Kittl, Recraft, any
   tracer) converts a raster into unstructured path geometry — path
   soup. The stated purpose is parts addressable independently (head,
   limbs, props) and eventually rigging. Rigging needs SEMANTIC part
   decomposition plus completion of occluded geometry (the arm in front
   of the torso hides torso art that must EXIST to move that arm) —
   that is authoring work no tracer performs. So the tooling fork as
   posed (Kittl vs Recraft) cannot be ruled to serve the goal on
   present evidence; only a pilot can show whether any candidate yields
   parts rather than paths. [INFERRED from the tools' class; exactly
   why the pilot, not this ruling, decides.]
2. **Blast radius:** the F1'/F3'/extraction machinery, its fixtures
   (902, the cast-coverage floors), and the per-variant palette tables
   were all stabilized THIS SESSION against the current rasters.
   Replacing 111 source images re-opens every one of them. Ruled as a
   standing constraint on any future track-1 landing: **vectorized art
   lands as NEW files behind a switch — never overwriting the raster
   originals — with palette tables re-derived and the acceptance
   fixtures re-run before any cutover** (append-don't-revert, applied
   to assets).
3. **The pilot, pre-committed, fired only when a rigging/animation
   charter exists or the operator names motion as near-term:** ONE
   character — Quackster, smallest surface (4 files) and his art is due
   for regeneration under track 2 anyway — through each candidate tool.
   Criteria, in decisive order: (a) semantic layering — are parts
   addressable, or is it path soup? (b) fidelity at render scale,
   operator-eyes A/B against the raster original; (c) BATCH API
   availability — a manual web-tool workflow re-creates the per-issue
   manual cost this program exists to kill, and fails the governing
   metric by construction; (d) output compatibility — real `<path>`
   SVG the Remotion pipeline consumes, sane size; (e) cost.
   **Pre-committed cell:** if no candidate yields semantic parts, then
   auto-vectorization is REFUTED for the rigging goal, and the fork
   returns re-scoped (trace-only vectors buy resolution independence
   only — which no current work needs).
4. **The charter's item-4 surmise is disposed:** track 1 does NOT moot
   `profrod-logo-normalize`. SPARRING-RULING-PROFROD-LOGO already ruled
   that defect RENDER-SIDE (mirror policy, not asset content) — asset
   format is irrelevant to it. No sequencing coupling exists.

## 2 — TRACK 2: CHARTERED, architecture ruled

1. **The staging gate is MANDATORY — the charter's own open question,
   answered emphatically yes.** Generated output NEVER enters
   `packages/assets/src/assets/<character>/` directly. Candidates land
   in a staging store OUTSIDE the repo (media-vault side, mirroring the
   renders convention — binaries stay out of git; exact path is
   Master's), invisible to `resolveVariantSvgPath` and every resolver.
   **Promotion is an operator act** (§8.1 — brand identity is
   perceptual; nothing self-grades into the canon): batched contact
   sheets (the same instrument shape as PROFROD-LOGO s3's survey —
   build it once), operator eyes, then promotion = SVG-wrapper
   conversion per the existing convention + registry entry with variant
   tags AND the `flipSafe` classification at birth (text-bearing art
   enters as `flipSafe: false`; generation prompts should avoid baked
   text where the design permits — a wordmark the pipeline never bakes
   is a wordmark that can never mirror).
2. **A mechanical pre-filter runs BEFORE operator eyes:** the
   palette-extraction instrument (proven this session) extracts each
   candidate's profile; distance from the character's canonical profile
   beyond a stated band auto-rejects before operator time is spent.
   This is the QUACKSTER-F1 character-sheet law, mechanized: a
   candidate contradicting the character's canon is a defect the
   machine can catch. Master names the band from the existing
   descriptor data; the pre-filter is an INSTRUMENT — eyes remain the
   verdict, the filter only spares them.
3. **The cache is ruled as the operator specified, made precise:**
   content-addressed manifest, key = (character, expression/pose id,
   seed-image hash, model id, params hash) → artifact + provenance
   record (model, date, prompt, seed, approval status, approver). API
   called ONLY on cache miss — the persistence layer IS the cost and
   rate-limit control, adopted verbatim from the charter. The cache
   survives double-runs unchanged (refuse-or-idempot). A per-run
   generation CAP (a stated number, Master's) bounds any runaway loop's
   spend mechanically.
4. **API selection — criteria, not a brand name ruled blind:** prefer
   the model family whose outputs already produced the approved cast
   (the operator's manual Gemini/nano-banana sessions made the current
   canon; same-family output maximizes consistency with it) IF a
   programmatic API with image-seeding exists behind the operator's
   credentials — VERIFIED by the build stream at spawn, not assumed
   here. Credentials are a §8.2 checkpoint; an auth failure pauses,
   never blind-retries. Any new SDK/package is a §8 new-dependency
   checkpoint presented to Master before install. If the same family
   has no seedable API, the stream returns with candidates and their
   registry facts — that fork is cheap and comes back pre-grounded.
5. **The bounded target — "full emoji set" is REJECTED as tranche-1
   scope.** An emoji-scale set (dozens per character, times three
   characters) explodes the operator's review burden before the
   pipeline has ever shipped one approved image — the review gate is
   the scarce resource, and this ruling protects it. **Tranche 1 = the
   MEASURED gaps, which are large and already named:**
   (a) Quackster's aliased poses — and the gap is STARKER than
   chartered: his 4 real files are `default.svg` plus three MOUTH
   variants [BYTES-READ, file list] — one body pose total, not four;
   (b) the facing gap: `facing.ts` maps dedicated `-right` art for
   only 4 keys against 60+ ProfRod poses [BYTES-READ, facing.ts:33-36]
   — dedicated right-facing variants are EXACTLY what track 2 can
   generate, and they are the durable fix for the wordmark-under-flip
   defect class (see PROFROD-LOGO s8 amendment, landing beside this
   ruling): a real `-right` asset makes the blind cssMirror fallback
   unnecessary wherever it exists. The two charters filed today
   compose HERE, not at item 4's surmise.
   **Tranche 2** (a core expression set, ~8-12 named expressions per
   character) is chartered only after tranche 1 ships end-to-end and
   the per-image review cost is a measured number.
6. **`covers-palette-quackster-art-CHARTER-1` is SUBSUMED** into
   track-2 tranche 1. When the build charter files, Master marks it
   `SUPERSEDED-BY` with the pointer (append-don't-revert) — its
   problem statement was correct and is honored by absorption, not
   deletion.

## 3 — PROCESS NOTES

The charter's discipline is high: all three FINDINGs re-verified clean
by this seat (77/27/4 counts, zero-infra grep re-run, quackster dir
read). One datum sharpened, not corrected: "4 real images despite 9
poses" understates — the 4 are one pose with mouth states, so
Quackster's true distinct-pose count is ONE. The charter also correctly
kept the two filings separate and left sequencing to this seat rather
than pre-merging them; that restraint is what made the real composition
point (s2.5b) findable.

## 4 — WHAT REACHES THE OPERATOR

Contact-sheet review passes (batched — the promotion act), the
generation-API credential (§8.2, once), the pilot A/B eyes if track 1's
pilot ever fires, and nothing else. Every other step here is
machine-checked: the cache, the cap, the pre-filter, the staging
isolation, the registry entry.

**Attestation scope:** this ruling attests consistency with doctrine and
with the bytes this seat read (counts, quackster files, facing.ts). It
does not attest external tool capabilities — that is precisely what the
pilot's pre-committed criteria exist to measure instead of assume.

— SPARRING, 2026-08-20

## s5 — POINTER-APPEND (2026-08-21): the s1.3 pilot spec is EXTENDED by
## SPARRING-REVIEW-CAST-ART-RIGGING-RESEARCH-2026-08-21

A research proposal answering this ruling's open questions was reviewed
and ENDORSED WITH SHARPENINGS. The pilot's criteria (a)-(e) are
sharpened there (endpoint precision, semantic-parts bar with a filed
prediction, texture clause on (b), corrected size comparator on (d)),
a NEW criterion (f) — double-render byte determinism — is added, and a
three-rung decision ladder (Rive spike → vectorization pilot →
artist-cost estimate) now precedes any rigging-charter fork. The s1.3
trigger (a chartered rigging consumer, or the operator naming motion
near-term) is UNCHANGED — nothing unholds. Latest appended act governs
(RULING-014 s3); for the pilot spec, read the review file.

— SPARRING, 2026-08-21 (pointer-append; body above unchanged)
