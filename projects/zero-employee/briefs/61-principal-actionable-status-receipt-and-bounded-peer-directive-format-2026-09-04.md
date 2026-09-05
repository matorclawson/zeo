---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:principal-status-cycle; coordination:master-sparring-fanout; messaging:actionable-status-format"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte disposition under Operator direction. This brief fixes the review target and proposes admission rules; it grants no packet, lease, review, integration, credential, session-injection, scheduler, or implementation authority."
correlation_id: corr_actionable_status_receipt
org_provider_main: 0464b0e98bce21251af12e652cb785ba6002704a
brief_55_sha256: d034d7fc8c3ad0f5477a3f451b87cde445d8b92903cc6e886cf80445dcb1c053
brief_58_review_head: fa36ddd75366299bcb59919e535435a021ecec41
brief_58_sha256: 308a0bf496338bfa4d1c3b003cb82f7df0e66b47b7702cacbe9af09c3c3d26d6
supersedes: "none; narrows brief 55 ProjectStatusReceipt and disposes brief 58 Amendment 1"
related_programs: [COORD-T0, MG-A, MG-B, MG-C, MG-E, MG-F, T0-R0, ROT0]
---

# Principal brief — actionable status receipt and bounded peer-directive format

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The ten-minute Principal cycle must produce a machine-admissible project status, not an open-ended
stand-up monologue. Every admitted cycle carries:

1. one exact critical-path statement;
2. one bounded next act owned by the Principal;
3. exactly one directive record for the current project Master;
4. exactly one directive record for the current project Sparring;
5. the evidence, existing authority, refusal boundary, completion predicate and deadline for each
   non-empty act; and
6. an explicit reason and next wake condition where a peer genuinely has no eligible act.

This is the missing operational constraint between brief 55's broad `next_acts` list and brief 58's
artifact-backed fanout. It prevents a status cycle from completing after merely describing a board.
It also prevents “getting actors moving” from becoming make-work, scope invention or status-derived
authority.

The canonical provider projection is a `MESSAGE TYPE: EVIDENCE` envelope. `STATUS` remains a
rejected invented type. The typed receipt object goes in `BOUND TO`; the rendered body is derived
from that object.

## 1. Hard-byte finding

Brief 55 is integrated on org trunk. Its `ProjectStatusReceipt` has `critical_path`,
`open_obligations`, `blockers` and a free `next_acts` list. It does not require one disposition per
peer, an exact completion predicate, or a reason why a peer received no act. A syntactically valid
receipt can therefore narrate stalled work while leaving both peers without an executable turn.

Brief 58, remotely preserved and approved at the review head named in frontmatter, correctly adds
artifact-backed claims, exact binding re-resolution, consumption and bounded fanout. Its peer-wake
section says the message names the current obligation, last committed next act, requested response
and due time. It still does not define separate Master and Sparring action vocabularies or make the
two peer dispositions a completion condition.

The live session-liveness runbook already distinguishes contact from progress:
`NO_MATERIAL_CHANGE` advances contact only, while progress requires durable evidence. It also says
heartbeat and status grant no authority. The message-envelope skill already requires `OUTCOME`,
`REQUIRED NEXT ACTION`, absolute `DEADLINE`, full binding identifiers and one of nine controlled
types. It explicitly records `STATUS` as rejected and selects `EVIDENCE` for verifiable reports.

The defect is therefore not absence of prose guidance. It is absence of a typed conjunction at
admission and completion.

## 2. Principal probe contract

The controller supplies the Principal a closed snapshot and this fixed request:

```text
Produce zeo.project-action-status/v1 from snapshot <snapshot_id> only.
Classify every claim and bind consequential changes to remotely preserved artifacts.
Name the single current critical-path transition.
Commit yourself to one bounded next act.
For each supplied peer binding, emit exactly one directive record.
Use NO_ACTION only with a controlled reason and an objective next wake condition.
Do not create authority, change sequence, infer vacancy, address another project,
or use “update the others”. Unknown ground remains UNKNOWN.
```

The controller supplies stable seat IDs, current binding IDs and epochs. The model never chooses
recipients or discovers them from prose. A missing or ambiguous triad refuses the cycle rather than
substituting a similarly named seat.

## 3. `ProjectActionStatus`

```yaml
schema: zeo.project-action-status/v1
receipt_id: receipt_<uuid>
cycle_id: <deterministic cycle id>
project_id: <stable id>
principal:
  seat_id: <stable Principal seat id>
  binding_id: <current binding id>
  epoch: <monotonic fence>
ground_snapshot_id: snapshot_<uuid>
projection_cutoff: <server time>
delta_class: NO_MATERIAL_CHANGE | NAVIGATION_ONLY | ARTIFACT_BACKED_CHANGE | BLOCKED_UNFILED_CHANGE
overall_state: ADVANCING | REVIEW_WAIT | DECISION_WAIT | EXTERNAL_WAIT | RECOVERY | IDLE_WITH_ELIGIBLE_WORK | AT_REST
critical_path:
  correlation_id: <one governed correlation>
  current_gate: <typed gate id>
  state: <typed state>
  owner_seat_id: <stable seat id or external boundary>
  exact_object_refs: [<message, artifact, packet, PR+head, or observation refs>]
  next_transition: <typed transition>
  due_at: <RFC3339 or null when truly event-driven>
principal_next_act:
  action_code: <controlled Principal action code>
  exact_object_refs: [<refs>]
  authority_ref: <existing authority or null>
  done_when: <typed observable predicate>
  due_at: <RFC3339>
peer_directives:
  master: <PeerDirective>
  sparring: <PeerDirective>
blockers:
  - blocker_id: <id>
    owner: <seat or external boundary>
    evidence_ref: <id>
    required_event: <typed event>
unread_required_messages: [<message ids>]
discrepancies: [<typed discrepancy objects>]
operator_action:
  state: NONE | REQUIRED
  checkpoint_kind: EYES_EARS | CREDENTIAL_AUTH | BUSINESS_DECISION | MATERIAL_INCIDENT | null
  exact_request: <bounded request or null>
next_status_due_at: <server time>
context_cost: {input_tokens: <n>|unknown, output_tokens: <n>|unknown, context_band: <band>|unknown}
```

There is one `critical_path`, not a list of equally urgent headlines. Other work remains visible in
obligations and blockers, but the report must identify the transition whose completion unlocks the
most immediate governed successor state. This is navigation, never new sequence authority; a
sequence change is an artifact-backed consequential claim.

## 4. `PeerDirective`

```yaml
target:
  seat_id: <stable same-project Master or Sparring seat id>
  binding_id: <binding re-resolved after Principal response>|null
  epoch: <monotonic fence>|null
  endpoint_id: <current session endpoint>|null
disposition: ACT | CONSUME | HOLD | NO_ACTION | VACANT
action_code: <role-controlled code>
obligation_id: <existing obligation id>|null
why_now: <one evidence-grounded sentence>
input_refs: [<admitted message ids and exact artifact refs>]
authority_ref: <existing packet, ruling, decision, or null>
done_when: <typed observable predicate>|null
response_message_type: EVIDENCE | VERDICT | INCIDENT | HEARTBEAT | null
due_at: <RFC3339>|null
no_action_reason: HEALTHY_WAIT | NO_ELIGIBLE_WORK | AUTHORITY_REQUIRED | EXTERNAL_WAIT | BUSY_COALESCED | null
next_wake_condition: <typed event>|null
no_authority_added: true
```

The controller re-resolves the binding and epoch after the Principal turn. A released, replaced,
ambiguous or vacant target cannot receive an injected turn. `VACANT` is admitted only from journal
ground; silence cannot produce it.

### 4.1 Master action codes

The Master slot permits only:

- `CONSUME_ADMITTED_MESSAGE`;
- `DECLARE_AUTHORIZED_CLOCK`;
- `EXECUTE_AUTHORIZED_PACKET`;
- `FILE_REQUIRED_ARTIFACT`;
- `REPAIR_REVIEW_FINDING`;
- `INTEGRATE_AUTHORIZED_EXACT_HEAD`;
- `CERTIFY_INTEGRATED_RESULT`;
- `HOLD_FOR_NAMED_GATE`; or
- `NO_ACTION`.

`EXECUTE`, `REPAIR`, `INTEGRATE` and `CERTIFY` require an existing `authority_ref`. A status receipt
cannot turn an unruled idea into a Master packet or turn an approval into integration authority.
Where authority is absent, the correct disposition is `HOLD` with `AUTHORITY_REQUIRED`, and the
Principal's own next act must name the decision or filing it owes.

### 4.2 Sparring action codes

The Sparring slot permits only:

- `CONSUME_ADMITTED_MESSAGE`;
- `REVIEW_EXACT_HEAD`;
- `VERIFY_NAMED_CURE`;
- `FILE_EXACT_HEAD_VERDICT`;
- `WATCH_NAMED_CLOCK`;
- `CHALLENGE_NAMED_DECISION`;
- `HOLD_FOR_NAMED_GATE`; or
- `NO_ACTION`.

It has no implementation, repair, integration, merge or cleanup verb. “Get Sparring moving” means
route a real independent-review obligation at exact bytes, never turn Sparring into spare execution
capacity.

## 5. Admission and forward-progress rules

1. **Exactly two slots.** The object always contains `master` and `sparring`, compiled from the
   same-project `CoordinationSet`. No free-form CC list or fleet broadcast exists.
2. **Exactly one disposition per peer.** A peer does not receive a backlog dump. The cycle chooses
   one currently eligible bounded act, or gives a controlled non-action reason.
3. **Eligible work defeats `NO_ACTION`.** If the snapshot contains an unconsumed relevant message,
   an overdue owned commitment, a review-ready exact head, an admitted cure awaiting verification,
   or an authorized next packet whose predecessors are closed, `NO_ACTION` refuses.
4. **No vague verbs.** `continue`, `handle`, `follow up`, `move forward`, `check things`, and
   `update the others` are not action codes and cannot satisfy `done_when`.
5. **A deadline is a commitment.** Every `ACT` or `CONSUME` record has an absolute due time. A peer
   response that changes the commitment first files durable bytes and then messages the change.
6. **Mechanical completion.** `done_when` identifies a falsifiable event: an admitted message was
   consumed, an exact head received a verdict, a named gate exited with recorded evidence, or an
   artifact reached a stated delivery condition. “Work progressed” is invalid.
7. **One authority edge.** The controller proves `authority_ref` admits the action at the named
   object and current epoch. Missing authority produces a hold; it is never inferred from urgency.
8. **Consequential speech is artifact-backed.** A new blocker, changed sequence, commitment,
   decision, finding, completion, review or authorization cannot be carried only in this receipt.
   It follows brief 58's artifact/message conjunction.
9. **Consumption is not delivery.** Provider acceptance cannot satisfy a peer directive. The target
   endpoint records consumption and later records the required response separately.
10. **No chatter completion.** An unchanged cycle with no wake condition produces no peer turns.
    `NO_ACTION` records are not acknowledgment messages.

## 6. Deterministic rendered envelope

After admission, the GitHub Issues adapter projects one canonical `EVIDENCE` envelope. Its body is
rendered from the typed object in this fixed order:

```text
OUTCOME: <overall state and one critical-path transition>
GROUND: snapshot <id> at <cutoff>; delta <class>; exact evidence <refs>
PRINCIPAL NEXT ACT: <action code>; done when <predicate>; due <time>
MASTER DIRECTIVE: <target binding+epoch>; <disposition/action>; inputs <refs>;
  authority <ref>; done when <predicate>; respond <type> by <time>
SPARRING DIRECTIVE: <target binding+epoch>; <disposition/action>; inputs <refs>;
  authority <ref>; done when <predicate>; respond <type> by <time>
BLOCKERS: <typed blockers or NONE>
OPERATOR ACTION: <NONE or one exact legitimate checkpoint>
NEXT CYCLE: <time>
NO AUTHORITY ADDED: true
```

The `BOUND TO` field names the receipt object and exact artifact refs. The message has one ID and a
byte-identical `ECHO`. The same admitted message ID and refs are injected into the two re-resolved
peer sessions; the controller does not ask the Principal to write two paraphrases.

Peers receive only their directive plus the shared ground and critical path. They do not receive a
generic request for another status report. Their required response is a controlled message type,
and any consequential result must first exist in the versioned corpus.

## 7. What makes the cycle move work rather than merely wake models

The cycle succeeds only when the current bottleneck changes state or every eligible owner has an
honest, admitted wait. A model turn by itself is not progress.

- If an exact head awaits independent review, Sparring receives `REVIEW_EXACT_HEAD` with that head
  and the acceptance source; Master receives a hold or a different authorized act.
- If a reviewed exact head has existing integration authority, Master receives
  `INTEGRATE_AUTHORIZED_EXACT_HEAD`; if it lacks authority, the Principal owes the authority
  disposition and Master holds.
- If a review finding has an admitted repair head, Sparring receives `VERIFY_NAMED_CURE`; the old
  provider aggregate is never treated as current review evidence.
- If a peer has not consumed a relevant admitted message, its first act is
  `CONSUME_ADMITTED_MESSAGE`; it cannot answer `NO_MATERIAL_CHANGE` around unread ground.
- If no eligible act exists, the record says why and what event will wake the peer. It does not
  spend context to simulate busyness.
- If the same obligation remains overdue at the next cycle, the watchdog records a missed
  commitment and runs its governed ladder. The Operator is not enlisted as a relay.

## 8. Brief 58 Amendment 1 disposition

Sparring's blocking sequencing amendment on PR #420 is **ADOPTED**.

No actor credential is removed and no direct-channel cutover occurs until all of the following are
proven at an exact implementation head:

1. native `zeo message send`, inbox, consume and watch paths exist;
2. their conformance and refusal battery passes with known-bad controls;
3. a current Principal, Master and Sparring complete one full artifact-backed exchange through the
   native path;
4. delivery and consumption are observed as distinct states; and
5. the GitHub Issues adapter projection is verified without making GitHub the authority store.

This is a refusal gate, not merely a preferred sequence. Before it passes, the bootstrap provider
channel remains available and its messages remain subject to the existing envelope linter. Removing
the old credential before proving the new path would strand the fleet back onto Operator relay.

This disposition does not integrate brief 58, transfer its exact-head review, or authorize MG-F.
It gives the reviewed amendment a durable Principal answer so the branch can be updated and returned
to Sparring under the normal exact-head rule.

## 9. Acceptance probes 71–86

These append after brief 58's proposed probes and do not renumber either predecessor:

71. A receipt with a narrative status and no `master` or `sparring` directive refuses.
72. A receipt naming two Masters, another project's Sparring, a stale binding or a replaced epoch
    refuses before session injection.
73. A review-ready exact head exists for Sparring; `NO_ACTION` is rejected, while
    `REVIEW_EXACT_HEAD` with the exact head is admitted.
74. An authorized packet is ready for Master; `NO_ACTION` is rejected, while
    `EXECUTE_AUTHORIZED_PACKET` bound to its authority is admitted.
75. A Master integration directive without integration authority refuses even when CI and review
    are green; the Principal receives the missing-decision obligation.
76. A Sparring directive containing an implementation or merge verb refuses.
77. `ACT` without an absolute deadline, falsifiable `done_when`, existing obligation and input refs
    refuses.
78. “Continue work and update the others” cannot be parsed into an action code or recipient set.
79. A material changed commitment reported only in the status object becomes
    `BLOCKED_UNFILED_CHANGE` and advances no clock or packet state.
80. A provider-accepted fanout whose target session has not consumed it remains incomplete and
    cannot support `NO_MATERIAL_CHANGE` at the next cycle.
81. A quiet peer with no eligible act emits `NO_ACTION` plus `HEALTHY_WAIT` and a next wake condition;
    no model turn or acknowledgment is generated.
82. Two missed intervals while a peer is busy create one coalesced directive, not two queued turns.
83. A Principal claim that a silent peer is vacant is contradicted by an active journal binding and
    causes no `VACANT`, release or re-seat transition.
84. The known-bad renderer emits `MESSAGE TYPE: STATUS`; admission refuses it, while the repaired
    renderer emits canonical `EVIDENCE` with the receipt in `BOUND TO`.
85. Credential-cutover simulation refuses while any native message verb or full-triad exchange proof
    is absent; the positive control passes only after all five §8 conditions hold.
86. During dogfood, an overdue eligible obligation cannot survive two cycles as prose-only “still
    waiting”; the second cycle either routes a typed peer act, records an honest external wait, or
    opens the governed watchdog event without Operator relay.

Every refusal probe first demonstrates that its known-bad control reaches the unsafe transition.
Deleting or bypassing the new predicate must make that control fail again.

## 10. Sequence and ownership

This is a schema amendment inside the already-ruled coordination and message-gateway programs, not
a ninth program and not a new seat. Ownership stays:

- MG-A: claim and `PeerDirective` admission schema;
- MG-B / coordination controller: snapshot, probe, extraction, completion and coalescing;
- T0-R0 / lifecycle supervisor: schedules, safe injection, consumption and missed-commitment ladder;
- MG-C / MG-E: GitHub Issues adapter projection and import; and
- MG-F: boot convergence and the credential cutover fenced by §8.

Implementation remains behind the live T0-R0 and RIM0 sequence already ruled by the Principal. The
next authorized document act is exact-head Sparring review of this amendment, followed by one
consolidated schema delta in the dependency map. No implementation begins from this brief alone.

## 11. Review questions

Sparring should attempt to falsify:

1. whether `NO_ACTION` can hide eligible work or manufacture quiet;
2. whether a Principal can smuggle new authority through `authority_ref` or `action_code`;
3. whether the role vocabularies preserve Master/Sparring separation;
4. whether one-action-per-peer hides a second equally blocking obligation;
5. whether the completion rule creates acknowledgment chatter or context exhaustion;
6. whether the rendered envelope is canonical and reconstructible from the typed object;
7. whether brief 58 Amendment 1 is adopted at the strength of the filed verdict; and
8. whether any probe can pass without first proving its known-bad control reaches the defect.

## 12. Rest state

**RESTING STATE: `SPARRING_REVIEW_REQUESTED`.**

The requested status format is now durable at a governed path. It is not implemented, and no local
or remote actor should claim that the ten-minute loop already enforces it. Brief 55 remains the
integrated baseline; brief 58 and this amendment remain proposed exact-head review objects until
their delivery states change independently.
