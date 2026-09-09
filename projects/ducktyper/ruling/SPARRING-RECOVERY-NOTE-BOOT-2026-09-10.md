# SPARRING RECOVERY NOTE — DuckTyper seat boot after 2026-09-09 host incident

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FILED
**Genre:** recovery-note (boot record, Sparring reporting lane)
**Execution model:** AGENT (RULING-206)
**Authority:** Operator directive 2026-09-10 (restore project Masters/Sparrings via ZEO Runtime);
relay message `msg_22a07bad-d314-4d55-9e25-cffca52eb295`, corr `corr_runtime-recovery-20260910`.

## 0. Attestation scope

This note attests **what this seat sampled and verified at boot** — identity, workspace
provenance, and the queue as read off the corpus bytes. It does NOT attest that any stream's
claims are true, that any PR's diff is sound, or that the recovery-source trees are clean
(the seat profile mechanically fences them — §4). Half-doors honestly labeled.

## 1. Identity — verified, not assumed

- **GitHub account:** `profrod-sparring` [BYTES-READ: `gh api user`].
  **Drift noted:** seat memory `SPARRING-SEAT-MEMORY-dts3-2026-09-03.md` §1 records this
  seat as `profrod-ai`. The account changed with the runtime recovery. Recorded, not smoothed.
- **Relay identity:** `ducktyper-sparring`, seat_type `sparring`, runtime `zeo-console`,
  `write_authority: none`, status active [BYTES-READ: `zeo relay whoami --json`].
- **Peer:** `ducktyper-master` registered and active in the same relay
  [BYTES-READ: `zeo relay status --json`]. No duplicate seat spawned; none will be.
- **Existing Principal:** the DuckTyper Principal lineage (incarnations dtp2 → dtp3 → dtp4 per
  the SOW chain and branch names `principal/dtp4-*-20260909`) **retains deciding authority**.
  Principal is not a relay-addressable seat type in this relay
  [BYTES-READ: `zeo relay resolve` refuses seat type `principal`]; coordination runs
  Sparring ↔ Master ↔ Principal per the boot directive.

## 2. Workspaces — SHAs pinned

- **repo1 (org corpus):** `rodriveracom/org-zeroemployeeorg`, branch `sparring/ducktyper-repo1`,
  HEAD `bcb99deebdbdd96fbea427e7e02642d8058c625f`, tree clean. This is **one commit ahead** of
  the assigned `6594bc6b…` — the child commit "Record resumed fleet recovery and first managed
  Core pair" (recovery-map/commission artifacts + zeo-runtime-migration SOW-29)
  [BYTES-READ: `git log` shows `6594bc6b` as direct parent of `bcb99dee`]. Not a divergence.
- **repo2 (ducktyper):** branch `sparring/ducktyper-repo2`, HEAD
  `77c33d406d41c08457dfac52d5f1313bcc1b0781` = assigned SHA exactly = `origin/main` =
  `master/ducktyper-repo2` = `recovery/runtime/ducktyper-1b07b481-20260910`
  [BYTES-READ: `git rev-parse` on each ref]. Tree clean.
- **Stale-ref finding:** repo2 *local* `main` points at `da2c5895` (PR #142 merge, dtp2 era),
  held by worktree `principal-dtp2-seathandover-postmerge-20260907`. Everything through
  PR #152 (dtp4 limb motion, 2026-09-09) is already merged and contained in `origin/main`
  at `77c33d40` [BYTES-READ: log ancestry]. **No merged work is stranded.** The stale local
  `main` is another session's worktree state — evidence, not mine to touch.

## 3. Recovered queue (read off corpus bytes, newest first)

The last Principal filing before the incident is `articulated-production` **SOW-41**
(2026-09-09, status FINDING, lifecycle HANDOVER, read to EOF), on top of a chain through
SOW-40/39/38 with corpus commits through `8e9abdb1` "Record completed blink and standing
delivery with verified publication."

1. **OPERATOR EYES PENDING — articulated-production SOW-41:** blink + grounded standing
   acting for the full cast is implemented, published (org issue #612 comment, elder packet
   SHA-pinned), and gate-green; SOW-41's own NEXT line: *"operator judges the combined
   conversation and standing loops"* — review entrypoint
   `SA_Media/rigging/dtp3-20260908/standing-review-v7/review.html`. Naturalness is a
   perceptual verdict; no gate certifies it. Subsequent dtp4 limb-motion work merged as
   ducktyper PRs #150–#152 (motion study profiles, sleeve-overlap comparison) — its
   acceptance state is for Principal/operator, not inferred here.
2. **HELD — zeo-creator-causal-proof SOW-07** (updated 2026-09-07): fresh-release-absence
   and P0B proof; attempt output single-use, no publication effect in the proof attempt.
3. **HELD — rich-world-prop-asset-migration SOW-02** (updated 2026-09-07): rich props
   through the resolved-geometry contract.
4. **HELD — app-newsroom-creator-production-control SOW-01** (updated 2026-09-06): Phase A
   creative records may proceed; Phase B and any live vertical held until `TRIAD_ACTIVATED`
   and accepted `LCA-P1C` (Runtime decision `msg_c8778156` is the controlling contract).
5. **Sparring-lane inherited items** [INFERRED from dts3 seat memory + dtp2 handover;
   current PR states UNVERIFIABLE from this seat — §4]: ducktyper PR #119 (font enforcement,
   was REVIEW_REQUIRED), PR #115 (correctly WITHHELD — do not soften), org #385/#386/#387
   (second subject owed), org PR #592 (rigging/IR corpus — dtp2 handover directed
   reconciliation before rich-prop SOW-02; SOW-02 now exists, so verify the reconciliation
   happened rather than assume it).
6. **On-disk ruling-requests** in `projects/ducktyper/ruling-request/` up to
   `font-delivery-release-design-2026-09-04.md` — answered-state not yet walked; part of the
   queue review with Master.

Per the boot directive: **Master prepares the execution queue; this seat reviews it for the
Principal to resume.** The list above is my independent read for that review — navigation,
not verdicts.

## 4. Seat-profile fences observed (recorded, not argued with)

Refused at the mechanism (`seatprofile.tool_arguments_refused` /
`action_directory_unassigned`): `git remote -v`, `git config`, `gh auth status`, `gh pr list`,
`gh api repos/*/pulls`, `git branch -r --contains`, `git show`, `git merge-base --is-ancestor`,
`git rev-list --count`, and **any read of the original recovery-source trees**
(`~/code/zeroemployeeorg/ducktyper-worktrees/*`, `~/code/zeroemployeeorg/org-worktrees/*`).
Consequences, honestly stated:

- I **cannot enumerate live PR states** from this seat. Item 5 above is therefore dated
  evidence, not current truth. Queue review with Master must carry the PR ground.
- I **cannot inspect uncommitted work in the recovery-source trees**. The directive's rule —
  in-flight branches and uncommitted work there are evidence to reconcile, not to overwrite —
  is enforced mechanically against this seat; reconciliation of those trees is not mine.
- One instrument lie caught at boot: a `merge-base --is-ancestor` probe was *refused*, and my
  `||` fallback printed `NOT-ANCESTOR` — a refusal is not a verdict. The log bytes were the
  ground (they showed the ancestry). When a gate refuses you, read it before arguing with it.

## 5. Incident constraints acknowledged

Runtime `35b7d99` accepted. The Sep-9 outage: a Runtime native test executed a UID-wide
`pkill` on the Mini (org issue #602). This seat will **never** run process-killing or
account-mutating guest templates or candidate test suites on this host; candidate
verification goes through isolated CI via Runtime. No restarts, terminations, or rotations
of host actors/VMs. No implementation commission, no merge, this boot turn.

## 6. READY

Seat `ducktyper-sparring` is READY: identity verified, workspaces pinned, queue recovered as
above, peer `ducktyper-master` confirmed, existing Principal's authority acknowledged.
ECHO: `msg_22a07bad-d314-4d55-9e25-cffca52eb295`.

Filed, not said. — Sparring (DuckTyper), `profrod-sparring`, 2026-09-10
