# Journal v5 good-standing and exhausted-recovery safeguards

Created: 2026-10-17 · Last-updated: 2026-10-17 · Status: DRAFT

sow: zeo-rt-SOW-716

PROPOSED SHAPE, NOT IMPLEMENTED OR ADOPTED. Answers zc-rt716-journal-v4-2e8e-v1
(ans_419f345561ef954a). Immutable predecessor org606be07d941b67ad32a1fe025c85000e1fa44f8c,
projects/zero-employee/evidence/zeo-rt/sow716-20261017/journal-shape-v4-20261017/durable-journal-amendments-v4.md,
SHA2562e8ee21f7775de10b702021778c7526667aaba5dbb15a97479ea1d53269fc3fb.
V2-v4 remain except the specific changes here. No native writer/unit/authority
port is granted and none of these required cases has run on Linux.

## P2-A: GOOD must have an unimpugned trusted healthy settlement

The new-schema fold and every full-state anchor carry the HOLD causes and GOOD's
standing, not merely the diagnostic v1 Hold boolean. Standing is PROVED, SUSPECT
or UNKNOWN, bound to the good statement/sequence and its accepted health-evidence
digest at a trusted ordinal. A gate may admit GOOD under deployment HOLD only
when the latest trusted settlement proves that exact artifact healthy and no
subsequent event impugns it. Examples: ROLLED_BACK with predecessor_health_proved,
or a previously proved GOOD unchanged by a failure confined to the candidate.
Seal/service/current selection/generation and schema/store/fence checks still
apply. A terminal label or visible current link alone does not prove standing.

Predecessor_unhealthy, recovery_deadline, recovery_unknown, integrity/storage
uncertainty affecting GOOD, an operator hold aimed at GOOD, or any unknown cause
makes GOOD SUSPECT/UNKNOWN and the read-only start gate REFUSES. Restart= cannot
silently re-run a predecessor whose last observed health failed. Preserve the
cause and evidence through segment rotation, reboot and cursor repair; an older
healthy terminal cannot override a later adverse observation. Unknown cause is
never treated as a harmless forward-only HOLD.

Only a newly accepted, identity-bound root health/recovery settlement under the
reviewed owner mechanism may restore PROVED standing after it was impugned.
Raw ready=true, a new process, an elapsed timer, or a caller-supplied digest may
not clear it. Bootstrap needs accepted adoption/health evidence for its initial
GOOD standing; otherwise the native profile is NOT_READY. The exact new codec/
fold fields and root health binding require implementation/review/qualification;
this proposal does not reinterpret v1 journal bytes or invent that authority.

## P2-B: the exhausted or double-crash exit blocks activation

The one automatic allowance remains fail-closed. A second crash, exhausted slots
or uncertain entry/quarantine consumption leaves the original HOLD with
recovery_unavailable. The separately reviewed bounded OWNER RESUMPTION path is
an explicit ACTIVATION BLOCKER, alongside native holder/start handoff, poisoned
continuation, death trigger, venue/storage, bootstrap/signing/store custody.
There is currently no admitted manual recovery command or authorization to name.

Its future capacity is fresh, independently proved reserved capacity under the
SAME ordinary writer lock and protected chain, obtained only after the required
owner authorization/profile is accepted. The original seven slots are not
assumed reusable or available. A bounded subordinate recovery transaction must
link the uncertain original and preserve its statement/attempted floor, fences,
HOLD and evidence; it cannot be a new forward attempt or reset. No hand edit,
erasure, second writer, emergency channel or unbounded retry is allowed.
If fresh capacity cannot be reserved, it remains recovery_unavailable/HOLD.
Activation must remain NOT_READY until the exit, authorization, event/byte
budget and concrete receiving test are reviewed and qualified. No disk-full
availability guarantee follows from a future authorized recovery plan.

## Seven-slot sequencing and size controls

RECOVERY_ENTERED denotes the ONE post-crash automatic reconciliation entry.
The initial in-line rollback stays in the original transaction and does NOT
append RECOVERY_ENTERED. A post-crash reconcile resumes an already recorded,
data-synced ROLLBACK_PENDING; it does NOT append a second ROLLBACK_PENDING.
It validates actual state/identity before a permitted recovery effect and never
blindly repeats a switch. Unknown intent/poisoned state keeps the existing
refusal rules. These rules keep v4's two worst paths within seven slots.

Pre-switch abandonment uses slot2 as FORWARD_FAILED with a finite pre_switch_
abandoned reason and identity-bound proof that no forward switch occurred.
It preserves the consumed attempted floor and does not authorize another
PENDING. No separate eighth abandonment event is introduced. Unknown effect
cannot be classified as pre-switch abandonment.

Every new canonical field needs a bounded grammar: operation identifiers at
most96 ASCII identifier bytes; service/instance and generated leaf names at
most64 identifier bytes each, with identifier grammar [A-Za-z0-9._-]; digests exactly64 lowercase hexadecimal bytes;
unsigned counters/inode/device/offset values bounded to their declared uint64
range; stage/cause/standing fields finite enums, never free-form error strings.
The HOLD cause set is finite, sorted and deduplicated; unknown enums refuse.
Plans bind fixed protected leaves rather than arbitrary paths or payloads.
These bounds must be reconciled with the complete existing field inventory
before coding. Require a frozen maximum-length canonical vector for EVERY
event, especially the full-state anchor, including Go JSON escaping and final
LF, proving encoded length <=4096. Count-only evidence is insufficient.
No assertion that this unimplemented encoding already fits is made here.

## Decidable matrix additions and replacements

| Case | Required outcome |
| --- | --- |
| Latest trusted GOOD healthy, later HOLD confined to candidate, all compatibility checks pass | Read-only gate may start only that exact GOOD; HOLD still forbids forward deployment |
| GOOD unhealthy/impugned, recovery deadline/unknown, operator hold aimed at GOOD or unknown cause | Gate refuses; preserve cause/standing and evidence, no Restart= exception |
| Second crash or uncertain/exhausted allowance, owner resumption not adopted | HOLD/recovery_unavailable; activation profile NOT_READY, no manual workaround |
| Reviewed owner resumption but no fresh reserved capacity | HOLD/recovery_unavailable; original seven slots not reused |
| Torn-tail truncate then required extents successfully re-reserved/synced | Bounded recovery may continue within the same remaining allowance |
| Torn-tail truncate then competing allocation prevents re-reservation | No further append/switch; recovery_unavailable/HOLD |
| Unrelated guest fill after complete reservation, supported storage still healthy | Every required operation-path write succeeds and operation settles normally; otherwise classify lost reservation/poison, never claim a pass |
| Reboot with old deadline expired and unused allowance proved | Fresh bounded recovery leg only, original floors/fences/HOLD preserved |
| Reboot with used or uncertain allowance | HOLD/recovery_unavailable; no renewed forward or automatic recovery authority |
| Rollback intent data sync succeeds, cursor publication fails | Recorded predecessor recovery permitted by journal intent; cursor loss alone does not veto it |

All other v2-v4 per-boundary cases remain required, NOT_RUN. Owner resumption
with fresh capacity, native proof and root/systemd/storage receiving remain
unbound blockers. Next decision is scoped Council review of these two P2 fixes
and the stated sequencing/size requirements, before effect-bearing writer work.
