---
ruling: "354"
title: "SA_MEDIA_ROOT restructure: a tiered taxonomy (source/store/cache/
  renders/compiled/diagnostics), refactor-then-rename in four phases.
  Operator, direct: '$SA_MEDIA_ROOT has grown organic and chaotic... I
  don't even know how to navigate it' -- concrete trigger, 67 render
  dirs on disk, one comic-slides episode carrying six manual '-old'
  variants with zero canonical copy among them. Operator's own stated
  priority for this session: fix the media root FIRST, before the four
  pending build rulings (348/349/350/352), before any rasa-episode/
  comic-slides/HUD re-render. A read-only recon stream mapped every
  real directory, every real code path-construction call site (~30,
  confirmed by an independent sweep folded into the same rev), four
  independently-implemented and mutually-inconsistent cache-key
  schemes, two pre-existing fail-open doctrine violations, and a
  multi-contributor git-tracked absolute-path leak -- independently
  spot-checked by Master before this ruling. Sparring's design review
  (SPARRING-REVIEW-SA-MEDIA-RESTRUCTURE-2026-08-21) is adopted verbatim
  throughout: the taxonomy is endorsed with ONE BLOCKING REWORK (paid
  TTS voice audio must never sit under a directory whose policy is
  'safe to wipe wholesale' -- the exact failure the operator's cost
  axis exists to prevent), the hash-keyed world splits into a
  never-wipe store/ tier and a free cache/ tier accordingly,
  chiptune-ir folds into store/ rather than getting its own top-level
  directory, and the 22G vendor archive zips are ruled OUT of the
  managed taxonomy entirely (free to redownload, zero code references).
  The charter is REFACTOR-THEN-RENAME: a Phase 0 fixing two fail-open
  violations and a path-leak writer (dispatchable now, independent of
  everything else), Phase 1 consolidating ~30 scattered path-
  construification call sites onto one shared resolver behind a golden
  byte-identical path-snapshot test and a conformance lint (zero
  layout change, independently valuable even if the rename never
  happens), Phase 2 piloting the new layout on exactly one slug (the
  operator's own 975 trigger case) with operator eyes on the result,
  Phase 3 batch-migrating everything else via a recorded manifest. The
  operator's own priority sequencing (restructure -> the four pending
  rulings -> rasa re-renders) is independently endorsed as technically
  correct, not merely followed as instruction. Three blocking
  conditions bind every phase: no deletion anywhere, ever, in this
  charter (moves only, inventoried file-count+bytes equal before and
  after); pilot-before-batch; and cache-KEY computation is untouchable
  (locations move, keys do not -- touching a key scheme, especially
  audio's, would silently re-charge real money for the whole corpus)."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, direct, 2026-08-21, live in-session: '...this
  has grown organic and chaotic, I don't even know how to navigate
  it... Let's prioritize this and restructure SA_Media... Start there
  and once we have fixed all that, we handle those pending rulings. And
  only at the end we do again the rasa episode renderings.' Master
  dispatched a read-only recon stream (zero writes under
  $SA_MEDIA_ROOT, confirmed), independently spot-checked its most
  load-bearing claims directly (the -old suffix is confirmed never
  code-generated; the cast-art-staging path convention matches
  stagingPath.ts exactly; the git-tracked path-leak count and its
  multi-contributor nature both independently reproduced), then engaged
  Sparring (org-2d) for a design review before chartering, per the
  operator's own confirmed preference for the same blocking-conditions
  treatment the SVG asset storage migration received. Sparring's filed
  review is adopted verbatim throughout this ruling."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/sa-media-restructure-recon/
conformance: "Fix conforms when, per phase: PHASE 0 -- the two fail-open
  MediaRootUnsetError violations (chiptune/scripts/preference-
  session.ts, cli/archive/hardened-batch-render.mjs) throw instead of
  falling back to /tmp or cwd(), matching cast-art-pipeline's own
  established precedent; the audio-report writer(s)
  (voice/src/cli/generate-from-ir.ts and its near-duplicate in
  studio/src/cli) stop emitting a hardcoded absolute local path into
  git-tracked .episode-cache/*.audio-report.json files (the existing 28+
  tracked fossils are left as historical record, not backfilled).
  PHASE 1 -- one shared resolver module owns every media-root path
  template; all ~30 real call sites (including the three inline
  renders/episodes/<slug> copies in comic-episodes' render.mjs/
  still-cover.mjs/still-cover-frame.mjs, the studio-web distribution.ts
  read-side consumer, and the three independent doctor implementations)
  route through it; a golden path-snapshot test proves the resolver
  reproduces every one of TODAY's real paths byte-identically before
  any layout change; a conformance lint fails any SA_MEDIA_ROOT env read
  or media-path join found outside the resolver module;
  vault-links.ts's provisioning list is widened to the real top-level
  directory set. PHASE 2 -- the resolver is flipped to the new tiered,
  nested-run taxonomy for exactly one slug (975-rasa-local-global-tools,
  the operator's own trigger case); its existing dirs are MOVED (never
  deleted) into the new shape; a fresh render lands in the new layout;
  operator eyes confirm the result before Phase 3 is authorized.
  PHASE 3 -- every remaining directory migrates via a recorded
  old-to-new mapping manifest; empties are pruned as a logged decision,
  not silently; slug aliases (e.g. memory-architecture vs
  001-memory-architecture) are resolved explicitly, never silently
  merged; the six 975 -old variants land as archived, mtime-derived-
  timestamp runs, never deleted (deletion is the operator's own later
  act, outside this charter's scope). THROUGHOUT ALL PHASES: zero files
  under $SA_MEDIA_ROOT are ever deleted by this charter; any move
  touching a paid or irreplaceable tier is preceded and followed by a
  file-count+byte-count inventory assertion, equal on both sides; none
  of the four existing cache-key computation schemes changes in any
  way, even though their four-delimiter inconsistency is recorded as a
  known, accepted, unfixed finding; the RULING-352 style-fidelity
  proxy's ground-truth negative-class bytes (the drifted candidates
  currently in cast-art-staging-old/) are inventoried and preserved,
  not lost, through whichever phase touches that directory."
binds: [sa-media-restructure-recon]
binds-class: stream
genre: ruling
---

# RULING-354 — SA_MEDIA_ROOT restructure: a tiered taxonomy, refactor-then-rename

## Provenance

The operator, live in-session, looked directly at `$SA_MEDIA_ROOT` and found it
unnavigable — the concrete trigger being a single comic-slides episode carrying six manual
`-old`/`-oldN` render directory variants with no canonical copy among them. The operator
set an explicit priority for this session: fix the media root first, before the four
pending build rulings (RULING-348/349/350/352) are built, and before any rasa-episode/
comic-slides/HUD content is re-rendered.

This ruling follows the same discipline as every other cross-cutting infrastructure
question this session: real recon before design, real design review before charter. A
dispatched stream performed a strictly read-only census of `$SA_MEDIA_ROOT` (zero writes,
confirmed) and a full repo-wide sweep of every real path-construction call site. Master
independently spot-checked the recon's most load-bearing claims before acting on them:
confirmed the `-old` suffix is genuinely never generated by any code (a pure manual
workaround); confirmed `cast-art-staging`'s real path convention matches
`stagingPath.ts`'s own documented shape exactly; confirmed the git-tracked hardcoded-path
leak's count and its multi-contributor nature (a second contributor's home directory
appears in tracked files) both independently. Sparring then reviewed the proposed
taxonomy design; its filed review is adopted verbatim below.

## 1 — The organizing principle: a tier is a policy, not a location

**Adopted verbatim, per Sparring's cosign — the single test every directory in the new
taxonomy must pass:** the operator's two axes (cost, cardinality) are retention and
duplication POLICIES, not decorative labels. A taxonomy is sound exactly where every byte
under a given directory shares the same policy, and defective exactly where it does not.

**1a — Blocking rework, now fixed at the ruling level, not left to the build stream to
discover:** the original recon proposal filed paid TTS voice audio
(`.narrative-cache/audio`) under a "safe to wipe wholesale" cache tier — directly
contradicting that same proposal's own cost table, which correctly classifies TTS audio as
REAL MONEY. A cleanup script honoring a wipe-safe tier's own label would one day delete
money. **Ruled: the hash-keyed world splits by cost into two tiers — `cache/` (free,
genuinely wipe-safe: translate, narrate, align, video-audio, chiptune-wav) and `store/`
(hash-keyed, NEVER wipe-safe: audio, chiptune-ir).** The wipe-safe label is then true of
every byte under it — the entire point of having tiers at all.

**1b — Chiptune IR folds into `store/`, not a bespoke top-level directory.** Its retention
policy ("keep, never auto-prune") is identical to `store/`'s own policy — a new top-level
directory per single carve-out is exactly how a taxonomy re-accumulates the same disorder
this ruling exists to fix. Ruled: `store/chiptune-ir/<hash>/`. This keeps all three
top-level classes honest and exhaustive: `source/` is name-keyed, human-curated canon;
`store/` is hash-keyed, kept, derived-but-costly; `cache/` is hash-keyed, disposable. No
fourth category.

**1c — The 22G vendor archive zips (Sonniss/Kenney) are ruled OUT of the managed taxonomy
entirely.** By the cost axis they are the exact opposite of `source/`'s policy — free to
redownload, zero code references anywhere in the repo (confirmed by the recon). Keeping
them inside the never-prune tier makes that tier 22G heavier and its backup/durability
story 22G worse for no reason. **Ruled: excluded from tier policy entirely** — a `vendor/`
sibling location or an off-root location, operator's own call on exactly where (§4 below),
but not gated by or blocking any phase of this charter.

**1d — Anchors get an explicit decision, not inherited ambiguity.** The recon's own
classification is internally contradictory (files them under wipe-safe cache, but its own
prose calls them "cost-bearing-ish... fetched once" from external, possibly-ephemeral
sources — a deleted tweet does not re-fetch). **Ruled: anchors move to `store/`** (the
conservative, loss-averse choice, consistent with 1a's own reasoning) — a build stream may
propose `cache/` instead only with the loss explicitly accepted in writing in its own SOW,
never silently.

**Everything else in the original proposal is endorsed as designed:** `source/` (with
avatars getting a structurally-visible, name-keyed home — the operator's own named
requirement for external/inserted images like the Karpathy avatar, satisfied);
`cast-art/staging/` mirroring the already-ruled `stagingPath.ts` convention exactly;
`compiled/` unchanged in shape but its tier policy now stated explicitly (not wipe-safe —
it holds paid voice mp3s); `diagnostics/` merging `render-diagnostics/` and
`viz-harness/` as the same class of iteration/comparison-harness output; dead directories
(`renders/covers/`, `renders/videos/`, `generated/backgrounds/`,
`generated/blog-headers/`) pruned as one explicit, logged decision rather than silently
carried forward as ceremony.

## 2 — The charter is refactor-then-rename: four phases, not one rename pass

**Adopted verbatim, per Sparring's cosign.** The recon's own numbers force this shape:
~30 real path-construction call sites, at least four independent inline copies of the same
`renders/episodes/<slug>` pattern alone, 15+ independently scattered environment-variable
reads, and three separately-implemented `doctor`-style health checks. A rename-first
charter would be a fleet-wide grep-and-hope across code that is not, today, centralized
enough to trust a single find-and-replace.

**Phase 0 — independent, dispatchable now, no dependency on anything else in this
charter:**
1. Fix the two confirmed fail-open `MediaRootUnsetError` violations
   (`packages/chiptune/scripts/preference-session.ts`,
   `packages/cli/archive/hardened-batch-render.mjs`) — both currently fall back silently to
   `/tmp` or `process.cwd()` when `SA_MEDIA_ROOT` is unset, directly contradicting the
   fail-closed precedent `cast-art-pipeline/src/core/stagingPath.ts` already establishes and
   documents. A migration running over code that can silently write to a scratch path
   would scatter artifacts during the migration itself — this must be fixed before Phase 1
   touches anything.
2. Fix the audio-report writer(s) (`packages/voice/src/cli/generate-from-ir.ts` and its
   near-duplicate in `packages/studio/src/cli`) so they stop emitting a hardcoded absolute
   local path into newly-generated, git-tracked `.episode-cache/*.audio-report.json`
   files. The 28+ existing tracked fossils (confirmed genuinely multi-contributor — a
   second engineer's home directory appears in tracked files, not just this machine's own)
   are left in place as historical record, not backfilled or rewritten.

**Phase 1 — consolidate, zero layout change:** one shared resolver module owns every
media-root path template in the repo. All ~30 real call sites route through it, including
the three inline copies of the `renders/episodes/<slug>` pattern in `comic-episodes`'
`render.mjs`/`still-cover.mjs`/`still-cover-frame.mjs`, the read-side consumer in
`apps/studio-web/src/server/distribution.ts`, and all three independent `doctor`
implementations (consolidated onto one shared health contract). `vault-links.ts`'s own
provisioning list is widened to the real top-level directory set, since the file is open
for this work anyway. **Two hard gates, both required before Phase 2 may start:** (a) a
golden path-snapshot test proving the new resolver reproduces every one of TODAY's real
paths byte-identically — Phase 1 changes zero observable behavior by construction; (b) a
mechanized conformance lint (the same `dep-lint` pattern this repo has already proven
elsewhere) that fails any `SA_MEDIA_ROOT` env read or media-path join found outside the
resolver module. Phase 1 is independently valuable even if the rename in Phase 2/3 never
happens — it does not wait on operator approval of the new taxonomy shape to be worth
doing.

**Phase 2 — pilot, exactly one slug:** the resolver flips to the new tiered, nested-run
taxonomy (§3 below) for the operator's own trigger case, `975-rasa-local-global-tools`.
Its existing directories MOVE (never delete) into the new shape; a fresh render is
produced through the new paths; the operator's own eyes confirm the result before Phase 3
is authorized. First-migrated-proves-the-pipe — the same discipline RULING-352 already
applied to cast-art Track 2 bulk generation.

**Phase 3 — batch:** everything else migrates via a recorded manifest naming every
old-to-new directory mapping explicitly. Empty directories are pruned as a logged decision,
not silently dropped. Slug aliases (e.g. `memory-architecture` vs.
`001-memory-architecture`) are resolved explicitly in the manifest, never silently merged
into one. The six `975` `-old` variants land as archived runs under the new nested-run
shape, with mtime-derived timestamps standing in for the run identity they never recorded
at creation time — **deleting any of them is the operator's own later act, outside this
charter entirely.**

## 3 — The four open questions: nest runs under slugs, don't prefix flat

**Adopted verbatim, per Sparring's cosign — a structural answer that dissolves two of the
four open questions at once, not a compromise between them.**

The original proposal was `renders/<surface>/<TS>-<slug>/` (flat, timestamp-prefixed).
**Ruled instead: `renders/<surface>/<slug>/<YYYYMMDDHHMMSS>/`** — slug as its own
directory level, run directories nested inside it.

- **Slug is content identity; timestamp is run identity — they are different facts and
  belong in different path segments.** HUD's own slug already IS its post date (this
  product's own documented convention: HUD post slugs are dates) — under nesting, HUD
  becomes `renders/hud/2026-08-21/20260821153000/`, no redundancy, no folding decision
  required, and same-day re-renders become distinct, non-colliding runs under one slug.
  **Open question 1 (HUD date-vs-timestamp keying) is resolved by construction, not
  decided by fiat.**
- The `-old` pathology is fundamentally PER-SLUG iteration — the operator's own six-variant
  complaint is "which of these renders of 975 is current," not "which renders across the
  whole surface are current." Nesting groups one slug's runs together in one place,
  lexically chronological under a directory listing; a flat prefix scatters one slug's
  runs across the surface directory, interleaved with every other slug's own runs. Nesting
  answers the operator's actual complaint; a flat prefix only answers a narrower version of
  it.
- **Open question 2's answer:** the run DIRECTORY itself carries the timestamp (the
  operator explicitly asked for `ls`-legible freshness, which only a directory name can
  give — a manifest file cannot), AND every run directory additionally carries a small
  `manifest.json` (exact render time, git SHA, the command that produced it, brand,
  the format list produced) — the dirname serves the human, the manifest serves any future
  tooling. Files inside a run directory keep their existing names; the run directory itself
  is the unit that moves, gets compared, or gets archived.
- **One consequence charted explicitly, not left implicit:** any read-side consumer that
  currently expects `renders/<surface>/<slug>/` to directly contain files (e.g.
  `distribution.ts` serving a rendered MP4 back to the browser) now needs a
  latest-run resolution step — implemented once, inside the shared Phase-1 resolver, never
  reimplemented per-consumer. This is a further, independent reason Phase 1's consolidation
  must land before Phase 2's rename: latest-run logic needs exactly one home.

**Open question 3 (migration mechanics)** is answered by §2's own four-phase shape — the
recon's own instinct (this needs more than a rename) was correct, and the real call-site
count proves it.

**Open question 4 (do the 22G archives belong in the managed taxonomy at all)** is answered
at §1c: no. Exactly where they live instead (`vendor/` under the same root, or fully
off-root) is the operator's own disk-layout preference, not a design fork this ruling needs
to resolve, and it gates no phase of this charter.

## 4 — Three blocking conditions, binding on every phase

1. **No deletion, anywhere, in any phase of this charter.** Every phase moves files; none
   deletes them. Any move touching a paid or irreplaceable tier (`store/`, `source/`,
   `compiled/`'s voice audio) is preceded and followed by a real inventory assertion — file
   count and total bytes, both sides, asserted equal, not merely "looked about right."
2. **Pilot before batch.** Phase 2's single-slug pilot, with a recorded operator-eyes
   verdict, gates Phase 3 — no build stream may skip ahead to batch migration on its own
   judgment that the pilot "obviously worked."
3. **Cache-KEY computation is untouchable, in any phase.** This charter moves cache
   LOCATIONS only. The four existing, independently-implemented, mutually-inconsistent
   cache-key schemes (`cast-art-pipeline`, `episode-materializer`'s synth and narrate-code
   stages, `episode-compiler`'s anchor/overlay cache — each real sha256-hex, each using a
   different field-join delimiter) are RECORDED here as a known, real, accepted finding —
   and explicitly NOT fixed by this charter. Each scheme is internally consistent and
   separately namespaced, so the inconsistency is ugly but harmless as long as it is left
   alone. Touching any key-computation function changes what its own cache entries hash to
   — for `audio/`'s scheme specifically, that would silently invalidate the entire existing
   paid-TTS cache and re-charge real money to regenerate all of it. If key-scheme
   unification is ever wanted, it is its own future charter with its own explicit re-key
   migration plan — never a side effect of this one. The synth cache key's own documented
   byte-identity coupling to `@sa/studio`'s separate copy of the same function (named in the
   recon's own findings) is this repo's own existing warning label on this exact risk;
   honor it.

## 5 — Two cross-ruling interactions, named so this migration does not eat its own evidence

1. **RULING-352's style-fidelity proxy spike depends on real, existing negative-class
   ground truth — the confirmed-drifted cast-art candidates currently sitting in
   `cast-art-staging-old/`** (a directory name that already mismatches the real code
   convention, per the recon's own Risk 8, and which sits directly in this migration's own
   path). **Ruled, as a condition on whichever phase touches this directory:** the full
   staging tree, including every file under `cast-art-staging-old/`, is inventoried and
   preserved through the migration — those hash-named candidates are RULING-352's own
   named negative class for its A/A pose-invariance control; losing or silently renaming
   them destroys that control's ground truth. Reconciling `cast-art-staging-old` against
   the real `cast-art-staging` convention happens in this same pass, as one recorded,
   logged move — not as an accidental byproduct.
2. **The operator's own sequencing (restructure, then the four pending build rulings, then
   rasa re-renders) is independently endorsed here as technically correct, not merely
   followed as instruction:** RULING-348/349/350/352's own build work will create entirely
   new output classes (a `07-cover` materialize stage, pulp covers, a contact-sheet
   promotion tool) — better those are born directly into the new, tiered, nested paths than
   built once and migrated a second time later. Re-rendering rasa content only after both
   the restructure and the four rulings land means no fresh render ever has to land in the
   old, disordered layout at all. **The one named carve-out:** Phase 0's own fail-closed
   fixes, and the separately-standing `flipSafe` dispatch (ruled 2026-08-20, still owed,
   unrelated to this restructure), are both small and independent enough that they must not
   queue behind this charter — they may proceed in parallel.

## Dispatch order

0. Phase 0 (fail-open fixes, path-leak writer fix) — independent, dispatchable immediately.
1. Phase 1 (resolver consolidation, golden snapshot test, conformance lint,
   `vault-links.ts` provisioning widening) — gates everything after it.
2. Phase 2 (single-slug pilot on `975-rasa-local-global-tools`, operator-eyes verdict) —
   gates Phase 3.
3. Phase 3 (full batch migration via a recorded manifest) — the charter's own completion.

Only after Phase 3 lands: the four pending build rulings (RULING-348/349/350/352) are
chartered for implementation, and only after those land: rasa-episode/comic-slides/HUD
content is re-rendered, per the operator's own stated priority, independently endorsed
above as the technically correct order, not merely the requested one.

## Acceptance

Phase 0: both fail-open violations throw on unset `SA_MEDIA_ROOT`; new audio-report writes
never embed an absolute local path. Phase 1: the golden path-snapshot test passes (byte-
identical to today's real paths); the conformance lint is live and green; zero call sites
outside the resolver construct a media path. Phase 2: `975`'s directories are moved (not
duplicated, not deleted) into the new nested-run taxonomy; a fresh render lands correctly
in the new shape; the operator's own recorded verdict authorizes Phase 3. Phase 3: every
remaining directory is accounted for in the migration manifest (moved, archived, or
explicitly pruned as dead — never silently dropped); pre/post inventory counts match
exactly for every paid or irreplaceable tier touched; all four cache-key schemes remain
byte-identical to their pre-migration selves; RULING-352's staging ground truth is
confirmed intact by direct comparison, not assumed.

## Channel audit

The operator's own direct observation and stated priority sequencing are this ruling's
ground. A dispatched stream's read-only recon was independently spot-checked by this seat
before being trusted, on its most load-bearing and highest-consequence claims (the `-old`
suffix's manual origin, the staging-path convention match, the multi-contributor path-leak
finding). Sparring's design review is adopted verbatim throughout — the tier-is-policy
principle, the blocking rework on paid-audio placement, the two advisory reshapes, the
four-phase refactor-then-rename structure with its two Phase-1 gates, the three blocking
conditions, the nest-don't-prefix resolution of the open questions, and both cross-ruling
interactions. Nothing under `$SA_MEDIA_ROOT` has been touched by this ruling's own filing
— it charters real work, it does not perform any.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
