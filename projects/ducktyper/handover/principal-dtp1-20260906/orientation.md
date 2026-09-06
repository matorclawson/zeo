**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — DuckTyper

This is the cognitive half of `zeo.seat-handover/v1` for the outgoing
DuckTyper Principal session known as `dtp1`. Reachable bytes prevail over this
summary. The incoming binding must verify the bundle digest, re-fetch every
mutable observation, report discrepancies, and file a ResumeReceipt before
making a DuckTyper decision or mutation.

## 1. Authority and identity

The Operator directed the Principal switch and then explicitly directed
execution of this SeatHandover. It does not select or provision the successor,
transfer authority to an unnamed runtime, merge DuckTyper PR #141, cut a tag,
publish a release, restart the paused Master or Sparring seats, or authorize a
provider publication effect.

This session consistently operated as Principal (DuckTyper), using handle
`dtp1` in its branches and durable filings. No canonical `REGISTRY-CLAIM` or
live relay binding for that handle was found at cutoff. The inherited
`ZEO_INSTANCE_ID` names the unrelated, unregistered historical binding
`master-ducktyper-renderer-grounded-20260830-1`. It must not be retired or
reused as this Principal's identity. The structured record therefore labels
the outgoing binding as unregistered rather than inventing a native binding
receipt.

The outgoing seat remains at `ACTIVE` occupancy until the successor is
separately seated and the cutover is recorded. Master and Sparring remain
paused under the Operator's direction.

## 2. Durable anchors

The detailed session record is:

`projects/ducktyper/sow/session-handover-2026-09-05-ducktyper-principal/session-handover-2026-09-05-ducktyper-principal-SOW-01-ducktyper-principal-successor-handover.md`

It landed through org PR #521:

- reviewed head: `1a706e77f40be0a34723e63e8ae136157b499111`;
- merge commit: `f409b4a5ab0c95ee7fb68eed99e9fad40506e482`;
- merged at: `2026-09-06T00:45:00Z`; and
- canonical coordination issue: org issue #412, latest DuckTyper handover
  comment at cutoff `5554957101` (`2026-09-05T21:38:28Z`).

The governing causal-proof record is:

`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-04-p0b-exit-and-causal-proof.md`

Read both files to EOF before acting.

## 3. Current product and release state

At cutoff, `rodriveracom/ducktyper` protected `main` is
`adaefe33b98a1b20b84494888c86b4ce046dfed0`. DuckTyper PR #141 is the sole
open pull request:

- title: `Document engine v0.1.9 model repair`;
- head: `dc8ef854a66067f01683b8e0f79286bd82086d31`;
- state: `OPEN`;
- review: `REVIEW_REQUIRED`;
- hosted `zeo` check: `SUCCESS`; and
- mergeability was reported as mergeable at the preceding hard-byte recon.

No `engine/v0.1.9` tag or Release exists. The latest immutable published
release remains `engine/v0.1.8`:

- tag object: `20ad33fb40b98b5dda7798925a58cb7ae0f8c828`;
- peeled commit: `a387ca3b05a30333d5c7852ac415f9d8caecaea5`;
- Actions run: `33990500367`, successful; and
- GitHub Release: published at `2026-09-05T20:51:43Z`.

P0A, the producer-boundary implementation, is admitted. P0B is incomplete.
Two v0.1.8 attempts failed closed and produced neither a positive attestation
nor a provider effect:

1. direct source invocation bypassed the canonical launcher; retained
   `failure.json` SHA-256
   `5498d76cfa7f807dae44ab5b17bdf292a15a32371a5772be00be270d80832109`;
2. canonical launcher reached Nebius and exposed the retired model through an
   HTTP 404; retained `failure.json` SHA-256
   `458afd17839ec56a4bdc8bebd00490e3f11e121c94f205cf626f1f6a5c296456`.

The replacement model repair is merged through DuckTyper PR #140 at merge
commit `3186892250cdc419bcdee4474c28daf0ebb7c1a2`. PR #141 is only the changelog
precondition for the next immutable release.

## 4. First bounded continuation

The successor's first three acts are fixed:

1. Re-fetch both repositories and org issue #412. Verify PR #141 still has
   exact head `dc8ef854a66067f01683b8e0f79286bd82086d31`. If open, preserve its
   exact-head review boundary and route it for merge; do not self-approve it.
2. Once that exact head is on `origin/main`, cut annotated `engine/v0.1.9` at
   that exact commit, require the complete tag-owned release run to pass, and
   publish the GitHub Release. Never move or reinterpret `engine/v0.1.8`.
3. From the immutable v0.1.9 release, run one fresh attempt through
   `packages/cli/bin/dt.mjs`, execute every SOW-04 negative control, and file
   append-only SOW-05 as `SHIPPED` only if fresh-byte causality, real
   digest-bound receipts, exact Creator validation, and zero provider effects
   all hold.

The intended release-cut worktree is
`/private/tmp/ducktyper-dtp1-engine-v019-changelog-20260905`, clean at the PR
head during the preceding census. Re-check it before use. The two failed
attempt directories, accepted brief, Creator wheel, assets checkout, and
negative-control script are enumerated with digests in the durable SOW-01.
Do not run broad worktree cleanup before verifying them.

## 5. Work held outside the release boundary

Writers-room changes must not enter `main` before the P0B release identity is
frozen. Before that work begins, consolidate its machine ledger: writers-room
SOW-03 encodes only the CandidateRevocation delta while SOW-02 carries the
deterministic identity, participant census, quorum, lifecycle, missing-review,
memory, and P0B-hold requirements. Use an append-only successor record.

Blink implementation is merged and Operator-approved, but is not Creator
causal-proof evidence. Runtime integration, public Creator conformance,
connectors, and provider effects also remain outside P0B.

## 6. Must not restart or infer

- Do not repeat P0A or relabel its merge as P0B proof.
- Do not reuse either failed attempt output directory.
- Do not invoke the producer through `src/main.ts`; use the actual `dt`
  launcher.
- Do not move existing engine tags or publish a release before its full
  attestation is green.
- Do not mix writers-room changes into the v0.1.9 P0B release.
- Do not treat blink renders or arbitrary pre-existing assets as causal output.
- Do not fabricate a positive attestation for a gate that did not run.
- Do not restart Master or Sparring while the Operator's pause remains active.
- Do not use or retire the inherited historical Master relay identity.
- Do not infer that old worktrees are disposable from their age or branch
  names.

## 7. Resume protocol and limitations

The successor reads `handover.yaml`, `manifest.sha256`, and this file to EOF;
recomputes the orientation digest; fetches both protected heads, PR #141, tags,
release state, CI state, and issue #412; records every discrepancy; then files
a canonical ResumeReceipt after the Operator seats the new binding. Any missing
path, digest mismatch, moved PR head, contradictory occupancy, or unreachable
commit is a hold, never a convenient interpretation.

GitHub issue comments and protected repository bytes are the current bootstrap
transport. The installed ZEO 0.12.0 CLI does not expose the Unit 2D-III
`handover` verb. This bundle follows the accepted first-class on-disk precedent
without pretending a native journal receipt exists.

**RESTING STATE: `HANDOVER_ISSUED / DTP1_ACTIVE_PENDING_SUCCESSOR / P0B_HELD_ON_PR141_AND_RELEASE`.**
