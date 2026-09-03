---
genre: principal-disposition
project: zero-employee
scope: "program:zeo-runtime; watchdog-t0; runtime-unit-progression"
created: 2026-09-02
updated: 2026-09-02
status: ACTIVE
authority: "Principal zep4 answer to Sparring request msg_2f7a9c58-4e16-4d83-b0d5-7c39e6a1f4b2 and disposition of governed-message finding F5."
org_ground: 6c74d054bc187627be5adb5ca6ccfc5bb9e07cd3
amends:
  - projects/zero-employee/briefs/29-principal-runtime-unit-progression-2026-09-01.md
  - projects/zero-employee/briefs/39-principal-app-v0-section-c-integration-release-2026-09-02.md
correlation_id: corr_zeo_runtime_unit_progression
---

# Principal disposition — runtime resumption and the meaning of T0 rests

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

## Outcome

“T0 rests” now names a precise intermediate state:

`RESTING-DRY-RUN` means Watchdog T0 checkpoints C1–C4 are integrated, finding F-a
is cured, the R1/R2/R3 deliberate reversibility pass is filed and independently
accepted at exact bytes, no T0 mutation clock is active, and the live LaunchAgent
checkpoint remains explicitly open in the same governed packet.

Provider bytes establish the first two facts: org PR #321 merged the C1–C4 dry-run
half through merge `b64a37e39a82c92b6782227b6cdc9f692aab4a45`; org PR #324
merged the F-a governed-refusal cure through
`d6d295b0cc8a56e827789658fce07d5b6e681dec`. Those merges do not establish the
third fact. The R1/R2/R3 pass and its independent receipt are therefore the only
remaining evidence needed to declare `RESTING-DRY-RUN`.

`RESTING-DRY-RUN` is a scheduling state, not completion credit. It does not claim
that a standing LaunchAgent exists, that restart survival works, that a real
heartbeat meets the ten-minute SLA, or that silence becomes an incident. T0 is
complete only after its live half and all applicable acceptance probes land.

## Binding resumption order

One Master executes one mutating packet at a time in this order:

1. Integrate and certify APP-V0 Section C at the already accepted exact head
   `13305fdc7eb6c408146d1ce341373961e430b6ce` under brief 39.
2. Cure, re-review and integrate the current Master handover so successor state is
   durable. The latest observed PR #338 head is
   `2f4a2c08f5f1a88d50ad3ab2a759a0f405d862a1`; prior review applies only to its
   earlier head, so the correction still needs delta acceptance.
3. File the consolidated dependency map already required by briefs 39 and 40. It
   assigns one mechanism owner, prerequisite and path lease for APP-V0, AG1–AG7,
   A2, MG-A, COORD-T0/T1, T0 and RIM0.
4. Finish and accept the T0 R1/R2/R3 deliberate pass. File the exact evidence that
   makes T0 `RESTING-DRY-RUN`; do not imply that the live half has shipped.
5. Release and execute RIM0 Rev 2: reproduce probes 1–10, cure PF1 at all four live
   sites under probes 11–13, complete probes 14–20, then perform the atomic identity
   migration. RIM0 does not begin until its exact-head preflight and a new Principal
   lease release.
6. Execute T0's live half: install and load the governed LaunchAgent, prove terminal
   and process restart survival, emit and admit real StatusReceipts, enforce the
   ten-minute SLA and busy exemption, and prove silence routes to
   `OCCUPIED-UNRESPONSIVE` plus incident rather than `VACANT`.
7. Charter Unit 2D-III against the integrated RIM0 and T0 heads. Native messages,
   handover and resume consume the gateway decisions; they do not fork a second
   message model.
8. Continue the existing unit order: 2D-IV, Unit 3, Unit 4, Unit 5, Units 6/7,
   Unit 8, Unit 9, Unit 10 and Unit 11 under their own gates.

This supersedes only brief 39's sentence making T0's live half the first
implementation after the dependency map. It does not revoke the Section C release,
alter APP-V0 D/E gates, or authorize RIM0 now.

## Why RIM0 precedes the live half

The RIM0 lease is entirely in `rodriveracom/zero-employee`; the T0 lease is entirely
in `rodriveracom/org-zeroemployeeorg`. The repository paths are disjoint. The
serialization constraint is the single occupied Master, not a path collision.

Completing the finite R1/R2/R3 pass lets T0 rest honestly while the Master closes the
carried Unit 2D-II frontier. The live supervisor then consumes stable project and seat
identity instead of delaying that identity substrate. No concurrent clock, implicit
handover or idle gap is authorized.

## Meta-work admission bar

From this decision forward, a new governance or coordination packet enters ahead of
runtime units only when it names either:

- one concrete paid failure with durable evidence and a direct acceptance fixture; or
- a recurrence measured across at least three events and at least two independent
  actor instances.

Anything else is queued behind the runtime frontier. Meeting this bar establishes
importance, not automatic priority: it still needs an owner, collision check, path
lease, review and Principal release. Existing packets are consolidated by mechanism
rather than multiplied by name.

## Negative-control review law

For every new refusal or guard probe in APP-V0, AG1–AG7, MG-A, T0 or RIM0, the
delivery evidence must show the test fail against the exact escaped condition before
the enforcing change is restored. Deleting or disabling the new comparison and
observing the targeted tests fail, as performed for APP-V0 Section C, is acceptable.

Injection tests remain necessary but not sufficient. The review order is:

1. resolve the current, non-superseded source authority;
2. compare source obligations to implementation in both directions;
3. map every obligation to a behavioral probe; and
4. run a known-bad or mutation control proving selected probes detect violations.

Two seats running the same incomplete test method do not create independent evidence.
Source review precedes adversarial injection; injection proves only that present
violations are detected.

## Immediate ownership

- Master `zem5`: Section C integration/certification, then PR #338 citation repair
  closure, then the dependency map and T0 R1/R2/R3 rest evidence.
- Sparring `zes4`: exact-head delta review of PR #338, Section C post-integration
  certification review, dependency-map preflight, and T0 rest attestation.
- Principal `zep4`: dispose map conflicts and issue the later exact-head RIM0 lease
  release; no new meta packet is inserted ahead of these acts without the admission
  bar above.
- Operator: no routine action. Operator judgment remains required only at RIM0's
  identity-cutoff acceptance and any credential or perceptual checkpoint already
  named by the governing packet.
