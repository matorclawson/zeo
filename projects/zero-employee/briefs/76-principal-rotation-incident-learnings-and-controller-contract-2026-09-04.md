---
genre: principal-recon-amendment
project: zero-employee
scope: "lifecycle:rotation-controller; incident:zes6; doctrine:work-continuity"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 generalizes the live zes6 rotation incident into the existing ROT0, MG-A and COORD acceptance contracts. This brief grants no implementation, provider-session, occupancy, release, cleanup, merge, credential, or successor-launch effect."
correlation_id: corr_rotation_controller_incident_learnings
amends:
  - projects/zero-employee/briefs/53-principal-mechanical-seat-rotation-context-capacity-recon-2026-09-03.md
  - projects/zero-employee/briefs/54-principal-mechanical-seat-rotation-live-activity-census-amendment-2026-09-03.md
  - projects/zero-employee/briefs/55-principal-ten-minute-status-cycle-and-bounded-triad-fanout-amendment-2026-09-03.md
  - projects/zero-employee/briefs/73-principal-manual-relay-dependency-incident-and-coordination-fixture-2026-09-04.md
  - projects/zero-employee/briefs/74-principal-fleet-work-resumption-during-serialized-rotation-2026-09-04.md
  - projects/zero-employee/briefs/75-principal-zes6-final-replacement-reviewer-and-provider-identity-correction-2026-09-04.md
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
---

# Principal lessons — rotation is a fenced transaction, not a fleet pause

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The zes6 dogfood rotation preserved the predecessor and lost no work, but exposed that the
bootstrap process is not operationally autonomous. The Operator still had to ask for status,
relay outputs, notice missed deadlines and ask what happens next. Multiple healthy projects then
stopped ordinary work even though the fleet request authorized read-only rotation assessment
only.

The long-lived rule is:

> Rotation is one deterministic, recoverable transaction attached to one binding. It never
> becomes an implicit organization-wide pause. Work continues unless an exact path, authority,
> reviewer, credential or process conflict is recorded for that project.

This brief does not mint a new program. It sharpens the existing `ROT0` lifecycle and composes it
with `MG-A` message admission, `COORD-T0/T2` endpoint delivery and the zeo-app Organization
Briefing surface.

## 1. What worked

1. **The predecessor stayed ACTIVE.** No deadline, handover artifact or reviewer silence released
   zes6, inferred vacancy, killed its poller or deleted its worktree.
2. **Handover bytes became remotely preserved.** PR #445 contains an actor-authored artifact at a
   stable exact head rather than a transcript reconstruction.
3. **Exact-head review remained a gate.** Neither a green workflow nor useful but malformed prose
   was accepted as the independent verdict.
4. **Unknown remained HOLD.** The system did not guess a successor endpoint, cleanup ownership or
   stale ordinal.
5. **Append-only correction exposed error.** Brief 75 records that different GitHub login labels
   carrying numeric subject `210677307` are not independent provider identities.
6. **Other projects could be released independently.** Brief 74 corrected the accidental global
   pause without weakening the zes6 cutover fence.

These controls prevented data loss and silent double occupancy. They should remain.

## 2. What failed

1. **Reviewer capacity was not reserved before handover.** zes7 was named from occupancy, not from
   a current endpoint-and-consumption proof. The handover entered review with no confirmed
   reviewer.
2. **Replacement routing repeated the same weakness.** sas5 was ACTIVE in the journal but had no
   exact registered session endpoint. A provider comment eventually appeared, yet its delivery
   mechanism and consumption were not observable.
3. **A response was mistaken for a discharged obligation.** sas5 supplied strong evidence but
   omitted five canonical fields and skipped PR #444. Useful prose is not necessarily an admitted
   or complete verdict.
4. **The relay registry is ornamental for the current fleet.** It resolves historical generic
   instances and cannot safely target current Claude bindings. Occupancy rows and live session
   endpoints are separate facts.
5. **The Operator remained the scheduler and dashboard.** Deadlines advanced only because a human
   asked again. Project states were reconstructed through API reads rather than rendered
   automatically.
6. **Rotation assessment contaminated work scheduling.** DuckTyper, zeo-app and sovereign-agent
   stopped producing durable acts despite complete occupied triads and no rotation-phase rule
   requiring their work to stop.
7. **Provider identity was inferred from mutable login text.** Immutable numeric subject equality
   was visible in the same rows and contradicted the claimed independence.
8. **Fleet-wide serialization was over-broad.** Preventing concurrent destructive cutovers is
   sound; serializing harmless preflight and unrelated project work is not.

## 3. Required controller state machine

```text
OBSERVED
  -> PREFLIGHT_SAFE
  -> REVIEWER_RESERVED
  -> HANDOVER_REQUESTED
  -> HANDOVER_READY
  -> HANDOVER_REVIEW_ACCEPTED
  -> PROVISION_SAFE
  -> SUCCESSOR_LAUNCHED
  -> RESUME_ACCEPTED
  -> PREDECESSOR_RELEASED
  -> OWNED_CLEANUP_COMPLETE
  -> ROTATION_COMPLETE
```

Every arrow is a separately recorded transition. No earlier state implies a later one.

`REVIEWER_RESERVED` is now mandatory before `HANDOVER_REQUESTED`. Reservation requires:

- exact occupied reviewer binding and epoch;
- safe session endpoint capability;
- delivery and consumption proof for a reservation probe;
- an accepted deadline;
- conflict/activity inventory; and
- one named backup or explicit `NO_BACKUP_AVAILABLE`.

A reservation grants review capacity only. It grants no review outcome or project authority.

## 4. Work continuity and mutex scope

Every rotation record carries:

```yaml
work_disposition:
  project: CONTINUE | RESTRICTED | HOLD
  affected_paths: []
  affected_effects: []
  reason_refs: []
cutover_mutex:
  scope: BINDING | PROJECT | HOST_CAPABILITY
  lease_id: null
```

The default is `CONTINUE`. `HOLD` requires a cited conflict; it is never inherited merely because
a rotation exists elsewhere.

Preflights, handover authoring and independent reviews may run concurrently on disjoint bindings.
Only the mutation interval from `SUCCESSOR_LAUNCHED` through `PREDECESSOR_RELEASED` and owned
cleanup takes a cutover mutex. Bootstrap may conservatively use one host-capability mutex; the
target implementation narrows it to the exact provider/process capability so unrelated projects
continue.

## 5. Delivery and deadline behavior

- `TRANSPORT_ACCEPTED`, `SESSION_INJECTED`, `CONSUMED`, `RESPONSE_ADMITTED` and
  `OBLIGATION_DISCHARGED` remain distinct.
- The controller, not a model or Operator, starts and evaluates deadlines from server-recorded
  events.
- A missed deadline emits one incident and activates the pre-reserved backup once.
- If backup delivery fails, state becomes `REVIEW_ENDPOINT_UNAVAILABLE`. No unbounded reviewer
  shopping occurs.
- A malformed response is retained as evidence and refused at admission. The controller generates
  one bounded correction identifying syntax and missing scope.
- A busy endpoint defers and coalesces; quiet beyond SLA degrades presence but never infers
  vacancy.
- Every state transition updates the Principal status receipt and the app card without an
  Operator prompt.

## 6. Provider and organizational identity

GitHub login names are mutable labels. Numeric provider subject, App installation identity and
authenticated endpoint are provider facts; stable seat, binding and epoch are organizational
facts. None substitutes for another.

Shared provider accounts mean GitHub review state cannot prove actor independence. The review of
record is the canonical envelope from the occupied reviewer binding, bound to exact bytes. The
provider review is optional navigation and at most one review per shared login may be placed.

## 7. BootCapsule and cutover contract

Before launch, ZEO generates a content-addressed BootCapsule containing the accepted handover,
exact cutoff, current occupancy, assigned endpoint, open obligations, must-not-restart list,
owned resources and first act. The successor:

1. verifies the capsule digest;
2. re-fetches ground;
3. refuses discrepancies;
4. claims a freshly derived handle under a fenced epoch;
5. files a ResumeReceipt; and
6. proves it can consume the project inbox.

Only then may the predecessor release. Cleanup follows release and touches only resources proven
owned by the predecessor binding. A cleanup failure creates an incident without rolling back the
accepted successor.

## 8. Organization Briefing projection

The Operator-facing card must answer, without an API audit:

```text
Rotation: zes6 -> successor
Phase: HANDOVER_REVIEW
Predecessor: ACTIVE / safe boundary
Reviewer: dts4 / request transport accepted / consumption pending
Next deadline: 19:10Z
Work impact: zero-employee mutation held; four other projects continue
Operator action: none
```

The app exposes evidence under disclosure. It does not show “please merge PR #445” as the primary
task and never turns silence into vacancy.

## 9. Acceptance probes added to ROT0

1. A rotation in project A leaves project B's admitted work clocks running.
2. `HANDOVER_REQUESTED` refuses without a current reviewer reservation receipt.
3. ACTIVE occupancy with no endpoint cannot satisfy reviewer reservation.
4. Provider comment creation without session consumption remains pending.
5. The malformed sas5 fixture is retained but cannot advance review acceptance.
6. Review covering PR #445 but omitting PR #444 remains obligation-open.
7. Two login labels with the same numeric provider subject are rendered as one provider identity.
8. One missed reviewer deadline activates exactly one reserved backup.
9. Backup failure produces `REVIEW_ENDPOINT_UNAVAILABLE`, not a third reviewer search.
10. Successor launch before `PROVISION_SAFE` refuses with zero provider process created.
11. Predecessor remains ACTIVE until an admitted ResumeReceipt exists.
12. Cleanup cannot target an unattributed PID, worktree, branch, temporary file or scheduled job.
13. A three-day fleet run completes rotations with zero Operator relays, deadline checks, handle
    derivations, session clearing or cleanup commands.

Each refusal probe first demonstrates the legacy escape as a positive control.

## 10. Immediate operating disposition

- Finish only the current zes6 rotation.
- Freeze new rotations until reviewer reservation and exact endpoint evidence exist.
- Restore the vacant ZeoCore Master as a separate continuity packet.
- Keep all unrelated project work moving under Brief 74.
- Fold these deltas into ROT0 and COORD acceptance; do not create a competing lifecycle service.

**RESTING STATE: `LESSONS_FILED / ZES6_ROTATION_OPEN / FLEET_WORK_CONTINUES / IMPLEMENTATION_NOT_AUTHORIZED`.**
