---
genre: principal-disposition
project: zero-employee
scope: "org:governed-artifact-durability; runtime:artifact-publication"
created: 2026-09-02
updated: 2026-09-02
status: ACTIVE
authority: "Principal zep4 adoption of Sparring AG0 verdict msg_3b55d6d1-b3a9-460a-b105-37cada775c94 findings G1-G5."
org_ground: a2731d63daf2610a039a79e77ca9bda8783c8218
amends: projects/zero-employee/briefs/38-principal-governed-artifact-durability-gates-recon-2026-09-02.md
reviewed_pr: 348
reviewed_head: 956a79029e62048ece684c1813c54e7f7e27e08d
---

# Principal disposition — governed-artifact AG0 amendments

## Outcome

Sparring findings G1–G5 are adopted. AG0 is closed in favor of the governed-
artifact durability program with the amendments below. This file appends the
deltas; brief 38 remains unchanged as the reviewed source.

No implementation begins from this disposition. The consolidated dependency
map remains the next authorization boundary after APP-V0 Section C integration
and the current Master handover review.

## G1 — consume the sovereign-agent A2 managed-policy mechanism

AG4 does not build or own a second hook-trust, managed-policy, or seat-admission
installation system. The sovereign-agent A2 packet already owns the ZEO-managed,
host-level, fail-closed policy mechanism and requires review by both affected
project Sparrings.

The governed-artifact program contributes only:

- the artifact-finalization hook payload and its schema;
- the exact evaluator entry point and expected digest;
- artifact-specific admission and refusal probes; and
- evidence that the A2 mechanism installs and invokes that payload on Claude
  Code and Codex.

A2 owns distribution, trust, change review, host admission, and tamper refusal.
AG4 consumes that mechanism. Neither packet may rename the other half and build
it again.

The one evaluator owner is the Go zeo-runtime governance/delivery layer. The
existing Python `zeo hooks stop` surface may remain temporarily as a thin
compatibility launcher during cutover, but it may not implement a second state
classifier or receipt model. This follows RULING-391's placement of trusted-
remote durability in Go Unit 2C and keeps MG-A, artifact delivery, and App
delivery on one governed receipt vocabulary.

The dependency map must show both decisions explicitly: A2 owns managed policy;
Go zeo-runtime owns artifact evaluation. If current sequencing cannot make the
Go entry point available before A2 needs a payload, Master returns a named
cutover seam rather than silently placing durable semantics back in Python.

## G2 — residual risks become admission and publication refusals

Two observable gaps remain after Stop plus all-worktree sweep:

1. An unregistered clone is outside the registered-worktree census.
2. A shared checkout cannot reliably derive one actor owner for governed files.

They are accepted as named residual risks only with cures at the boundary:

- seat admission registers and verifies the actor's repository/worktree before
  governed authoring is allowed; and
- `zeo artifact publish` refuses governed-class authoring from a shared checkout.

Add acceptance probes 25 and 26:

25. An otherwise valid seat in an unregistered clone cannot create a valid
    artifact publication receipt; registration makes the same isolated
    worktree admissible without changing its bytes.
26. A shared-checkout governed artifact is detected but cannot be attributed,
    adopted, or published; it routes to owner reconciliation and remains
    deletion-protected.

Commit trailers, session mutation journal, and registered worktree identity are
corroborating ownership evidence. A free-form declaration never transfers
ownership.

## G3 — response wording is advisory, receipts enforce

Scanning an assistant response for `durable`, `filed`, `delivered`, `hard
bytes`, or temporary paths is useful feedback and remains in the design as an
advisory. It is gameable by synonym and is not an enforcement layer or
acceptance proof.

Probe 16 passes only when the attempted completion lacks a valid artifact-state
receipt and the Stop evaluator continues the turn for that reason. The wording
scan may improve the corrective prompt; it cannot supply the refusal.

## G4 — work-repository stream SOWs are in v1

The v1 policy map explicitly covers stream SOWs stored in governed work
repositories as well as the private org corpus. Repository identity, canonical
home, and genre jointly classify them. The policy may not infer that every SOW
lives in org or postpone work-repository coverage to a later version.

Ordinary product documentation that matches no governed home and carries no
governance genre remains outside the class. A governance-shaped stray is
`UNCLASSIFIED` and refuses; it is not silently treated as product documentation.

## G5 — target integration is delivery state, never provenance

`TARGET_INTEGRATED` means only that the declared exact bytes are present at the
governed target path. It does not prove that those bytes were reviewed,
authorized, authored by the claimed seat, or produced through an allowed merge
shape.

Review and authority provenance remain separately referenced receipts. A
surface may show both facts, but neither may be inferred from the other. This is
especially load-bearing for squash/rebase content identity, where path plus
digest can establish delivery state while commit ancestry does not establish
the reviewed lineage.

## Dependency-map requirements

The next consolidated map must contain one row per mechanism, not one row per
packet name:

| Mechanism | Single owner | Consumers / constraints |
| --- | --- | --- |
| App exact-head checks and merge effect | APP-V0 | C integrates first; D/E retain their gates |
| Managed host policy and hook trust | sovereign-agent A2 | AG4 supplies artifact payload; both Sparrings review |
| Artifact classification and receipts | AG1–AG3 in Go zeo-runtime | Python is a thin cutover launcher only |
| Runtime Stop adapters | AG4 payload under A2 | Claude Code and Codex consume one evaluator |
| Artifact crash/recovery cadence | existing watchdog / Coordination Controller | AG5 consumes status; no rival daemon |
| Message admission and provider-neutral gateway | MG-A | artifact publication reuses effect/receipt seams without becoming messaging |
| Seat and project identity migration | RIM0 | admission and ownership keys consume the resulting identity substrate |
| Live heartbeat and presence supervision | T0 / COORD-T0 consolidated | no second launchd owner |

The map must assign path leases, prerequisites, and mutually exclusive owners at
exact heads. `COORD-T1` consumes MG-A; `COORD-T0` consumes T0's live half. The
same consolidation rule applies here: “implement or adopt” loses the implement
branch when an accepted owner already exists.

## Integration state and next gate

Brief 38 remains `REMOTE_PRESERVED, INTEGRATION_PENDING` on PR #348 at
`956a79029e62048ece684c1813c54e7f7e27e08d`. This amendment must itself become
remotely preserved before Sparring gives provider approval to that integration
chain. Neither document is `FLEET_VISIBLE` until exact path and digest proof on
`org/main`.

At AG1, Sparring re-enters at the exact implementation head to attest that the
policy closure, evaluator ownership, new probes, and A2 consumption are present.
AG0 does not need another design-review round.
