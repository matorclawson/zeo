---
handover: sparring-recovery-handover-zes6-org-pr-queue
schema: zeo.recovery-manifest/v1
schema_rev: 17
project: zero-employee
genre: handover
created: '2026-09-04'
updated: '2026-09-04'
status: RECOVERY_REVIEW_REQUESTED
rotation_id: rot_zeroemployee_org_pr_queue_zes6_20260904
responsibility_id: org-pr-queue-reconciliation
seat: 'Sparring (zero-employee)'
outgoing_handle: zes6
outgoing_binding: sparring-zeroemployee-zes6-org-reconciliation-20260903
outgoing_provider: Codex
outgoing_provider_subject: profrod-sparring/210677307
incoming_handle: null
incoming_binding: null
source_class: PRINCIPAL_RECONSTRUCTION_FROM_DURABLE_AND_HOST_EVIDENCE
predecessor_attestation: ABSENT
correlation_id: corr_org_pr_queue_reconciliation_reseat
org_head: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
predecessor_pr: 409
predecessor_pr_head: fdaaf220e6604f65526ab6b68d8c9d70b6799414
last_predecessor_message_id: msg_961094f6-74de-4f3d-9f56-10b776e40e65
last_predecessor_server_record: 5539853402
---

# Sparring recovery handover — zes6 org PR-queue reconciliation

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `RECOVERY_REVIEW_REQUESTED`

## 0. Read this before using it

This is not a handover authored or attested by `zes6`. The current actor did not answer recovery
request `msg_f4f31246-27db-401f-9a98-95015e255d40`, and no relay record maps its exact binding to a
provider endpoint. The Operator directed the Principal to begin the handover. This artifact is the
governed unreachable-predecessor recovery equivalent: every row names its source and every unknown
remains unknown.

It grants no release, claim, merge, review transfer, branch mutation, cleanup or session
termination. A successor may be provisioned only after exact-byte independent acceptance, a fresh
rotation assessment, a rotation token or explicitly ruled manual serialization equivalent, and a
generated BootCapsule.

## 1. Binding and availability

| Fact | Result | Evidence |
|---|---|---|
| occupancy | ACTIVE | issue #182 projection at org head `82e3768fa0c06d3f087e7a06bc8601a8130a516b` renders `zes6` ACTIVE |
| responsibility | org PR-queue reconciliation | predecessor messages and Operator assignment |
| exact provider endpoint | UNKNOWN | relay census had eleven records and zero matching handle/binding/subject/conversation |
| provider session state | UNKNOWN | Operator reports the actor stopped; no endpoint permits direct termination or consumption proof |
| last durable act | correction for PR #420 | issue #222 record `5539853402`, server time `2026-09-04T11:33:55Z` |
| recovery-request consumption | UNPROVEN | request record `5540289667`; no causally bound response observed |
| poller | LIVE BUT UNOWNED BY MECHANISM | PID `73356`, 30-second `seat-poll.sh`, launched from shared org checkout |

Silence is not vacancy. The live poller is not proof of actor availability. The successor must not
reuse `zes6` or infer that its authority disappeared.

## 2. Message cutoff

The issue #222 bootstrap transport was retrieved with full pagination on 2026-09-04. The sampled
census contained two pages and 161 records, ending at server record `5540478159` at
`2026-09-04T12:33:04Z`. The last message authored by the org-reconciliation binding was record
`5539853402`.

These counts are evidence about that cutoff, not permanent facts. A successor fetches the complete
stream again and refuses if page continuity or current effective instruction cannot be proven.

## 3. Repository and workspace inventory

### 3.1 Predecessor branch and PR

```text
branch: sparring/zes6/org-reconciliation-20260903-v2
local ref:  3c5edd52687599ff58e2b2c9022febdc0e44892a
remote ref: fdaaf220e6604f65526ab6b68d8c9d70b6799414
PR: #409 OPEN / BLOCKED / REVIEW_REQUIRED
changed path: ruling/RULING-426-absence-claims-carry-remote-ref.md
commits:
  3c5edd52687599ff58e2b2c9022febdc0e44892a
  2dacc359d6fdcc3b39016d21c836b79521147796
  fdaaf220e6604f65526ab6b68d8c9d70b6799414
```

The remote branch preserves all three commits. The local ref is stale. Do not merge, delete,
force-update or rebase PR #409 as a rotation side effect.

### 3.2 Named worktree

`/private/tmp/org-zes6-org-reconciliation-20260903` is clean but detached at unrelated zeo-app
commit `463f2fdc2899169db9f96e4be052969281f297ad`. The actual `zes6` branch has no worktree.

The path name is not ownership evidence. Leave this worktree untouched until a governed inventory
attributes the zeo-app commit and proves cleanup authority.

### 3.3 Process

PID `73356` runs:

```text
bash tools/seat-poll/seat-poll.sh --seat Sparring (org-reconciliation) --handle zes6
  --interval 30 --repo rodriveracom/org-zeroemployeeorg
```

The process is a recovery concern, not a liveness proof. Do not terminate it until the successor
ResumeReceipt is accepted and exact binding-and-epoch cleanup is authorized.

## 4. Queue snapshot at 2026-09-04T12:58:32Z

```yaml
open_prs: 39
behind: []
dirty: [383]
changes_requested: [435]
provider_approved_clean: [420, 422, 423, 430, 434]
review_required_count: 33
```

This is navigation only. `APPROVED+CLEAN` does not prove an exact-head governed verdict, reviewer
transfer, Principal release or executor authority.

## 5. Open obligations inherited from zes6

### O1 — preserve and route PR #409

RULING-426 remains authored by the outgoing Sparring and therefore needs an eligible independent
reviewer and separately authorized integration path. The successor may classify and route it; it
may not review its predecessor lineage as if it authored nothing, nor self-merge it.

### O2 — PR #420 transfer request

The effective predecessor request is correction
`msg_961094f6-74de-4f3d-9f56-10b776e40e65`, bound to head
`f5632df2ffb038f7d5142a904c52e8115309e501`. Reviewer-of-record `zes7` must declare or withhold
transfer after accounting for reviewed paths and changed-path growth. Provider approval is not the
declaration.

### O3 — PR #430 transfer request

Request `msg_bc4f109f-4b32-4379-9ceb-856f2941237c` asks DuckTyper Sparring `dts4` to declare or
withhold transfer at head `48344fbb0ecfc13f37baf7a4d3fe73f74ae31f18`. The successor re-fetches
the complete response stream; it does not repeat the request if already consumed.

### O4 — PRs #422 and #423 provenance

Both appear provider-APPROVED/CLEAN. Their exact-head approval provenance and current governing
release must be reconstructed before either is called ready.

### O5 — PR #434 candidate

PR #434 appears provider-APPROVED/CLEAN at
`dc57acf523bb34cee2e17cf9ef65c156b7360b4a`. The predecessor called it operator-ready. The
successor must prove exact-head verdict, authority, scope and current integration policy rather than
inherit that adjective.

### O6 — explicit refusals

- PR #383 is DIRTY: preserve the conflict and route it; do not rebase or resolve it as queue work.
- PR #435 is CHANGES_REQUESTED: preserve the hold; do not merge or erase the finding.
- No open PR is merged merely to reduce the count.

### O7 — current recovery and dogfood work

PR #438 carries the rotation runbook; PR #444 carries this recovery chain; PR #443 carries the
Rod-first Organization Briefing direction. They require exact-head review and do not become
integration-ready from workflow success.

## 6. What the predecessor did well

Carry forward these behaviors:

1. Preserve conflicts and refuse unauthorized rebases.
2. Treat provider review state as navigation.
3. Require reviewer-owned exact-head transfer declarations.
4. Correct a request when its PR head moves.
5. Keep cross-project requests project-qualified.
6. Perform no merge when the authority predicate is incomplete.

## 7. Defects not to inherit

1. A queue snapshot in prose is not a durable typed ledger.
2. A 30-second session poller is not an external supervisor or endpoint.
3. A named worktree is not binding ownership.
4. Local branch state cannot stand in for remote preservation.
5. Queue-clearing responsibility must not expand into authoring unrelated governance.
6. The successor cannot exercise the temporary Sparring merge role until brief 25 §4.1's authority
   contradiction is disposed.
7. A shrinking PR count is not the outcome; correct integration and certified bytes are.

## 8. Successor operating contract

Until APP-V0 is live, the successor's bounded responsibility is:

```text
observe → classify → reconstruct exact authority/review → route missing act
→ execute only separately authorized provider effect → certify → record
```

The default is preparation, not mutation. A merge requires the eighteen-conjunct admissibility
predicate in brief 68 plus a ruling naming the eligible executor. Admin bypass is forbidden.

The successor maintains one typed snapshot per fresh cutoff with exact:

- `responsibility_id` and binding;
- PR number, base, head and merge-base;
- delivery, review, authority, checks, lease and provider-policy states;
- blocking reason and owner;
- next required event; and
- evidence references.

It never creates a new PR merely to report each queue observation.

## 9. Successor first acts

After a BootCapsule exists and only after being provisioned:

1. verify this manifest and BootCapsule digests from the remote ref;
2. re-fetch org occupancy and prove the proposed handle is still unused;
3. retrieve issue #222 to exhaustion and compute the effective instruction stream;
4. enumerate relay endpoints, pollers, processes, branches and worktrees without cleanup;
5. rebuild the 39-PR snapshot from current provider state;
6. reconcile O1–O7 and name every changed fact;
7. file a canonical ResumeReceipt accepting or refusing each obligation;
8. declare the first bounded queue act; and
9. perform no merge before the integration-authority ruling and exact candidate predicate pass.

## 10. Must-not-restart list

- Do not create another RULING-426 or another PR #420/#430 transfer request before checking for a
  response.
- Do not rebase #383 or any approved PR.
- Do not terminate PID `73356`, delete the detached worktree, delete either branch ref, or close
  #409 during boot.
- Do not reuse `zes6` or predeclare `zes8` before the claim-time uniqueness fence.
- Do not call provider `APPROVED+CLEAN` an organizational verdict.
- Do not merge under the unresolved “Sparring integrates immediately” interpretation.

## 11. Unknowns that survive this recovery

- whether the old Codex provider process still exists under an undiscoverable endpoint;
- whether it had local conversation state not represented in durable bytes;
- whether PID `73356` was created with a binding-owned activity lease;
- whether the detached worktree was repurposed by another actor;
- whether all transfer recipients consumed the predecessor requests; and
- which currently approved PRs have complete exact-head authority chains.

Unknowns are work for the successor's reconciliation. They are not permission to overwrite.

## 12. Acceptance and rest state

This artifact becomes `RECOVERY_ACCEPTED` only when an independent Sparring:

- reproduces its digest and exact remote head;
- samples each source class directly;
- verifies no predecessor speech is fabricated;
- confirms every unknown remains explicit;
- challenges the obligation and must-not-restart sets; and
- files an exact-head verdict.

**RESTING STATE: `RECOVERY_REVIEW_REQUESTED / ZES6_ACTIVE / SUCCESSOR_NOT_PROVISIONED`.**

