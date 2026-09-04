---
genre: principal-recon-amendment
project: zero-employee
scope: "org:pull-request-queue; seat:sparring-org-reconciliation; lifecycle:recovery-reseat; transition:pre-app-v0"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 disposition of independent no-effect preflight. This amendment authorizes no handover, successor provisioning, release, claim, merge, review, provider-session termination, process termination, branch mutation, or cleanup."
correlation_id: corr_org_pr_queue_reconciliation_reseat
amends: projects/zero-employee/briefs/67-principal-org-pr-queue-sparring-reseat-and-temporary-integration-cell-2026-09-04.md
reviewed_head: 2f83ad312e0d809ebf7d75ee8860ae7a43840716
reviewed_digest: 70d86692d0b3b2fe9fcd5dc5199d18d9ed7c3b0445a9ac7b73b2022b5747f92d
rotation_runbook_head: 190f1fdae0ddf8decff518893d3ea14ecf1f62cc
predecessor_binding: sparring-zeroemployee-zes6-org-reconciliation-20260903
predecessor_provider_subject: profrod-sparring/210677307
predecessor_pr_head: fdaaf220e6604f65526ab6b68d8c9d70b6799414
---

# Principal amendment — org PR-queue re-seat preflight findings and authority boundary

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## 0. Disposition

Brief 67 remains useful recon, but it is not an executable cutover packet. This amendment adopts the
independent preflight findings and corrects its unsafe or imprecise parts.

The state remains:

```text
zes6: ACTIVE IN JOURNAL · PROVIDER ENDPOINT UNKNOWN · RECOVERY REQUEST UNANSWERED
zes8: NOT ALLOCATED · NOT PROVISIONED · NOT CLAIMED
rotation: HOLD_UNKNOWN
integration authority: HELD UNDER BRIEF 25 §4.1
```

The independently launched session was a read-only recon instance. Calling it a “provisional
successor candidate” was inaccurate because brief 65 permits successor provisioning only after an
accepted handover or reviewed RecoveryManifest and a fresh `SAFE_TO_PROVISION_SUCCESSOR` result.
That session acquired no seat identity or authority and performed no write or provider effect.

The old actor must not be cleared merely because no reply arrived. Either its exact provider session
is found and assessed, or the unreachable-predecessor recovery path produces a source-labelled,
independently reviewed RecoveryManifest. Silence remains `OCCUPIED-UNRESPONSIVE`, never vacancy.

## 1. Ground reproduced after Brief 67

At `2026-09-04T12:25:25Z`, independent read-only recon established:

- PR #444 was at exact head `2f83ad312e0d809ebf7d75ee8860ae7a43840716` and brief 67
  reproduced digest `70d86692d0b3b2fe9fcd5dc5199d18d9ed7c3b0445a9ac7b73b2022b5747f92d`;
- occupancy rendered both `zes6` and `zes7` ACTIVE;
- the relay registry contained eleven records, but zero record matched the `zes6` handle, binding,
  provider endpoint or conversation;
- PID `73356` remained a live 30-second poller for `zes6`, but a poller proves neither provider
  availability nor consumption;
- the worktree named for `zes6` was clean but detached at unrelated commit
  `463f2fdc2899169db9f96e4be052969281f297ad`;
- the actual `zes6` branch had no worktree; its local ref was 73 commits behind remote PR #409 head
  `fdaaf220e6604f65526ab6b68d8c9d70b6799414`;
- PR #409 remained OPEN, BLOCKED and REVIEW_REQUIRED; and
- no `zes6` reply followed recovery request
  `msg_f4f31246-27db-401f-9a98-95015e255d40`.

The queue moved during recon: 39 open PRs, zero BEHIND, one DIRTY (#383), one
CHANGES_REQUESTED (#435), and five provider-APPROVED/CLEAN (#420, #422, #423, #430, #434).
Those mutable fields are navigation only.

## 2. Corrections to Brief 67

### 2.1 Relay census

Replace “the runtime registry has zero instances” semantically with:

> The inspected relay registry contains eleven records and zero record matching `zes6`, its exact
> binding, provider subject, endpoint or conversation.

The count may move. The binding-qualified absence is the load-bearing fact.

### 2.2 Controlled assessment values

`PASS-LIMITED` is not a value in `zeo.rotation-safety-assessment/v1`. The two affected rows become:

| Predicate | Correct result | Reason |
|---|---|---|
| `dirty_work_attributed` | `UNKNOWN` | the named worktree is detached from the binding branch and no complete binding-owned workspace inventory exists |
| `instruction_stream_current` | `UNKNOWN` | the durable request exists, but no exact provider endpoint or full binding-consumption proof exists |

Only `PASS | FAIL | UNKNOWN` may appear in a machine-consumed assessment. Qualifiers belong in
evidence, never in the result enum.

### 2.3 Provisioning boundary

No incoming handle, binding, epoch, BootCapsule, provider session or poller is provisioned during
`HOLD_UNKNOWN`. Read-only independent recon is permitted, but it is not successor provisioning and
must not be described as such.

The transition into `SAFE_TO_PROVISION_SUCCESSOR` requires:

1. an accepted SeatHandover from the current actor, or a source-labelled RecoveryManifest produced
   under an explicit recovery disposition;
2. independent exact-byte review of that artifact;
3. fresh PASS for all fourteen assessment predicates;
4. an acquired singleton rotation token; and
5. a current supersession fence immediately before the effect.

### 2.4 Integration authority remains unresolved

Brief 25 §4.1 holds the suggested temporary assignment of ordinary integration to Sparring until
the role/authority contradiction is disposed. Brief 67 cannot grant that power through an operating
contract.

Until a reviewed ruling resolves the contradiction, the replacement responsibility is limited to:

- deterministic queue observation and classification;
- exact-head evidence reconstruction;
- routing reviewer-owned transfer requests;
- preparing merge candidates for the presently authorized human effect path; and
- post-effect certification when separately directed.

It does not include executing merges merely because the predicate below is green.

## 3. Corrected integration-admissibility predicate

The predicate is a precondition for an already-authorized executor. It never supplies the missing
authority. A candidate is admissible only when every condition is proven at one fresh boundary:

1. the PR is open and targets the governed protected ref;
2. the current head equals the exact delivered and reviewed head, or the reviewer-of-record has
   declared a byte-equivalent transfer to it;
3. the authoritative review envelope is valid, independently attributable and bound to that head;
4. the Principal release or standing integration mandate is valid, exact, unexpired and single-use;
5. the executor is permitted by the current role/authority ruling and is not reviewing or merging
   its own work;
6. repository-wide path leases are current, non-conflicting and cover the exact packet scope;
7. candidate generation is current and the observed base and actual merge-base match policy;
8. the repository provider-policy generation and digest match the authorization;
9. every required check is successful at the exact head;
10. each trusted check was emitted by the governed publisher/App identity and binds the expected
    authorization and evidence digests;
11. no unresolved changes-requested verdict, blocking finding, supersession, cancellation or unread
    control message exists;
12. the allowed merge shape is explicit and supported by the accepted certification proof;
13. the merge request can be fenced to the exact head without admin bypass;
14. an effect journal entry and single-use key are durably prepared before mutation;
15. ambiguous-effect reconciliation and post-merge certification are available;
16. accepted-head ancestry and reviewed-path byte survival can be proven after integration;
17. the protected base passes its post-merge gate; and
18. closure, branch retirement and workspace retirement remain separate authorized effects.

A green predicate yields `ADMISSIBLE_FOR_AUTHORIZED_EXECUTOR`, never `MERGE_AUTHORIZED`.

## 4. Mechanical responsibility identity

Two ACTIVE zero-employee Sparrings currently share the same project/seat tuple. Routing by
`Sparring (zero-employee)` alone is ambiguous. Temporary snapshots and messages therefore bind:

```yaml
seat_kind: SPARRING
project_id: zero-employee
responsibility_id: org-pr-queue-reconciliation
binding_id: <exact current binding>
lease_epoch: <exact current epoch>
provider_endpoint: <exact admitted endpoint>
```

`responsibility_id` narrows routing and activity ownership. It does not create a new canonical seat,
grant authority, or permit two bindings to own the same responsibility and epoch.

## 5. Mechanism honesty

These elements in brief 67 are target requirements, not live machinery:

- supervisor-owned binding poller;
- exact Codex provider endpoint admission;
- repository integration token;
- binding-and-epoch activity lease;
- supersession fence at every effect boundary;
- durable typed queue snapshot and event ledger; and
- APP-V0 merge/reconciliation execution.

Until built and behaviorally proven, the manual cell must label each as `UNAVAILABLE` or `UNKNOWN`
and refuse any effect that depends on it. A planned guard cannot turn a manual action green.

## 6. Probe classification

Brief 67 probes 1 through 8 have live or prior-incident ground. Probes 9 through 25 are acceptance
requirements only; they are not demonstrated behavior. Probe 25 is unreachable until the
Sparring-integration authority contradiction is ruled.

Every future probe report must carry:

```text
DEMONSTRATED_PASS | DEMONSTRATED_REFUSAL | REQUIREMENT_UNBUILT | CANNOT_GRADE
```

No prose list of probes may be summarized as “the gate passes” without those per-probe results and
a known-bad control that proves the refusal instrument can fail.

## 7. Safe next sequence

```text
1. exact-head Sparring review of briefs 67 and 68
2. Operator observation of whether the old Codex provider session definitively ended
3. endpoint recovery attempt, without inferring identity from cwd/PID/login
4. if unreachable, Principal recovery disposition
5. source-labelled RecoveryManifest from journal/provider/git/process/worktree evidence
6. independent exact-byte review of RecoveryManifest
7. dispose the Sparring integration-authority contradiction
8. prove activity inventory, cleanup capability, rotation token and supersession fence
9. fresh SAFE_TO_PREPARE_HANDOVER or recovery-equivalent transition
10. fresh SAFE_TO_PROVISION_SUCCESSOR
11. allocate never-used handle and binding, generate BootCapsule
12. launch one registered fresh session and accept ResumeReceipt
13. fenced release/claim convergence
14. terminate only exact predecessor-owned activity
15. render occupancy, liveness and responsibility projections
```

If the Operator confirms the old provider session is gone, that closes only the provider-liveness
observation. It does not prove durable work complete, inventory complete, cleanup capability,
instruction currency, token ownership or successor safety.

## 8. Current rest state

```text
ZES6_OCCUPANCY: ACTIVE
ZES6_PROVIDER: UNRESOLVED
ZES6_RECOVERY_REQUEST: DELIVERY_UNCONFIRMED
ZES8: NOT_ALLOCATED
ROTATION: HOLD_UNKNOWN
TEMPORARY_INTEGRATION_AUTHORITY: HELD
BRIEF_67_68_REVIEW: REQUESTED_AT_NEXT_EXACT_HEAD
```

No predecessor process or workspace is changed by this amendment. No new actor is seated. The safe
failure is visible and recoverable.
