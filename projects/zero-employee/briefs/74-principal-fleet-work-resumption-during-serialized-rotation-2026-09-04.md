---
genre: principal-recon-amendment
project: zero-employee
scope: "fleet:work-resumption; rotation:serialized; status:five-project-snapshot"
created: 2026-09-04
updated: 2026-09-04
status: ACTIVE
authority: "Principal zep4 records and routes the Operator's explicit direction to resume useful work. Each project Principal retains project sequencing and effect authority. This brief grants no cross-project implementation, merge, release, cleanup, credential, or occupancy authority."
correlation_id: corr_fleet_work_resumption_20260904
message_id: msg_bd7f4148-8083-4ca5-9045-3047e5c60e18
amends:
  - projects/zero-employee/briefs/73-principal-manual-relay-dependency-incident-and-coordination-fixture-2026-09-04.md
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
---

# Principal fleet disposition — serialized rotation does not pause ordinary work

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `ACTIVE`

## Outcome

The read-only fleet rotation assessment is not a fleet work hold. Effective with canonical
request `msg_bd7f4148-8083-4ca5-9045-3047e5c60e18`:

- all new rotation attempts are frozen;
- the already-started `zes6` handover continues as the only cutover transaction;
- ZeoCore Master restoration is a vacancy-recovery transaction, not another rotation;
- DuckTyper, zeo-app and sovereign-agent resume ordinary authorized work; and
- zero-employee prepares its next Runtime gate but starts no mutation clock until an independent
  Runtime reviewer is available.

The instruction was delivered byte-identically to project issues #222, #190, #377, #180 and
#412. All five copies have SHA-256
`89a313ef4675b3af556b4198ba88cca8c9492f73a9dee35666b5a8a724edf929` and pass the canonical
message-envelope linter with zero findings.

## Fleet snapshot at 2026-09-04T18:27:17Z

| Project | Occupancy ground | Last material ground | State | Immediate path |
| --- | --- | --- | --- | --- |
| DuckTyper | `dtp1`, `dtm6`, `dts4` ACTIVE | Work PR #126 draft at `3131663a3bdbadd90bcefd510ea16969cab43c9b`; org PR #430 moved after its original review | AMBER — full triad, release review debt | fresh `dts4` verdict on #430; font-pins/v1 publication; finish v0.1.4 |
| zeo-runtime | `zep4`, `zem7`, `zes6`, `zes7` ACTIVE | `zes6` handover ready; replacement review malformed and deadline missed; RIM0 Rev 2 remains the next dependency-map row | RED — review capacity and dual-Sparring transition | finish `zes6`; assess `zes7` separately; then release RIM0 |
| zeo-app | `zap1`, `zam3`, `zas3` ACTIVE | Work PR #50 at `a9f30c144f1f4f552caec6aa0a4b767129f2dfca` is green; prior review wrapper is noncanonical | AMBER — full triad, one mechanical review repair | canonical exact-head verdict; merge entitlement repair; publish and verify vq1.4 |
| sovereign-agent | `sap1`, `sam3`, `sas5` ACTIVE | Wave A complete; zero open work-repo PRs; `sas5` owes the corrected cross-project verdict | BLUE — resting but unreported | discharge review incident; Principal names next business outcome or explicit healthy rest |
| ZeoCore | `zcp1`, `zcs4` ACTIVE; Master VACANT | Work repo has zero open PRs; zcm6 handover is on org PR #401 | RED — missing execution seat | review continuity packet; prepare BootCapsule; safely seat fresh Master |

An ACTIVE occupancy row is not proof of a live provider endpoint. The relay registry remains
stale: it resolves only historical generic instances and cannot safely target the current Claude
bindings. That is why the project-thread messages are `TRANSPORT_ACCEPTED`, not claimed
`CONSUMED`.

## Project instructions

### DuckTyper

Do not rotate the release triad. Re-review org PR #430 at its current exact head, then finish the
already-authorized immutable font publication and v0.1.4 release proof. PR #126 remains draft
until the published bytes exist and the positive and corrupted-byte controls run.

### zeo-app

Do not rotate the app triad. Re-file the PR #50 review under canonical `VERDICT` syntax, then let
Master integrate the entitlement fix and publish vq1.4 under the existing release authority.
Principal separately disposes the org PR #435 changes and routes briefs 66/69 review. The app's
ordinary release path does not wait for the fleet rotation schema.

### sovereign-agent

Do not rotate `sam3` or `sas5`. First answer the zero-employee review incident. Then the Principal
must choose the next business packet or file a healthy resting receipt; a completed Wave A plus
zero open PRs is not permission for unreported indefinite idleness.

### ZeoCore

The missing Master is a real vacancy, not inferred silence. Review zcm6's handover on org PR #401
and prepare one content-addressed BootCapsule. A fresh Master may be launched only after the
continuity predicates pass. Keep `zcs4` occupied and do not combine its later rotation with the
Master restoration.

### zeo-runtime

Continue the `zes6` handover fail-closed. Do not clear the predecessor or provision a successor
until an admissible exact-head verdict and fresh provisioning assessment exist. Treat `zes7` as a
separate later liveness/rotation case. `zem7` may refresh RIM0 Rev 2 preflight evidence but starts
no mutation without a current independent reviewer and new Principal release.

## Required status response

Each Principal must file a canonical evidence message with:

- exact cutoff;
- current outcome;
- active occupied seats and endpoint certainty;
- last durable progress;
- one next act per seat;
- blocking evidence; and
- next update due.

The first dogfood deadline is 2026-09-04T18:50:00Z. Missing receipts route to liveness handling;
they do not pause another project, infer vacancy, or recruit the Operator as relay.

## Rest state

**RESTING STATE: `FLEET_WORK_RESUME_REQUESTED / NEW_ROTATIONS_FROZEN / ZES6_SERIALIZED`.**
