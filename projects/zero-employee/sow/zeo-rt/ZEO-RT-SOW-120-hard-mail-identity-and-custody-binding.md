---
sow: zeo-rt
rev: a
n: 120
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-119-manual-architect-runbook-v3-disposition.md
requested_by: "Architect msg-architect-mail-identity-hard-gates-operator-direction-20261010 routes Rod's requirement for hard per-seat mail identity and asks RT for the caller/custody binding."
status: FINDING
lifecycle: DESIGN-MEMO
issue_first: false
done_when: "Existing caller and generation source contracts are mapped to the required seat identity gate, with custody alternatives and operational gaps stated precisely."
restaufwand: "Messenger scopes and implements its network gate with RT's authority adapter; actual caller/custody enrolment and cutover require qualification and attended host operations. Existing Runtime/Messenger integration remains open."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 62f8884671eabdf3290459c8ba1982ce2b424254
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Runtime source contains peer process and generation fences but does not confer hard identity on the current node-authorised org mail route
    state: FINDING
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Inspect processidentity.Identity/Peer/PeerUID/VerifyTree; service api.go, architect_caller.go, architect_message_methods.go, seat_socket.go, message_gateway.go and pomar_gateway_fence.go; compare Messenger transaction_port.go at ed83b322177be792198a425bf9df7164070a536f. Source contracts only, not installed gate or admission proof."
  - claim: Architect returned source now preserves the four reviewed failed-query paths
    state: FINDING
    commit: zeoarchitect@ac8aa1b3b691b09bf0a6638ed03ebb23ff60c2cb
    check: "Read exact internal/onboard/status.go via source API: ACL-query failure/empty input is unknown, membership error is unknown, account absence/unknown are distinct for custody, provisioner query errors other than explicit missing path are unknown. Owner fixtures/live results not executed or qualified by RT."
---

# ZEO-RT-SOW-120: Hard mail identity and custody binding

Rod's routed direction is to guarantee each seat's identity on mail, replacing the known node-to-ten-seats claim. RT accepts responsibility for authoritative caller/custody and lifecycle binding; Messenger owns HTTP/client authentication enforcement and communication. This is the concrete integration boundary, not a claim that the current org route has already been secured.

## Existing source and limits

Runtime source is inspected at0532f4ec80dca6857e62a8f799aeb06722f00f65. processidentity.Peer obtains PID/UID from kernel socket credentials and observes birth/executable identity; VerifyTree compares a retained launcher root incarnation, rechecks ancestry and refuses stale/reparented/unknown observations. This is an execution fence, explicitly not organisational authority. The bound Architect message handlers resolve the admitted endpoint/run/generation and canonical relay instance, hold architectRestartMu through the operation and never substitute a caller-supplied latest generation. The separate seat.sock explicitly admits one shared UID and serves only console.catalog; its seat name remains claimed. Creating za-architect does not by itself add that user to a qualified mail route.

Remote message-session source already verifies seat-bound tokens and generations. The forced-command gateway binds seat/organisation from its enrolled route; a selected Pomar lifecycle binding and verified session are held through the message commit. Standalone gateway sessions remain usable where no lifecycle route exists: that historical allowance is not a hard-gate grant for the new org route. The generic gateway derives session generation after authentication; it is a different mechanism from blindly upgrading a stale lifecycle process to a successor. These selected routes are source evidence, not a generic deployed all-seat solution.

Messenger's extracted CurrentAuthority port ated83b322177be792198a425bf9df7164070a536f verifies presented instance/generation/token and new-send reconciliation. It owns no admission or generation setter. Post fences EndpointBound participants; it does not authenticate an unbound participant merely because its SenderIdentity says verified. Read scopes also need transport authentication. Consequently the network server must derive an authenticated caller before invoking this port, and the RT adapter must validate against that resolved caller. Neither an environment seat label, a Participant projection, a request's From, a node name nor a caller-selected generation creates authority.

## Required binding and gate

Resolve one authoritative binding with canonical organisation/context, seat assignment and relay instance, admitted endpoint and current generation, binding/lease epoch where that assignment uses one, and the enrolled custody principal. The custody principal names the verified host plus dedicated OS UID or isolated guest identity; local launcher routes additionally bind the retained process incarnation. Issuer/audience and permitted operations are explicit. This describes facts to bind, not a new self-enrolment schema or permission to invent missing IDs.

For each operation, a trusted boundary authenticates the principal independently of request data, maps it through the enrolled binding and verifies current authority. Either derive seat identity and reject a conflicting claim, or reject any mismatch without an override. Preserve the caller's actual generation/incarnation and reject ended, expired, revoked, retired, absent or unobservable authority. Keep the binding/fence hold across the canonical read or durable write; synchronise revocation/reseating against the same authority lock. A precheck followed by an unlocked commit does not meet the guarantee.

Network authentication must verify credentials intended for this service and enrolled principal; node authentication alone is insufficient. A per-seat credential must be issued only through an authorised enrolment/current-custody route, scoped to that binding and audience, revocable/fenced with its predecessor, and kept out of argv, URLs, logs, reports and shared environment exports. Short lifetime does not compensate for another seat being able to obtain or use it. Messenger chooses its concrete transport contract in coordination with the RT adapter; no new cryptographic token scheme is prescribed by this record. Existing applicable session verification should be reused rather than bypassed.

Apply the gate to every identity-bearing write and private read: send, reply, acknowledge/read, inbox/history/export, watch/subscription and session/control routes where present. Scope recipient actions to their recipient instance. Do not secure only send while leaving a legacy node-authorised alternate route able to mutate the same records. Authorised imports retain imported/historical provenance and cannot upgrade claimed history to authenticated origin. Audits/receipts record request/operation ID, derived seat/instance, binding/generation, verifier result/reason and time without credentials or message bodies. Gate refusal or unavailable verification must have no protected read/write effect.

## Custody dependency

The Architect's shared-UID objection is correct for per-seat credential files: Unix mode0600 separates UIDs, not sessions of rodbot. Different paths, names, environment variables, claimed PIDs or keys held by a same-UID helper do not create independent custody. Non-exportable storage alone also fails if another seat can invoke it as the same authorised principal. A trusted broker needs independently proven callers and a protected authority/issuance store; merely routing through a broker is not proof of isolation.

Distinct constrained host UIDs are one possible boundary; isolated Pomar guest users/environments with independently authenticated guest identity are another, consistent with SOW105's actor placement. Do not turn this into a requirement that all actors receive new native matormini users. The host Architect account is a separate selected deployment. The boundary must deny cross-seat secret use, shared privileged execution and direct store writes, and retain allocation/no-reuse, private ownership and predecessor fencing. Trusted host administrators remain authority over this boundary; ordinary actor isolation is the scoped threat model.

Thus account/environment custody and mail identity are coordinated dependencies, not the same implementation. Messenger can build refusal/claim-mismatch/audit contracts now; RT can build the authority adapter now; neither can claim production per-seat identity while custody or the legacy-route cutover remains unproven. Rod's direction is not interpreted as permission for RT to create accounts, read credentials, change the mail service or admit current bootstrap sessions.

## Verification and owner continuation

Qualify same-node seatA attempting seatB; missing/invalid/wrong-audience credential; expired/revoked generation; stale process presenting latest generation; wrong organisation/context; unavailable authority; private-read and ack/reply cross-seat attempts; and revocation/reseat interleaving while a commit is held. Denials must show no protected disclosure, mutation or lease renewal. A valid current-seat operation must retain the existing durable/idempotent delivery and interruption-recovery behaviour. Historical imported/claimed rows stay historical. No such new gate tests were run in this source review.

Send the binding answer to Architect and ask Messenger for the exact network-server gate/adapter contract and legacy-route cutover it will implement. RT's four integration units in SOW112 remain active; this caller binding belongs to secure IO/current-authority adoption and must not become a duplicate message store.

Architect's newer onboarding headac8aa1b3 implements the four SOW118 failure-path changes visible in source. That observation closes the discarded-error findings at that head; it is not RT behavioural qualification or clearance of runbookv3, whose SOW119 disposition remains outstanding. All findings and decisions are filed in the SOW chain: yes.
