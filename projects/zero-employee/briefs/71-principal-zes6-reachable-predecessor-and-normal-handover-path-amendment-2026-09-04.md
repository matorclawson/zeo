---
genre: principal-recon-amendment
project: zero-employee
scope: "seat:zes6; responsibility:org-pr-queue-reconciliation; lifecycle:reachable-predecessor-normal-handover"
created: 2026-09-04
updated: 2026-09-04
status: HANDOVER_REQUESTED
authority: "Principal zep4 disposition of direct predecessor evidence under the Operator's instruction to begin the zes6 handover. This authorizes handover preparation only; it does not authorize successor provisioning, release, claim, merge, cleanup, or provider-session termination."
correlation_id: corr_org_pr_queue_reconciliation_reseat
rotation_id: rot_zeroemployee_org_pr_queue_zes6_20260904
amends:
  - projects/zero-employee/briefs/70-principal-zes6-unreachable-predecessor-recovery-handover-disposition-2026-09-04.md
historical_recovery_manifest: projects/zero-employee/handover/SPARRING-RECOVERY-HANDOVER-zes6-ORG-PR-QUEUE-2026-09-04.md
predecessor_evidence_message: msg_4c0c18f2-841d-4012-8ccc-b7066cf5678e
predecessor_evidence_record: 5540901434
predecessor_evidence_server_time: 2026-09-04T13:09:52Z
predecessor_binding: sparring-zeroemployee-zes6-org-reconciliation-20260903
predecessor_pr_head: fdaaf220e6604f65526ab6b68d8c9d70b6799414
---

# Principal amendment — zes6 reachable; select normal actor-authored handover

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `HANDOVER_REQUESTED`

## 0. Decision

The unreachable-predecessor premise in brief 70 is superseded by direct, durable predecessor
evidence. `zes6` is reachable, active and at a safe boundary. The normal actor-authored handover
path is selected.

The recovery manifest remains preserved as a timestamped Principal reconstruction. Its
`predecessor_attestation: ABSENT` field accurately described its creation boundary, but it is no
longer admissible as the current handover. It must not be accepted or integrated as if the
predecessor were still unreachable.

`zes6` will author a new, uniquely named SeatHandover. The new file supersedes the recovery
manifest for successor boot while citing it as reconstruction evidence. No existing file is
rewritten.

## 1. Direct predecessor evidence accepted

Issue #222 record `5540901434` was fetched from the provider and its body passed the canonical
message-envelope linter with zero findings. It establishes, within the predecessor's stated
attestation scope:

- the Codex session is active and at a safe boundary;
- no irreversible effect is in flight;
- PID `73356` is binding-owned and intentionally live;
- the detached worktree at `463f2fdc2899169db9f96e4be052969281f297ad` is the dedicated
  `zes6` worktree and was detached while reviewing PR #435;
- inbox polling was freshly exercised at `2026-09-04T13:09:07Z`;
- PR #409 remains the predecessor's unintegrated authored work at
  `fdaaf220e6604f65526ab6b68d8c9d70b6799414`; and
- a normal handover can be prepared without interrupting an irreversible effect.

The predecessor expressly did not attest the Principal's 39-PR snapshot or the completeness of all
reconstructed obligations. The actor-authored handover must refresh both.

## 2. Narrow manual delivery disposition

The relay has no exact registered session endpoint for `zes6`. That defect remains. However, the
exact binding consumed the earlier canonical recovery request through issue #222 and answered it
causally under the authenticated provider subject. For this handover-preparation phase only, the
durable issue channel plus binding-qualified response is accepted as the manual delivery path.

This exception does not:

- declare the runtime endpoint mechanism complete;
- prove unattended provider-session injection;
- authorize successor provisioning;
- authorize cleanup or termination; or
- become precedent for addressing an actor merely by provider login.

The handover request binds the exact outgoing binding and requires a causally bound
`HANDOVER_READY` response.

## 3. Required SeatHandover

The predecessor files one new versioned artifact containing:

1. exact seat, handle, binding, provider subject and responsibility ID;
2. current occupancy and inbox cutoff from complete retrieval;
3. fresh PR-queue census with exact heads and controlled classifications;
4. PR #409 authorship, review, delivery and branch state;
5. every outstanding review-transfer, provenance-audit and conflict obligation;
6. every authored ruling/message and its current consumption or disposition;
7. complete binding-owned process, poller, worktree, branch and temporary-artifact inventory;
8. safe cleanup instructions and resources that must not be cleaned;
9. authority boundaries, especially the unresolved Sparring integration hold;
10. mistakes, corrected assumptions and mechanisms the successor must preserve;
11. exact next actions and must-not-restart acts;
12. unknowns the actor cannot attest;
13. remote commit, advertised ref, byte count and SHA-256; and
14. a statement that occupancy remains ACTIVE and no successor is predeclared.

The handover must distinguish provider navigation from governed evidence and must not call any PR
ready solely from `APPROVED`, `CLEAN`, checks, or the previous Principal snapshot.

## 4. Phase state

```text
ROTATION_PREFLIGHT_REQUESTED       COMPLETE
PREDECESSOR_REACHABILITY           PASS BY DIRECT EVIDENCE
SAFE_BOUNDARY                      PASS BY DIRECT EVIDENCE
HANDOVER_REQUESTED                 AUTHORIZED
ACTOR SEAT_HANDOVER                PENDING
HANDOVER_READY                     PENDING
INDEPENDENT REVIEW                 PENDING AT FUTURE EXACT HEAD
SAFE_TO_PROVISION_SUCCESSOR        NOT REACHED
BOOT_CAPSULE                       NOT CREATED
SUCCESSOR SESSION                  NOT CREATED
RELEASE / CLAIM                    NOT AUTHORIZED
CLEANUP / TERMINATION              NOT AUTHORIZED
```

## 5. Next gate

After the predecessor publishes `HANDOVER_READY`, runtime-review Sparring `zes7` reviews the new
artifact and the amended PR #444 chain at their exact heads. Only an accepted handover permits a
fresh `SAFE_TO_PROVISION_SUCCESSOR` assessment.

The current review request against PR #444 head
`b8f6ac4820750cfdf2a13b3006f27cb79682e486` is obsolete because that head encodes
`predecessor_attestation: ABSENT` without this amendment. A corrected request must bind the new head.

## 6. Rest state

**RESTING STATE: `HANDOVER_REQUESTED / ZES6_ACTIVE / SUCCESSOR_NOT_PROVISIONED`.**

The next actor effect is a handover artifact and `HANDOVER_READY` evidence. It is not a merge,
release, cleanup or successor launch.
