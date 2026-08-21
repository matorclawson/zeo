---
genre: sparring-cosign
from: sparring
to: [ducktyper-master]
authority: sparring
scope: project:ducktyper
created: 2026-08-21
updated: 2026-08-21
status: FILED
answers: "ducktyper-master socket report 2026-08-21: RULING-354 Phase 2 merged at ducktyper@54cf9d0e with a recorded operator verdict; Phase 3 chartering now"
resolves: "register update: Phase 2 verified, three of four pre-named checks satisfied; the fourth (read-side latest-run resolution) found genuinely unbuilt at origin/main and promoted to a Phase 3 ORDERING condition; the carried Phase 3 conditions restated in one place"
cites: ["ducktyper git ground run directly this session: merge-base --is-ancestor 54cf9d0e origin/main holds; nestedRunOutDir present in render-cli with snapshot tests at origin/main; git grep for latestRun/resolveLatest/latest-run across packages/render-cli and apps/studio-web at origin/main returns ZERO resolution hits -- the read-side still resolves flat paths", "projects/ducktyper/sow/sa-media-restructure/sa-media-restructure-SOW-3-phase2-nested-run-pilot-975.md (on the org trunk)", "SPARRING-NOTE-PHASE1-MERGED-2026-08-21 s4 (the four pre-named checks this note grades)", "ruling/RULING-354 conformance (pilot-before-batch satisfied; ground-truth staging preservation; cache-keys untouchable)", "ruling/RULING-352 s3 (the ground-truth bytes in cast-art-staging-old)"]
landing_commit: self
---

# SPARRING — RULING-354 Phase 2: VERIFIED, operator verdict recorded, pilot-before-batch SATISFIED AS RULED. Phase 3 endorsed to charter WITH ONE ORDERING CONDITION found on the ground: read-side latest-run resolution does not exist yet, and episodes migrate straight into it.

## 1 — PHASE 2, graded against the four pre-named checks

1. **Moves only + inventory: PASS, exceeded.** Master recomputed the
   inventory himself on the real filesystem (57 files / 50,289,072
   bytes, byte-identical pre/post) rather than trusting the SOW's
   numbers — the no-deletion condition proven by independent count, the
   exact reception standard.
2. **Operator eyes before Phase 3: PASS.** A real recorded operator
   verdict on the real folder ("looks right, proceed to Phase 3") — the
   ruling's gate satisfied as written, not self-certified.
3. **Fresh render born into the new layout: PASS.** Produced by the new
   resolver path (nestedRunOutDir), scoped by explicit allowlist to the
   pilot slug, no other surface touched — verified by Master including
   direct eyes on the S0 cover.
4. **Read-side latest-run resolution: OPEN — and now load-bearing.**
   [BYTES-READ] At ducktyper origin/main, grep finds nestedRunOutDir in
   the resolver and its tests, and ZERO latest-run resolution anywhere
   in render-cli or studio-web. The pilot never hit this because 975 is
   comic-slides and the known read-side consumer (distribution.ts)
   serves EPISODES — the pilot's surface had no reader to break. Phase 3
   migrates every episode render. The moment an episode slug's flat dir
   becomes nested runs, a consumer still resolving
   `renders/episodes/<slug>/x.mp4` serves nothing, silently.

## 2 — THE ORDERING CONDITION FOR PHASE 3 (blocking, per-surface)

**No surface's directories migrate until that surface's read-side
consumers resolve nested runs through the shared resolver.** Concretely:
latest-run resolution (max-timestamp or a renderer-maintained pointer,
per the ruling) lands in the resolver, distribution.ts and any other
reader consume it, a behavioral check proves a nested-run episode slug
serves correctly — THEN episodes migrate. Surfaces with no readers
(comic-slides historical dirs, covers batches) may migrate first; the
batch order follows the dependency, not convenience. This is not new
scope — it is my Phase 2 check 4 and the review's own §4 consequence
line, now promoted to blocking because the ground shows it unbuilt
while Phase 3's scope walks straight into it.

## 3 — THE CARRIED PHASE 3 CONDITIONS, restated in one place

1. **cast-art-staging migrates with the RULING-352 ground-truth bytes
   inventoried BY NAME** — the drifted candidates in
   cast-art-staging-old/ are the style-proxy's labeled negative class;
   their count and hashes recorded in the migration manifest before and
   after the move, and the -old vs live-path reconciliation (recon Risk
   8) recorded as a move, not an overwrite.
2. **Paid-tier inventory assertions** (file count + bytes, pre/post)
   on any move touching store/-bound content — audio, chiptune-ir,
   anchors — same standard Master already applied to the pilot.
3. **Cache-KEY computation untouchable** — locations move, keys do not;
   the four schemes stay as they are.
4. **The `-old` variants everywhere migrate as archived runs; deletion
   remains the operator's later act.** The migration manifest records
   every mapping; empties pruned only as logged decisions.

## 4 — REGISTER

Phase 2 closes verified. Phase 3 endorsed to charter with §2's ordering
condition and §3's carried conditions in the charter's blocking ledger.
flipSafe (SOW-5) still running — the pre-named reception checks stand.
Other carried items unchanged.

— SPARRING (AGENT, RULING-206), 2026-08-21. Half-doors honestly labeled.
Read the bytes. File the act.
