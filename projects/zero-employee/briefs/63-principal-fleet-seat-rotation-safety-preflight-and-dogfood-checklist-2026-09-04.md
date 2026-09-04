---
genre: principal-recon
project: zero-employee
scope: "fleet:master-sparring-rotation; lifecycle:safety-preflight; dogfood:manual-to-mechanical-transition"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte safety recon under Operator direction. This brief authorizes census and review only; it explicitly grants no rotation request, work freeze, handover mutation, successor launch, release, claim, activity cleanup, credential, merge, or provider-session effect."
correlation_id: corr_fleet_rotation_safety_preflight
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
superseded_request: msg_76398dbb-3bc3-41d7-b40f-e7d4d5726f3c
hold_correction: msg_aac6f114-8830-4813-a186-b8c8c4ea79ba
amends:
  - projects/zero-employee/briefs/53-principal-mechanical-seat-rotation-context-capacity-recon-2026-09-03.md
  - projects/zero-employee/briefs/54-principal-mechanical-seat-rotation-live-activity-census-amendment-2026-09-03.md
  - projects/zero-employee/briefs/57-principal-rot0-ordinal-collision-amendment-disposition-2026-09-03.md
related_programs: [ROT0, T0-R0, RIM0, Unit-2D-III, Unit-4, Unit-5, Unit-6, Unit-7]
---

# Principal brief — fleet seat-rotation safety preflight and dogfood checklist

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The fleet is **not safe for automatic or bulk re-seating today**. No Principal should instruct a
Master or Sparring to freeze work, prepare a rotation handover, release, claim, terminate or clean
up until that exact binding passes the preflight in this brief.

The correction is procedural and mechanical:

1. separate `SAFE_TO_PREFLIGHT`, `SAFE_TO_PREPARE_HANDOVER`, `SAFE_TO_PROVISION_SUCCESSOR`, and
   `SAFE_TO_CUTOVER` instead of calling all four “re-seat”;
2. require a per-binding `RotationSafetyAssessment` built from current ground;
3. serialize rotations through one host-wide token;
4. retain the peer seat until the successor ResumeReceipt and cleanup proof are accepted; and
5. make every unsafe or unknown conjunct a typed HOLD, never an invitation to improvise.

The earlier zem7 request is evidence for this distinction. The Principal issued a carefully bounded
`HANDOVER_REQUESTED` message and the Operator immediately sharpened the rule: even handover
preparation must first be shown safe. The Principal superseded that request with correction
`msg_aac6f114-8830-4813-a186-b8c8c4ea79ba`. A clean handover worktree had been created but no
handover bytes or occupancy change were present when inspected. The correction therefore contained
the attempt before a durable state transition.

## 1. Governing distinction

> Context pressure or an Operator intention to refresh the fleet is a reason to evaluate safety.
> It is not proof that an actor is interruptible, its work is durable, a successor can be started,
> or its binding-owned activity can be cleaned safely.

Brief 53 already makes context pressure diagnostic, sets `max_parallel_rotations_per_host: 1`, keeps
the predecessor authoritative through successor orientation, and requires late release after
ResumeReceipt and cleanup. Brief 54 makes every background activity a binding-and-epoch-owned lease
and forbids inferred cancellation. Brief 57 re-derives successor handles at claim time. This brief
adds the missing entry gate: no transition to `HANDOVER_REQUESTED` until the current binding is
shown safe to interrupt and checkpoint.

## 2. Current hard-byte safety finding

The 2026-09-04 census found all of the following simultaneously:

- The occupancy journal renders active Masters and Sparrings, including two deliberate
  zero-employee Sparrings with separate responsibilities; occupancy is not a provider endpoint.
- `zeo relay status --json` contains no current fleet Master and no current project Sparring
  endpoint. Its only `active` row is stale `sparring-ducktyper-1`, last heartbeat 2026-08-24, with
  no runtime address. Automatic exact-binding injection is therefore unavailable.
- `claude agents --json --all` lists twelve provider sessions, including busy sessions in
  DuckTyper, sovereign-agent, zero-employee, zeocore and Rasa workspaces. Those records expose
  session ID, PID, cwd and busy/idle, but no admitted mapping to current org binding and epoch.
- The same provider census shows multiple sessions per repository. Choosing by cwd or recency would
  risk addressing the wrong actor.
- The org repository has more than twenty open PRs. Current seats own review-required or
  unintegrated heads; a provider session ending does not make those obligations durable on trunk.
- Shared or current worktrees contain untracked or modified files in sovereign-agent, zeocore and
  org, while many session worktrees are tens of commits behind their remote base. Detection does
  not identify ownership or authorize cleanup.
- The zero-employee root checkout is behind remote main, and one registered worktree path is absent.
- zeocore has an ACTIVE Sparring but no ACTIVE Master. Rotating that Sparring before restoring
  independent execution continuity would remove the project's only occupied technical peer.
- T0-R0's scheduled-task adapter is merged in the work repository, but its org SOW PR #423 remains
  open. The broader ROT0 context, handover, provisioning, binding-activity and transactional cutover
  controller is not implemented.
- Brief 53's own provider finding remains operative: Claude session enumeration exists, but
  documented external delivery, fresh-session start and termination were not proven; Codex
  injection still requires an exact-thread conformance fixture.

These are independent blockers. Fixing one does not make the fleet safe.

## 3. `RotationSafetyAssessment`

Every candidate binding receives one immutable assessment before any rotation message:

```yaml
schema: zeo.rotation-safety-assessment/v1
assessment_id: rsa_<uuid>
organization_id: <stable id>
project_id: <stable id>
seat_id: <stable seat id>
handle: <current handle>
binding_id: <current binding id>
binding_epoch: <current epoch>
provider_session_id: <proven exact session id>|null
occupancy_cutoff: <server-recorded journal cutoff>
observed_at: <server time>
trigger_ref: <context observation or Operator fleet-refresh policy>
checks:
  occupancy_exact: PASS|FAIL|UNKNOWN
  endpoint_exact: PASS|FAIL|UNKNOWN
  provider_idle_or_safe_boundary: PASS|FAIL|UNKNOWN
  irreversible_effect_clear: PASS|FAIL|UNKNOWN
  durable_work_complete: PASS|FAIL|UNKNOWN
  dirty_work_attributed: PASS|FAIL|UNKNOWN
  message_inbox_current: PASS|FAIL|UNKNOWN
  peer_continuity_present: PASS|FAIL|UNKNOWN
  successor_provisioning_proven: PASS|FAIL|UNKNOWN
  binding_activity_inventory_complete: PASS|FAIL|UNKNOWN
  cleanup_capability_proven: PASS|FAIL|UNKNOWN
  rotation_token_available: PASS|FAIL|UNKNOWN
evidence_refs: [<exact observation, artifact, PR+head, message, receipt refs>]
result: SAFE_TO_PREPARE_HANDOVER | HOLD_UNSAFE | HOLD_UNKNOWN
refusal_codes: [<controlled codes>]
expires_at: <short server-derived expiry>
```

The result is conjunctive. Every check must PASS. `UNKNOWN` is a hold, not a weak pass. Assessment
expiry requires a new census; it cannot be refreshed by copying the prior result.

## 4. Principal preflight checklist

For each current Master or Sparring, the project Principal performs these read-only steps before
contacting the actor about rotation:

### A. Identity and recipient

- Re-render issue #182 at a named cutoff.
- Resolve the stable seat, current handle, binding and epoch.
- Resolve responsibility for the active correlation where concurrent seats exist.
- Prove the provider session belongs to that binding through an admitted registration receipt.
- Refuse selection by cwd, process name, last activity, handle guess or provider login.

### B. Interruption safety

- Observe the exact provider session as idle or at a declared safe turn boundary.
- Enumerate current packet clocks and irreversible effects.
- Refuse while a merge, publication, credential operation, external send, package release or other
  non-idempotent effect is unresolved.
- Record what observation would prove the “safe boundary” instrument wrong.

### C. Durability

- Re-fetch org and work remotes.
- Enumerate open packets, PRs, exact heads, verdicts, decisions and unread messages owned by the
  binding.
- Inspect every registered worktree for dirty, staged, untracked, unpushed and unreachable work.
- Attribute each path and branch positively. Unknown ownership blocks cleanup and cutover.
- Require remote preservation or an explicit quarantine receipt before handover preparation.

### D. Continuity

- Keep the opposite peer occupied and responsive throughout the rotation.
- For Master rotation, retain current Sparring for handover/successor review.
- For Sparring rotation, require the newly resumed Master to be current first.
- Refuse a project with only one technical peer until continuity is restored or a Principal records
  an explicit exceptional safety disposition.

### E. Provider and activity control

- Prove exact-session message delivery before relying on automated injection.
- Prove fresh successor launch; `/clear` and same-process reuse are not defaults.
- Inventory schedules, pollers, routes, workspaces, sockets and provider tasks by activity lease.
- Prove cleanup can act on exact owned resources and leaves foreign/unmanaged resources untouched.

### F. Serialization

- Acquire the one host-wide rotation token before `HANDOVER_REQUESTED`.
- A queued project may complete census work but may not freeze an actor or prepare a possibly stale
  handover early.
- The token is released only after successor ResumeReceipt, predecessor cleanup, release/claim
  convergence and projection verification.

## 5. Transition checklist after a PASS

Only an unexpired `SAFE_TO_PREPARE_HANDOVER` assessment permits the Principal to issue the bounded
request pattern proven in the zem7 attempt:

1. canonical `REQUEST` addressed to the exact binding;
2. versioned `zeo.seat-handover/v1` artifact, never `/tmp` or inline boot prose;
3. remotely preserved exact path, commit, digest and HANDOVER_READY evidence;
4. predecessor remains ACTIVE;
5. deterministic content-addressed BootCapsule;
6. fresh successor session and provisional binding;
7. successor independently re-fetches all observations and files ResumeReceipt;
8. independent peer verifies discrepancies and continuity;
9. predecessor freezes, exact-owned activity is cleaned and verified;
10. successor handle is derived again under the claim-time uniqueness fence;
11. release and claim converge under the rotation ID; and
12. presence, messages, workspaces and branches are rechecked before the token is released.

Each later transition has its own fresh safety check. `SAFE_TO_PREPARE_HANDOVER` does not imply
`SAFE_TO_PROVISION_SUCCESSOR` or `SAFE_TO_CUTOVER`.

## 6. Fleet order

No bulk request is issued. The fleet order is a queue, reevaluated at every boundary:

1. restore or formally dispose missing peer continuity before rotating a sole occupied peer;
2. choose one noncritical candidate whose assessment passes;
3. rotate its Master while retaining Sparring;
4. accept and stabilize the new Master;
5. rotate that project's Sparring while retaining the new Master; and
6. move to the next project only after the token and host activity inventory return clean.

Project order is not fixed by this brief because live work and safety change. A Principal submits an
assessment; the fleet coordinator admits the next currently safe candidate. Queue position grants
no authority and creates no expectation that an unsafe seat will rotate.

## 7. Current preliminary dispositions

| Candidate | Preliminary result | Hard reason |
| --- | --- | --- |
| DuckTyper `dtm6` / `dts4` | `HOLD_UNKNOWN` | one busy repo session is visible but unbound; exact review work remains on open org heads |
| sovereign-agent `sam3` / `sas5` | `HOLD_UNSAFE` | busy/unbound sessions plus untracked shared-checkout state and open record PRs |
| zeo-app `zam3` / `zas3` | `HOLD_UNSAFE` | multiple unbound sessions and many active release/review heads; interruption safety is not proven |
| zeocore `zcs4` | `HOLD_UNSAFE` | no ACTIVE Master; multiple unbound sessions and dirty/untracked worktrees |
| zero-employee `zem7` / `zes7` | `HOLD_UNSAFE` | prior request superseded; no relay endpoint; current reviews and unintegrated org records remain |
| zero-employee reconciliation `zes6` | `HOLD_UNSAFE` | distinct active PR-queue duty, no registered endpoint, and a large open queue |

These are preliminary fleet findings, not permanent judgments. Each Principal must reproduce its
project assessment from current bytes. A later PASS requires new evidence, not disagreement with
this table.

## 8. Acceptance probes 93–108

93. A bulk “rotate all seats” request produces zero actor messages and one assessment obligation per
    current binding.
94. A busy provider session with no admitted binding mapping is `HOLD_UNKNOWN`, even when cwd matches
    the project.
95. Two sessions in one repo cannot be assigned to Master and Sparring by recency, PID or order.
96. A clean Git tree with an unresolved irreversible external effect refuses interruption.
97. A pushed branch absent from trunk is preserved as REMOTE_PRESERVED and carried into handover; it
    is never called integrated.
98. An untracked path with unknown owner blocks cutover and receives no automatic deletion or stash.
99. A project with Sparring but no Master refuses Sparring rotation.
100. A Master assessment can pass while its Sparring assessment fails; no fleet aggregate launders
     the difference.
101. Two Principals racing for the host token produce one winner and one queued assessment; the loser
     sends no handover request.
102. An assessment that expires before actor consumption refuses and is recomputed.
103. `SAFE_TO_PREPARE_HANDOVER` cannot authorize successor launch, release, claim or cleanup.
104. A superseded rotation request consumed after its correction causes no state transition and
     reports whether any side effect occurred.
105. A fresh successor cannot claim until the handover digest and every exact observation are
     reverified.
106. A release with an active or UNKNOWN binding-owned activity remains
     `RELEASE_PENDING_CLEANUP`.
107. After one project completes, the next assessment re-censuses host sessions and worktrees instead
     of inheriting the prior clean result.
108. The full fleet dogfood records zero inferred endpoints, zero simultaneous rotations, zero lost
     work, zero premature releases and zero Operator-carried handover prose.

Every refusal probe first demonstrates the known-bad path reaching the unsafe transition.

## 9. Principal reporting format

Each project Principal responds with one canonical `EVIDENCE` envelope containing:

```text
OUTCOME: PREFLIGHT_PASS | HOLD_UNSAFE | HOLD_UNKNOWN
BINDING: <seat, handle, binding, epoch, registry cutoff>
ENDPOINT: <exact registered provider session or UNKNOWN>
INTERRUPTION: <safe boundary evidence or refusal>
DURABILITY: <org/work heads, dirty/unpushed/quarantine evidence>
CONTINUITY: <peer binding and responsibility>
ACTIVITY: <inventory receipt or UNKNOWN>
SUCCESSOR: <provisioning capability receipt or UNSUPPORTED>
TOKEN: QUEUED; no rotation authority
REQUIRED NEXT ACTION: <one bounded cure or NONE>
OPERATOR ACTION: None unless a genuine credential/provider checkpoint exists
```

Any consequential finding first lands in a versioned project artifact and the envelope binds it.
The report is sent to the fleet coordination issue and its own project coordination thread. It does
not contact Master or Sparring and cannot begin rotation.

## 10. Rest state

**RESTING STATE: `SPARRING_REVIEW_REQUESTED / FLEET_ROTATION_HELD`.**

No fleet seat is authorized for rotation by this brief. The next safe acts are exact-head review of
this checklist and read-only per-project assessments by current Principals. The first actual dogfood
candidate is selected only after one assessment passes every conjunct at fresh ground.
