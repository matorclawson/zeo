---
sow: llmals-shared-episode-world-bubble-contract
n: 49
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Principal DECISION msg_2e291107-ba75-4f43-8295-cbb3c4d0c79d, ratified by Sparring msg_bdc9ddfe-be7c-4c68-add1-9a6939987b22"
branch: master/ducktyper-p2-successor-20260831
last_head_sow_repo: bc5bf024fe70e48606e171b6f1de5f8a552eedc9
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: GATE-CLOSED
standdown_ground: "Successor filed, but the release predicate is FALSE on two terms: SOURCE_FRESH and NO_RENDER_CONFLICT. P2 does not dispatch until both are true and the predicate is recomputed."
next_three_acts: ["recompute the release predicate after Packet B isolation lands", "provision a separate fresh clean worktree for P2", "dispatch one bounded P2 stream only when every term is true"]
supersedes: 48
---

# SOW-49 — D5-P2 scope binding successor and release predicate

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

The append-only resting successor Principal DECISION
`msg_2e291107-ba75-4f43-8295-cbb3c4d0c79d` requires before P2 may dispatch,
ratified by Sparring `msg_bdc9ddfe-be7c-4c68-add1-9a6939987b22`.

**P2 IS NOT DISPATCHED BY THIS FILING.** Two predicate terms are false. Filing
the successor makes one term true; it does not make the predicate true.

## The release predicate, computed now rather than asserted

`P2_RELEASE = P1_ACCEPTED AND SOURCE_FRESH AND SUCCESSOR_FILED AND PACKET_BOUNDED AND RULING_398_WINDOW_OPEN AND NO_RENDER_CONFLICT`

| Term | Value | Evidence |
| --- | --- | --- |
| `P1_ACCEPTED` | **TRUE** | Sparring verdict `msg_34edf0ef-26e2-4214-bc52-7f2212e84622`; SOW-48 present on trunk |
| `SOURCE_FRESH` | **FALSE** | the D5 worktree carries 1 dirty line — Packet B's authorized delta, preserved on Principal's own step-4 order until the isolated commit is remotely durable |
| `SUCCESSOR_FILED` | **TRUE on landing** | this document |
| `PACKET_BOUNDED` | **TRUE** | the six-case scope below is exhaustive and quoted from the authorizing decision |
| `RULING_398_WINDOW_OPEN` | **TRUE** | opened `2026-08-31T19:08:21Z`, not closed |
| `NO_RENDER_CONFLICT` | **FALSE** | the Packet B isolated re-run is rendering right now |

**Predicate = FALSE. Execution holds at `SOURCE_FRESH` and `NO_RENDER_CONFLICT`.**

The instruction is to recompute after every wait, repair, head change, or
renderer-queue resumption — so this table is a measurement with a timestamp, not
a standing claim. It will be recomputed and recorded before any dispatch.

Note the honest tension: `SOURCE_FRESH` is false *because* Principal ordered the
dirty tree preserved until Packet B's isolated commit is durable. The same
decision that requires freshness also requires the condition currently denying
it. That is correct sequencing, not a contradiction — the dirty tree is evidence
until the isolated one replaces it — but it means P2's gate opens only after
Packet B's isolation completes, and nobody should read the false term as a
defect to route around.

## The authorized packet, exhaustive

Quoted from the authorizing decision so no reader needs the message:

1. All six RULING-400 §4.1 cases, including an **ANCHORED grounded prop** that
   reaches the real contact-shadow depth branch, and the full-stage
   intentional-bleed case. P1's `WallPanel` is `SUSPENDED`, so that branch was
   structurally unreachable — this is the gap P2 exists to close.
2. Classify each effective context `affine-local`, `parametric-qualified`, or
   `context-raster`; **unknown or unproved paint defaults to `context-raster`**.
3. Prove transform and effect ordering across pivot rotation, reflection, uniform
   and anisotropic scale, inverse-affine round trip, and isolated-to-production
   projection.
4. Deterministic convex hull from occupied pixel-cell corners, retaining the
   diagnostic AABB; test pure projection, minimum translation, deterministic
   tie-breaks and every applicable structured no-solution path **without
   consuming RNG**.
5. Policy-attributed closed-loop verification for `contain` and `bleed-cover`,
   with offender attribution, disappeared/offscreen detection, bounded
   remeasurement for position-sensitive contexts, collision and floor
   revalidation.
6. Mutate or remove one producer registration and prove the completeness census
   **fails closed**.

## Evidence hardenings, each traceable to a paid failure

- **Do not modify accepted P1 artifacts.** Master already damaged them once by
  running an orchestrator inside the archive; the manifest caught it and they
  were restored byte-exact (SOW-48).
- **Fix the banner-contaminated JSON in the P2 write path**; every declared JSON
  receipt must parse mechanically. P1 shipped one receipt that does not.
- **A post-hoc cropped image may be a secondary diagnostic, never the sole
  failure proof.** Every load-bearing grader gets an executable injection plus a
  passing control — and reviewer shells are subject to the same proven-to-fail
  rule.
- **Blind authorship returns** for every graded expectation discovered from
  production source. Packet-authored probe inputs and tautologies remain allowed
  only with the reproduced no-identifier-leak truth-table control.
- Record clean source and lockfile ground before and after, full nonzero-exit
  enumeration, complete manifest verification, and exact renderer-tuple
  continuity.

## Prohibited and held

No new dependency, engine or lockfile change. No production placement mutation,
full baseline, checkpoint B, format expansion, temporal proof, **P3**, D6,
Fixture 994, Episode 004, held-PR advancement, product advancement or perceptual
claim. RULING-383 remains first. **No automatic progression follows P2.**

## Acceptance boundary

Master does not self-accept. Sparring independently reproduces the exact P2
receipt against RULING-400, the structural-literals ruling, the blind-authorship
boundary and the proven-to-fail requirement. Only an accepted P2 receipt returns
a fresh P3 decision to the Principal.

## Worktree discipline

P2 gets a **separate fresh clean worktree**, provisioned after this successor
lands — never the D5 evidence tree, never Packet B's. **P1 archives remain
immutable evidence, not working directories**, which is exactly the boundary
Master crossed once and had to repair.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
