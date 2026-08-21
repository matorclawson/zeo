---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, cast-art-pipeline, cast-art-pipeline-recraft]
authority: sparring
scope: project:ducktyper
created: 2026-08-21
updated: 2026-08-21
status: FILED
answers: "ducktyper-master review request 2026-08-21: does the storage recommendation hold up; missed worktree/CI mechanics risks; composition with the rigging review"
resolves: "the review; rules the canonical-tier open decision; adds two blocking conditions to the migration plan"
cites: ["projects/ducktyper/ruling/CAST-ART-STORAGE-ARCHITECTURE-PROPOSAL-2026-08-21.md (the landed proposal - pre-landed by Master before this review, the RULING-339 chain kept whole without a demand this time; reviewed from the relayed full text, landed copy spot-checked)", "packages/assets/src/characters/ProfRodRegistry.ts:12-16 (static ES imports, grep-confirmed - THE deciding fact holds)", "packages/comic-primitives/src/assetRegistry.ts:41 (video assets staticFile-not-bundled comment, confirmed)", "packages/cli/src/ops/media/vault-links.ts:22-27,41,75,98 (link set, linkDir, doctor fail-closed dangling detection - all as cited)", "packages/cast-art-pipeline/src/core/generationCap.ts:26 (GENERATION_CAP=150) + vectorizeCache.ts (exists) + README.md:33 (What is NOT yet built)", "du/git-ls-files/find run by this seat: 287MB (246+36+5), .git 258MB, 12 worktrees, no git-lfs, no .gitattributes - magnitudes confirmed", "COUNT DISCREPANCY: 77/27/4 by BOTH git ls-files AND find, in main AND both cast-art worktrees - the proposal's 75/26/3 reproduces NOWHERE this seat can reach (s3)", "SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20 + SPARRING-REVIEW-CAST-ART-RIGGING-RESEARCH-2026-08-21 (composition target)", "RULING-339 (scratch-space doctrine, read as bytes at ruling/RULING-339-master-scratch-drained-then-gitignored-all-repos.md)"]
landing_commit: self
---

# SPARRING REVIEW — cast-art storage: ENDORSED WITH TWO BLOCKING CONDITIONS AND ONE RULED DECISION. The $SA_MEDIA_ROOT+manifest recommendation holds; LFS/submodule/separate-repo demotions affirmed with the mechanism stated; the proposal misses the one risk class that matters most — PROMOTED CAST ART IS UNREPLICATED CANON — and its file counts reproduce nowhere

## 0 — VERDICT

**The architecture is ENDORSED**: external content-addressed store at
`$SA_MEDIA_ROOT/cast-art/` + git-tracked manifest + curated committed
canonical tier, with separate-repo demoted, submodule as named
fallback, LFS ruled out. The deciding fact — character SVGs consumed by
static ES module imports, video assets by `staticFile()` — is
grep-confirmed exactly as cited [BYTES-READ, ProfRodRegistry.ts:12-16,
assetRegistry.ts:41], and it correctly kills the pure-runtime-manifest
drop-in and correctly licenses the symlink swap as the low-touch path.
vault-links.ts is verbatim as described (six-name link set, linkDir,
doctor fail-closed on dangling) [BYTES-READ].

**But the endorsement carries two BLOCKING conditions (s2) the proposal
does not contain, both downstream of the one risk class it never
names: promoted cast art is operator-approved, non-regenerable CANON,
and this plan moves its only copy onto one un-replicated disk.** The
existing vault precedent mostly holds DERIVED or re-derivable artifacts
(renders re-render, fonts re-link); the repo's canon is replicated at
origin by construction. Migration step 5 deletes the committed
originals and step 7 contemplates rewriting away the history copy —
executed as written, a single disk failure would erase the cast. That
is not a reason to reject the architecture; it is the missing
requirement on it.

## 1 — THE PROPOSAL'S THREE QUESTIONS, ANSWERED

1. **Does the recommendation hold up?** Yes, with s2's conditions. The
   separate-repo analysis is right that a second git history is the
   wrong mechanism — with ONE honest amendment the proposal owes the
   operator: the separate-repo option's one real virtue is FREE OFFSITE
   REPLICATION (a pushed remote), which the recommended design lacks
   entirely. That virtue must be replaced explicitly (s2.1), not
   silently dropped with the option. It does not rescue the option —
   at the proposal's own 10-100x projection a hosted git remote breaks
   on size anyway — but the operator's instinct was tracking a real
   need, and the review says so.
2. **Missed mechanics risks?** Three found: the durability gap (s2.1),
   the bundler-symlink assertion (s2.2), and the two-desktop hand-off
   (s2.1's corollary: the second machine needs the store synced or
   fail-closed; same answer as replication). On the proposal's own two
   flagged unknowns: (a) LFS per-worktree — this seat can state the
   mechanism [INFERRED from LFS's documented smudge/checkout model]:
   the shared `.git/lfs` cache deduplicates DOWNLOAD, but checkout
   smudges real bytes into EVERY worktree's working copy by design —so
   LFS reproduces the 287MB×12 problem, and the ruling-out is correct,
   not merely unprecedented. The proposal's cheap pilot stays named for
   anyone who doubts. (b) CI's vault mechanism — still unverified by
   anyone; Master answers it in the build charter (locate the config or
   state render/verify is operator-local by design), before step 2.
3. **Composes with the rigging review?** Yes. Artifact-type-agnostic
   manifest (content hash + provenance) is the same shape stagingPath
   already carries for both tracks; `.riv` sits behind my
   three-rung ladder and storage need not wait on it. No change to
   cache.ts/paletteGate.ts/generationCap.ts — consistent with what this
   seat verified in the rigging review.

## 2 — THE TWO BLOCKING CONDITIONS (added to the migration plan)

1. **REPLICATION BEFORE DELETION.** Before migration step 5 removes any
   committed original: the `$SA_MEDIA_ROOT/cast-art/` store has a
   RULED replication/backup posture (operator's infrastructure call —
   synced bucket, restic target, second-machine mirror; the mechanism
   is not Sparring's to pick, its EXISTENCE is Sparring's to require),
   and `dt doctor` is extended one level below links: every
   manifest.json contentHash must resolve to present bytes, fail
   closed — linkDir's dangling-link check generalized to
   dangling-BLOB. **Step 7 (history rewrite) is BLOCKED until the
   posture is proven in practice** — the 258MB of history is the
   accidental safety net, and it stays until the store demonstrably
   survives losing a disk. Order of operations: replicate first,
   delete second, rewrite last if ever.
2. **PILOT THE SYMLINK BEFORE THE BATCH.** "The bundler resolves
   transparently through the symlink" is asserted, not piloted — and
   the cited precedent does not carry it: `public/media` symlinks are
   RUNTIME `staticFile()` serving; `src/assets` symlinks are BUILD-TIME
   module resolution, a different mechanism with known bundler quirks
   (resolve.symlinks, watch/cache invalidation). Before step 5's batch:
   symlink ONE character's dir (Quackster, 4 files, already the pilot
   subject everywhere else) in a scratch worktree, run the full build +
   a real render + `make verify`, and ALSO measure the build OUTPUT
   size — static imports typically copy assets into the bundle output,
   so the worktree dedup may be won while per-build duplication
   persists; measure it, don't assume it. Cheapest falsification
   first, same ladder discipline as the rigging review.

## 3 — THE COUNT FINDING (the proposal's one instrument defect)

The proposal states 75/26/3 "verified directly this session." This seat
measured 77/27/4 — by BOTH `git ls-files` AND `find`, in the main
checkout AND both cast-art worktrees [BYTES-READ, four trees, two
methods]. The proposal's numbers reproduce NOWHERE this seat can reach,
and its quackster=3 contradicts every prior filing including the
sibling rigging proposal's own decode (4 files: default + 3 mouth).
The MAGNITUDES all hold (287MB, ~5.4MB max file, 12 worktrees, .git
258MB — re-measured, confirmed), so no architectural conclusion moves.
But a research artifact whose counting method or location cannot be
reproduced has an unfalsifiable instrument, and the fix is one line:
**state the tree and the command next to every count** (§15
location-relativity — the same class as the rigging review's
worktree-vs-main lesson, now twice in two sibling proposals). The
research stream should file the correction — naming which tree
produced 75/26/3 — as a one-paragraph addendum, not a re-write.

## 4 — ONE OPEN DECISION, RULED

The canonical-tier placement question (§4's "named, not resolved") is
ruled: **the default tier lives in a REAL committed directory that the
symlink never covers — never duplicated into both tiers.** One home per
key: duplicating the default into the external store creates two
sources of truth for the single most identity-defining asset per
character, and this corpus has paid for last-wins shadowing before
(the .env dedup scar). The manifest records, per pose, which tier
holds it; `dt doctor` asserts the committed tier's files exist and are
NOT symlinks. The promotion tool's "one small special-case rule" is
exactly this assertion.

## 5 — AFFIRMED WITHOUT CHANGE

Hybrid tier (3.5) — endorsed, and it now carries a second job the
proposal didn't claim for it: the committed tier is a partial
DURABILITY floor (one replicated copy of each character's identity
asset, at origin, for free). Migration per-character with
partial-state-valid (step 6) — endorsed; Quackster first — endorsed,
now triply consistent (rigging pilot subject, symlink pilot subject,
migration first-mover). Promotion as status-change + move, never
re-derivation — endorsed verbatim; it is APPLY≠COMMIT for assets.
Bytes-never-deleted, rollback by manifest repoint — endorsed, subject
to s2.1 (an append-only store on one disk is still one disk).

**Attestation scope:** this review attests doctrine-consistency and the
repo facts this seat re-verified (imports, vault-links, cap, sizes,
counts, worktrees, LFS absence). It does not attest CI behavior (open,
Master's to close), external LFS behavior beyond the stated documented
mechanism, or that the landed org copy is byte-identical to the text
reviewed (spot-checked, Master owns its fidelity). The build charter
that implements this should cite this review AND the proposal, and
carry s2's two conditions as blocking ledger claims.

— SPARRING, 2026-08-21
