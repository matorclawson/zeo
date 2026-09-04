---
genre: principal-recon-amendment
project: zero-employee
scope: "coordination:recipient-resolution; org-chart:concurrent-bindings; runtime:principal-status-cycle"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte finding under Operator direction. This supplement constrains routing and authorizes review only; it does not release, replace, subordinate, re-seat, message, wake, or grant work to any binding."
correlation_id: corr_actionable_status_receipt
org_provider_main: 0464b0e98bce21251af12e652cb785ba6002704a
depends_on: projects/zero-employee/briefs/61-principal-actionable-status-receipt-and-bounded-peer-directive-format-2026-09-04.md
supersedes: "none; supplies the live concurrent-binding case discovered after brief 61 was remotely preserved"
related_programs: [COORD-T0, MG-A, MG-B, T0-R0, ROT0]
---

# Principal supplement — resolve the coordination member, not merely the seat kind

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Brief 61's fixed `master` and `sparring` directive slots remain correct, but “same-project seat
kind” alone cannot select their current recipients. The live zero-employee registry contains two
deliberately concurrent ACTIVE Sparring bindings with different responsibilities.

The controller must resolve one admitted `CoordinationMembership` for the active correlation before
it asks the Principal for status. If membership is missing, duplicated, stale or unsupported by the
current occupancy journal, the cycle becomes `HELD_RECIPIENT_AMBIGUOUS`. It sends no session turn
and never asks a model which Sparring “seems relevant.”

## 1. Live hard-byte finding

At the 2026-09-04 observation cutoff, `tools/seat-registry/render_orgchart.py` derived from org issue
#182 reports:

- Principal `zep4`, binding `principal-zeroemployee-zep4-20260902-codex`, ACTIVE;
- Master `zem7`, binding `master-zeroemployee-zem7-20260903-1656`, ACTIVE;
- Sparring `zes6`, binding `sparring-zeroemployee-zes6-org-reconciliation-20260903`, ACTIVE; and
- Sparring `zes7`, binding `sparring-zeroemployee-7-20260903`, ACTIVE.

The journal supplies the reason rather than leaving this as an accidental duplicate:

- issue #182 comment `5519729250` says `zes6` owns org PR-queue reconciliation and the runtime
  Sparring remains independent;
- issue #182 comment `5529160231` says `zes7` owns zeo-runtime strategy review while `zes6` owns
  org reconciliation; and
- issue #182 comment `5530479081` refreshes `zes6` and repeats the same separation.

Therefore a resolver keyed only by `(organization, project, seat_kind)` returns two Sparrings. A
model-selected recipient would make prose authority. A broadcast would violate brief 55's exact-two
peer boundary and wake a seat outside the active program. Treating one binding as stale would
contradict the journal and silently release a seat by inference.

## 2. `CoordinationMembership`

Occupancy identity and coordination routing are different governed objects:

```yaml
schema: zeo.coordination-membership/v1
membership_id: membership_<uuid>
organization_id: <stable id>
project_id: <stable id>
correlation_id: <active governed correlation>
seat_kind: PRINCIPAL | MASTER | SPARRING
seat_id: <stable seat id>
binding_id: <current binding id>
binding_epoch: <monotonic fence>
responsibility_code: <controlled program role>
authority_ref: <admitted occupancy, packet, or Principal decision>
effective_from: <server time>
effective_until: <server time or null>
```

This object does not create occupancy and cannot make a binding ACTIVE. Admission first proves the
named binding ACTIVE from the registry at a stated cutoff, then proves its responsibility covers the
correlation. A binding may participate in several correlations only through separate explicit
memberships. A status cycle requires exactly one live membership for each of Principal, Master and
Sparring.

Brief 61's `PeerDirective.target` resolves from this object and then revalidates the binding and
epoch after the Principal turn. Stable seat kind remains the role boundary; membership supplies the
program-specific route.

## 3. Controlled refusal and migration

Until `CoordinationMembership` exists, the bootstrap adapter may import an exact durable scope claim
from the occupancy journal, labeled `LEGACY_SCOPE_EVIDENCE`. It may not infer scope from handle,
provider login, issue participation, last comment, branch name or session prose.

For the current zeo-runtime correlation, the issue #182 evidence identifies `zes7` as runtime
strategy review and `zes6` as org reconciliation. That evidence is sufficient to propose the
bootstrap mapping for independent review; this brief does not itself activate the mapping. The
first implementation SOW must name the exact correlation and imported journal comments, then ask
Sparring to verify the result.

If both bindings claim the same correlation, neither is chosen. If no binding claims it, no nearest
seat is substituted. If the chosen binding releases or changes epoch between snapshot and fanout,
the directive expires and the controller re-resolves membership from new ground.

## 4. Additional acceptance probes 87–92

87. With one Master and two ACTIVE same-project Sparrings, seat-kind resolution refuses as
    `HELD_RECIPIENT_AMBIGUOUS`; neither Sparring receives a turn.
88. Exact memberships route a runtime-review directive to `zes7` and an org-reconciliation directive
    to `zes6`; swapping correlation IDs refuses.
89. The controller cannot derive membership from which binding commented most recently, owns a
    similarly named branch, or shares a provider login.
90. A membership naming a released binding or stale epoch cannot make that binding active or accept
    a directive.
91. Two memberships for the same `(organization, project, correlation, seat_kind)` refuse; timestamp
    order, handle ordinal and model preference do not break the tie.
92. Releasing a binding invalidates its memberships but never selects or seats a successor; the
    governed occupancy and re-seat mechanisms remain separate.

Each refusal probe demonstrates the known-bad selector choosing or broadcasting first, then proves
the repaired resolver prevents that transition.

## 5. Sequence and rest state

This is a narrowing delta to brief 61 and the existing COORD-T0/MG-A/MG-B programs. It creates no
new program or executor. The same exact-head Sparring review should grade both files. The dependency
map must carry recipient membership before any ten-minute status dogfood can be called safe.

**RESTING STATE: `SPARRING_REVIEW_REQUESTED`.** No coordination membership or automated status
fanout is claimed implemented.
