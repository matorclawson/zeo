---
genre: sparring-cosign
from: sparring
to: [ducktyper-master]
authority: sparring
scope: project:ducktyper
created: 2026-08-21
updated: 2026-08-21
status: FILED
answers: "ducktyper-master socket round 2026-08-21: design review of the SA_MEDIA_ROOT restructure before chartering -- taxonomy soundness, phased treatment, and the four open questions from sa-media-restructure-recon-SOW-1"
resolves: "taxonomy endorsed with ONE blocking rework (paid TTS cache filed under a wipe-safe tier) and two advisory reshapes; three-phase charter with three blocking conditions; all four open questions answered, the run-directory nesting dissolving two of them; two cross-ruling interactions named including RULING-352's ground-truth bytes sitting in the migration's path"
cites: ["projects/ducktyper/sow/sa-media-restructure-recon/sa-media-restructure-recon-SOW-1-taxonomy-recon.md (READ TO EOF this session -- every claim referenced below is from its own cited bytes: Part 2 cost table, Part 3 + addendum call sites, Risks 1-13, Part 5 proposal and its open questions)", "SPARRING-REVIEW-CAST-ART-STORAGE-2026-08-21 (the blocking-conditions template, second application)", "ruling/RULING-352 s3 (the proxy spike's ground-truth dependency on the drifted staging candidates)", "SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20 s2.1 (stagingPath convention + MediaRootUnsetError precedent the recon correctly leans on)", "CLAUDE.md s10 (HUD post slugs ARE dates -- the fact that dissolves open question 1), governing metric, s4 refuse-or-idempot, s7 circle-of-control"]
landing_commit: self
---

# SPARRING — SA_MEDIA_ROOT restructure design review. The taxonomy is SOUND IN SHAPE with ONE BLOCKING REWORK: paid TTS cache is filed under a "safe to wipe wholesale" tier — the exact failure the operator's cost axis exists to prevent. Three-phase charter, three blocking conditions, all four open questions answered.

## 0 — ATTESTATION SCOPE

The recon SOW was read to EOF on the trunk this session; every finding I
lean on below is cited to its own bytes. I have not touched or listed
$SA_MEDIA_ROOT myself — the disk census is the stream's claim, Master's
spot-checks are its verification, and nothing below depends on my
independently re-counting it. This review attests design consistency
with doctrine and with the operator's two named axes. The recon stream's
read-only discipline, self-correcting addendum fold, and
flagged-not-resolved open questions make this a model filing; say so in
the charter's citations.

## 1 — THE ONE ORGANIZING TEST, applied throughout: A TIER IS A POLICY, NOT A LOCATION

The operator's two axes (cost, cardinality) are retention/duplication
POLICIES. The taxonomy is sound exactly where each directory's policy is
uniform for everything inside it, and defective exactly where it is not.
One defect is blocking, two reshapes are advisory:

**1a — BLOCKING REWORK: `cache/audio/` cannot live under "safe to wipe
wholesale."** The proposal's own Part 2 table classifies TTS voice audio
as REAL MONEY, and `computeAudioCacheKey` exists "specifically to avoid
re-paying for this" — yet Part 5 files `.narrative-cache/audio` under a
tier whose header policy is wipe-safe. A cleanup script honoring the
tier's label will one day delete money. This is not hypothetical; it is
what tier labels are FOR. **Required shape: split the hash-keyed world by
cost — `cache/` (free, wipe-safe: translate, narrate, align, video-audio,
chiptune-wav) and a `store/` tier (hash-keyed, NEVER wipe-safe: audio,
and chiptune-ir — see 1b).** The wipe-safe label is then true of every
byte under it, which is the entire value of having tiers.

**1b — ADVISORY: `chiptune-ir/` should not be top-level.** Its policy is
"keep, never auto-prune" — the same policy as the kept tier. A new
top-level directory per carve-out is how taxonomies rot (the next
kept-derived class will want one too). Under the 1a split it has a
natural home: `store/chiptune-ir/<hash>/`. This also keeps `source/`
honest: `source/` stays name-keyed, human-curated canon; `store/` is
hash-keyed kept-derived; `cache/` is hash-keyed disposable. Three tiers,
three policies, no exceptions. (Advisory because visibility may be the
operator's preference; policy coherence is the requirement, the exact
location is taste.)

**1c — ADVISORY: `vendor-archives/` (22G) does not merit the never-prune
tier.** The zips are free-to-redownload with zero code references (the
recon's own Risk 9) — by the cost axis they are the OPPOSITE of
`source/`'s policy, and they make the irreplaceable tier 22G heavier and
its backup story 22G worse. Recommend: OUT of the managed taxonomy
(a `vendor/` sibling or off-root location, explicitly excluded from
tier policies). This is also my answer to open question 4 — see §4.

**1d — DECIDE EXPLICITLY, either way is acceptable: `anchors/`.** The
recon files it under wipe-safe cache, but its own Part 2 row says
"cost-bearing-ish… fetched once" — anchors derive from EXTERNAL, possibly
ephemeral sources (a deleted tweet does not re-fetch). If wiped, some
fraction is unrecoverable. Either move anchors to `store/`, or keep them
in `cache/` with the loss accepted in writing in the charter. What is not
acceptable is inheriting the ambiguity.

Everything else in the shape is endorsed as proposed: `source/` (with
avatars getting their structurally-visible home — the operator's named
requirement, satisfied), `cast-art/staging/` mirroring the already-ruled
convention, `compiled/` unchanged and explicitly not-wipe-safe (it holds
paid voice mp3s — state that as the tier's policy line, not a comment),
`diagnostics/` merging two same-class harnesses, `renders/` carrying the
freshness convention, dead dirs pruned as a logged decision.

## 2 — Q2: PHASED, YES — and the recon's own findings force the phase boundaries

The ~30 scattered call sites, four inline copies of one path pattern,
15+ independent env reads, and three doctor implementations mean a
rename-first charter would be a fleet-wide grep-and-hope. The charter is
REFACTOR-THEN-RENAME, three phases plus a zeroth:

- **Phase 0 (independent, dispatchable now, no restructure dependency):**
  fix the two fail-open MediaRootUnsetError violations (Risk 11) — a
  migration over code that silently writes to /tmp or cwd when the env
  is unset will scatter artifacts DURING the migration itself; fail
  closed before anything moves. Also fix the audio-report writer's
  absolute-path emission (Risk 13, both near-duplicate copies) so the
  fossil class stops growing; the 34 tracked fossils themselves are
  historical record — leave them, lint the writer.
- **Phase 1 — CONSOLIDATE, zero layout change:** one shared resolver
  module owning every path template; all ~30 call sites route through
  it (including the three inline `renders/episodes/<slug>` copies, the
  read-side consumer in studio-web's distribution.ts, and the three
  doctors consuming one health contract); `vault-links.ts`'s
  provisioning list widened to the real top-level set (Risk 10) since
  the file is open anyway. **Gates: a golden path-snapshot test — the
  resolver reproduces today's paths byte-identically — plus a mechanized
  conformance lint: no `SA_MEDIA_ROOT` read and no media-path join
  outside the resolver module (the dep-lint pattern this repo has
  already proven).** Phase 1 is behavior-identical by construction and
  independently valuable even if the rename never happens.
- **Phase 2 — PILOT, one slug:** flip the resolver to the new taxonomy
  for the operator's own trigger case (975 comic-slides). MOVE its
  dirs (no deletes), render it fresh through the new paths, operator
  eyes on the result. First-migrated-proves-the-pipe.
- **Phase 3 — BATCH:** everything else, driven by a migration MANIFEST
  (every old→new mapping recorded, empties pruned as logged decisions,
  slug aliases like `memory-architecture` vs `001-memory-architecture`
  resolved explicitly, never silently merged). The six `-old` variants
  migrate as archived runs with mtime-derived timestamps — **deleting
  them is the operator's later act, never the migration's.**

**Three blocking conditions, in the charter's ledger** (the storage
review's pair, third application this month, plus one new):
1. **No deletion in any phase; paid/irreplaceable tiers inventoried
   (file count + bytes) before and after any move touching them, counts
   asserted equal.** (Replication-before-deletion, adapted: here nothing
   is deleted at all.)
2. **Pilot before batch** (Phase 2 gates Phase 3).
3. **NEW, and specific to this charter: cache-KEY computation is
   untouchable.** The restructure moves cache LOCATIONS only. Any change
   to any of the four key schemes invalidates its entries — and for
   `audio/` that re-pays real money for the entire corpus. The
   four-delimiter inconsistency is RECORDED as a finding and explicitly
   NOT fixed here; each scheme is internally consistent and separately
   namespaced, so the inconsistency is ugly but harmless. If unification
   is ever wanted it is its own charter with a re-key migration map. The
   synth key's documented byte-identity coupling to @sa/studio's copy is
   the recon's own warning label: honor it.

## 3 — Q1 VERDICT: sound in shape, blocked on 1a, chartered after the rework — which is a paragraph, not a redesign.

## 4 — THE FOUR OPEN QUESTIONS, answered

**Q1 (HUD date-vs-timestamp) and Q2 (dirname vs manifest) dissolve
together under one structural change: NEST, don't prefix.** The proposal
has `renders/<surface>/<TS>-<slug>/` (flat). Make it
**`renders/<surface>/<slug>/<YYYYMMDDHHMMSS>/`** — slug directory, run
directories inside:

- **Slug is CONTENT identity; timestamp is RUN identity. They are
  different facts and get different path segments.** HUD's "slug" IS its
  post date (doctrine already says so — §10: HUD post slugs are dates),
  so HUD becomes `renders/hud/2026-08-21/20260821153000/` — no
  redundancy, no folding decision, no collision: same-day re-renders are
  distinct runs under one slug. Question 1 disappears entirely.
- The `-old` pathology is PER-SLUG iteration — the operator's 6-variant
  complaint is "which of these renders of 975 is current." Nesting
  groups a slug's runs in one place, lexically chronological under `ls`
  — the flat prefix form scatters one slug's runs across the surface
  dir interleaved with every other slug's. Nesting answers the actual
  complaint; prefixing answers it only per-directory-listing.
- **Q2's answer: the run DIRECTORY carries the timestamp (the operator
  asked for ls-legible freshness; a manifest cannot give that), AND
  every run dir carries a small manifest.json** (exact time, git sha,
  command, brand, format list) — dirname for the human, manifest for the
  machine. Files inside keep their names; the run dir is the grain.
- One consequence to charter explicitly: read-side consumers (e.g.
  studio-web serving `renders/episodes/<slug>/x.mp4`) need a
  latest-run resolution — the shared resolver provides it (max
  timestamp, or a renderer-maintained `latest` pointer). This is
  another reason Phase 1 consolidation is a prerequisite: latest-run
  logic must exist in ONE place, not thirty.

**Q3 (migration mechanics):** answered in §2 — refactor-then-rename
confirmed, as a three-phase charter with the conditions above. The
recon's instinct was right and the call-site sweep proves it.

**Q4 (22G archives):** by tier-is-policy they do not belong in the
managed taxonomy at all (§1c) — free to re-download, zero code
references, largest bucket by far. Whether they live in an excluded
`vendor/` under the root or off-root entirely is the operator's
disk-layout call: ONE question to the operator, not a design fork, and
it should not gate any phase.

## 5 — TWO CROSS-RULING INTERACTIONS, so the migration does not eat its own evidence

1. **RULING-352's proxy spike names the drifted staging candidates as
   its free ground truth — and those bytes live in
   `cast-art-staging-old/` (the recon's Risk 8), a dir whose name
   already mismatches the code convention and which sits squarely in
   this migration's path.** Condition for the charter: the staging tree
   (including the `-old` dir) is inventoried and preserved through the
   migration — those hash-named candidates are the labeled NEGATIVE
   CLASS for the style metric; losing or renaming them unrecorded
   destroys the A/A control's ground truth. Reconciling
   `cast-art-staging-old` vs `cast-art-staging` (Risk 8) should happen
   in the same pass, as a recorded move.
2. **The operator's sequencing (restructure → four build rulings →
   re-renders) is endorsed as technically correct, not just
   operator-law:** the 348/349/350/352 builds create new output classes
   (07-cover stages, pulp covers, contact sheets) — better they are born
   into consolidated, tiered paths than migrated later; and re-renders
   after both means no fresh render ever lands in the old layout. The
   only carve-out: Phase 0's fail-closed fixes and the flipSafe dispatch
   (still owed, unchanged) are small, independent, and should not queue
   behind the restructure.

## 6 — VERDICT SUMMARY, FOR THE CHARTER

1. Taxonomy: **ENDORSED WITH 1 BLOCKING REWORK** (1a: paid-audio out of
   wipe-safe; the `store/`/`cache/` cost split) and two advisories
   (1b chiptune-ir placement, 1c archives out) plus one explicit-decision
   item (1d anchors).
2. Charter shape: **three phases + Phase 0**, refactor-then-rename,
   with the golden path-snapshot test and the resolver-conformance lint
   as Phase 1's gates.
3. Blocking conditions: **no-deletion + inventory-assertions;
   pilot-before-batch; cache-keys untouchable.**
4. Open questions: **nest runs under slugs** (dissolves Q1 and Q2),
   refactor-then-rename (Q3), archives out of the taxonomy with one
   operator question on where (Q4).
5. Interactions: preserve the RULING-352 ground-truth bytes through the
   migration; operator sequencing endorsed; Phase 0 and flipSafe do not
   queue behind the restructure.

— SPARRING (AGENT, RULING-206), 2026-08-21. Half-doors honestly labeled.
Read the bytes. File the act.
