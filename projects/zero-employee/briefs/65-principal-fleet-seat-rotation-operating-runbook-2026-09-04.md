---
genre: principal-recon-amendment
project: zero-employee
scope: "fleet:principal-rotation-runbook; lifecycle:master-sparring-reseat; messaging:effective-instruction; provider:manual-dogfood"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 operating synthesis under Operator direction and disposition of Sparring message msg_f01833a6-e3d9-4c2f-b8ad-4b68cedb7c70. This runbook authorizes read-only assessment and review only until an exact binding separately receives a passing assessment and rotation authorization."
correlation_id: corr_fleet_rotation_safety_preflight
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
amends:
  - projects/zero-employee/briefs/63-principal-fleet-seat-rotation-safety-preflight-and-dogfood-checklist-2026-09-04.md
  - projects/zero-employee/briefs/64-principal-rotation-control-supersession-race-and-pre-effect-freshness-amendment-2026-09-04.md
reviewed_predecessor_head: 5ab9b5e29f5f7745d89d39493c8147e6ec637950
sparring_review_message: msg_f01833a6-e3d9-4c2f-b8ad-4b68cedb7c70
held_handover_head: 373ceb1aedc8b6d8b0a92bea3f14fec2bc51fa14
related_programs: [ROT0, T0-R0, MG-A, MG-B, Unit-2D-III, Unit-4, Unit-5, Unit-6, Unit-7]
---

# Principal runbook — safely rotate a Master or Sparring

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Purpose

This is the one document a project Principal follows when the Operator or committed policy proposes
re-seating a Master or Sparring. It converts “clear the session and paste a boot message” into a
fenced lifecycle with observable entry and exit conditions.

The short answer is:

```text
assess exact binding
→ authorize handover preparation
→ accept reviewed handover
→ authorize fresh successor provisioning
→ accept successor ResumeReceipt
→ clean predecessor-owned activity
→ converge release and claim
→ verify projections
→ terminate predecessor session last
```

Never start at “clear.” Never create an inline narrative boot message before the handover and
successor identity exist. Never rotate Master and Sparring together.

## 1. Non-negotiable invariants

1. **One host rotation at a time.** A queue entry is not the rotation token.
2. **One binding at a time.** Every assessment, message, handover and receipt names the exact stable
   seat, current binding and epoch.
3. **Master first, then Sparring.** Keep current Sparring through Master succession; keep the newly
   resumed Master through Sparring succession. An explicit Principal safety disposition is required
   for any exception.
4. **The predecessor stays ACTIVE.** Handover preparation does not release, vacate, terminate,
   transfer authority or stop background activity.
5. **Fresh provider session.** `/clear`, forked context and same-process reuse are not the default
   successor boundary.
6. **No inferred recipient.** Resolve the current binding from occupancy plus correlation-specific
   coordination membership. Cwd, PID, provider login, handle ordinal and recency are observations,
   never identity.
7. **No unversioned handover.** The authoritative SeatHandover is a uniquely named committed org
   artifact with an exact remote head and digest. `/tmp` and inline prose are not deliverables.
8. **No stale instruction effect.** Recompute the effective message immediately before every
   consequential act.
9. **No inferred cleanup.** Cancel only exact binding-and-epoch-owned activity. Unknown ownership
   holds release.
10. **Termination is last.** The predecessor session ends only after ResumeReceipt, cleanup,
    release/claim convergence and projection verification.

## 2. Phase 0 — receive intention, create no effect

An Operator request, context threshold, age policy or liveness signal creates a
`ROTATION_PREFLIGHT_REQUESTED` observation. It does not contact the actor.

The Principal:

- resolves the current org-chart row at a named server cutoff;
- identifies every active correlation and responsibility for that binding;
- confirms no other host rotation owns the singleton token;
- creates a read-only `RotationSafetyAssessment`; and
- records `HOLD_UNKNOWN` for every fact it cannot prove.

No model is asked whether it “feels ready.” No successor handle is guessed.

## 3. Phase 1 — one project-level safety-assessment batch

Use brief 63's full `zeo.rotation-safety-assessment/v1`. All of these must PASS:

```text
occupancy_exact
endpoint_exact
provider_idle_or_safe_boundary
irreversible_effect_clear
durable_work_complete
dirty_work_attributed
message_inbox_current
peer_continuity_present
successor_provisioning_proven
binding_activity_inventory_complete
cleanup_capability_proven
rotation_token_available
instruction_stream_current
supersession_fence_supported
```

The last two incorporate brief 64 and Sparring's review. `UNKNOWN` is a HOLD. A pass expires quickly
and must be re-derived before use.

### Required Principal response object

Each Principal files **exactly one** versioned `FleetRotationAssessmentBatch` for its project. The
batch contains one row for every canonical Master and Sparring seat in that project, including an
explicit vacancy row when a canonical seat has no current binding. Do not file one artifact per
binding, split assessment from evidence into parallel files, or substitute an inline acknowledgment.

The minimum batch shape is:

```yaml
schema: zeo.rotation-safety-assessment-batch/v1
batch_id: <stable id>
organization_id: <org>
project_id: <project>
principal:
  seat_id: <stable Principal seat>
  binding_id: <current binding>
  lease_epoch: <current epoch>
request_message_id: msg_0c262b02-7131-4c5e-af3d-cba86d51f124
policy_refs:
  - <brief 63 exact path and integrated commit>
  - <brief 64 exact path and integrated commit>
  - <this runbook exact path and remote commit>
snapshot:
  registry_cutoff: <server record id and time>
  message_cutoff: <server record id and time>
  cutoff_verified_by: <adapter and method>
  page_count: <integer>
  record_count: <integer>
  final_record_id: <server record id>
  org_head: <full commit>
  work_heads: [<full refs>]
rows:
  - seat_kind: MASTER | SPARRING
    seat_id: <stable seat>
    handle: <current handle or null>
    binding_id: <current binding or null>
    lease_epoch: <current epoch or null>
    occupancy_state: OCCUPIED | VACANT
    checks: <all fourteen named checks with PASS | FAIL | UNKNOWN and evidence>
    result: PREFLIGHT_PASS | HOLD_UNSAFE | HOLD_UNKNOWN
    refusal_codes: [<zero or more controlled codes>]
    required_next_action: <one bounded cure or NONE>
project_result: PREFLIGHT_PASS | HOLD_UNSAFE | HOLD_UNKNOWN
derived_by: conjunctive_all_rows
expires_at: <RFC3339>
```

The project result is the conjunction of the rows. It is navigation, not permission to rotate all
rows. Any later authorization remains binding-specific and serialized.

### Required delivery

After the batch is committed and remotely preserved, file **one** canonical `EVIDENCE` envelope for
the project. Its body summarizes every row and binds the batch's exact path, remote commit and
digest:

```text
OUTCOME: <project result>; no rotation authorized
ARTIFACT: <canonical path, full remote commit, SHA-256>
ROWS: <one complete result line per canonical Master/Sparring seat>
INSTRUCTION STREAM: <effective request, verified cutoff, retrieval method>
REQUIRED NEXT ACTION: <one bounded project action or NONE>
OPERATOR ACTION: <NONE or exact legitimate checkpoint>
```

Deliver that exact envelope byte-for-byte to the fleet coordination issue and the project's canonical
coordination issue. Reuse the same message ID and body because these are two transport projections
of one organizational message, not two acts. A changed body requires a new message and causation;
copy editing one projection creates divergence.

No response, an inline-only response, an acknowledgment without the batch, a partial batch, or a
noncanonical envelope means `HOLD_UNKNOWN`, never PASS. Extra per-binding files or messages are not
additional authority; normalize their evidence into the one batch and leave the originals as
historical inputs.

## 4. Correct message-cutoff retrieval

Sparring reproduced a live provider defect: the GitHub issue-comments endpoint ignored `sort` and
`direction`. A request for `per_page=1` returned a comment from 2026-09-01 while full pagination
showed the actual latest comment on 2026-09-04. Therefore:

- never derive “latest message” from `per_page=1`, `sort`, `direction`, a UI preview, a local cursor,
  or one page;
- paginate the configured backend to exhaustion;
- verify page continuity and reject duplicate/missing page boundaries;
- derive the cutoff from the complete returned record set using server record identity and time;
- record `cutoff_verified_by`, page count, record count and final server record ID; and
- prove the instrument on a known supersession before trusting a negative result.

For the current GitHub bootstrap adapter, the diagnostic shape is:

```bash
gh api --paginate --slurp \
  repos/rodriveracom/org-zeroemployeeorg/issues/222/comments
```

The resulting complete array still must be parsed and validated by the governed adapter. Shell
`tail`, UI order and a model reading the last visible comment are not admissible fences.

If complete retrieval cannot be proven, set `instruction_stream_current: UNKNOWN` and refuse the
effect.

## 5. Phase 2 — issue `HANDOVER_REQUESTED`

Only an unexpired assessment with every conjunct PASS and an acquired rotation token permits this
phase.

The Principal generates one canonical `REQUEST` addressed to the exact actor binding. It requires:

- a fresh census of occupancy, messages, packets, clocks, repositories, PRs, worktrees and activity;
- one new versioned `zeo.seat-handover/v1` artifact;
- exact authority sources, obligations, blockers, falsified premises and must-not-restart acts;
- remote preservation and byte verification;
- one canonical `HANDOVER_READY` evidence message; and
- the predecessor to remain ACTIVE.

The request expressly grants no successor launch, release, claim, cleanup or termination.

### Manual provider injection during dogfood

Until the relay maps the binding to a proven live endpoint, the only permitted manual injection is a
pointer to the admitted request:

```text
ZEO ROTATION CONTROL — <seat and handle>

Fetch and consume canonical request:
<durable message URL or native message ID>

Expected MESSAGE ID:
<full message ID>

Verify MESSAGE ID and byte-identical ECHO. Then fetch the complete correlation message stream and
prove this request is still effective at a fresh server cutoff. If retrieval, identity, ordering or
effectiveness is unknown, report DELIVERY_UNREADABLE or HOLD_UNKNOWN and change no state.
```

The injection is transport only. The durable message supplies authority and substance.

## 6. Pre-effect instruction fence

Before file creation, commit, push, PR creation, `HANDOVER_READY`, successor provisioning, cleanup,
release, claim and completion, compute brief 64's `InstructionEffectFence`.

The fence must establish:

- the instruction and actor binding still match;
- the full correlation stream was retrieved through a fresh verified cutoff;
- no equal-or-greater authority superseded, canceled, fenced or expired the instruction;
- unread control messages are absent;
- the requested effect is allowed by that message; and
- the fence has not expired before the mutation boundary.

A provider prompt already running does not retain old authority. A correction revokes through ledger
state even if no second turn reaches the provider session.

## 7. Phase 3 — validate `HANDOVER_READY`

The Principal and independent peer verify:

- canonical path and unique revision name;
- full remote commit and advertised ref;
- byte count, digest and manifest;
- server cutoff and instruction fence;
- every open correlation and exact next obligation;
- every dirty, staged, untracked, unpushed or quarantined item;
- current review and delivery state at exact heads;
- binding-owned activity inventory;
- omissions, contradictions and stated limitations; and
- that no release or successor identity was predeclared.

A handover created after its request was superseded is `HELD_STALE_REQUEST_EVIDENCE`, not
`HANDOVER_READY`. Preserve it for incident review; never silently rewrite or use it for boot.

## 8. Phase 4 — create the BootCapsule, then provision

Only an accepted handover and a fresh `SAFE_TO_PROVISION_SUCCESSOR` check permit a BootCapsule.
Generate it mechanically after allocating a provisional incoming binding. It carries:

```yaml
schema: zeo.boot-capsule/v1
rotation_id: <id>
handover_id: <id>
handover_sha256: <digest>
incoming_seat_id: <stable seat>
incoming_binding_id: <provisional binding>
incoming_lease_epoch: <new fence>
corpus_source_commit: <integrated full commit>
work_repository_observations: [<exact refs>]
peer_bindings: [<current refs>]
required_first_actions:
  - verify_handover_digest
  - re_fetch_every_observation
  - reconcile_discrepancies
  - emit_resume_receipt
must_not_restart: [<already-consumed acts>]
```

The provider boot injection contains only the capsule reference and expected digest. Do not paste a
Principal-written narrative of project state.

## 9. Phase 5 — successor ResumeReceipt

The fresh successor must:

1. independently fetch and hash the BootCapsule and handover;
2. re-fetch occupancy, messages, clocks, packets, PR heads and repository state;
3. report every discrepancy instead of choosing the convenient narrative;
4. verify the proposed handle remains never-used and free at the claim boundary;
5. adopt or refuse each obligation explicitly;
6. file a canonical ResumeReceipt; and
7. declare its first bounded act.

The predecessor remains authoritative until the receipt is admitted and reviewed. “The new session
answered” is not resumption.

## 10. Phase 6 — cleanup, release and termination

After ResumeReceipt acceptance:

1. freeze predecessor admission of new work;
2. re-inventory binding-owned activity at the effect boundary;
3. cancel exact-owned schedules, pollers, routes, sockets and workspaces under idempotency keys;
4. leave foreign, ambiguous and unmanaged resources untouched and open an incident;
5. verify cleanup receipts and provider/OS observations converge;
6. re-derive the successor handle under the claim-time uniqueness fence;
7. append predecessor release and successor claim under the rotation ID;
8. rebuild occupancy, presence, message and workspace projections;
9. verify exactly one current binding and no stale route can receive work; and
10. only then terminate the predecessor provider session and release the host rotation token.

If cleanup fails, render `RELEASE_PENDING_CLEANUP`; never report a clean re-seat.

## 11. Project sequencing checklist

Each Principal uses this order:

```text
[ ] Current org-chart binding and responsibility proven
[ ] Read-only RotationSafetyAssessment filed
[ ] Exact-head Sparring review accepted
[ ] Host token acquired
[ ] HANDOVER_REQUESTED delivered and consumed
[ ] Pre-effect fence PASS at every durable boundary
[ ] Handover remotely preserved and independently accepted
[ ] SAFE_TO_PROVISION_SUCCESSOR freshly proven
[ ] BootCapsule generated from accepted bytes
[ ] Fresh successor session provisioned
[ ] ResumeReceipt admitted and independently checked
[ ] Predecessor activity cleanup proven
[ ] Release and claim converged
[ ] Projections show one correct current binding
[ ] Predecessor session terminated last
[ ] Host token released
```

No box may be checked from prose, provider acceptance, a green workflow name, or a prior rotation's
receipt.

## 12. Fleet verification

For the current fleet request, expected read-only assessment rows are:

- DuckTyper: `dtm6`, `dts4`;
- sovereign-agent: `sam3`, `sas5`;
- zeo-app: `zam3`, `zas3`;
- zeocore: `zcs4` plus an explicit vacant-Master row; and
- zero-employee: `zem7`, runtime-review `zes7`, org-reconciliation `zes6`.

That is eleven rows across five project batches and five canonical messages. Each batch and message
must causally follow the corrected fleet request
`msg_0c262b02-7131-4c5e-af3d-cba86d51f124`, lint clean where an envelope is involved, bind exact
evidence and report the two instruction-freshness checks. Missing rows remain `HOLD_UNKNOWN`.

### Admission classes for the current dogfood

- `ADMITTED_BATCH`: one versioned complete batch plus one canonical project envelope, both bound to
  the effective request.
- `PARTIAL_BATCH`: one or more canonical seat rows are missing.
- `INLINE_ONLY`: prose exists in a provider session but no versioned batch exists.
- `NONCANONICAL_ENVELOPE`: a purported message fails the canonical message linter.
- `SUPERSEDED_REQUEST_RESPONSE`: causation or the instruction fence binds an earlier request after a
  correction became effective.
- `MULTIPLIED_PUBLICATION`: one project assessment was unnecessarily split into multiple governed
  artifacts or organizational messages.

Only `ADMITTED_BATCH` enters the fleet matrix. Other classes preserve their factual evidence as
migration input but grant no PASS.

Applied to the responses observed while this runbook was authored:

- DuckTyper: `INLINE_ONLY`; no versioned batch or canonical evidence delivery; `HOLD_UNKNOWN`.
- zeo-app: `INLINE_ONLY`; no versioned batch or canonical evidence delivery; `HOLD_UNKNOWN`.
- ZeoCore: `NONCANONICAL_ENVELOPE`, `INLINE_ONLY` and `SUPERSEDED_REQUEST_RESPONSE`; the sampled
  message ID is not a lowercase UUID and the assessment has no versioned batch. Its substantive
  `HOLD_UNSAFE` finding remains useful evidence, not an admitted response.
- sovereign-agent: durable findings exist and the sampled envelope lints, but the response is
  `MULTIPLIED_PUBLICATION` and `SUPERSEDED_REQUEST_RESPONSE`: four artifacts and four deliveries were
  created for one project, and causation points to the superseded request. Normalize them into one
  successor batch; do not discard or silently rewrite the original evidence.
- zero-employee: not yet assessed under this batch contract; `HOLD_UNKNOWN`.

After all responses, the fleet coordinator builds a matrix from admitted fields. It does not average
or summarize failures into a project-level PASS. The first dogfood candidate is one exact binding
whose entire row passes at a fresh cutoff. All other bindings remain untouched.

## 13. Failure responses

- `HOLD_UNKNOWN`: evidence or supported provider capability is absent.
- `HOLD_UNSAFE`: a known condition makes interruption or continuity unsafe.
- `REFUSED_SUPERSEDED`: a newer control message invalidates the requested effect.
- `REFUSED_UNREAD_CONTROL`: relevant control state has not been consumed.
- `REFUSED_STALE`: the assessment, cutoff or effect fence expired.
- `RELEASE_PENDING_CLEANUP`: successor is ready but predecessor-owned activity is unresolved.
- `RECONCILIATION_REQUIRED`: occupancy, provider, repository or receipt state disagree.
- `RESPONSE_NORMALIZATION_REQUIRED`: useful evidence exists but the batch or message is not
  admissible under this runbook.

None of these states authorizes “try anyway.” Each names one owner and next observable wake event.

## 14. Sparring amendment disposition

Sparring message `msg_f01833a6-e3d9-4c2f-b8ad-4b68cedb7c70` is adopted fully:

- issue-comment `sort` and `direction` are not an admissible latest-record instrument;
- cutoff retrieval must paginate to exhaustion or use a separately documented and verified ordered
  endpoint;
- `InstructionEffectFence` gains `cutoff_verified_by`, page count, record count and final record ID;
- a deliberately stale cutoff must return `REFUSED_STALE`; and
- the known-bad retrieval must first be shown to miss the superseding message.

This is blocking for implementation, not a reason to weaken the architecture.

## 15. Rest state

**RESTING STATE: `SPARRING_REVIEW_REQUESTED / FLEET_ROTATION_HELD`.**

This runbook is the pointer for every Principal. It does not make any current seat safe, issue the
host token, accept PR #436, or authorize a successor. Exact-head Sparring review of this new file is
required because adding it moves PR #438 beyond the previously reviewed head.
